"""Clean full-AH-rank-five H9 proof, after its complete written specification.

All actual geometry and positive witnesses are rebuilt locally. Arithmetic
and free-polynomial routines were copied and fully read from the literal
self-contained H9/AH6 implementation; no negative helper is imported.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter, defaultdict
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]
U = UNITS
X = 64
ANNX = [1, 2, 4, 8, 16, 32, 128]
PARITY = 'semisimple_W_three_space_NN_five_active_parity_obstruction_F2'
PARITY_SPEC = '29d978ed9c829e047866a1f00d4564a22ad238497e4db5a6c3ed9e09e4eb7c6a'

def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    r = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            r ^= b
    return r


def span(bs):
    r = {0}
    for b in bs:
        r |= {x ^ b for x in tuple(r)}
    return r


def reduced(vs):
    p = {}
    for v in vs:
        for j in sorted(p, reverse=True):
            if v >> j & 1:
                v ^= p[j]
        if v:
            j = v.bit_length()-1
            for k in p:
                if p[k] >> j & 1:
                    p[k] ^= v
            p[j] = v
    return tuple(p[j] for j in sorted(p, reverse=True))


def rank(vs):
    return len(reduced(vs))


def rem(v, bs):
    for b in bs:
        if v >> (b.bit_length()-1) & 1:
            v ^= b
    return v


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def subspaces(axes, k):
    for piv in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for word in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for bit, (i, j) in enumerate(free):
                if word >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def mul(a, b):
    r = 0
    for i, j, k in product(range(3), repeat=3):
        r ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return r


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(bm)) for b in bm] for a in bm]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    return table


def lift_columns(a, c):
    return [sum(c << (32*i+8*j) for i in range(8) if a >> i & 1)
            for j in range(4)]


def fixed_columns(S, table):
    cols = []
    # a tensor Mx and Mx tensor c, restricted only in the middle N input.
    for a in UNITS:
        cols.append(sum(table[64][n] << (32*i+8*j)
                        for i in range(8) if a >> i & 1
                        for j, n in enumerate(NB)))
    for c in UNITS:
        cols.append(sum(c << (32*i+8*j) for i, a in enumerate(UNITS)
                        for j, n in enumerate(NB) if dot(table[a][n], 64)))
    for a, c in product(NB, NB):
        cols.extend(lift_columns(a, c))
    for a, c in product(S, UNITS):
        cols.extend(lift_columns(a, c))
    NI = reduced(span(S) & span(NB))
    for a, c in product(UNITS, NI):
        cols.extend(lift_columns(a, c))
    return cols, NI


def positive_separator(target, cols):
    bs = reduced(cols)
    r = rem(target, bs)
    if not r:
        return None, len(bs)
    j = (r & -r).bit_length()-1
    f = sum(((rem(1 << i, bs) >> j) & 1) << i for i in range(256))
    assert dot(f, target) == 1 and all(not dot(f, c) for c in cols)
    return f, len(bs)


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


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def full_transports(T):
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    mats = [lin(bm, word) for word in range(256)]
    coord = {m: i for i, m in enumerate(mats)}
    assert len(coord) == 256
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = sum(((cols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        invcols = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = sum(((invcols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        assert mul(g, gi) == mul(gi, g) == 273
        gl.append((g, gi))
    assert len(gl) == 168
    out, trace_cells, dual_cells = [], 0, 0
    for x in range(1, 256):
        if mul(mats[x], mats[x]) != mats[x] or rank(T[x][a] for a in UNITS) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl if mul(mul(g, mats[x]), gi) == mats[X])
        images = [coord[mul(mul(g, mats[a]), gi)] for a in UNITS]
        back = [coord[mul(mul(gi, mats[a]), g)] for a in UNITS]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[a] for a in UNITS]
        assert lin(images, x) == X and all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(T[x][a] for a in UNITS)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[UNITS[i]][UNITS[j]], UNITS[k])
            trace_cells += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dual_cells += 1
        out.append(dict(actual_semisimple_center=x, full_input_images=images,
                        full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(out) == 28 and (trace_cells, dual_cells) == (14336, 57344)
    return out, trace_cells, dual_cells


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


def factor(point):
    assert 0 < point < 256
    chunks = [point >> (4*i) & 15 for i in range(2)]
    b = next(v for v in chunks if v)
    assert all(v in (0, b) for v in chunks)
    a = sum(bool(v) << i for i, v in enumerate(chunks))
    assert point == sum(b << (4*i) for i in range(2) if a >> i & 1)
    return a, b


def geometry():
    T = actual()
    assert all(T[a][a] == 0 for a in range(256))
    assert ann(T[X][a] for a in U) == span(WB)
    assert ann(WB) == span(NB) and ann(NB) == span(WB)
    target = sum(T[a][n] << (32*i+8*j)
                 for i, a in enumerate(U) for j, n in enumerate(NB))
    rankones = sorted(sum(b << (4*i) for i in range(2) if a >> i & 1)
                     for a in range(1, 4) for b in range(1, 16))
    assert len(set(rankones)) == 45
    records, kernel_controls, detailed, parity_controls = [], [], [], []
    seen, census = set(), Counter()
    universal_pairings = exact_pairings = permutation_cells = 0
    provided_excluded = 0
    for index, S in enumerate(subspaces(ANNX, 5)):
        sk = tuple(sorted(span(S)))
        assert sk not in seen and rank(S) == 5 and all(not dot(s, X) for s in S)
        seen.add(sk)
        ab = physical(ann(S), [X])[1:]
        assert len(ab) == 2
        columns = [sum(dot(T[a][w], 1 << k) << (4*i+j)
                       for i, a in enumerate(ab) for j, w in enumerate(WB))
                   for k in range(8)]
        jb = reduced(columns)
        j = len(jb)
        groups = defaultdict(list)
        for point in rankones:
            groups[rem(point, jb)].append(point)
        inside = groups.pop(0, [])
        irank = rank(inside)
        extension = any(rank(inside+points) == j+1 for points in groups.values())
        rho = j if irank == j else j+1 if extension else j+2
        q = physical(span(T[a][w] for a in ab for w in WB))
        assert len(q) == j
        record = dict(actual_S5_index=index, full_original_AH_S5_basis=S,
            exact_full_first_annihilator_basis=[X]+ab,
            all8_actual_projected_slice_columns=columns, actual_J_rank=j,
            all_rankone_points_inside_J=inside, actual_inside_rank=irank,
            all_nonzero_rankone_quotient_classes=[dict(quotient_remainder=k,
                actual_rankone_points=ps, full_class_and_inside_rank=rank(inside+ps))
                for k, ps in sorted(groups.items())],
            necessary_provided_rank_lower_only=rho, actual_full_third_Q_basis=q)
        records.append(record)
        census['J'+str(j)] += 1
        if rho > 4:
            record['outcome'] = 'PROVIDED_RANK_LOWER_EXCEEDS_FOUR_ORIGINAL_G_SLOTS'
            provided_excluded += 1
            continue
        assert rho >= j and j <= 4
        K = ann(q)
        assert X in K
        kb = physical(K, [X])
        rdim = 4+rho-j
        assert rdim <= len(kb)
        fixed, ni = fixed_columns(S, T)
        record['S_intersection_N_basis'] = list(ni)
        record['required_original_full_CG_common_kernel_dimension'] = rdim
        retained = []
        for extra in subspaces(kb[1:], rdim-1):
            rb = [X]+extra
            assert len(rb) == rank(rb) == rdim and span(rb) <= K
            ar = physical(ann(rb))
            assert len(ar) == 8-rdim
            generators = fixed+[v for a, c in product(ANNX, ar)
                                for v in lift_columns(a, c)]
            f, dimension = positive_separator(target, generators)
            c = dict(actual_S5_index=index,
                full_original_CG_common_kernel_R_basis=rb,
                full_AnnR_covector_basis=ar,
                actual_universal_fullN_space_rank=dimension,
                actual_unreduced_generator_count=len(generators))
            if f is not None:
                c.update(outcome='POSITIVE_UNIVERSAL_FULL_N_CONTRADICTION',
                    positive_actual_fullN_functional=f,
                    direct_target_and_unreduced_generator_pairings=len(generators)+1)
                universal_pairings += len(generators)+1
            else:
                c['outcome'] = 'RETAINED_FOR_EXACT_FULL_C_READOUT_OR_PARITY'
                retained.append(c)
            kernel_controls.append(c)
        record['retained_original_kernel_controls'] = len(retained)
        record['outcome'] = ('ALL_ORIGINAL_KERNEL_CONTROLS_HAVE_POSITIVE_FULL_N_CONTRADICTION'
                             if not retained else 'EXACT_ORIGINAL_G4_READOUT_REQUIRED')
        if not retained:
            continue
        assert len(retained) == 1 and rho == 4 and j in (3, 4)
        # d>=rho=4 and the original G has four slots: only now is d=4 derived.
        if j == 3:
            assert span(NB) <= span(S) and span(q) <= ann(NB)
            E = ann(S)
            assert len(E) == 8 and X in E and E <= span(WB)
            parity_controls.append(dict(actual_S5_index=index,
                exact_original_E_input_points=sorted(E),
                full_original_CG_span_equals_actual_Q_from_derived_G_rank4=True,
                covector_N_contained_in_full_original_S=True,
                every_original_CG_annihilates_physical_input_N=True,
                same_original_I5_all_source_active_at_X=True))
            continue
        assert j == rho == irank == 4 and len(inside) == 7
        full = physical(range(256), [X]+ab)
        inv = {sum(dot(a, w) << i for i, w in enumerate(full)): a
               for a in range(256)}
        assert len(full) == 8 and len(inv) == 256
        domain = dict(actual_S5_index=index, exact_original_J4_rankone_points=inside,
            canonical_full_input_basis=full, all_four_element_subsets=[])
        for choice in combinations(inside, 4):
            mrank = rank(choice)
            frame = dict(original_projected_G4_products=list(choice), actual_provided_rank=mrank)
            domain['all_four_element_subsets'].append(frame)
            if mrank != 4:
                frame['outcome'] = 'DEPENDENT_CANNOT_BE_ORIGINAL_DERIVED_RANK4_FAMILY'
                continue
            solve = codec(choice)
            words = [solve(v) for v in columns]
            cg = [sum((word >> i & 1) << k for k, word in enumerate(words)) for i in range(4)]
            assert rank(cg) == 4 and span(cg) == span(q)
            assert all(not dot(c, X) for c in cg)
            aa, bb = zip(*(factor(point) for point in choice))
            ag = [inv[a << 1] for a in aa]
            assert all(not dot(a, X) for a in ag)
            for i, a in enumerate(ag):
                assert sum(dot(a, e) << k for k, e in enumerate(ab)) == aa[i]
                assert all((choice[i] >> (4*k) & 15) == (bb[i] if aa[i] >> k & 1 else 0)
                           for k in range(2))
            exact = fixed+[v for a, c in zip(ag, cg) for v in lift_columns(a, c)]
            f, dimension = positive_separator(target, exact)
            assert f is not None
            exact_pairings += len(exact)+1
            frame.update(outcome='POSITIVE_EXACT_ORIGINAL_FULL_C_FULL_N_CONTRADICTION',
                all4_unique_full_original_CG_covectors=cg,
                all4_canonical_full_original_AG_lifts=ag,
                all4_original_nonzero_B_G_W_words=list(bb),
                all8_exact_slice_readout_words=words,
                positive_actual_fullN_functional=f,
                actual_exact_fullN_space_rank=dimension,
                direct_target_and_unreduced_generator_pairings=len(exact)+1)
            for perm in permutations(range(4)):
                for k, column in enumerate(columns):
                    assert lin([choice[i] for i in perm],
                        sum((cg[i] >> k & 1) << t for t, i in enumerate(perm))) == column
                    permutation_cells += 1
        detailed.append(domain)
    assert len(records) == len(seen) == 2667 and provided_excluded == 2601
    assert len(kernel_controls) == 66
    kc = Counter(c['outcome'] for c in kernel_controls)
    assert dict(kc) == dict(POSITIVE_UNIVERSAL_FULL_N_CONTRADICTION=41,
                           RETAINED_FOR_EXACT_FULL_C_READOUT_OR_PARITY=25)
    assert len(detailed) == 18 and len(parity_controls) == 7
    frames = [f for domain in detailed for f in domain['all_four_element_subsets']]
    assert len(frames) == 630
    outcomes = Counter(f['outcome'] for f in frames)
    assert outcomes['DEPENDENT_CANNOT_BE_ORIGINAL_DERIVED_RANK4_FAMILY'] == 252
    assert outcomes['POSITIVE_EXACT_ORIGINAL_FULL_C_FULL_N_CONTRADICTION'] == 378
    assert permutation_cells == 378*24*8
    # Independently enumerate the actual seven E3 inside W through X for matching.
    Ecover = {tuple(sorted(span([X]+q))) for q in subspaces([1,4,128], 2)}
    assert len(Ecover) == 7 and {tuple(c['exact_original_E_input_points']) for c in parity_controls} == Ecover
    return T, dict(all2667_actual_original_AH_S5_domains=records,
        actual_S5_J_census=dict(census), literal_projected_slice_coefficients=2667*64,
        provided_rank_lower_exceeds4_domains=provided_excluded,
        all66_original_full_CG_kernel_controls=kernel_controls,
        original_kernel_outcome_census=dict(kc),
        universal_fullN_direct_target_and_generator_pairings=universal_pairings,
        all18_J4_domains_with630_subsets_and378_unique_full_readouts=detailed,
        J4_frame_outcome_census=dict(outcomes),
        exact_readout_fullN_direct_target_and_generator_pairings=exact_pairings,
        exact_G4_whole_slot_permutation_slice_coefficients=permutation_cells,
        all7_same_original_five_active_parity_applications=parity_controls)


def original_labels():
    circuits, supports = [], []
    for p in range(1,32):
        last = max(i for i in range(5) if p >> i & 1)
        order = [i for i in range(5) if i != last]+[last]
        normalized = sum((p >> order[j] & 1) << j for j in range(4))
        bs = [0]*5
        for j in range(4): bs[order[j]] = NB[j]
        bs[last] = lin(NB, normalized)
        assert rank(bs) == 4 and [z for z in range(32) if not lin(bs,z)] == [0,p]
        circuits.append(dict(original_P_word=p, whole_outside_slot_order=order,
            normalized_first4_P_word=normalized, all5_full_original_BI=bs))
        for h in combinations(range(5,18),9):
            g = sorted(set(range(5,18))-set(h))
            assert len(g) == 4
            supports.append(dict(original_P_word=p, original_I=list(range(5)),
                original_H=list(h), original_G=g,
                canonical_to_original_whole_slot_order=list(range(5))+list(h)+g))
    assert len(supports) == 22165
    return circuits, supports


def parity_interface(T, controls):
    h = HERE.parent/PARITY
    assert sha(h/'README.md') == PARITY_SPEC
    parent_path = ROOT/'results/sl3_F_2'/PARITY/'parent_audit.json'
    parent = json.loads(parent_path.read_text())
    assert parent['historical_frozen_bytes_and_receipts_preserved']
    assert parent['full_primary_specification_source_helpers_and_peer_read']
    assert parent['full_mathematical_original_factor_scope_review_pass']
    assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    pins = {str(parent_path.relative_to(ROOT)): sha(parent_path)}
    for f, wanted in parent['frozen_pins'].items():
        assert sha(h/f) == wanted
        pins[str((h/f).relative_to(ROOT))] = wanted
    data = json.loads((h/'data.json').read_text())
    assert data['five_source_active_restricted_expression_excluded']
    assert not data['unrestricted_five_term_or_intrinsic_rank10_claim']
    assert not data['H9_or_whole_mu1_or_global_exclusion_claim']
    assert data['canonical_semisimple_point'] == X
    assert data['actual_W_input_basis'] == WB and data['actual_offblock_N_input_basis'] == NB
    assert data['integer_double_count_activity_total'] == 20
    assert data['universal_parity_required_activity_total_lower'] == 22
    for path, wanted in data['immutable_dependencies'].items():
        assert sha(ROOT/path) == wanted
        pins[path] = wanted
    blocks = data['all16_actual_W_Mat2_block_rank_calibrations']
    assert len(blocks) == 16 and {r['actual_physical_W_point'] for r in blocks} == span(WB)
    by_point = {}
    for r in blocks:
        w = r['actual_physical_W_point']
        rows = [sum(dot(T[w][n], c) << j for j, c in enumerate(NB)) for n in NB]
        assert rows == r['all4_actual_N_by_N_matrix_rows']
        assert rank(rows) == r['actual_N_by_N_rank']
        by_point[w] = r['actual_N_by_N_rank']
    Es = data['all7_physical_E3_and_invertibility_parity_interfaces']
    actual = {tuple(sorted(span(e['physical_E3_basis_with_x_first']))): e for e in Es}
    assert len(Es) == len(actual) == 7
    labels = []
    for r in controls:
        key = tuple(r['exact_original_E_input_points'])
        e = actual[key]
        eb = e['physical_E3_basis_with_x_first']
        assert len(eb) == rank(eb) == 3 and eb[0] == X
        assert span(eb) <= span(WB) and span(NB) <= ann(eb)
        assert span(e['corresponding_full_first_annihilator_S5_basis']) == ann(eb)
        assert set(e['all7_nonzero_physical_E_points']) == set(key)-{0}
        ranks = [by_point[lin(eb,v)] for v in range(8)]
        assert ranks == e['all8_actual_point_ranks_in_E_basis']
        assert sum(ranks) == e['actual_seven_point_rank_sum'] >= 18
        assert e['exact_universal_activity_sum_for_five_active_forms'] == 20
        assert e['parity_strengthened_required_activity_sum'] == sum(ranks)+4 >= 22
        r['exact_completed_parity_E3_index'] = e['actual_E3_index']
        labels.append(e['actual_E3_index'])
    assert len(set(labels)) == 7
    application = data['same_original_factor_application']
    assert application['original_I_size'] == 5
    assert application['all_original_A_I_at_x_one']
    assert application['original_H_first_span_S5_contains_covector_N']
    assert application['original_C_G_annihilate_physical_N_is_a_required_hypothesis']
    assert application['H_vanishes_in_first_E_and_G_in_third_N']
    assert application['every_original_nonzero_P_word_retained'] == list(range(1,32))
    assert application['H9_prefix_independent_readout_not_assumed_or_proved_here']
    return dict(immutable_dependencies=pins,
        exact_seven_physical_E3_indices=labels,
        actual_N_by_N_coefficients_matched=16*16,
        all7_actual_rank_sum_and_five_activity_interfaces_matched=True,
        same_original_S_contains_covector_N_and_CG_kills_input_N_derived_here=True,
        no_parity_source_active_hypothesis_inferred_from_projected_rank=True,
        unrestricted_rank10_or_H9_predecessor_assumed=False)


def compute(geometric_preflight=False):
    T, out = geometry()
    if geometric_preflight:
        return out
    parity = parity_interface(T, out['all7_same_original_five_active_parity_applications'])
    circuits, supports = original_labels()
    transports, tc, dc = full_transports(T)
    symmetry = 0
    for perm in permutations(range(3)):
        for abc in product(U, repeat=3):
            assert dot(T[abc[0]][abc[1]],abc[2]) == dot(T[abc[perm[0]]][abc[perm[1]]],abc[perm[2]])
            symmetry += 1
    assert symmetry == 3072
    out.update(schema_version=1,
        scope='Precise ordinary binary mu1 H9/G4, full original AH rank5, every original BH-W rank',
        negative_mathematical_predecessors=[PARITY],
        immutable_dependencies=parity['immutable_dependencies'],
        exact_parity_original_factor_interface=parity,
        all16_arbitrary_full_variable_outside_P_identities=outside_identity(),
        all31_original_outside_P_circuit_calibrations=circuits,
        all22165_original_P_H9_G4_support_maps=supports,
        all24_whole_original_G_slot_permutations=[list(p) for p in permutations(range(4))],
        all28_actual_input_inverse_and_full_original_covector_transports=transports,
        actual_trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
        all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
        actual_whole_family_symmetry_coefficients=symmetry,
        zero_and_repeated_projected_G_products_retained_until_rank4_derived=True,
        full_CG_rank_not_assumed_before_provided_lower_and_kernel_cover=True,
        every_original_P_and_full_first_middle_third_lift_retained=True,
        scoped_H9_full_AH_rank5_excluded=True, whole_H9_excluded=False,
        selected_own_point_lower_bound=None, formal_pending=True, production_admitted=False,
        global_rank_claim=None, extension_field_rank_claim=None, certified_interval=[18,19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--geometric-preflight',action='store_true')
    ap.add_argument('--freeze',action='store_true')
    args = ap.parse_args()
    assert not (args.freeze and args.geometric_preflight)
    start = time.monotonic()
    data = compute(args.geometric_preflight)
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    elif not args.geometric_preflight:
        assert data == json.loads((HERE/'data.json').read_text())
    out = dict(status=('EXPLORATORY_GEOMETRIC_PREFLIGHT_NOT_ACCEPTED_PARITY_INTERFACE_PENDING'
        if args.geometric_preflight else 'PRECISE_H9_FULL_AH_RANK5_ALL_ORIGINAL_LIFTS_PARITY_OBSTRUCTION_PASS'),
        source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=sha(HERE/'README.md'),
        data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
        actual_S5_domains=2667,universal_kernel_controls=66,
        positive_universal_fullN_controls=41,exact_J4_full_readouts=378,
        same_original_parity_applications=7,formal_pending=True,
        production_admitted=False,whole_H9_claim=False,global_rank_claim=None,
        seconds=time.monotonic()-start)
    if args.freeze: (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__ == '__main__':
    main()
