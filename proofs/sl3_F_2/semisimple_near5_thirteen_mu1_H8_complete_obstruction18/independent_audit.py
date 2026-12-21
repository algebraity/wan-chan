"""Separate whole-H8 same-original rank, physical-capacity and role cover."""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
SOURCE = '3c93688a276ec6e0f2eaee6bd2f2c46c49050dbad4d2fbda45260f06c47b4f04'
SPEC = '414fd2e2aa2bff96b8a087622db404a9e289e7e14abb0273b7d21d0780a4e95c'
DATA = 'c19aa33232c55c7f3ee9a4cafd85c080de034f6d2d272009d1f96f5a50ebb38c'
PRIMARY = '0ef33f9e5d9825453bdbf4254af8606b14145bcf06bf4fa7b601c50bc89b170b'
ORDINARY = 'e89f59053a2c988a24fab9606a380a9ba5a8d3414fa2e0820b5aacb6032c7a3d'
H7 = 'semisimple_near5_thirteen_mu1_H7_complete_obstruction18'
SMALL = 'semisimple_near5_thirteen_mu1_G_le5_AH_small_obstruction18'
CAPACITY = 'semisimple_radical_shared_middle_capacity_char2'
LEAF = 'semisimple_near5_thirteen_mu1_H8_Hrank5_middle_rank3_obstruction18'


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
    assert all('PENDING' not in h for h in [SOURCE, SPEC, DATA, PRIMARY, ORDINARY])
    start, own = time.monotonic(), sha(__file__)
    pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins:
            assert pins[path] == wanted, path
        else:
            assert sha(ROOT / path) == wanted, path
            pins[path] = wanted
    for f, h in [('verify.py', SOURCE), ('README.md', SPEC), ('data.json', DATA), ('verification.json', PRIMARY)]:
        pin((HERE / f).relative_to(ROOT), h)
    op = Path('results/sl3_F_2') / HERE.name / 'ordinary_replay.json'
    pin(op, ORDINARY)
    ordinary = json.loads((ROOT / op).read_text())
    assert ordinary['full_frozen_payload_regenerated_and_equal']
    assert ordinary['historical_primary_verification_bytes_unchanged'] and ordinary['JSON_roundtrip_guard_passed']
    d = json.loads((HERE / 'data.json').read_text())
    assert d['source_sha256'] == SOURCE and d['mathematical_specification_sha256'] == SPEC
    gh = P / LEAF / 'independent_geometry.py'
    mh = P / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    graph = P / 'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    for path, h in [(gh, '11c0ae60edc75e3bca031f350f6056caee9f8dbe261772a79bbf6ed6bfa26209'),
                    (mh, 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e'),
                    (graph, 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')]:
        pin(path.relative_to(ROOT), h)
    inherited, adjacency = load('wholeH8_separate_graph', graph).independent_graph(
        d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    for path, h in inherited.items():
        pin(path, h)
    F = load('wholeH8_separate_explicit_geometry', gh)
    G, T = F.G, F.T
    rank, lin, par = G.rank, G.linear, G.parity
    def key(rows):
        return tuple(sorted(G.span(rows)))
    def tr(a, b, c):
        return par(T[a][b], c)
    def stream(h, value):
        h.update(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()+b'\n')
    assert d['mathematical_predecessor_packages'] == [H7, SMALL, CAPACITY, LEAF]
    inputs = {}
    for name in [H7, SMALL, CAPACITY, LEAF]:
        inputs[name] = json.loads((P / name / 'data.json').read_text())
        r = json.loads((P / name / 'independent_audit.json').read_text())
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == inputs[name]['source_sha256']
        assert r.get('subject_data_sha256', r.get('data_sha256')) == sha(P / name / 'data.json')
    h7, small, capacity, leaf = [inputs[name] for name in [H7, SMALL, CAPACITY, LEAF]]
    assert h7['complete_precise_mu1_H7_original_factor_exclusion']
    assert h7['precise_mu1_inside_H_lower_bound'] == 8 and h7['precise_mu1_original_G_upper_bound'] == 5
    assert small['original_G_at_most5_forces_full_original_AH_rank_lower'] == 5
    assert small['negative_mathematical_predecessors'] == []
    assert not small['H7_tensor_negative_conclusion_or_H7_count_premise_used']
    intrinsic = small['precise_existing_intrinsic12_interface']
    assert intrinsic['exact_intrinsic_ordinary_lower_bound'] == 12 and not intrinsic['completion_live13_theorem_used']
    assert intrinsic['full_actual_firstW_tensor_slices'] == [[T[w][1 << j] for j in range(8)] for w in F.W]
    assert capacity['same_H_supplies_entire_common_kernel_tensor']
    assert capacity['full_original_CG_annihilator_kept_without_pair_independence']
    assert {r['physical_R_dimension_lower']: r['joint_middle_image_dimension_lower']
            for r in capacity['all_joint_middle_capacity_dimension_implications']}[3] == 3
    assert leaf['complete_precise_mu1_H8_AH5_BHW3_original_factor_exclusion']
    assert leaf['negative_mathematical_predecessors'] == [] and leaf['no_H7_count_negative_or_exploratory_catalogue_input']
    assert leaf['dependent_full_C_parameter_is_one_shared_full_lambda']
    assert leaf['projected_zero_middle_choice_retained_by_safe_full_C_enlargement']
    assert not leaf['whole_H8_or_general_mu1_or_global_excluded']

    routes = {(r['full_original_AH_rank'], r['original_BH_W_rank']): r['exact_same_original_rank_route']
              for r in d['all40_same_original_eight_slot_full_first_middle_rank_routes']}
    assert set(routes) == set(product(range(8), range(5))) and len(routes) == 40
    for (s, b), route in routes.items():
        expected = ('PRIOR_COUNT_INDEPENDENT_FULL_AH_LOWER5' if s < 5 else
                    'SAME_ORIGINAL_FULL_CG_KERNEL_SHARED_MIDDLE_LOWER3' if b < 3 else
                    'SAME_EIGHT_ORIGINAL_H_COLUMNS_ZERO_PRODUCT' if s+b > 8 else LEAF)
        assert route == expected
    assert [sb for sb in routes if routes[sb] == LEAF] == [(5, 3)]
    assert d['unique_original_H8_leaf_full_first_middle_rank_pair'] == [5, 3]
    records = {key(r['full_original_AH_S_basis']): r
               for r in d['all2667_original_AH_S5_domains_and_literal_leaf_interface_matches']}
    old_records = {key(r['full_original_AH_S_basis']): r for r in leaf['all2667_actual_original_S5_domains']}
    assert len(records) == len(old_records) == 2667
    seen, census, cells = set(), Counter(), 0
    for S in F.spaces([1, 2, 4, 8, 16, 32, 128], 5):
        sk = key(S)
        assert sk not in seen
        seen.add(sk)
        r, old = records[sk], old_records[sk]
        ab = r['physical_AnnS_mod_x_basis']
        assert len(ab) == rank(ab) == 2 and G.span([64]+ab) == G.ann(S)
        cols = F.columns(ab)
        assert cols == r['all8_actual_full_third_slice_matrices'] == old['all8_actual_full_third_slice_matrices']
        assert ab == old['physical_AnnS_mod_x_basis']
        assert r['exact_original_H8_leaf_S5_index'] == old['actual_S5_index']
        j = rank(cols)
        assert j == r['actual_J_dimension'] == old['actual_J_dimension']
        assert rank(F.columns(F.descending(G.ann(S), [64])[1:], G.W)) == j
        census[str(j)] += 1
        cells += 64
    assert seen == set(records) == set(old_records)
    assert dict(census) == d['actual_S5_full_third_image_census']
    assert cells == d['literal_actual_AH_S5_leaf_interface_coefficients'] == 170688

    # This second independent family describes full C_G common kernels,
    # not the unrelated AH span used in the preceding family.
    expected_R = {key([64]+rp) for rp in F.spaces([1, 2, 4, 8, 16, 32, 128], 2)}
    capacity_records = d['all2667_SEPARATE_physical_full_CG_kernel_R3_capacity_controls']
    got_R, kc, capacity_cells = set(), Counter(), 0
    for r in capacity_records:
        rb = r['physical_full_CG_common_kernel_three_subspace_basis']
        rk = key(rb)
        assert rk not in got_R and rk in expected_R and rank(rb) == 3 and 64 in rk
        got_R.add(rk)
        labels = [[a, c] for a in F.U for c in rb]
        rows = F.middle(rb)
        assert labels == r['all_actual_full_first_third_row_labels']
        assert rows == r['all_actual_joint_middle_W_rows']
        m = rank(rows)
        assert m >= 3 and m == r['actual_joint_middle_image_rank']
        mm = r['positive_actual_middle_three_minor']
        ri, ci = mm['actual_row_indices'], mm['middle_coordinate_indices']
        assert len(set(ri)) == len(set(ci)) == 3
        literal = [sum((rows[i] >> c & 1) << j for j, c in enumerate(ci)) for i in ri]
        assert literal == mm['literal_three_by_three_rows'] and rank(literal) == 3 and mm['determinant_F2'] == 1
        kc[str(m)] += 1
        capacity_cells += len(rows)*4
    assert got_R == expected_R and len(got_R) == 2667
    assert dict(kc) == d['separate_full_CG_kernel_R3_joint_middle_rank_census']
    late = 0
    for r in leaf['all27_residual_domains_and_complete_original_five_slot_families']:
        for p in r['all_original_five_slot_profiles']:
            for c in p.get('all_original_full_lift_controls', []):
                cg, rb = c['all5_full_original_C_covectors'], c['exact_common_C_kernel_R_basis']
                assert len(cg) == rank(cg) == 5 and key(rb) in expected_R
                assert all(not par(v, 64) for v in cg) and G.ann(cg) == G.span(rb)
                late += 1
    assert late == d['late_exact_original_full_CG_kernel_interface_controls_checked'] == 64812
    assert d['candidate_AH_S5_not_identified_with_full_CG_common_kernel_R3']
    assert d['original_G5_capacity_uses_arbitrary_R3_inside_its_actual_full_CG_annihilator']
    assert d['late_full_CG_rank5_not_assumed_before_original_leaf_prefix']

    small_support = {tuple(r['original_G']): r for r in small['all2380_original_G_at_most5_H_complement_and_intrinsic_rank12_count_maps'] if len(r['original_G']) == 5}
    leaf_support = {(r['original_P_word'], tuple(r['original_H'])): r for r in leaf['all39897_original_P_H8_G5_support_maps']}
    subject_support = {(r['original_P_word'], tuple(r['original_H'])): r for r in d['all39897_original_P_H8_G5_support_maps_and_exact_leaf_applications']}
    assert len(small_support) == 1287 and len(leaf_support) == len(subject_support) == 39897
    digest, joins = hashlib.sha256(), 0
    for p in range(1, 32):
        for hh in combinations(range(5, 18), 8):
            h, g = list(hh), sorted(set(range(5, 18))-set(hh))
            r, q, prior = subject_support[p, hh], leaf_support[p, hh], small_support[tuple(g)]
            order = list(range(5))+h+g
            assert r['original_G'] == q['original_G'] == prior['original_G'] == g
            assert r['original_H'] == q['original_H'] == prior['original_H'] == h
            assert prior['original_I'] == list(range(5))
            assert r['canonical_to_original_whole_slot_map'] == q['canonical_to_original_whole_slot_order'] == order
            assert sorted(order) == list(range(18))
            assert r['exact_original_H8_leaf_rank_pair'] == [5, 3]
            assert r['same_original_source_selected_other_roles'] == [0, 1, 2]
            stream(digest, [p, h, g, order, [5, 3], [0, 1, 2]])
            joins += 1
    assert digest.hexdigest() == d['exact_original_H8_leaf_role_stream_sha256'] and joins == 39897
    lc = {r['original_P_word']: r for r in leaf['all31_original_P_circuit_calibrations']}
    sc = {r['original_P_word']: r for r in small['all31_original_outside_P_circuit_calibrations']}
    circuits = d['all31_original_full_selected_outside_kernel_calibrations']
    assert len(circuits) == 31 and {r['original_nonzero_P_word'] for r in circuits} == set(range(1, 32))
    for r in circuits:
        p, bs = r['original_nonzero_P_word'], r['full_original_B_I']
        assert bs == lc[p]['all5_full_original_selected_B_columns'] == sc[p]['full_original_B_I']
        assert rank(bs) == 4 and G.span(bs) == G.span(G.N)
        assert [w for w in range(32) if not lin(bs, w)] == r['all_kernel_words'] == [0, p]
    fc = Counter()
    frontier = d['all70_original_lower_H_new_frontier_and_fixed_other_C_count_controls']
    assert len(frontier) == 70 and {(r['original_nonzero_P_weight'], r['original_inside_H_count']) for r in frontier} == set(product(range(1, 6), range(14)))
    for r in frontier:
        p, h = r['original_nonzero_P_weight'], r['original_inside_H_count']
        route = 'PRIOR_WHOLE_H7_FRONTIER_H_AT_LEAST8' if h < 8 else 'NEW_WHOLE_H8_EXCLUSION' if h == 8 else 'RETAINED_H_AT_LEAST9'
        assert route == r['exact_original_frontier_route']
        assert r['original_G_count'] == 13-h and r['exact_original_other_C_point'] == p+h
        if h >= 9:
            assert 13-h <= 4 and p+h >= 10
        fc[route] += 1
    assert dict(fc) == d['exact_original_lower_H_frontier_census']

    transports = d['all28_actual_input_inverse_and_full_original_covector_transports']
    assert transports == leaf['all28_actual_input_inverse_and_full_covector_transports'] and len(transports) == 28
    def matrix(v):
        return (((v >> 6) & 1, v & 1, (v >> 1) & 1),
                ((v >> 2) & 1, ((v >> 6) ^ (v >> 7)) & 1, (v >> 3) & 1),
                ((v >> 4) & 1, (v >> 5) & 1, (v >> 7) & 1))
    actual_centers = {x for x in range(1, 256)
                      if G.multiply(matrix(x), matrix(x)) == matrix(x) and rank(T[x]) == 4}
    assert len(actual_centers) == 28
    tc = dc = mc = 0
    centers = set()
    for r in transports:
        x, images, inverse, dual = [r[k] for k in ['actual_semisimple_center', 'full_input_images', 'full_inverse_input_images', 'full_original_covector_images']]
        assert x not in centers and rank(T[x]) == 4
        centers.add(x)
        assert rank(images) == rank(inverse) == rank(dual) == 8 and lin(images, x) == 64
        assert {lin(images, v) for v in range(256) if not T[x][v]} == G.span(F.W)
        assert all(lin(inverse, lin(images, v)) == lin(images, lin(inverse, v)) == v for v in range(256))
        for v, i in product(range(256), range(8)):
            assert par(lin(dual, v), images[i]) == par(v, 1 << i)
            dc += 1
        for i, j, k in product(range(8), repeat=3):
            assert tr(images[i], images[j], images[k]) == tr(1 << i, 1 << j, 1 << k)
            tc += 1
    assert centers == actual_centers == {r['actual_semisimple_center'] for r in leaf['all28_actual_input_inverse_and_full_covector_transports']}
    assert d['all6_whole_original_family_permutations'] == [list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for abc in product(F.U, repeat=3):
            assert tr(*(abc[i] for i in p)) == tr(*abc)
            mc += 1
    assert tc == d['actual_trace_transport_coefficients'] == 14336
    assert dc == d['full_covector_dual_pairings'] == 57344
    assert mc == d['actual_whole_mode_symmetry_coefficients'] == 3072
    assert d['all_original_P_full_lifts_zero_repeated_products_and_shared_lambda_retained']
    assert d['no_H7_count_specific_tensor_negative_applied_at_H8']
    assert d['complete_precise_mu1_H8_original_factor_exclusion']
    assert (d['precise_mu1_inside_H_lower_bound'], d['precise_mu1_original_G_upper_bound'], d['precise_mu1_fixed_other_C_point_lower_bound']) == (9, 4, 10)
    assert d['other_C_lower10_uses_only_nonzero_P_and_H_at_least9_after_new_exclusion']
    assert d['selected_own_B_point_lower_bound'] is None and not d['both_opposite_individual_point_lower10_claim']
    assert not d['MAX10_or_zero_mu_or_whole_mu1_or_general_SEM13_claim']
    assert d['formal_pending'] and not d['production_admitted'] and d['global_rank_claim'] is None and d['extension_field_rank_claim'] is None
    for path, h in pins.items():
        assert sha(ROOT / path) == h, path
    assert sha(__file__) == own
    out = dict(status='INDEPENDENT_COMPLETE_PRECISE_WHOLE_H8_SAME_ORIGINAL_COMPOSITION_PASS',
               audit_source_sha256=own, subject_source_sha256=SOURCE, subject_data_sha256=DATA,
               mathematical_specification_sha256=SPEC, primary_receipt_sha256=PRIMARY,
               authenticated_file_pins=pins, authenticated_unique_file_count=len(pins),
               dependency_JSON_vertices=len(adjacency), dependency_edges=sum(len(v) for v in adjacency.values()),
               same_original_eight_column_rank_controls=40, unique_original_leaf_rank_pair=[5, 3],
               actual_AH_S5_domains=len(seen), literal_actual_AH_leaf_coefficients=cells,
               actual_AH_S5_image_dimension_census=dict(census), separate_full_CG_kernel_R3_domains=len(got_R),
               separate_actual_joint_middle_coefficients=capacity_cells, positive_actual_middle_three_minors=2667,
               separate_full_CG_kernel_joint_middle_rank_census=dict(kc), late_exact_full_CG_interface_controls=late,
               all31_original_P_words_and39897_exact_leaf_role_maps=True, exact_original_role_stream_sha256=digest.hexdigest(),
               original_lower_H_frontier_controls=70, frontier_route_census=dict(fc),
               full_original_H_lower_bound=9, full_original_G_upper_bound=4, fixed_other_C_point_lower_bound=10,
               selected_own_point_unrestricted=True, no_both_opposite_individual10_or_MAX10_claim=True,
               trace_transport_coefficients=tc, full_covector_dual_pairings=dc, whole_family_symmetry_coefficients=mc,
               AH_candidate_space_not_identified_with_CG_common_kernel=True,
               no_H7_count_specific_negative_at_H8_or_premature_full_CG_rank5_assumption=True,
               prior_H8_leaf_and_small_first_and_capacity_reviews_disclosed=True,
               no_constituent_primary_or_independent_verifier_or_compiler_solver_replayed=True,
               no_protected_process_descriptor_or_proof_stream_operation=True, all_frozen_bytes_preserved=True,
               formal_pending=True, production_admitted=False, whole_mu1_or_general_SEM13_excluded=False,
               global_rank_claim=None, extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
