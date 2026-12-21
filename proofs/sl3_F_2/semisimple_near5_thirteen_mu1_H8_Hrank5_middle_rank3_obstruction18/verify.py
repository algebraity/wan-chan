"""Clean original H8/AH5/BHW3 obstruction after its full proof specification.

Only literal matrix/trace functions are imported. No earlier H-count negative
theorem, exploratory output, solver or certificate checker is called.
"""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import Counter, defaultdict
from functools import cache
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PACKED = 'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
TRACE = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
PINS = {
    PACKED: '09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b',
    TRACE: '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef',
}
X = 64
U = [1 << i for i in range(8)]
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
ANNX = [1, 2, 4, 8, 16, 32, 128]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(columns, word):
    v = 0
    for i, c in enumerate(columns):
        if word >> i & 1:
            v ^= c
    return v


def span(columns):
    out = {0}
    for v in columns:
        out |= {w ^ v for w in tuple(out)}
    return out


def pivots(columns):
    rows = {}
    for v in columns:
        while v:
            k = v.bit_length()-1
            if k in rows:
                v ^= rows[k]
            else:
                rows[k] = v
                break
    return rows


def rank(columns):
    return len(pivots(columns))


def rem(rows, v):
    for k in sorted(rows, reverse=True):
        if v >> k & 1:
            v ^= rows[k]
    return v


def physical(space, start=()):
    out = list(start)
    old = span(out)
    assert len(old) == 1 << len(out)
    for v in sorted(space):
        if v not in old:
            out.append(v)
            old = span(out)
    assert old == set(space)
    return out


def ann(columns):
    columns = list(columns)
    return {v for v in range(256) if all(not dot(v, c) for c in columns)}


def subspaces(axes, dimension):
    for ps in combinations(range(len(axes)), dimension):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, len(axes)) if j not in ps]
        for word in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if word >> k & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def codec(columns):
    rows = {}
    for i, value in enumerate(columns):
        tag = 1 << i
        while value:
            k = value.bit_length()-1
            if k in rows:
                value ^= rows[k][0]
                tag ^= rows[k][1]
            else:
                rows[k] = value, tag
                break
        assert value, 'Codec columns must be independent.'
    def solve(v):
        original, tag = v, 0
        while v:
            k = v.bit_length()-1
            assert k in rows
            v ^= rows[k][0]
            tag ^= rows[k][1]
        assert lin(columns, tag) == original
        return tag
    return solve


def positive(columns, targets):
    columns = list(columns)
    rows = pivots(columns)
    v = next(v for v in targets if rem(rows, v))
    z = rem(rows, v)
    f = 1 << (z.bit_length()-1)
    for k in sorted(rows):
        if dot(f, rows[k]):
            f ^= 1 << k
    assert dot(f, v) and all(not dot(f, w) for w in columns)
    return f, v


def literal_minor(rows, dimension):
    chosen, indices = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            chosen.append(row)
            indices.append(i)
        if len(chosen) == dimension:
            break
    assert len(chosen) == dimension
    columns = sorted(pivots(chosen))
    matrix = [sum((row >> c & 1) << j for j, c in enumerate(columns))
              for row in chosen]
    assert rank(matrix) == dimension
    return dict(row_indices=indices, coordinate_columns=columns,
                literal_binary_rows=matrix, determinant_F2=1)


def factor(point):
    assert 0 < point < 256
    chunks = [point >> (4*i) & 15 for i in range(2)]
    b = next(v for v in chunks if v)
    assert all(v in (0, b) for v in chunks)
    a = sum(bool(v) << i for i, v in enumerate(chunks))
    assert point == sum(b << (4*i) for i in range(2) if a >> i & 1)
    return a, b


@cache
def ac(a, c):
    v = sum(c << (32*i) for i in range(8) if a >> i & 1)
    return tuple(v << (8*j) for j in range(4))


def fixed(T, S):
    columns = []
    for a in U:
        columns.append(sum(T[X][n] << (32*i+8*j)
                           for i in range(8) if a >> i & 1 for j, n in enumerate(NB)))
    for c in U:
        columns.append(sum(c << (32*i+8*j)
                           for i, a in enumerate(U) for j, n in enumerate(NB)
                           if dot(T[a][n], X)))
    for a in NB:
        for c in NB:
            columns.extend(ac(a, c))
    for a in S:
        for c in U:
            columns.extend(ac(a, c))
    intersection = physical(span(S) & span(NB))
    for a in U:
        for c in intersection:
            columns.extend(ac(a, c))
    assert len(columns) == 80+32*len(S)+32*len(intersection)
    return columns, intersection


def outside_identity():
    # Commutative characteristic-two polynomials with repeated powers retained.
    # The variables are full independent eight-coordinate vectors, not a
    # special chosen matrix image or middle basis.
    def plus(a, b):
        out = dict(a)
        for k, v in b.items():
            out[k] = out.get(k, 0) ^ v
        return {k: v for k, v in out.items() if v}
    def tensor(a, b, c):
        return sum(c << (64*i+8*j) for i in range(8) if a >> i & 1
                   for j in range(8) if b >> j & 1)
    counts = []
    for p in range(16):
        index = 0
        def variable():
            nonlocal index
            out = {index+i: 1 << i for i in range(8)}
            index += 8
            return out
        a, c = variable(), variable()
        bs, us = [variable() for _ in range(4)], [variable() for _ in range(4)]
        ds, first = [], []
        for j in range(4):
            if p >> j & 1:
                d = variable()
                aj = plus(plus(a, us[j]), d)
            else:
                d = us[j]
                aj = variable()
            ds.append(d)
            first.append(aj)
        poly = {}
        def term(aa, bb, cc):
            for ka, va in aa.items():
                for kb, vb in bb.items():
                    for kc, vc in cc.items():
                        monomial = tuple(sorted((ka, kb, kc)))
                        poly[monomial] = poly.get(monomial, 0) ^ tensor(va, vb, vc)
        b4 = {}
        for j in range(4):
            if p >> j & 1:
                b4 = plus(b4, bs[j])
            term(first[j], bs[j], plus(us[j], c if p >> j & 1 else {}))
        term(a, b4, c)
        for j in range(4):
            term(a, bs[j], us[j])
            term(us[j], bs[j], c)
            term(us[j], bs[j], us[j])
            term(ds[j], bs[j], plus(c, us[j]))
            if not (p >> j & 1):
                term(plus(first[j], a), bs[j], us[j])
        assert index == 112 and not any(poly.values())
        counts.append(len(poly))
    return dict(all16_last_active_P_words=True, arbitrary_full_variables_per_word=112,
                all512_full_coefficients_per_monomial_checked=True,
                repeated_powers_retained_no_Boolean_reduction=True,
                monomial_counts=counts, missing_P_correction_retained=True)


def middle(T, rb):
    labels = [[a, c] for a in U for c in rb]
    rows = [sum(dot(T[a][w], c) << i for i, w in enumerate(WB))
            for a, c in labels]
    m = rank(rows)
    out = dict(physical_full_third_kernel_basis=rb, actual_row_labels=labels,
               all_actual_joint_middle_rows=rows, actual_joint_middle_rank=m)
    if m:
        out['positive_literal_rank_minor'] = literal_minor(rows, m)
    if m == 3:
        kernel = [v for v in range(16) if all(not dot(v, row) for row in rows)]
        assert len(kernel) == 2 and kernel[0] == 0
        word = kernel[1]
        up = lin(WB, word)
        assert up and all(not dot(T[a][up], c) for a in U for c in rb)
        out.update(unique_nonzero_H_middle_kernel_word=word,
                   unique_nonzero_physical_H_middle_kernel_input=up)
    return out


def transports(A, T):
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = [cols[j] >> i & 1 for i, j in product(range(3), repeat=2)]
        inverse = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = [inverse[j] >> i & 1 for i, j in product(range(3), repeat=2)]
        gl.append((g, gi))
    assert len(gl) == 168
    out, tc, dc = [], 0, 0
    for x in range(1, 256):
        if A.mul(A.mat(x), A.mat(x)) != A.mat(x) or rank(T[x]) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl
                     if A.mul(A.mul(g, A.mat(x)), gi) == A.mat(X))
        images = [A.coord(A.mul(A.mul(g, A.mat(u)), gi)) for u in U]
        back = [A.coord(A.mul(A.mul(gi, A.mat(u)), g)) for u in U]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[1 << i] for i in range(8)]
        assert rank(images) == rank(back) == 8 and lin(images, x) == X
        assert all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in A.radical(x)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[U[i]][U[j]], U[k])
            tc += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, U[i])
            dc += 1
        out.append(dict(actual_semisimple_center=x, full_input_images=images,
                        full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(out) == 28 and (tc, dc) == (14336, 57344)
    return out, tc, dc


def compute():
    for p, h in PINS.items():
        assert sha(ROOT/p) == h, p
    T, _ = load('H8_packed_actual_matrix_only', ROOT/PACKED).actual()
    A = load('H8_separate_actual_trace_only', ROOT/TRACE)
    assert all(dot(T[a][b], c) == A.tr(a, b, c) for a, b, c in product(U, repeat=3))
    assert ann(NB) == span(WB) == A.radical(X)
    identity = outside_identity()
    target = sum(T[a][n] << (32*i+8*j) for i, a in enumerate(U) for j, n in enumerate(NB))
    r1 = sorted(sum(b << (4*i) for i in range(2) if a >> i & 1)
                for a in range(1, 4) for b in range(1, 16))
    assert len(set(r1)) == 45 and all(factor(p) for p in r1)
    domains, residual, jc, pc, kc = [], [], Counter(), Counter(), Counter()
    prefix_pairings = fullN_pairings = line_pairings = 0
    seen = set()
    for si, S in enumerate(subspaces(ANNX, 5)):
        key = tuple(sorted(span(S)))
        assert key not in seen and len(key) == 32 and all(not dot(s, X) for s in S)
        seen.add(key)
        ab = physical(ann(S), [X])[1:]
        assert len(ab) == 2
        cols = [sum(dot(T[a][w], 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        jp, groups = pivots(cols), defaultdict(list)
        j = len(jp)
        jc[j] += 1
        for p in r1:
            groups[rem(jp, p)].append(p)
        inside = groups.pop(0, [])
        rec = dict(actual_S5_index=si, full_original_AH_S_basis=S,
                   physical_AnnS_mod_x_basis=ab, all8_actual_full_third_slice_matrices=cols,
                   actual_J_dimension=j, all45_actual_rankone_points=r1,
                   all_actual_rankone_points_inside_J=inside,
                   full_original_S_intersection_N_dimension=rank(set(key) & span(NB)))
        if j >= 6:
            rec.update(result='ACTUAL_IMAGE_DIMENSION_EXCEEDS_FIVE',
                       positive_actual_six_minor=literal_minor(cols, 6),
                       actual_provided_rank_lower=j)
            pc['PROVIDED_RANK_EXCEEDS5'] += 1
            domains.append(rec)
            continue
        generated = rank(inside) == j
        lines, good = [], []
        if not generated:
            rec['positive_actual_J_proper_span'] = list(positive(inside, cols))
            prefix_pairings += len(inside)+1
            for q, points in sorted(groups.items()):
                points = inside+points
                candidate = list(jp.values())+[q]
                assert rank(candidate) == j+1
                line = dict(quotient_direction=q, all_actual_rankone_points=points,
                            candidate_provided_space_basis=candidate)
                gen = rank(points) == j+1
                line['rankone_generated'] = gen
                if gen:
                    good.append(q)
                    line['positive_generated_space_basis'] = physical(span(points))
                else:
                    line['positive_proper_span_functional_and_target'] = list(positive(points, candidate))
                    prefix_pairings += len(points)+1
                lines.append(line)
        rho = j if generated else j+1 if good else j+2
        rec.update(actual_J_generated=generated, actual_provided_rank_lower=rho,
                   rank_lower_is_not_asserted_exact=True,
                   all_occupied_quotient_line_tests=lines,
                   empty_quotient_directions_have_no_new_rankone_generator=(1 << (8-j))-1-len(groups))
        if rho > 5:
            rec['result'] = 'POSITIVE_PROVIDED_GENERATION_LOWER_EXCEEDS_FIVE'
            pc['PROVIDED_RANK_EXCEEDS5'] += 1
            domains.append(rec)
            continue
        Q = physical(span(T[a][w] for a in ab for w in WB))
        K = ann(Q)
        assert len(Q) == j and len(K) == 1 << (8-j) and X in K
        kb = physical(K, [X])
        rd = 3+rho-j
        assert 3 <= rd <= len(kb)
        fixedcols, NI = fixed(T, S)
        fp, kernel_cases, kernel_seen = pivots(fixedcols), [], set()
        for qr in subspaces(kb[1:], rd-1):
            rb = [X]+qr
            rk = tuple(sorted(span(rb)))
            assert rk not in kernel_seen and set(rk) <= K
            kernel_seen.add(rk)
            mw = middle(T, rb)
            kr = dict(actual_common_C_kernel_R_basis=rb, actual_joint_middle=mw)
            if mw['actual_joint_middle_rank'] == 4:
                kr['result'] = 'POSITIVE_SAME_H_MIDDLE_RANK_FOUR'
                kc['MIDDLE4'] += 1
            else:
                cb = physical(ann(rb))
                generators = fixedcols+[v for a in ANNX for c in cb for v in ac(a, c)]
                up = pivots(generators)
                if rem(up, target):
                    f, v = positive(generators, [target])
                    assert v == target
                    kr.update(result='POSITIVE_UNIVERSAL_FULL_N',
                              positive_full256_functional=f, actual_target=v,
                              actual_universal_full_N_dimension=len(up))
                    fullN_pairings += len(generators)+1
                    kc['UNIVERSAL_FULL_N'] += 1
                else:
                    assert mw['actual_joint_middle_rank'] == 3
                    kr.update(result='RETAINED_FOR_ALL_ORIGINAL_FIVE_SLOTS',
                              full_C_allowed_space_basis=cb,
                              actual_universal_full_N_dimension=len(up))
                    kc['RETAINED'] += 1
            kernel_cases.append(kr)
        assert kernel_cases
        rec.update(actual_full_Q_basis=Q, actual_full_Q_annihilator=sorted(K),
                   original_full_C_common_kernel_dimension_lower=rd,
                   all_actual_full_C_common_kernel_R_controls=kernel_cases,
                   actual_fixed_full_N_generator_count=len(fixedcols),
                   actual_fixed_full_N_span_dimension=len(fp))
        retained = [c for c in kernel_cases if c['result'] == 'RETAINED_FOR_ALL_ORIGINAL_FIVE_SLOTS']
        rec['result'] = 'RETAINED_COMMON_KERNELS' if retained else 'ALL_COMMON_KERNELS_EXCLUDED'
        pc[rec['result']] += 1
        domains.append(rec)
        if retained:
            assert j in (4, 5) and len(NI) == 3
            residual.append((rec, S, ab, cols, inside, Q, K, fixedcols, fp, retained))
    assert len(domains) == 2667 and jc == {7: 1044, 6: 864, 5: 615, 4: 135, 3: 7, 2: 2}
    assert pc == {'PROVIDED_RANK_EXCEEDS5': 2211, 'ALL_COMMON_KERNELS_EXCLUDED': 429, 'RETAINED_COMMON_KERNELS': 27}
    assert kc == {'MIDDLE4': 794, 'UNIVERSAL_FULL_N': 123, 'RETAINED': 39}

    detailed, total = [], Counter()
    for rec, S, ab, cols, points, Q, K, fixedcols, fp, retained in residual:
        j, points = rec['actual_J_dimension'], sorted(points)
        assert len(points) == (13 if j == 5 else 7)
        qspace = span(Q)
        full = physical(range(256), [X]+ab)
        inverse = {sum(dot(v, a) << i for i, a in enumerate(full)): v for v in range(256)}
        assert len(inverse) == 256
        lifts = {p: inverse[factor(p)[0] << 1] for p in points}
        lifts[0] = 0
        for p, a in lifts.items():
            assert not dot(a, X)
            if p:
                assert sum(dot(a, v) << i for i, v in enumerate(ab)) == factor(p)[0]
        rt = rem(fp, target)
        @cache
        def reduced_ac(a, c):
            return tuple(rem(fp, v) for v in ac(a, c))
        counts, profiles = Counter(), []
        def check(gp, ag, cg, kernel, lam):
            nonlocal fullN_pairings, line_pairings
            assert len(gp) == len(ag) == len(cg) == 5
            assert all(not dot(c, X) for c in cg)
            words = [sum((c >> k & 1) << i for i, c in enumerate(cg)) for k in range(8)]
            assert [lin(gp, word) for word in words] == cols
            rb = kernel['actual_common_C_kernel_R_basis']
            assert span(cg) == ann(rb)
            red = [v for a, c in zip(ag, cg) for v in reduced_ac(a, c)]
            rp = pivots(red)
            out = dict(full_shared_lambda=lam, exact_common_C_kernel_R_basis=rb,
                       all5_full_original_C_covectors=cg, all8_actual_third_readout_words=words)
            if rem(rp, rt):
                f, _ = positive(red, [rt])
                for k in sorted(fp):
                    if dot(f, fp[k]):
                        f ^= 1 << k
                generators = [v for a, c in zip(ag, cg) for v in ac(a, c)]
                assert 0 < f < 1 << 256 and dot(f, target)
                assert all(not dot(f, v) for v in fixedcols+generators)
                out.update(result='POSITIVE_FULL_N', positive_full256_functional=f,
                           actual_target=target, exact_full_N_allowance_dimension=len(fp)+len(rp))
                fullN_pairings += len(fixedcols)+len(generators)+1
                counts['POSITIVE_FULL_N'] += 1
                return out
            counts['FULL_N_PASSES'] += 1
            mw = kernel['actual_joint_middle']
            assert mw['actual_joint_middle_rank'] == 3
            word, up = mw['unique_nonzero_H_middle_kernel_word'], mw['unique_nonzero_physical_H_middle_kernel_input']
            active = [i for i, p in enumerate(gp) if not p or dot(factor(p)[1], word)]
            cs = [cg[i] for i in active]
            rows = [T[a][up] for a in U]
            for p, a, c in zip(gp, ag, cg):
                if p and dot(factor(p)[1], word):
                    for i in range(8):
                        if a >> i & 1:
                            rows[i] ^= c
            assert any(rem(pivots(cs), row) for row in rows)
            f, v = positive(cs, rows)
            assert 0 < f < 256 and dot(f, v) and all(not dot(f, c) for c in cs)
            line_pairings += len(cs)+1
            out.update(result='POSITIVE_SAME_H_KERNEL_LINE_FULL_C',
                       actual_physical_H_middle_kernel_input=up,
                       all_allowed_active_original_C_slot_indices=active,
                       all8_actual_full_residual_first_rows=rows,
                       positive_full8_functional=f, actual_residual_first_row_index=rows.index(v),
                       actual_residual_first_row=v,
                       projected_zero_C_included_regardless_of_unknown_Bu=True)
            counts['POSITIVE_FULL_C_LINE'] += 1
            return out

        allowed = {}
        if j == 5:
            assert len(retained) == 1 and span(retained[0]['actual_common_C_kernel_R_basis']) == K
            choices = combinations(points, 5)
        else:
            full_middle = middle(T, physical(K, [X]))
            assert full_middle['actual_joint_middle_rank'] == 4
            counts['ALL_PROVIDED_RANK5_EXTENSIONS_EXCLUDED_BY_FULL_Q_KERNEL4'] += 1
            for kernel in retained:
                rb = kernel['actual_common_C_kernel_R_basis']
                ls = ann(rb)-qspace
                assert len(ls) == 16 and not set(allowed) & ls
                for lam in sorted(ls):
                    assert ann(Q+[lam]) == span(rb)
                    allowed[lam] = kernel
            assert len(allowed) in (16, 32)
            choices = combinations_with_replacement([0]+points, 5)
        for choice in choices:
            gp = list(choice)
            counts['ALL_J5_FIVE_SUBSETS' if j == 5 else 'ALL_J4_FIVE_MULTISETS'] += 1
            pr = dict(all5_original_projected_products=gp)
            if rank(gp) < j:
                f, v = positive(gp, cols)
                pr.update(result='POSITIVE_ACTUAL_SLICE_OUTSIDE_PROVIDED_SPAN',
                          positive_full8_product_functional=f, actual_full_third_slice=v,
                          actual_full_third_slice_index=cols.index(v))
                counts['J5_DEPENDENT_SUBSETS' if j == 5 else 'J4_PROVIDED_RANK_BELOW4'] += 1
                profiles.append(pr)
                continue
            ag = [lifts[p] for p in gp]
            bw = [factor(p)[1] if p else None for p in gp]
            assert all(a == 0 for p, a in zip(gp, ag) if not p)
            pr.update(all5_full_original_first_lifts=ag,
                      all5_restricted_original_middle_covectors_or_unknown=bw,
                      all_projected_zero_original_slots=[i for i, p in enumerate(gp) if not p],
                      projected_zero_middle_retains_all15_nonzero_choices=True)
            if j == 5:
                assert rank(gp) == 5 and not any(p == 0 for p in gp)
                solve = codec(gp)
                words = [solve(v) for v in cols]
                cg = [sum((w >> i & 1) << k for k, w in enumerate(words)) for i in range(5)]
                assert span(cg) == qspace
                pr.update(result='INDEPENDENT_J5_FRAME',
                          all_original_full_lift_controls=[check(gp, ag, cg, retained[0], None)])
                counts['J5_INDEPENDENT_FRAMES'] += 1
            else:
                chosen, indices = [], []
                for i, p in enumerate(gp):
                    if rank(chosen+[p]) > len(chosen):
                        chosen.append(p)
                        indices.append(i)
                assert len(chosen) == 4
                omitted = next(i for i in range(5) if i not in indices)
                solve = codec(chosen)
                words = [solve(v) for v in cols]
                c0 = [0]*5
                for k, i in enumerate(indices):
                    c0[i] = sum((w >> k & 1) << t for t, w in enumerate(words))
                relation = 1 << omitted
                omitted_word = solve(gp[omitted])
                for k, i in enumerate(indices):
                    if omitted_word >> k & 1:
                        relation |= 1 << i
                assert lin(gp, relation) == 0 and c0[omitted] == 0
                assert [r for r in range(1, 32) if not lin(gp, r)] == [relation]
                assert span(c0) == qspace and all(not dot(c, X) for c in c0)
                controls = []
                for lam, kernel in sorted(allowed.items()):
                    cg = [c ^ (lam if relation >> i & 1 else 0) for i, c in enumerate(c0)]
                    assert cg[omitted] == lam and span(cg) == span(Q+[lam])
                    controls.append(check(gp, ag, cg, kernel, lam))
                    counts['FULL_SHARED_LAMBDA_CONTROLS'] += 1
                pr.update(result='DEPENDENT_J4_PROVIDED_RANK4_FAMILY',
                          independent_original_slot_indices=indices, omitted_original_slot=omitted,
                          unique_full_original_product_relation_word=relation,
                          all5_full_particular_third_readouts=c0,
                          all_original_full_lift_controls=controls)
                counts['J4_RANK4_MULTISETS'] += 1
            profiles.append(pr)
        dr = dict(actual_S5_index=rec['actual_S5_index'], full_original_S_basis=S,
                  all_actual_rankone_points=points, actual_fixed_full_N_generators=fixedcols,
                  all_full_first_lifts_by_rankone_point=[[p, lifts[p]] for p in sorted(lifts)],
                  actual_Q_basis=Q, actual_full_Q_kernel_middle=middle(T, physical(K, [X])),
                  all_original_five_slot_profiles=profiles, census=dict(counts))
        detailed.append(dr)
        total.update(counts)
        reduced_ac.cache_clear()
    assert len(detailed) == 27
    assert total == {
        'ALL_PROVIDED_RANK5_EXTENSIONS_EXCLUDED_BY_FULL_Q_KERNEL4': 18,
        'ALL_J5_FIVE_SUBSETS': 11583, 'J5_DEPENDENT_SUBSETS': 6291,
        'J5_INDEPENDENT_FRAMES': 5292, 'ALL_J4_FIVE_MULTISETS': 14256,
        'J4_PROVIDED_RANK_BELOW4': 12024, 'J4_RANK4_MULTISETS': 2232,
        'FULL_SHARED_LAMBDA_CONTROLS': 59520, 'POSITIVE_FULL_N': 55080,
        'FULL_N_PASSES': 9732, 'POSITIVE_FULL_C_LINE': 9732,
    }

    circuits, supports = [], []
    for pp in range(1, 32):
        last = pp.bit_length()-1
        other = [i for i in range(5) if i != last]
        bb = [0]*5
        for i, n in zip(other, NB):
            bb[i] = n
        bb[last] = lin(bb, pp ^ (1 << last))
        assert rank(bb) == 4 and [w for w in range(32) if not lin(bb, w)] == [0, pp]
        normalized = sum((pp >> i & 1) << j for j, i in enumerate(other))
        circuits.append(dict(original_P_word=pp, last_original_active_slot=last,
                             all5_full_original_selected_B_columns=bb,
                             normalized_last_active_P_word=normalized))
        for hh in combinations(range(5, 18), 8):
            gg = sorted(set(range(5, 18))-set(hh))
            order = list(range(5))+list(hh)+gg
            assert len(set(order)) == 18 and len(gg) == 5
            supports.append(dict(original_P_word=pp, original_H=list(hh), original_G=gg,
                                 canonical_to_original_whole_slot_order=order))
    assert len(supports) == 39897
    slot_perms = [list(p) for p in permutations(range(5))]
    assert len(slot_perms) == 120 and all(sorted(p) == list(range(5)) for p in slot_perms)
    tr, tc, dc = transports(A, T)
    mode_cells = 0
    for perm in permutations(range(3)):
        for abc in product(U, repeat=3):
            assert dot(T[abc[perm[0]]][abc[perm[1]]], abc[perm[2]]) == dot(T[abc[0]][abc[1]], abc[2])
            mode_cells += 1
    for p, h in PINS.items():
        assert sha(ROOT/p) == h, p
    out = dict(
        scope='Precise ordinary binary mu1 H8/G5 full-AH-rank5 and BH-W-rank3 exclusion, every P and all original full lifts.',
        source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
        immutable_dependencies=PINS, negative_mathematical_predecessors=[],
        actual_imports_used_only_for_literal_matrix_trace_functions=True,
        no_H7_count_negative_or_exploratory_catalogue_input=True,
        full_arbitrary_outside_polynomial_identity=identity,
        all2667_actual_original_S5_domains=domains,
        complete_actual_J_census={str(k): v for k, v in sorted(jc.items())},
        complete_provided_prefix_census=dict(pc), all956_common_kernel_control_census=dict(kc),
        positive_prefix_pairings=prefix_pairings,
        all27_residual_domains_and_complete_original_five_slot_families=detailed,
        complete_original_profile_and_full_lift_census=dict(total),
        direct_full_N_positive_pairings=fullN_pairings,
        direct_full_C_line_positive_pairings=line_pairings,
        all31_original_P_circuit_calibrations=circuits,
        all39897_original_P_H8_G5_support_maps=supports,
        all120_whole_original_G_slot_permutations=slot_perms,
        all28_actual_input_inverse_and_full_covector_transports=tr,
        actual_trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
        all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
        actual_whole_mode_symmetry_coefficients=mode_cells,
        all_shared_full_lambda_zero_repeated_products_and_full_first_middle_lifts_retained=True,
        dependent_full_C_parameter_is_one_shared_full_lambda=True,
        projected_zero_middle_choice_retained_by_safe_full_C_enlargement=True,
        complete_precise_mu1_H8_AH5_BHW3_original_factor_exclusion=True,
        whole_H8_or_general_mu1_or_global_excluded=False,
        other_C_lower10_claim=False, selected_own_point_lower_bound=None,
        formal_pending=True, production_admitted=False, solver_calls=0,
        global_rank_claim=None, extension_field_rank_claim=None, certified_interval=[18, 19],
    )
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--preflight', action='store_true')
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == json.loads((HERE/'data.json').read_text())
    result = dict(
        status='COMPLETE_PRECISE_MU1_H8_AH5_BHW3_ALL_ORIGINAL_FACTORS_OBSTRUCTION_PASS',
        source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
        data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
        actual_S5_domains=2667, literal_restriction_coefficients=2667*64,
        provided_rank_prefix_exclusions=2211, original_common_kernel_controls=956,
        positive_middle_four_minors=794, universal_full_N_positive_negatives=123,
        retained_original_common_kernel_controls=39, residual_domains=27,
        all_J5_five_subsets=11583, independent_J5_frames=5292,
        all_J4_five_multisets=14256, rank4_J4_multisets=2232,
        full_shared_lambda_controls=59520, complete_detailed_lift_controls=64812,
        positive_full_N_negatives=55080, positive_same_H_full_C_line_negatives=9732,
        original_P_H8_support_maps=39897, actual_semisimple_centers=28,
        complete_scoped_H8_AH5_BHW3_exclusion=True, whole_H8_or_global_excluded=False,
        formal_pending=True, production_admitted=False, global_rank_claim=None,
        seconds=time.monotonic()-start,
    )
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
