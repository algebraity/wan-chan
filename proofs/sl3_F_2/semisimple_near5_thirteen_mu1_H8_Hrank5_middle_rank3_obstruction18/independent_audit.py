"""Separate complete original H8/s5/b3 physical and positive witness audit."""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import Counter, defaultdict
from functools import cache
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SOURCE = '9da3b0549b835d147e78c95c246470d3c70c5e85d00739bbe0d62a3066971520'
DATA = 'ced97fc62fd9c5d48ce32d01dbfd0bc728323c7c2746652944810b59272b7091'
SPEC = 'e8f01693cfbd8bbdac43d1074e3b9f5d0beea8197cb6ebc49aa3bb0efc8c4b50'
PRIMARY = 'f2e5f7919dfcfcc189346ad4983306be72886b8c2b4b43b1295b5a9444225218'


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def load(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def main():
    start, own = time.monotonic(), sha(__file__)
    pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins:
            assert pins[path] == wanted, path
        else:
            assert sha(ROOT / path) == wanted, path
            pins[path] = wanted
    for name, wanted in [('verify.py', SOURCE), ('data.json', DATA), ('README.md', SPEC), ('verification.json', PRIMARY),
                         ('SECOND_MATHEMATICAL_REVIEW.md', '7822cc8d28178de994e9128405aa204fae1dd154d86821872f51eb54927dc267'),
                         ('SECOND_SOURCE_MATHEMATICAL_REVIEW.md', '8699f2f7345b6757c09c429be930e01935f3a3d44ac364eb7ca07b006b047edc')]:
        pin((HERE / name).relative_to(ROOT), wanted)
    op = Path('results/sl3_F_2') / HERE.name / 'ordinary_replay.json'
    pin(op, '0e801923de97283de2b9d7fee2def9d4a5cd7761a4760a3043b07550778a94b1')
    ordinary = json.loads((ROOT / op).read_text())
    assert ordinary['complete_frozen_payload_equality'] and ordinary['historical_primary_receipt_preserved_byte_identical']
    d = json.loads((HERE / 'data.json').read_text())
    assert d['source_sha256'] == SOURCE and d['mathematical_specification_sha256'] == SPEC
    for path, wanted in d['immutable_dependencies'].items():
        pin(path, wanted)
    mh = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(mh.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    gh = HERE / 'independent_geometry.py'
    pin(gh.relative_to(ROOT), sha(gh))
    F = load('H8_separate_geometry', gh)
    G, T = F.G, F.T
    rank, lin, par = G.rank, G.linear, G.parity
    def key(rows):
        return tuple(sorted(G.span(rows)))
    def tr(a, b, c):
        return par(T[a][b], c)
    X, W, N = 64, set(G.span(F.W)), set(G.span(G.N))
    assert G.ann(F.W) == N and {v for v in range(256) if T[X][v] == 0} == W
    assert not d['negative_mathematical_predecessors'] and d['actual_imports_used_only_for_literal_matrix_trace_functions']
    assert d['no_H7_count_negative_or_exploratory_catalogue_input']
    symbolic = F.symbolic_outside()
    identity = d['full_arbitrary_outside_polynomial_identity']
    assert identity['all16_last_active_P_words'] and identity['missing_P_correction_retained']
    assert identity['arbitrary_full_variables_per_word'] == 112
    assert identity['all512_full_coefficients_per_monomial_checked'] and identity['repeated_powers_retained_no_Boolean_reduction']
    assert identity['monomial_counts'] == [7296+1024*p.bit_count() for p in range(16)]

    def minor(rows, m):
        ri, ci = m['row_indices'], m['coordinate_columns']
        assert len(ri) == len(set(ri)) == len(ci) == len(set(ci))
        literal = [sum((rows[i] >> c & 1) << j for j, c in enumerate(ci)) for i in ri]
        assert literal == m['literal_binary_rows'] and rank(literal) == len(ri) and m['determinant_F2'] == 1
    def middle(mw, rb):
        assert key(mw['physical_full_third_kernel_basis']) == key(rb)
        labels = [[a, c] for a in F.U for c in mw['physical_full_third_kernel_basis']]
        rows = F.middle(mw['physical_full_third_kernel_basis'])
        assert labels == mw['actual_row_labels'] and rows == mw['all_actual_joint_middle_rows']
        m = rank(rows)
        assert m == mw['actual_joint_middle_rank']
        if m:
            minor(rows, mw['positive_literal_rank_minor'])
        if m == 3:
            kernel = {v for v in range(16) if all(par(v, row) == 0 for row in rows)}
            assert len(kernel) == 2
            word = next(v for v in kernel if v)
            assert word == mw['unique_nonzero_H_middle_kernel_word']
            assert lin(F.W, word) == mw['unique_nonzero_physical_H_middle_kernel_input']
        return m
    target = G.target(T)
    def check_full(f0, generators):
        assert 0 < f0 < 1 << 256
        f = G.repack(f0)
        assert par(f, target) == 1 and all(par(f, c) == 0 for c in generators)
    records = {key(r['full_original_AH_S_basis']): r for r in d['all2667_actual_original_S5_domains']}
    assert len(records) == 2667
    r1 = {sum(b << (4*i) for i in range(2) if a >> i & 1) for a in range(1, 4) for b in range(1, 16)}
    assert len(r1) == 45
    jc, pc, kc = Counter(), Counter(), Counter()
    seen, residual = set(), {}
    cells = prefix_pairings = fullN_pairings = line_pairings = kernel_controls = 0
    for S in F.spaces([1, 2, 4, 8, 16, 32, 128], 5):
        sk = key(S)
        assert sk not in seen
        seen.add(sk)
        rec = records[sk]
        ab = rec['physical_AnnS_mod_x_basis']
        assert len(ab) == rank(ab) == 2 and G.span([X]+ab) == G.ann(S)
        cols = F.columns(ab)
        assert cols == rec['all8_actual_full_third_slice_matrices']
        j = rank(cols)
        assert j == rec['actual_J_dimension']
        assert rank(F.columns(F.descending(G.ann(S), [X])[1:], G.W)) == j
        image = G.span(cols)
        inside = r1 & image
        assert set(rec['all45_actual_rankone_points']) == r1
        assert set(rec['all_actual_rankone_points_inside_J']) == inside
        assert rec['full_original_S_intersection_N_dimension'] == rank(set(sk) & N)
        cells += 64
        jc[str(j)] += 1
        if j >= 6:
            minor(cols, rec['positive_actual_six_minor'])
            assert len(rec['positive_actual_six_minor']['row_indices']) == 6
            assert rec['actual_provided_rank_lower'] == j and rec['result'] == 'ACTUAL_IMAGE_DIMENSION_EXCEEDS_FIVE'
            pc['PROVIDED_RANK_EXCEEDS5'] += 1
            continue
        generated = rank(inside) == j
        assert rec['actual_J_generated'] == generated
        base, groups = G.basis(cols), defaultdict(set)
        for p in r1-image:
            groups[G.remainder(p, base)].add(p)
        rho = j
        if not generated:
            f, t = rec['positive_actual_J_proper_span']
            assert t in image and par(f, t) and all(not par(f, p) for p in inside)
            prefix_pairings += len(inside)+1
            expected = {key(cols+[q]): inside | ps for q, ps in groups.items()}
            got, good = set(), 0
            for e in rec['all_occupied_quotient_line_tests']:
                ek = key(e['candidate_provided_space_basis'])
                assert ek not in got and ek in expected and len(ek) == 1 << (j+1)
                got.add(ek)
                points = r1 & set(ek)
                assert points == expected[ek] == set(e['all_actual_rankone_points'])
                gen = rank(points) == j+1
                assert gen == e['rankone_generated']
                if gen:
                    assert key(e['positive_generated_space_basis']) == ek
                    good += 1
                else:
                    f, t = e['positive_proper_span_functional_and_target']
                    assert t in ek and par(f, t) and all(not par(f, p) for p in points)
                    prefix_pairings += len(points)+1
            assert got == set(expected)
            rho = j+1 if good else j+2
        else:
            assert not rec['all_occupied_quotient_line_tests']
        assert rec['empty_quotient_directions_have_no_new_rankone_generator'] == (1 << (8-j))-1-len(groups)
        assert rec['actual_provided_rank_lower'] == rho and rec['rank_lower_is_not_asserted_exact']
        if rho > 5:
            assert rec['result'] == 'POSITIVE_PROVIDED_GENERATION_LOWER_EXCEEDS_FIVE'
            pc['PROVIDED_RANK_EXCEEDS5'] += 1
            continue
        Q = G.span(T[a][w] for a in ab for w in F.W)
        assert len(Q) == 1 << j and key(rec['actual_full_Q_basis']) == tuple(sorted(Q))
        K = G.ann(tuple(Q))
        assert sorted(K) == rec['actual_full_Q_annihilator'] and X in K
        rd = 3+rho-j
        assert rd == rec['original_full_C_common_kernel_dimension_lower']
        fixed, L = F.fixed(S)
        fp = G.basis(fixed)
        assert len(fixed) == rec['actual_fixed_full_N_generator_count'] and len(fp) == rec['actual_fixed_full_N_span_dimension']
        kernels = rec['all_actual_full_C_common_kernel_R_controls']
        assert {key(k['actual_common_C_kernel_R_basis']) for k in kernels} == F.through_x(K, rd)
        assert len(kernels) == len({key(k['actual_common_C_kernel_R_basis']) for k in kernels})
        retained = {}
        for kr in kernels:
            rb = kr['actual_common_C_kernel_R_basis']
            assert X in G.span(rb) and G.span(rb) <= K and rank(rb) == rd
            m = middle(kr['actual_joint_middle'], rb)
            kernel_controls += 1
            if m == 4:
                assert kr['result'] == 'POSITIVE_SAME_H_MIDDLE_RANK_FOUR'
                kc['MIDDLE4'] += 1
            else:
                generators = fixed+[v for a in [1, 2, 4, 8, 16, 32, 128]
                                    for c in F.descending(G.ann(rb)) for v in G.ac(a, c)]
                gp = G.basis(generators)
                assert len(gp) == kr['actual_universal_full_N_dimension']
                if kr['result'] == 'POSITIVE_UNIVERSAL_FULL_N':
                    check_full(kr['positive_full256_functional'], generators)
                    assert G.repack(kr['actual_target']) == target
                    fullN_pairings += len(generators)+1
                    kc['UNIVERSAL_FULL_N'] += 1
                else:
                    assert kr['result'] == 'RETAINED_FOR_ALL_ORIGINAL_FIVE_SLOTS' and m == 3
                    assert not G.remainder(target, gp)
                    assert key(kr['full_C_allowed_space_basis']) == tuple(sorted(G.ann(rb)))
                    retained[key(rb)] = kr
                    kc['RETAINED'] += 1
        assert rec['result'] == ('RETAINED_COMMON_KERNELS' if retained else 'ALL_COMMON_KERNELS_EXCLUDED')
        pc[rec['result']] += 1
        if retained:
            assert j in (4, 5) and len(L) == 3
            residual[sk] = (rec, ab, cols, inside, Q, K, fixed, fp, retained)
    assert seen == set(records) and len(seen) == 2667
    assert dict(jc) == d['complete_actual_J_census']
    assert dict(pc) == d['complete_provided_prefix_census']
    assert dict(kc) == d['all956_common_kernel_control_census']
    assert kernel_controls == 956 and prefix_pairings == d['positive_prefix_pairings'] == 20796

    detailed = {key(r['full_original_S_basis']): r for r in d['all27_residual_domains_and_complete_original_five_slot_families']}
    assert set(detailed) == set(residual) and len(detailed) == 27
    total, complete_families, zero_families = Counter(), 0, 0
    for sk, (rec, ab, cols, points, Q, K, fixed, fp, retained) in residual.items():
        detail = detailed[sk]
        assert detail['actual_S5_index'] == rec['actual_S5_index']
        assert set(detail['all_actual_rankone_points']) == points
        assert key(detail['actual_Q_basis']) == tuple(sorted(Q))
        original_fixed = [G.repack(v) for v in detail['actual_fixed_full_N_generators']]
        assert G.basis(original_fixed) == fp
        assert len(original_fixed) == len(fixed)
        middle(detail['actual_full_Q_kernel_middle'], F.descending(K, [X]))
        j = rec['actual_J_dimension']
        lifts = dict(detail['all_full_first_lifts_by_rankone_point'])
        assert set(lifts) == points | {0} and lifts[0] == 0
        for p, a in lifts.items():
            assert not par(a, X)
            if p:
                assert sum(par(a, v) << i for i, v in enumerate(ab)) == F.factor(p)[0]
        assert G.ann([X]+ab) == set(sk)
        allowed = {}
        if j == 5:
            assert len(retained) == 1 and next(iter(retained)) == tuple(sorted(K))
            choices = {tuple(v) for v in combinations(sorted(points), 5)}
        else:
            assert detail['actual_full_Q_kernel_middle']['actual_joint_middle_rank'] == 4
            choices = {tuple(v) for v in combinations_with_replacement([0]+sorted(points), 5)}
            for rk, kr in retained.items():
                ls = G.ann(kr['actual_common_C_kernel_R_basis'])-Q
                assert len(ls) == 16 and not set(allowed) & ls
                for lam in ls:
                    assert tuple(sorted(G.ann(list(Q)+[lam]))) == rk
                    allowed[lam] = kr
            assert len(allowed) in (16, 32)
        profiles = detail['all_original_five_slot_profiles']
        assert len(profiles) == len(choices)
        assert {tuple(pr['all5_original_projected_products']) for pr in profiles} == choices
        local = Counter()
        if j == 4:
            local['ALL_PROVIDED_RANK5_EXTENSIONS_EXCLUDED_BY_FULL_Q_KERNEL4'] = 1
        @cache
        def reduced_ac(a, c):
            return tuple(G.remainder(v, fp) for v in G.ac(a, c))
        rt = G.remainder(target, fp)
        for pr in profiles:
            gp = pr['all5_original_projected_products']
            local['ALL_J5_FIVE_SUBSETS' if j == 5 else 'ALL_J4_FIVE_MULTISETS'] += 1
            d0, solve, relations = G.codec(gp)
            if d0 < j:
                assert pr['result'] == 'POSITIVE_ACTUAL_SLICE_OUTSIDE_PROVIDED_SPAN'
                f, t = pr['positive_full8_product_functional'], pr['actual_full_third_slice']
                assert cols[pr['actual_full_third_slice_index']] == t
                assert par(f, t) and all(not par(f, p) for p in gp)
                local['J5_DEPENDENT_SUBSETS' if j == 5 else 'J4_PROVIDED_RANK_BELOW4'] += 1
                continue
            ag = pr['all5_full_original_first_lifts']
            bw = pr['all5_restricted_original_middle_covectors_or_unknown']
            assert ag == [lifts[p] for p in gp]
            assert bw == [F.factor(p)[1] if p else None for p in gp]
            assert pr['all_projected_zero_original_slots'] == [i for i, p in enumerate(gp) if not p]
            assert pr['projected_zero_middle_retains_all15_nonzero_choices']
            canonical_a = [G.remainder(a, G.basis(sk)) for a in ag]
            assert all(a ^ ca in set(sk) for a, ca in zip(ag, canonical_a))
            if j == 5:
                assert d0 == 5 and not relations and not any(p == 0 for p in gp)
                words = [solve(v) for v in cols]
                unique_c = [sum((w >> i & 1) << k for k, w in enumerate(words)) for i in range(5)]
                assert G.span(unique_c) == Q
                assert pr['result'] == 'INDEPENDENT_J5_FRAME'
                assert len(pr['all_original_full_lift_controls']) == 1
                local['J5_INDEPENDENT_FRAMES'] += 1
            else:
                assert d0 == 4 and len(relations) == 1
                relation = relations[0]
                assert relation == pr['unique_full_original_product_relation_word']
                assert pr['result'] == 'DEPENDENT_J4_PROVIDED_RANK4_FAMILY'
                # Independently choose a basis from the REVERSE slot order.
                selected, positions = [], []
                for i in reversed(range(5)):
                    if rank(selected+[gp[i]]) > len(selected):
                        selected.append(gp[i])
                        positions.append(i)
                assert len(selected) == 4
                omitted = next(i for i in range(5) if i not in positions)
                rr, reverse_solve, rels = G.codec(selected)
                assert rr == 4 and not rels and relation >> omitted & 1
                c0 = [0]*5
                words = [reverse_solve(v) for v in cols]
                for k, i in enumerate(positions):
                    c0[i] = sum((w >> k & 1) << t for t, w in enumerate(words))
                assert G.span(c0) == Q
                source_c0 = pr['all5_full_particular_third_readouts']
                assert G.span(source_c0) == Q and source_c0[pr['omitted_original_slot']] == 0
                shift = source_c0[omitted]
                assert all(x ^ y == (shift if relation >> i & 1 else 0)
                           for i, (x, y) in enumerate(zip(c0, source_c0)))
                assert set(pr['independent_original_slot_indices']) | {pr['omitted_original_slot']} == set(range(5))
                assert rank([gp[i] for i in pr['independent_original_slot_indices']]) == 4
                controls = pr['all_original_full_lift_controls']
                assert len(controls) == len(allowed)
                assert {v['full_shared_lambda'] for v in controls} == set(allowed)
                local['J4_RANK4_MULTISETS'] += 1
                if 0 in gp:
                    zero_families += 1
            own_parameters = set()
            for out in pr['all_original_full_lift_controls']:
                cg = out['all5_full_original_C_covectors']
                assert len(cg) == 5 and all(not par(c, X) for c in cg)
                actual_words = [sum((c >> k & 1) << i for i, c in enumerate(cg)) for k in range(8)]
                assert actual_words == out['all8_actual_third_readout_words']
                assert [lin(gp, w) for w in actual_words] == cols
                if j == 5:
                    assert out['full_shared_lambda'] is None and cg == unique_c
                    kr = next(iter(retained.values()))
                else:
                    lam = out['full_shared_lambda']
                    kr = allowed[lam]
                    assert cg == [c ^ (lam if relation >> i & 1 else 0) for i, c in enumerate(source_c0)]
                    eta = cg[omitted]
                    assert eta in allowed
                    assert cg == [c ^ (eta if relation >> i & 1 else 0) for i, c in enumerate(c0)]
                    own_parameters.add(eta)
                    local['FULL_SHARED_LAMBDA_CONTROLS'] += 1
                assert key(out['exact_common_C_kernel_R_basis']) == key(kr['actual_common_C_kernel_R_basis'])
                assert G.ann(cg) == G.span(kr['actual_common_C_kernel_R_basis'])
                red = [v for a, c in zip(canonical_a, cg) for v in reduced_ac(a, c)]
                rp = G.basis(red)
                fails_N = bool(G.remainder(rt, rp))
                if out['result'] == 'POSITIVE_FULL_N':
                    assert fails_N
                    generators = fixed+[v for a, c in zip(canonical_a, cg) for v in G.ac(a, c)]
                    check_full(out['positive_full256_functional'], generators)
                    assert G.repack(out['actual_target']) == target
                    assert out['exact_full_N_allowance_dimension'] == len(fp)+len(rp)
                    fullN_pairings += len(generators)+1
                    local['POSITIVE_FULL_N'] += 1
                else:
                    assert not fails_N and out['result'] == 'POSITIVE_SAME_H_KERNEL_LINE_FULL_C'
                    local['FULL_N_PASSES'] += 1
                    mw = kr['actual_joint_middle']
                    word = mw['unique_nonzero_H_middle_kernel_word']
                    up = lin(F.W, word)
                    active = [i for i, p in enumerate(gp) if not p or par(bw[i], word)]
                    assert active == out['all_allowed_active_original_C_slot_indices']
                    assert up == out['actual_physical_H_middle_kernel_input']
                    rows, canonical_rows = [T[a][up] for a in F.U], [T[a][up] for a in F.U]
                    for i, p in enumerate(gp):
                        if p and par(bw[i], word):
                            for t in range(8):
                                if ag[i] >> t & 1:
                                    rows[t] ^= cg[i]
                                if canonical_a[i] >> t & 1:
                                    canonical_rows[t] ^= cg[i]
                    assert rows == out['all8_actual_full_residual_first_rows']
                    f, ri = out['positive_full8_functional'], out['actual_residual_first_row_index']
                    assert 0 < f < 256 and rows[ri] == out['actual_residual_first_row']
                    assert par(f, rows[ri]) and par(f, canonical_rows[ri])
                    assert all(not par(f, cg[i]) for i in active)
                    assert out['projected_zero_C_included_regardless_of_unknown_Bu']
                    line_pairings += len(active)+1
                    local['POSITIVE_FULL_C_LINE'] += 1
                complete_families += 1
            if j == 4:
                assert own_parameters == set(allowed)
        assert dict(local) == detail['census']
        total.update(local)
        reduced_ac.cache_clear()
    assert total == d['complete_original_profile_and_full_lift_census']
    assert complete_families == 64812
    assert fullN_pairings == d['direct_full_N_positive_pairings'] == 19718391
    assert line_pairings == d['direct_full_C_line_positive_pairings'] == 15588

    circuits = d['all31_original_P_circuit_calibrations']
    assert len(circuits) == 31 and {r['original_P_word'] for r in circuits} == set(range(1, 32))
    for r in circuits:
        p, last, bs = r['original_P_word'], r['last_original_active_slot'], r['all5_full_original_selected_B_columns']
        assert p >> last & 1 and rank(bs) == 4 and G.span(bs) == N
        assert [v for v in range(32) if not lin(bs, v)] == [0, p]
        others = [i for i in range(5) if i != last]
        assert sum((p >> i & 1) << j for j, i in enumerate(others)) == r['normalized_last_active_P_word']
    expected_h = set(combinations(range(5, 18), 8))
    support = d['all39897_original_P_H8_G5_support_maps']
    assert len(support) == 39897
    assert {(r['original_P_word'], tuple(r['original_H'])) for r in support} == set(product(range(1, 32), expected_h))
    for r in support:
        h, g = r['original_H'], r['original_G']
        assert len(h) == 8 and len(g) == 5 and set(h).isdisjoint(g) and set(h) | set(g) == set(range(5, 18))
        assert r['canonical_to_original_whole_slot_order'] == list(range(5))+h+g
    assert {tuple(v) for v in d['all120_whole_original_G_slot_permutations']} == set(permutations(range(5)))
    def matrix(v):
        return (((v >> 6) & 1, v & 1, (v >> 1) & 1),
                ((v >> 2) & 1, ((v >> 6) ^ (v >> 7)) & 1, (v >> 3) & 1),
                ((v >> 4) & 1, (v >> 5) & 1, (v >> 7) & 1))
    centers = {x for x in range(1, 256) if G.multiply(matrix(x), matrix(x)) == matrix(x) and rank(T[x]) == 4}
    transports = d['all28_actual_input_inverse_and_full_covector_transports']
    assert len(transports) == len(centers) == 28 and {r['actual_semisimple_center'] for r in transports} == centers
    tc = dc = mc = 0
    for r in transports:
        x, images, inverse, dual = [r[k] for k in ['actual_semisimple_center', 'full_input_images', 'full_inverse_input_images', 'full_original_covector_images']]
        assert rank(images) == rank(inverse) == rank(dual) == 8 and lin(images, x) == X
        assert {lin(images, v) for v in range(256) if not T[x][v]} == W
        assert all(lin(inverse, lin(images, v)) == lin(images, lin(inverse, v)) == v for v in range(256))
        for a, i in product(range(256), range(8)):
            assert par(lin(dual, a), images[i]) == par(a, 1 << i)
            dc += 1
        for i, j, k in product(range(8), repeat=3):
            assert tr(images[i], images[j], images[k]) == tr(1 << i, 1 << j, 1 << k)
            tc += 1
    perms = list(permutations(range(3)))
    assert d['all6_whole_original_family_permutations'] == [list(p) for p in perms]
    for p in perms:
        for abc in product(F.U, repeat=3):
            assert tr(*(abc[i] for i in p)) == tr(*abc)
            mc += 1
    assert tc == d['actual_trace_transport_coefficients'] == 14336
    assert dc == d['full_covector_dual_pairings'] == 57344
    assert mc == d['actual_whole_mode_symmetry_coefficients'] == 3072
    assert d['all_shared_full_lambda_zero_repeated_products_and_full_first_middle_lifts_retained']
    assert d['dependent_full_C_parameter_is_one_shared_full_lambda']
    assert d['projected_zero_middle_choice_retained_by_safe_full_C_enlargement']
    assert d['complete_precise_mu1_H8_AH5_BHW3_original_factor_exclusion']
    assert not d['whole_H8_or_general_mu1_or_global_excluded'] and not d['other_C_lower10_claim']
    assert d['selected_own_point_lower_bound'] is None and d['formal_pending'] and not d['production_admitted']
    assert d['global_rank_claim'] is None and d['extension_field_rank_claim'] is None and d['certified_interval'] == [18, 19]
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    assert sha(__file__) == own
    out = dict(status='INDEPENDENT_COMPLETE_PRECISE_H8_AH5_BHW3_ALL_ORIGINAL_FACTORS_PASS',
               audit_source_sha256=own, subject_source_sha256=SOURCE, subject_data_sha256=DATA,
               mathematical_specification_sha256=SPEC, primary_receipt_sha256=PRIMARY,
               authenticated_file_pins=pins, authenticated_unique_file_count=len(pins),
               independent_actual_S5_domains=len(seen), literal_actual_restriction_coefficients=cells,
               actual_image_dimension_census=dict(jc), provided_prefix_census=dict(pc),
               common_kernel_controls=kernel_controls, complete_common_kernel_census=dict(kc),
               direct_positive_prefix_pairings=prefix_pairings,
               residual_domains=len(residual), complete_original_profile_and_full_lift_census=dict(total),
               complete_full_original_lift_controls=complete_families,
               rank4_projected_zero_families_retained=zero_families,
               direct_full_N_positive_pairings=fullN_pairings, direct_full_C_line_positive_pairings=line_pairings,
               all16_free_vector_outside_identity_atom_censuses=symbolic,
               all31_original_P_words_and39897_exact_support_maps=True,
               actual_semisimple_centers=28, trace_transport_coefficients=tc,
               full_dual_pairings=dc, whole_original_family_symmetry_coefficients=mc,
               independent_reverse_slot_particular_readouts_and_shared_full_lambda_cover=True,
               full_N_functionals_checked_after_independent_repacking_and_first_S_reduction=True,
               projected_zero_BW_None_retains_all15_nonzero_choices_and_full_C_enlargement=True,
               all_full_original_first_shifts_middle_N_lifts_and_third_coordinates_retained=True,
               no_subject_verifier_or_subject_literal_helper_or_exploratory_output_imported=True,
               prior_explicit_matrix_primitive_and_shared_H_contribution_disclosed=True,
               no_compiler_solver_protected_process_or_proof_stream_operation=True,
               all_frozen_bytes_preserved=True, complete_scoped_H8_AH5_BHW3_exclusion=True,
               whole_H8_or_general_mu1_excluded=False, formal_pending=True, production_admitted=False,
               global_rank_claim=None, extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
