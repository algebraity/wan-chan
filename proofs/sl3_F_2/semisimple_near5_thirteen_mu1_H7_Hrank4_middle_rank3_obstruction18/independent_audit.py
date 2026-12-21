"""Separate H7/AH4/BHW3 finite reconstruction, without subject imports.

Explicit packed 3x3 matrices; descending physical annihilator bases; low-pivot
Gaussian elimination; complete independently ordered S4 and rank-one domains.
Every primary minor/separator is checked directly, and the full-N membership
tests and all full original C readouts are independently reconstructed.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter, defaultdict
import hashlib
import json
import time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
SOURCE = '8e7006b688d589ff5ca425873b35e92eabe774894dcc2a1111a0b059746abcbe'
DATA = '61c55d6b7539eccdc15ab48911aae8213294d31a7ff0de71730962deac6b8a93'
SPEC = '7ab2d126991d49576c7775145324129830000ab5ef505f33f0dfe65c91bd56a4'
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, w):
    z = 0
    for i, b in enumerate(bs):
        if w >> i & 1:
            z ^= b
    return z


def span(bs):
    s = {0}
    for b in bs:
        s |= {z ^ b for z in tuple(s)}
    return s


def reduced(vs):
    p = {}
    for v in vs:
        for i in sorted(p):
            if v >> i & 1:
                v ^= p[i]
        if v:
            i = (v & -v).bit_length()-1
            for j in p:
                if p[j] >> i & 1:
                    p[j] ^= v
            p[i] = v
    return tuple(p[i] for i in sorted(p))


def rem(v, bs):
    for b in bs:
        if v & (b & -b):
            v ^= b
    return v


def rank(vs):
    return len(reduced(vs))


def physical(space, initial=()):
    b = list(initial)
    old = span(b)
    for v in sorted(space, reverse=True):
        if v not in old:
            b.append(v)
            old |= {z ^ v for z in tuple(old)}
    assert old == set(space)
    return b


def ann(vs):
    return {v for v in range(256) if all(not dot(v, a) for a in vs)}


def subspaces(axes, k):
    for piv in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for z in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for bit, (i, j) in enumerate(free):
                if z >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def matmul(a, b):
    # Complete packed 3x3 row multiplication, with no imported primitive.
    out = 0
    for i, j, k in product(range(3), repeat=3):
        out ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return out


def mtrace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    assert all(mtrace(b) == 0 for b in bm)
    primitive = [[sum(mtrace(matmul(matmul(a, b) ^ matmul(b, a), c)) << k
                      for k, c in enumerate(bm)) for b in bm] for a in bm]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    return table, bm


def factor(p):
    rows = [(p >> (4*i)) & 15 for i in range(3)]
    b = next(r for r in rows if r)
    assert all(r in (0, b) for r in rows)
    return sum(bool(r) << i for i, r in enumerate(rows)), b


def codec(cols):
    p = {}
    for i, v in enumerate(cols):
        m = 1 << i
        for j in sorted(p):
            if v >> j & 1:
                v ^= p[j][0]
                m ^= p[j][1]
        assert v
        j = (v & -v).bit_length()-1
        p[j] = (v, m)
    def solve(v):
        m = 0
        for j in sorted(p):
            if v >> j & 1:
                v ^= p[j][0]
                m ^= p[j][1]
        assert v == 0
        return m
    return solve


def lift_columns(a, c):
    return [sum(c << (32*i+8*j) for i in range(8) if a >> i & 1) for j in range(4)]


def fixed_columns(S, table):
    cols = []
    # Directly expand each of the five written physical necessary spaces.
    for a in UNITS:
        cols.append(sum(table[64][n] << (32*i+8*j)
                        for i in range(8) if a >> i & 1 for j, n in enumerate(NB)))
    for c in UNITS:
        cols.append(sum(c << (32*i+8*j) for i, a in enumerate(UNITS)
                        for j, n in enumerate(NB) if dot(table[a][n], 64)))
    for a, c in product(NB, NB):
        cols.extend(lift_columns(a, c))
    for a, c in product(S, UNITS):
        cols.extend(lift_columns(a, c))
    ni = physical(span(S) & span(NB))
    for a, c in product(UNITS, ni):
        cols.extend(lift_columns(a, c))
    return cols, ni


def direct_positive(f, target, cols):
    assert 0 < f < 1 << 256 and dot(f, target) == 1
    assert all(not dot(f, v) for v in cols)
    return len(cols)+1


def audit_four(old, expected_space, table):
    rb = old['full_third_kernel_basis']
    assert span(rb) == expected_space and rank(rb) == len(rb)
    labels = [[a, c] for a in UNITS for c in rb]
    rows = [sum(dot(table[a][w], c) << j for j, w in enumerate(WB)) for a, c in labels]
    assert rows == old['all_actual_middle_rows'] and labels == old['row_labels']
    m = old['positive_four_minor']
    literal = [rows[i] for i in m['row_indices']]
    assert len(set(m['row_indices'])) == 4 and literal == m['literal_rows']
    assert m['all4_middle_columns'] and m['determinant_F2'] == 1 and rank(literal) == 4
    # Rebuild the entire matrix in different physical kernel coordinates.
    own = physical(expected_space, [64])
    ownrows = [sum(dot(table[a][w], c) << j for j, w in enumerate(reversed(WB)))
               for a in reversed(UNITS) for c in own]
    assert rank(ownrows) == 4
    return len(rows)*4


def outside_polynomial():
    # Separate formal-polynomial derivation: monomials retain repeated
    # variables, rather than reducing x^2 to x. The identity is checked in
    # the free characteristic-two polynomial algebra, hence also binary.
    tested = []
    for p in range(16):
        n = 0
        def variable():
            nonlocal n
            r = {i: 1 << (i-n) for i in range(n, n+8)}
            n += 8
            return r
        def add(a, b):
            z = dict(a)
            for k, v in b.items():
                z[k] = z.get(k, 0) ^ v
            return {k: v for k, v in z.items() if v}
        a, c = variable(), variable()
        bs = [variable() for _ in range(4)]
        us = [variable() for _ in range(4)]
        ds, aa = [], []
        for j in range(4):
            if p >> j & 1:
                d = variable()
                aa.append(add(add(a, us[j]), d))
            else:
                d = us[j]
                aa.append(variable())
            ds.append(d)
        poly = {}
        def term(a, b, c):
            for ia, av in a.items():
                for ib, bv in b.items():
                    for ic, cv in c.items():
                        key = tuple(sorted((ia, ib, ic)))
                        coeff = sum(cv << (64*i+8*j) for i in range(8) if av >> i & 1
                                    for j in range(8) if bv >> j & 1)
                        poly[key] = poly.get(key, 0) ^ coeff
        b4 = {}
        for j in range(4):
            if p >> j & 1:
                b4 = add(b4, bs[j])
            term(aa[j], bs[j], add(us[j], c if p >> j & 1 else {}))
        term(a, b4, c)
        for j in range(4):
            term(a, bs[j], us[j])
            term(us[j], bs[j], c)
            term(us[j], bs[j], us[j])
            term(ds[j], bs[j], add(c, us[j]))
            if not p >> j & 1:
                term(add(aa[j], a), bs[j], us[j])
        assert n == 112 and not any(poly.values())
        tested.append(len(poly))
    return tested


def main():
    start = time.monotonic()
    assert 'PENDING' not in SOURCE and 'PENDING' not in DATA
    assert sha(H/'verify.py') == SOURCE and sha(H/'data.json') == DATA and sha(H/'README.md') == SPEC
    d = json.loads((H/'data.json').read_text())
    frozen = {f: sha(H/f) for f in ['verify.py', 'data.json', 'README.md', 'verification.json']}
    for path, h in d['immutable_unconditional_geometry_sources'].items():
        assert sha(ROOT/path) == h
    assert d['negative_mathematical_predecessors'] == []
    assert d['no_H5_or_H6_tensor_negative_premise']
    assert d['complete_precise_mu1_H7_AH4_BHW3_excluded']
    assert not d['whole_H7_composition_or_global_rank_claim']
    table, matrix_basis = actual()
    assert ann(NB) == span(WB) and all(table[64][w] == 0 for w in span(WB))
    records = {tuple(sorted(span(r['full_original_AH_S_basis']))): r
               for r in d['all11811_actual_original_S4_domains']}
    ownS = {tuple(sorted(span(S))): S for S in subspaces([128, 32, 16, 8, 4, 2, 1], 4)}
    assert len(records) == len(ownS) == 11811 and set(records) == set(ownS)
    assert {r['actual_S4_index'] for r in records.values()} == set(range(11811))
    r1 = sorted(sum(b << (4*i) for i in range(3) if a >> i & 1)
                for a in range(1, 8) for b in range(1, 16))
    assert len(set(r1)) == 105
    actual_census, prefix_census, line_census = Counter(), Counter(), Counter()
    context, coefficient_cells, proper_pairings = {}, 0, 0
    for key, S in sorted(ownS.items(), reverse=True):
        old = records[key]
        ownab = physical(ann(S), [64])[1:]
        owncols = [sum(dot(table[a][w], 1 << k) << (4*i+j)
                       for i, a in enumerate(ownab) for j, w in enumerate(reversed(WB))) for k in range(8)]
        j = rank(owncols)
        actual_census[j] += 1
        ab = old['physical_AnnS_mod_x_basis']
        assert len(ab) == 3 and rank([64]+ab) == 4 and span([64]+ab) == ann(S)
        cols = [sum(dot(table[a][w], 1 << k) << (4*i+t)
                    for i, a in enumerate(ab) for t, w in enumerate(WB)) for k in range(8)]
        assert cols == old['all8_actual_full_third_slice_matrices'] and rank(cols) == j == old['actual_J_dimension']
        coefficient_cells += 96
        if j == 7:
            assert old['provided_span_case'] == 'ACTUAL_J_DIMENSION_EXCEEDS6'
            prefix_census['J7'] += 1
            continue
        jp = reduced(cols)
        J = span(jp)
        inside = [p for p in r1 if p in J]
        assert inside == old['all_rankone_points_in_actual_J']
        gen = rank(inside) == j
        if gen:
            assert j == 6
            case, pcase = 'GENERATED_J6', 'INDEPENDENT_G6_J6_GENERATED'
        else:
            f, target = old['positive_J_not_generated']
            assert target in J and dot(f, target) and all(not dot(f, p) for p in inside)
            proper_pairings += len(inside)+1
            if j == 6:
                assert old['provided_span_case'] == 'J6_NOT_GENERATED'
                prefix_census['J6_NOT_GENERATED'] += 1
                continue
            groups = defaultdict(list)
            for p in r1:
                if p not in J:
                    groups[rem(p, jp)].append(p)
            native = {}
            for q, ps in groups.items():
                e = tuple(sorted(span(list(jp)+[q])))
                assert e not in native
                native[e] = inside+ps
            listed = old['all_occupied_quotient_line_tests']
            assert len(listed) == len(native)
            good = 0
            for line in listed:
                e = tuple(sorted(span(list(jp)+[line['quotient_direction']])))
                assert e in native
                points = native.pop(e)
                assert sorted(points) == sorted(line['all_actual_rankone_points'])
                generated = rank(points) == j+1
                assert generated == line['rankone_generated']
                if generated:
                    good += 1
                else:
                    f, target = line['positive_functional_and_target']
                    assert target in e and dot(f, target) and all(not dot(f, p) for p in points)
                    proper_pairings += len(points)+1
            assert not native
            assert old['empty_quotient_directions_cannot_generate'] == (1 << (12-j))-1-len(groups)
            line_census[j] += len(groups)
            if j == 5:
                case, pcase = ('J5_WITH_SIX_SPACE', 'INDEPENDENT_G6_J5_EXTENSION') if good else (
                    'J5_NO_GENERATED_SIX_SPACE', 'J5_NO_GENERATED_SIX_SPACE')
            elif j == 4:
                assert good == 0
                case, pcase = 'J4_MINIMUM6', 'INDEPENDENT_G6_J4_MINIMUM6'
            else:
                assert j == 3 and good == 0
                case, pcase = 'J3_MINIMUM5', 'J3_PROVIDED_RANK_AT_LEAST5'
        prefix_census[case] += 1
        assert old['provided_span_case'] == pcase
        if j == 5 and not good:
            continue
        Q = reduced(table[a][w] for a in ownab for w in WB)
        K = ann(Q)
        assert rank(Q) == j and span(old['actual_full_Q_basis']) == span(Q)
        assert set(old['actual_Q_common_kernel']) == K
        context[old['actual_S4_index']] = (old, S, ab, cols, inside, Q, K)
    assert actual_census == {7: 9990, 6: 1479, 5: 312, 4: 29, 3: 1}
    assert dict(prefix_census) == d['provided_span_prefix_census']
    assert {str(k): v for k, v in line_census.items()} == d['all_occupied_quotient_line_checks_by_actual_J']
    assert coefficient_cells == 1133856 and len(context) == 234
    kernel_cells = 0
    negatives = d['all134_independent_full_C_kernel_positive_four_minors']
    assert len(negatives) == 134
    excluded = set()
    for r in negatives:
        si = r['actual_S4_index']
        assert si not in excluded
        old, S, ab, cols, inside, Q, K = context[si]
        assert old['actual_J_dimension'] in (4, 5)
        kernel_cells += audit_four(r['positive_actual_joint_middle'], K, table)
        excluded.add(si)
    low = d['unique_low_J3_all15_hidden_full_C_R4_four_minors']
    assert len(low) == 1
    si = low[0]['actual_S4_index']
    old, S, ab, cols, inside, Q, K = context[si]
    assert rank(Q) == 3 and len(K) == 32
    expectedR = {tuple(sorted(span([64]+r))) for r in subspaces(physical(K, [64])[1:], 3)}
    cases = low[0]['all15_physical_R4_common_kernel_controls']
    assert len(cases) == len(expectedR) == 15
    for r in cases:
        rspace = tuple(sorted(span(r['full_third_kernel_basis'])))
        assert rspace in expectedR
        expectedR.remove(rspace)
        kernel_cells += audit_four(r, set(rspace), table)
    assert not expectedR
    excluded.add(si)
    remaining = {si: r for si, r in context.items() if si not in excluded}
    assert len(remaining) == 99
    target = sum(table[a][n] << (32*i+8*j) for i, a in enumerate(UNITS) for j, n in enumerate(NB))
    univ = {r['actual_S4_index']: r for r in d['all90_universal_allP_full_middle_N_negatives']}
    residual = {r['actual_S4_index']: r for r in d['all9_residual_J6_original_basis_domains']}
    assert len(univ) == 90 and len(residual) == 9 and set(univ) | set(residual) == set(remaining)
    assert not set(univ) & set(residual)
    direct_pairings, basis_census, readout_cells, coefficient_digest = 0, Counter(), 0, hashlib.sha256()
    for si, (old, S, ab, cols, inside, Q, K) in remaining.items():
        fixed, ni = fixed_columns(S, table)
        universal = fixed+[v for a in UNITS if a != 64 for c in Q for v in lift_columns(a, c)]
        failed = bool(rem(target, reduced(universal)))
        assert failed == (si in univ)
        if failed:
            r = univ[si]
            assert span(r['full_original_S_basis']) == span(S)
            assert r['S_intersection_N_dimension'] == len(ni)
            assert r['full_universal_allowance_dimension'] == rank(universal)
            assert r['actual_target'] == target
            direct_pairings += direct_positive(r['positive_full256_functional'], target, universal)
            continue
        r = residual[si]
        assert old['actual_J_dimension'] == 6 and len(ni) == 2
        assert r['all_rankone_points'] == inside and span(r['full_original_S_basis']) == span(S)
        points = inside
        pb = r['rankone_coordinate_basis']
        assert len(pb) == rank(pb) == 6 and span(pb) == span(cols) and set(pb) <= set(points)
        pcodes = r['all_rankone_codes']
        words = r['all8_actual_full_third_readout_words']
        assert len(pcodes) == len(points) and len(words) == 8
        assert all(lin(pb, c) == p for p, c in zip(points, pcodes))
        assert all(lin(pb, c) == p for p, c in zip(cols, words))
        all_c = [sum(dot(w, ell) << k for k, w in enumerate(words)) for ell in range(64)]
        assert all_c == r['all64_full_third_readout_covectors']
        actual_controls = {tuple(c['original_six_basis_indices']): c for c in r['all_original_basis_controls']}
        all_choices = set(combinations(range(len(points)), 6))
        assert set(actual_controls) == all_choices
        # Different full complement gives independent first lifts; the
        # difference from the primary lift is checked to belong to S.
        full = physical(range(256), [64]+ab)
        inverse = {sum(dot(a, v) << i for i, v in enumerate(full)): a for a in range(256)}
        ownlift = [inverse[factor(p)[0] << 1] for p in points]
        primary_lifts = r['all_full_first_lifts']
        assert len(primary_lifts) == len(points)
        assert all(not dot(olda, 64) and olda ^ a in span(S) for olda, a in zip(primary_lifts, ownlift))
        for choice in sorted(all_choices, reverse=True):
            c = actual_controls[choice]
            chosen = [points[i] for i in choice]
            basis_census['all_six_subsets'] += 1
            if rank(chosen) < 6:
                assert c['case'] == 'POSITIVE_ACTUAL_SLICE_OUTSIDE_PROVIDED_SPAN'
                f, z = c['functional12'], c['actual_full_third_slice']
                assert cols[c['actual_full_third_slice_index']] == z
                assert dot(f, z) and all(not dot(f, p) for p in chosen)
                proper_pairings += 7
                basis_census['dependent_subsets'] += 1
                continue
            assert c['case'] == 'POSITIVE_FULL_MIDDLE_N_NECESSITY'
            solve = codec(chosen)
            coefficients = [solve(z) for z in cols]
            cg = [sum(((w >> i) & 1) << k for k, w in enumerate(coefficients)) for i in range(6)]
            assert cg == c['all6_full_original_third_covectors']
            ells = c['all6_unique_dual_readout_words']
            assert len(ells) == 6 and all(dot(pcodes[choice[j]], ells[i]) == (i == j)
                                         for i, j in product(range(6), repeat=2))
            assert cg == [all_c[ell] for ell in ells]
            assert all(not dot(z, 64) for z in cg)
            aa = [ownlift[i] for i in choice]
            bb = [factor(p)[1] for p in chosen]
            assert bb == c['all6_restricted_original_middle_columns']
            for ag, oldag, p in zip(aa, c['all6_full_first_lifts'], chosen):
                assert not dot(ag, 64) and not dot(oldag, 64) and ag ^ oldag in span(S)
                assert sum(dot(ag, a) << i for i, a in enumerate(ab)) == factor(p)[0]
            generators = fixed+[v for a, z in zip(aa, cg) for v in lift_columns(a, z)]
            assert rem(target, reduced(generators))
            assert c['actual_target'] == target
            direct_pairings += direct_positive(c['positive_full256_functional'], target, generators)
            for k in range(8):
                assert lin(chosen, sum(((z >> k) & 1) << i for i, z in enumerate(cg))) == cols[k]
                readout_cells += 12
            coefficient_digest.update(bytes(aa+bb+cg))
            basis_census['independent_fullN_negatives'] += 1
        assert dict(Counter(c['case'] for c in actual_controls.values())) == {
            'POSITIVE_ACTUAL_SLICE_OUTSIDE_PROVIDED_SPAN': r['counts']['dependent_subsets'],
            'POSITIVE_FULL_MIDDLE_N_NECESSITY': r['counts']['independent_fullN_negatives']}
    assert basis_census == {'all_six_subsets': 10692, 'dependent_subsets': 7593, 'independent_fullN_negatives': 3099}
    formal_counts = outside_polynomial()
    assert d['full_arbitrary_outside_identity']['arbitrary_full_binary_variables_per_word'] == 112
    circuits = d['all31_original_P_full_selected_column_calibrations']
    assert len(circuits) == 31 and {r['original_P_word'] for r in circuits} == set(range(1, 32))
    for r in circuits:
        p, bs = r['original_P_word'], r['full_original_selected_outside_columns']
        assert rank(bs) == 4 and all(b in span(NB) for b in bs)
        assert [w for w in range(32) if not lin(bs, w)] == [0, p]
    supports = d['all53196_original_P_H7_G6_support_maps']
    expected = {(p, h) for p in range(1, 32) for h in combinations(range(5, 18), 7)}
    assert len(supports) == len(expected) == 53196
    for r in supports:
        key = r['original_P_word'], tuple(r['original_H'])
        assert key in expected
        expected.remove(key)
        h, g = set(r['original_H']), set(r['original_G'])
        order = r['canonical_to_original_whole_slot_order']
        assert h | g == set(range(5, 18)) and not h & g and len(g) == 6
        assert order[:5] == list(range(5)) and set(order[5:12]) == h and set(order[12:]) == g
    assert not expected and d['all720_whole_G_slot_permutations'] == [list(p) for p in permutations(range(6))]
    centers = {v for v in range(1, 256) if matmul(lin(matrix_basis, v), lin(matrix_basis, v)) == lin(matrix_basis, v)
               and rank([table[v][a] for a in UNITS]) == 4}
    transports = d['all28_actual_full_input_inverse_and_covector_transports']
    assert len(centers) == 28 and {r['actual_semisimple_center'] for r in transports} == centers
    trace_cells = dual_cells = 0
    for r in transports:
        x, images, inverse, dual = (r[k] for k in ['actual_semisimple_center', 'full_input_images',
                                                   'full_inverse_input_images', 'full_original_covector_images'])
        assert rank(images) == rank(inverse) == 8 and lin(images, x) == 64
        assert all(lin(inverse, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(table[x])} == span(WB)
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), images[i]) == dot(c, 1 << i)
                dual_cells += 1
        for i, j, k in product(range(8), repeat=3):
            assert dot(table[images[i]][images[j]], images[k]) == dot(table[1 << i][1 << j], 1 << k)
            trace_cells += 1
    assert trace_cells == 14336 and dual_cells == 57344
    assert d['all6_whole_mode_permutations'] == [list(p) for p in permutations(range(3))]
    for perm in permutations(range(3)):
        for abc in product(UNITS, repeat=3):
            a, b, c = [abc[i] for i in perm]
            assert dot(table[a][b], c) == dot(table[abc[0]][abc[1]], abc[2])
    assert all(sha(H/f) == h for f, h in frozen.items())
    report = dict(status='SEPARATE_COMPLETE_PRECISE_MU1_H7_AH4_BHW3_ORIGINAL_FACTOR_REVIEW_PASS',
                  audit_source_sha256=sha(Path(__file__)), subject_source_sha256=SOURCE,
                  subject_data_sha256=DATA, subject_specification_sha256=SPEC,
                  actual_trace_self_contained=True, subject_or_geometry_imports=False,
                  full_actual_S4_domains=11811, literal_actual_restriction_cells=coefficient_cells,
                  independent_actual_J_census={str(k): v for k, v in sorted(actual_census.items())},
                  independent_provided_span_prefix_census=dict(prefix_census),
                  complete_occupied_quotient_line_census={str(k): v for k, v in line_census.items()},
                  full_third_kernel_middle_positive_minors=149, actual_kernel_coefficient_cells=kernel_cells,
                  all90_universal_fullN_negatives_checked=True, all9_original_basis_domains_checked=True,
                  complete_original_six_basis_census=dict(basis_census),
                  full_original_C_readout_coefficients=readout_cells,
                  primary_positive_fullN_direct_pairings=direct_pairings,
                  primary_proper_span_direct_pairings=proper_pairings,
                  independent_first_lift_readout_stream_sha256=coefficient_digest.hexdigest(),
                  outside_identity_checked_in_free_char2_polynomials=True,
                  outside_identity_arbitrary_variables_per_P_word=112,
                  independent_formal_polynomial_monomial_counts=formal_counts,
                  all31_P_and53196_original_supports_checked=True,
                  actual_semisimple_centers=28, actual_transport_coefficients=trace_cells,
                  full_dual_covector_pairings=dual_cells, full_mode_symmetry_coefficients=3072,
                  all_original_hidden_third_lifts_retained_until_derived_independence=True,
                  earlier_separate_mathematical_review_authored_here=True,
                  no_primary_negative_helper_or_solver_called=True, all_frozen_bytes_preserved=True,
                  complete_scoped_H7_AH4_BHW3_exclusion=True, whole_H7_or_global_excluded=False,
                  formal_pending=True, production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
