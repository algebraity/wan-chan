"""Clean H9/AH6/BH3 positive coefficient cover, after full written proof.

No exploratory or negative helper is imported. All actual arithmetic,
original-factor superspaces, free polynomial identities and positive
witnesses are rebuilt literally.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import hashlib
import argparse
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


def positive_minor(rows, dimension):
    selected = []
    for i, row in enumerate(rows):
        if rank([rows[j] for j in selected]+[row]) > len(selected):
            selected.append(i)
        if len(selected) == dimension:
            break
    assert len(selected) == dimension
    literal = [rows[i] for i in selected]
    cols = next(c for c in combinations(range(8), dimension)
                if rank([sum(((row >> j) & 1) << k for k, j in enumerate(c))
                         for row in literal]) == dimension)
    small = [sum(((row >> j) & 1) << k for k, j in enumerate(cols)) for row in literal]
    return dict(row_indices=selected, column_indices=list(cols),
                full_literal_rows=literal, positive_square_rows=small,
                determinant_F2=1)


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


def compute():
    T = actual()
    assert all(T[a][a] == 0 for a in range(256))
    floor = []
    for v in range(1, 256):
        rows = [T[a][v] for a in UNITS]
        r = rank(rows)
        assert r in (4, 6)
        floor.append(dict(actual_nonzero_point=v, all8_full_contraction_rows=rows,
                          actual_rank=r, positive_four_minor=positive_minor(rows, 4)))
    W = span(WB)
    assert ann(T[X][a] for a in UNITS) == W and ann(WB) == span(NB)
    point_records, points = [], []
    for u in sorted(W-{0}):
        rows = [T[a][u] for a in UNITS]
        nu = reduced(rows)
        radical = ann(nu)
        r = len(nu)
        assert r in (4, 6)
        point_records.append(dict(actual_H_middle_kernel_point=u,
                                  full_actual_contraction_rows=rows,
                                  actual_full_matrix_rank=r,
                                  positive_full_rank_minor=positive_minor(rows, r),
                                  all_actual_radical_points=sorted(radical),
                                  actual_full_first_and_third_image_basis=list(nu)))
        if r == 4:
            assert len(radical) == 16 and X in radical
            points.append((u, nu, radical))
    assert [u for u, nu, radical in points] == [1,4,64,69,128,129,132,192,193,196]
    target = sum(T[a][n] << (32*i+8*j) for i, a in enumerate(UNITS) for j, n in enumerate(NB))
    records, S_records, census = [], [], Counter()
    pairings = 0
    for si, S in enumerate(subspaces(ANNX, 6)):
        K = ann(S)
        assert len(K) == 4 and X in K and rank(S) == 6
        v = min(K-{0, X})
        literal_outputs = [T[v][w] for w in WB]
        qv = reduced(literal_outputs)
        fixed, NI = fixed_columns(S, T)
        S_records.append(dict(actual_S6_index=si, full_original_AH_S6_basis=S,
                              exact_full_first_annihilator_basis=[X, v],
                              all4_actual_nontrivial_first_W_output_covectors=literal_outputs,
                              actual_full_Qv_basis=list(qv), S_intersection_N_basis=list(NI)))
        for u, nu, radical in points:
            rec = dict(actual_S6_index=si, actual_tight_middle_point=u)
            if any(rem(q, nu) for q in literal_outputs):
                wi = next(i for i, q in enumerate(literal_outputs) if rem(q, nu))
                q = literal_outputs[wi]
                z = next(z for z in sorted(radical) if dot(q, z))
                assert all(not dot(c, z) for c in nu)
                assert dot(T[v][WB[wi]], z) == 1
                rec.update(outcome='positive_actual_output_space_contradiction',
                           actual_first_input_v=v, actual_middle_input_w=WB[wi],
                           actual_full_output_covector=q, actual_third_input_z=z,
                           literal_actual_coefficient=1,
                           every_tight_original_C_column_annihilates_z=True)
            else:
                cols = fixed+[c for a, z in product(nu, nu) for c in lift_columns(a, z)]
                f, dim = positive_separator(target, cols)
                rec['universal_fullN_necessary_space_rank'] = dim
                if f is not None:
                    assert u == X
                    pairings += len(cols)+1
                    rec.update(outcome='positive_actual_fullN_contradiction',
                               positive_original_fullN_functional=f,
                               direct_generator_pairings=len(cols)+1,
                               original_fixed_generator_count=len(fixed),
                               original_tight_image_generator_count=64)
                else:
                    assert v in radical and all(not dot(a, v) for a in nu)
                    wi = next(i for i, q in enumerate(literal_outputs) if q)
                    z = literal_outputs[wi] & -literal_outputs[wi]
                    assert dot(T[v][WB[wi]], z) == 1
                    rec.update(outcome='positive_actual_first_kernel_contradiction',
                               actual_first_input_v=v, actual_middle_input_w=WB[wi],
                               actual_third_input_z=z, literal_actual_coefficient=1,
                               every_tight_original_A_column_annihilates_v=True)
            census[rec['outcome']] += 1
            records.append(rec)
    assert len(S_records) == 127 and len(records) == 1270
    assert dict(census) == dict(positive_actual_output_space_contradiction=1246,
                               positive_actual_fullN_contradiction=15,
                               positive_actual_first_kernel_contradiction=9)
    polynomial = outside_identity()
    circuits, supports = [], []
    whole = set(range(18))
    for p in range(1, 32):
        active = [i for i in range(5) if p >> i & 1]
        last = active[-1]
        order = [i for i in range(5) if i != last]+[last]
        norm = sum(((p >> order[j]) & 1) << j for j in range(4))
        bs = [0]*5
        for j in range(4):
            bs[order[j]] = NB[j]
        bs[last] = lin(NB, norm)
        assert rank(bs) == 4
        assert [word for word in range(1, 32) if lin(bs, word) == 0] == [p]
        assert not lin(bs, p)
        circuits.append(dict(original_P_word=p, original_last_active_slot=last,
                             normalized_full_slot_order=order, normalized_first4_P_word=norm,
                             all5_full_original_B_I_columns=bs,
                             source_point_active_I=list(range(5))))
        for h in combinations(range(5, 18), 9):
            g = sorted(whole-set(range(5))-set(h))
            assert len(g) == 4
            supports.append(dict(original_P_word=p, original_I=list(range(5)),
                                 original_H=list(h), original_G=g,
                                 original_I_H_G_pairwise_disjoint=True,
                                 canonical_to_original_slot_order=list(range(5))+list(h)+g))
    assert len(circuits) == 31 and len(supports) == 22165
    transports, tc, dc = full_transports(T)
    symmetry = 0
    for perm in permutations(range(3)):
        for a, b, c in product(UNITS, repeat=3):
            args = [a, b, c]
            assert dot(T[a][b], c) == dot(T[args[perm[0]]][args[perm[1]]], args[perm[2]])
            symmetry += 1
    assert symmetry == 3072
    out = dict(schema_version=1,
               scope='precise binary mu1 H9/full original AH rank6/H middle rank3',
               self_contained_actual_primitive='full packed 3x3 matrix multiplication, commutator and trace',
               negative_mathematical_predecessors=[], immutable_dependencies={},
               all255_actual_nonzero_contraction_floor4_calibrations=floor,
               all15_actual_nonzero_H_middle_kernel_points_and_full_matrices=point_records,
               all127_original_full_AH_S6_domains=S_records,
               all1270_complete_original_S6_tight_point_necessary_controls=records,
               exact_positive_complete_control_census=dict(census),
               all_positive_fullN_direct_generator_pairings=pairings,
               full_arbitrary_allP_outside_polynomial_identity=polynomial,
               all31_original_outside_P_circuit_calibrations=circuits,
               all22165_original_P_H9_G4_support_maps=supports,
               all28_actual_input_inverse_and_full_covector_transports=transports,
               actual_trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
               all6_whole_original_mode_permutations=[list(p) for p in permutations(range(3))],
               actual_whole_mode_symmetry_coefficients=symmetry,
               full_original_A_G_and_C_G_tight_image_derived_from_same_middle_u_matrix=True,
               projected_G_products_may_be_zero_or_repeated=True,
               all_original_middle_N_and_outside_and_H_lifts_retained=True,
               independent_A_C_basis_enumeration_or_decomposition_search_used=False,
               H8_or_other_H9_tensor_negative_conclusion_used=False,
               H9_full_AH_rank6_middle_rank3_excluded=True,
               whole_H9_or_whole_mu1_exclusion_claimed=False,
               selected_own_point_lower_bound=None, formal_pending=True,
               production_admitted=False, solver_calls=0,
               global_rank_claim=None, extension_field_rank_claim=None,
               global_certified_interval=[18,19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    ap.add_argument('--preflight', action='store_true')
    args = ap.parse_args()
    started = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == json.loads((HERE/'data.json').read_text())
    result = dict(status='PRECISE_H9_AH6_BH3_TIGHT_POINT_ALL_ORIGINAL_LIFTS_PASS',
                  source_sha256=sha(HERE/'verify.py'),
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  original_S6_domains=127, actual_tight_middle_points=10,
                  complete_original_controls=1270,
                  positive_output_space_contradictions=1246,
                  positive_fullN_contradictions=15,
                  positive_first_kernel_contradictions=9,
                  original_P_H9_G4_support_maps=22165,
                  all_original_full_factor_lifts_retained=True,
                  formal_pending=True, production_admitted=False,
                  whole_H9_or_global_claim=False, seconds=time.monotonic()-started)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
