"""Separate whole-H7 same-original rank, physical-domain and support composition."""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import hashlib, importlib.util, json, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
SOURCE = '4a45aa5c4e5ed5e88e66ec83cb439586dcb201d0ca62f48fd68297fe2f072045'
DATA = '625357c027bb374c9d45b86dcfbaa59ebb32797b8a8b2034752a670f2714b9fa'
SPEC = '0a842aba5f49d364f7fa5083860c2a36e8a560a045e1535da01c77c716a57341'
PRIMARY = '3a7a61e046934b8f50a60b03f3a933b855407d7624cb3d35b206db4dbf33e538'
B2 = 'semisimple_near5_thirteen_mu1_H7_middle_rank2_obstruction18'
B3 = 'semisimple_near5_thirteen_mu1_H7_Hrank4_middle_rank3_obstruction18'
H6 = 'semisimple_near5_thirteen_mu1_H6_complete_obstruction18'
SMALL = 'semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18'
COMMON = 'semisimple_near5_thirteen_mu1_common_H_line_obstruction18'


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''): h.update(b)
    return h.hexdigest()


def load(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s); s.loader.exec_module(m)
    return m


def main():
    start = time.monotonic(); own = sha(__file__); pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins: assert pins[path] == wanted, path
        else:
            assert sha(ROOT / path) == wanted, path
            pins[path] = wanted
    for name, h in [('verify.py', SOURCE), ('data.json', DATA), ('README.md', SPEC), ('verification.json', PRIMARY)]:
        pin((HERE / name).relative_to(ROOT), h)
    ordinary_path = Path('results/sl3_F_2') / HERE.name / 'ordinary_replay.json'
    pin(ordinary_path, 'b44c66b8c6d5164e70ab8e70a6d44673c29d9ef5b53909a3e077ff97c039a710')
    ordinary = json.loads((ROOT / ordinary_path).read_text())
    assert ordinary['complete_frozen_payload_equality'] and ordinary['historical_primary_receipt_preserved_byte_identical']
    d = json.loads((HERE / 'data.json').read_text())
    assert d['source_sha256'] == SOURCE and d['mathematical_specification_sha256'] == SPEC
    helper = P / 'semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18/independent_geometry.py'
    matrix_helper = P / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    graph_helper = P / 'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    for path, h in [(helper, '202c12aaaf38c5a5fef6184dc190785d452b943d577b321225d1872cd354da90'),
                    (matrix_helper, 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e'),
                    (graph_helper, 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')]:
        pin(path.relative_to(ROOT), h)
    inherited, adjacency = load('wholeH7_separate_full_graph', graph_helper).independent_graph(
        d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    for path, h in inherited.items(): pin(path, h)
    F = load('wholeH7_separate_high_pivot_geometry', helper)
    G, T = F.G, F.T
    par, rank, lin = G.parity, G.rank, G.linear
    def key(space): return tuple(sorted(G.span(space)))
    def tr(a, b, c): return par(T[a][b], c)
    def stream(h, value): h.update(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()+b'\n')
    inputs = {name: json.loads((P / name / 'data.json').read_text()) for name in [SMALL, COMMON, H6, B2, B3]}
    assert d['mathematical_predecessor_packages'] == [SMALL, COMMON, H6, B2, B3]
    for name in inputs:
        r = json.loads((P / name / 'independent_audit.json').read_text())
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == inputs[name]['source_sha256']
        assert r.get('subject_data_sha256', r.get('data_sha256')) == sha(P / name / 'data.json')
    small, common, h6, b2, b3 = [inputs[name] for name in [SMALL, COMMON, H6, B2, B3]]
    assert small['precise_mu1_G_at_most7_full_AH_rank_lower'] == 4
    assert common['original_selected_active_radical_rank_lower'] == 2 and common['precise_mu1_other_C_point_lower_bound'] == 9
    assert common['selected_own_B_point_unrestricted']
    assert h6['complete_precise_mu1_H6_original_factor_exclusion'] and h6['precise_mu1_inside_H_lower_bound'] == 7
    assert b2['complete_precise_mu1_H7_middle_rank2_excluded'] and not b2['whole_H7_or_general_mu1_excluded']
    assert b2['whole_H6_frontier_used_only_at_exact_new_precise_mu1_orientation'] and b2['MAX9_used_only_as_maximum_and_conditional_selection']
    assert b2['no_27_pattern_or_fullN_experimental_catalogue_premise']
    assert b3['complete_precise_mu1_H7_AH4_BHW3_excluded'] and b3['negative_mathematical_predecessors'] == []
    assert b3['independent_G6_hypothesis_derived_after_complete_dependent_prefix']
    assert b3['all_full_first_shifts_middle_N_lifts_and_full_third_readouts_retained']
    assert not b3['whole_H7_composition_or_global_rank_claim']
    positive = b3['immutable_unconditional_geometry_sources']
    assert len(positive) == 4 and positive == d['B3_positive_only_custom_schema_sources_explicitly_in_standard_graph_seed']
    for path, h in positive.items():
        assert d['immutable_dependencies'][path] == h and pins[path] == h

    # Exact rank cover on the same seven original H coordinates.
    routes = {(s, b): (B2 if b == 2 else B3) for s in range(8) for b in range(5)
              if s >= 4 and b >= 2 and s+b <= 7}
    assert routes == {(4, 2): B2, (4, 3): B3, (5, 2): B2}
    tradeoffs = {(r['full_original_AH_rank'], r['original_BH_W_rank']): r['exact_original_factor_route']
                 for r in d['all40_same_original_seven_slot_rank_routes']}
    assert set(tradeoffs) == set(product(range(8), range(5)))
    for (s, b), reason in tradeoffs.items():
        expected = 'PRIOR_FULL_FIRST_H_LOWER4' if s < 4 else 'PRIOR_SELECTED_H_RESTRICTION_LOWER2' if b < 2 else 'SAME_SEVEN_ORIGINAL_COLUMNS_ZERO_SLICE' if s+b > 7 else routes[s, b]
        assert reason == expected
    assert {(r['full_original_AH_rank'], r['original_BH_W_rank']): r['exact_original_factor_route']
            for r in d['all3_complete_same_original_H7_rank_pair_routes']} == routes
    assert Counter(routes.values()) == d['exact_leaf_rank_route_census'] == {B2: 2, B3: 1}

    # Independent high-pivot physical S4 domain, literal same-leaf matching.
    records = {key(r['full_original_S_basis']): r for r in d['all11811_same_original_AH4_physical_domains_and_B3_literal_matches']}
    leaf = {key(r['full_original_AH_S_basis']): r for r in b3['all11811_actual_original_S4_domains']}
    seen, census, coefficients = set(), Counter(), 0
    wb = [1, 4, 64, 128]
    for S in F.planes4():
        sk = key(S); assert sk not in seen; seen.add(sk)
        r, q = records[sk], leaf[sk]
        ab = r['physical_AnnS_mod_x_basis']
        assert len(ab) == rank(ab) == 3 and G.span([64]+ab) == G.ann(S)
        cols = F.columns(ab, wb)
        assert cols == r['all8_same_actual_full_third_slice_matrices'] == q['all8_actual_full_third_slice_matrices']
        assert q['physical_AnnS_mod_x_basis'] == ab and q['actual_S4_index'] == r['exact_B3_original_domain_index']
        j = rank(cols); assert j == r['actual_J_dimension'] == q['actual_J_dimension']
        different_first = F.descending(G.ann(S), [64])[1:]
        assert rank(F.columns(different_first, G.W)) == j
        census[str(j)] += 1; coefficients += 96
    assert seen == set(records) == set(leaf) and len(seen) == 11811
    assert dict(census) == d['complete_actual_S4_image_census'] == {'3': 1, '4': 29, '5': 312, '6': 1479, '7': 9990}
    assert coefficients == d['matched_actual_B3_interface_coefficients'] == 1133856

    # The B2 interface is checked at actual points, not just by C(v)=5 counts.
    W = set(G.span(wb))
    plane_keys = {tuple(sorted((0, u, v, u ^ v))) for u in W-{0} for v in W-{0, u}}
    stored_planes = {key(r['physical_E_basis']) for r in b2['all35_physical_middle_kernel_planes_and_pencil_bounds']}
    assert stored_planes == plane_keys and len(plane_keys) == 35
    cartan_cells = 0
    for cart in b2['all3_actual_Cartan_planes_point_images_actions_and_positive_coefficients']:
        E = G.span(cart['physical_E_basis'])
        for q in cart['all3_actual_point_images_and_positive_four_minors']:
            v = q['actual_semisimple_point']; rows = [T[v][1 << i] for i in range(8)]
            assert rows == q['actual_full_matrix_rows'] and rank(rows) == 4
            assert E <= G.ann(rows) and G.span(rows) == G.span(q['actual_full_image_basis'])
            cartan_cells += 64
        for q in cart['both_actual_rank_two_W_actions']:
            rows = [sum(tr(1 << i, w, q['actual_noncentral_Cartan_point']) << j for j, w in enumerate(wb)) for i in range(8)]
            assert rows == q['actual_V_by_W_matrix_rows'] and rank(rows) == 2
            cartan_cells += 32
        zeros = [tr(e, 1 << i, f) for e, i, f in product(cart['physical_E_basis'], range(8), cart['physical_E_basis'])]
        assert zeros == cart['all32_actual_abelian_E_by_V_by_E_zero_coefficients'] and not any(zeros)
        cartan_cells += 32
    assert cartan_cells == d['matched_actual_B2_Cartan_point_action_and_zero_block_coefficients'] == 864
    I, H, Gslots = set(range(5)), set(range(5, 12)), set(range(12, 18))
    near = {(tuple(r['original_R']), r['original_H_A_v_word']): r for r in b2['all546_exact_original_C5_mu1_support_role_maps']}
    expected_near = set()
    for rr in combinations(range(5, 12), 2):
        R = set(rr); K = H-R; rm = sum(1 << (i-5) for i in R)
        for hw in range(128):
            if hw & rm != rm or (hw & (127 ^ rm)).bit_count() < 2: continue
            rk = rr, hw; expected_near.add(rk); q = near[rk]
            assert q['original_I_A_v_word'] == 31 and q['new_family_permutation'] == [2, 1, 0]
            assert [q['new_source_old_family'], q['new_selected_old_family'], q['new_other_old_family']] == ['C', 'B', 'A']
            assert q['original_K'] == q['original_new_I'] == sorted(K) and q['original_new_J'] == sorted(I | R | Gslots)
            assert q['original_new_H'] == sorted(I | R) and q['original_new_G'] == sorted(Gslots)
            assert q['exact_new_mu'] == 1 and q['exact_new_inside_H_count'] == 7 and q['same_full_original_A_K_rank'] == 5
            kw = sum(((hw >> (i-5)) & 1) << j for j, i in enumerate(sorted(K)))
            assert q['exact_new_nonzero_kernel_word'] == kw and kw.bit_count() >= 2
            assert q['full_original_B_relation_coefficient_word'] == rm
    assert set(near) == expected_near and len(near) == 546

    # All original support maps and all three rank-pair roles.
    b2_support = {(r['original_P_word'], tuple(r['original_H'])): r['canonical_to_original_slot_map'] for r in b2['all53196_original_P_H7_support_maps']}
    b3_support = {(r['original_P_word'], tuple(r['original_H'])): r['canonical_to_original_whole_slot_order'] for r in b3['all53196_original_P_H7_G6_support_maps']}
    supports = {(r['original_P_word'], tuple(r['original_H'])): r for r in d['all53196_original_P_H7_G6_support_maps']}
    allH = list(combinations(range(5, 18), 7)); expected_supports = set(product(range(1, 32), allH))
    assert set(supports) == set(b2_support) == set(b3_support) == expected_supports and len(expected_supports) == 53196
    digest, roles = hashlib.sha256(), 0
    for p in range(1, 32):
        for hh in allH:
            gs = set(range(5, 18))-set(hh); r = supports[p, hh]
            order = list(range(5))+list(hh)+sorted(gs)
            assert order == r['canonical_to_original_whole_slot_map'] == b2_support[p, hh] == b3_support[p, hh]
            assert r['original_G'] == sorted(gs) and len(gs) == 6 and len(set(order)) == 18
            for (s, b), leaf_name in sorted(routes.items()):
                assert set(order[:5]) == I and set(order[5:12]) == set(hh) and set(order[12:]) == gs
                stream(digest, [p, list(hh), sorted(gs), s, b, leaf_name, [0, 1, 2]])
                roles += 1
    assert roles == d['all159588_exact_same_original_rank_pair_leaf_role_matches'] == 159588
    assert digest.hexdigest() == d['exact_original_leaf_role_stream_sha256']
    circuits = {r['original_P_word']: r for r in d['all31_same_original_outside_kernel_calibrations']}
    leaf2_circuits = {r['original_nonzero_P_word']: r for r in b2['all31_full_original_outside_P_circuit_and_E_cancellation_controls']}
    leaf3_circuits = {r['original_P_word']: r for r in b3['all31_original_P_full_selected_column_calibrations']}
    assert set(circuits) == set(leaf2_circuits) == set(leaf3_circuits) == set(range(1, 32))
    for word, r in circuits.items():
        cols = r['full_original_B_I']
        assert rank(cols) == 4 and {v for v in range(32) if lin(cols, v) == 0} == {0, word}
        assert r['unique_kernel_words'] == [0, word]
        assert cols == leaf2_circuits[word]['original_full_B_I'] == leaf3_circuits[word]['full_original_selected_outside_columns']

    frontier = {(r['original_P_weight'], r['original_inside_H_count']): r for r in d['all70_exact_lower_H_and_new_H_at_least8_frontier_cases']}
    assert set(frontier) == set(product(range(1, 6), range(14)))
    fc = Counter()
    for (p, h), r in frontier.items():
        reason = 'PRIOR_OTHER_C_LOWER9' if p+h < 9 else 'PRIOR_PRECISE_H_AT_LEAST7' if h < 7 else 'NEW_COMPLETE_H7_EXCLUSION' if h == 7 else 'RETAINED_H_AT_LEAST8'
        assert r['exact_other_C_point'] == p+h and r['original_G_count'] == 13-h and r['exact_original_frontier_route'] == reason
        fc[reason] += 1
    assert dict(fc) == d['exact_lower_H_and_frontier_case_census'] == {'PRIOR_OTHER_C_LOWER9': 30, 'PRIOR_PRECISE_H_AT_LEAST7': 6, 'NEW_COMPLETE_H7_EXCLUSION': 4, 'RETAINED_H_AT_LEAST8': 30}
    assert frontier[1, 8]['exact_other_C_point'] == 9 and frontier[1, 8]['exact_original_frontier_route'] == 'RETAINED_H_AT_LEAST8'

    def matrix(v):
        return (((v>>6)&1, v&1, (v>>1)&1), ((v>>2)&1, ((v>>6)^(v>>7))&1, (v>>3)&1), ((v>>4)&1, (v>>5)&1, (v>>7)&1))
    centers = {v for v in range(1, 256) if G.multiply(matrix(v), matrix(v)) == matrix(v) and rank(T[v]) == 4}
    trans = d['all28_actual_input_inverse_and_full_covector_transports']
    assert len(trans) == len(centers) == 28 and {r['original_actual_SEM_center'] for r in trans} == centers
    tc = dc = mc = 0
    for r in trans:
        x, a, inv, dual = [r[k] for k in ['original_actual_SEM_center', 'physical_input_images', 'inverse_input_images', 'full_covector_images']]
        assert rank(a) == rank(inv) == 8 and lin(a, x) == 64
        assert all(lin(inv, lin(a, v)) == v for v in range(256))
        assert {lin(a, v) for v in range(256) if not T[x][v]} == W
        for i, j, k in product(range(8), repeat=3):
            assert tr(a[i], a[j], a[k]) == tr(1<<i, 1<<j, 1<<k); tc += 1
        for c, i in product(range(256), range(8)):
            assert par(lin(dual, c), a[i]) == par(c, 1<<i); dc += 1
    for perm in permutations(range(3)):
        for abc in product(G.UNITS, repeat=3):
            assert tr(*(abc[i] for i in perm)) == tr(*abc); mc += 1
    assert (tc, dc, mc) == (14336, 57344, 3072)
    assert d['complete_precise_mu1_H7_original_factor_exclusion'] and d['precise_mu1_inside_H_lower_bound'] == 8 and d['precise_mu1_original_G_upper_bound'] == 5
    assert d['no_independence_hypothesis_imposed_before_B3_complete_prefix'] and d['no_whole_H7_fact_used_inside_either_leaf']
    assert d['all_original_P_full_lifts_zero_and_repeated_restrictions_preserved']
    assert not d['new_other_C_point_lower10_claim'] and d['selected_own_B_point_lower_bound'] is None and not d['whole_mu1_or_zero_mu_or_general_SEM13_excluded']
    for path, h in pins.items(): assert sha(ROOT / path) == h, path
    assert sha(__file__) == own
    out = dict(status='SEPARATE_COMPLETE_PRECISE_MU1_WHOLE_H7_SAME_ORIGINAL_FACTOR_COMPOSITION_REVIEW_PASS',
               audit_source_sha256=own, subject_source_sha256=SOURCE, subject_data_sha256=DATA, subject_specification_sha256=SPEC,
               authenticated_unique_file_pins=len(pins), dependency_JSON_vertices=len(adjacency), dependency_edges=sum(map(len, adjacency.values())),
               all4_B3_positive_only_custom_schema_sources_in_standard_seed_authenticated=True,
               all40_same_seven_original_H_rank_controls_checked=True, exact_same_original_rank_routes={f'{s},{b}': name for (s, b), name in routes.items()},
               separate_high_pivot_actual_S4_domain=11811, literal_actual_B3_interface_coefficients=coefficients,
               actual_S4_image_rank_census=dict(census), literal_actual_B2_interface_coefficients=cartan_cells,
               all35_physical_B2_middle_planes_matched=True, exact_original_C_B_A_reciprocal_maps=len(near),
               all31_full_original_P_kernel_calibrations_checked=True, original_P_H7_support_maps=len(supports),
               exact_same_original_leaf_rank_role_maps=roles, exact_original_role_stream_sha256=digest.hexdigest(),
               all70_lower_H_frontier_controls=dict(fc), precise_mu1_inside_H_lower=8, precise_mu1_original_G_upper=5,
               no_other_C_lower10_or_selected_own_floor_added=True, actual_centers=28,
               trace_transport_coefficients=tc, full_dual_pairings=dc, whole_original_family_symmetry_coefficients=mc,
               provided_G_independence_only_derived_inside_B3_prefix=True, full_original_lifts_zeros_repetitions_and_every_P_retained=True,
               no_B2_or_B3_constituent_primary_or_independent_verifier_replayed=True,
               prior_B2_review_and_same_H_conceptual_contribution_disclosed=True,
               no_subject_helper_exporter_compiler_solver_or_protected_process_operation=True,
               complete_ordinary_payload_evidence_authenticated=True, all_frozen_bytes_preserved=True,
               formal_pending=True, production_admitted=False, whole_mu1_or_global_excluded=False,
               global_rank_claim=None, extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__': main()
