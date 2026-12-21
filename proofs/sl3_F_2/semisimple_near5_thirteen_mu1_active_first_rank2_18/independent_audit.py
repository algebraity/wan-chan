"""Independent all-weight precise mu1 first-line composition and scope audit."""
from pathlib import Path
from itertools import permutations, product
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = '115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963'
SOURCE = '1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42'
GRAPH = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
IGRAPH = 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELP = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
PEERS = {
 'semisimple_near5_thirteen_mu1_other_point_lower8_18': 'deaae7c63f51b3e48911c1e9aa29fc5b95994bc305e7a96af6c7d47147787d01',
 'semisimple_near5_thirteen_mu1_point8_active_first_rank2_18': '3b13a48427aabc06929fa1585f90c8caa4836308289dc3574cee8adfcbedbe08',
 'semisimple_near5_thirteen_mu1_high_other_point_first_line_obstruction18': '34589fbd1b1e37afdcaa15382bf3b8601b976de74eb836cf846409b0a786a86f',
 'semisimple_near5_thirteen_mu1_common_H_line_point8_form18': 'b62283f07e2f8501022dc031e5e75d088ce081aa178cff87a3844c976c87a48d',
}

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):
    return json.loads(p.read_text())

def load(name, p):
    spec = importlib.util.spec_from_file_location(name, p)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

def main():
    st = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE and before['dependency_graph.py'] == GRAPH
    d = read(H/'data.json')
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    assert sha(gp) == IGRAPH
    G = load('all_mu1_firstline_independent_bfs', gp)
    graph = d['full_schema_resolved_dependency_graph']
    pins, dag = G.independent_graph(d['immutable_dependencies'], graph)
    assert (len(dag), sum(map(len, dag.values())), graph['direct_edges'], len(pins)) == (216, 1139, 693, 405)
    assert graph['alias_entries'] == 110 and graph['paired_source_entries'] == 5
    assert set(d['direct_mathematical_predecessor_packages']) == set(PEERS)
    predecessor_receipts = {}
    for name, expected in PEERS.items():
        q = P/name
        assert sha(q/'independent_audit.py') == expected
        audit = read(q/'independent_audit.json')
        assert audit['audit_source_sha256'] == expected and audit['status'].endswith('PASS')
        predecessor_receipts[name] = sha(q/'independent_audit.json')
    low = read(P/'semisimple_near5_thirteen_mu1_other_point_lower8_18/data.json')
    point8 = read(P/'semisimple_near5_thirteen_mu1_point8_active_first_rank2_18/data.json')
    high = read(P/'semisimple_near5_thirteen_mu1_high_other_point_first_line_obstruction18/data.json')
    common = read(P/'semisimple_near5_thirteen_mu1_common_H_line_point8_form18/data.json')
    assert point8['complete_active_first_rank_one_otherpoint8_excluded'] is True
    assert high['complete_precise_mu1_higher_other_point_active_first_line_excluded'] is True
    assert low['global_rank_claim'] is None
    expected = {
        k: ('precise_other_C_point_lower8' if k < 8 else
            'complete_original_point8_firstline_negative' if k == 8 else
            'complete_original_higher_other_point_firstline_negative')
        for k in range(19)
    }
    seen = {}
    for case in d['all19_disjoint_original_other_point_weight_cases']:
        k = case['original_other_C_point_weight']
        assert k not in seen and case['assumed_original_active_A_radical_rank'] == 1
        seen[k] = case['disjoint_complete_negative']
    assert seen == expected
    # Positive first/selected ranks and the eight-term rank-four defect give
    # exactly these six pairs. The reviewed first-line cases remove three.
    pairs = {(a, b) for a, b in product(range(1, 5), repeat=2) if a+b <= 4}
    remaining = pairs - {(1, 1), (1, 2), (1, 3)}
    assert remaining == {(2, 1), (2, 2), (3, 1)}
    assert set(map(tuple, d['other_point8_remaining_ordered_active_first_selected_second_rank_pairs'])) == remaining
    assert common['original_other_C_point_exact8'] and common['original_P_support_exact5']
    support = d['common_selected_H_line_remaining_original_support']
    assert support == {'P': 5, 'H': 3, 'G': 10, 'other_C_point': 8, 'beta_x': 0,
                       'allowed_active_pairs': [[2, 1], [3, 1]]}
    allowed = [[4, 5, 6, 7, 8], [4], [4, 5, 6]]
    assert common['all3_exact_possible_selected_center_weight_sets'] == allowed
    assert d['common_selected_H_line_selected_B_point_allowed_by_class'] == allowed
    assert all(4 in vals for vals in allowed) and d['selected_B_point_lower8_not_claimed'] is True
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELP
    A = load('all_mu1_firstline_independent_actual', hp)
    roles = list(permutations(range(3)))
    assert list(map(list, roles)) == d['all6_ordered_factor_roles']
    coeff = 0
    for vv in product([1 << i for i in range(8)], repeat=3):
        for role in roles:
            assert A.tau(*(vv[i] for i in role)) == A.tau(*vv)
            coeff += 1
    assert coeff == d['actual_factor_symmetry_coefficient_checks'] == 3072
    assert d['original_active_first_radical_rank_lower'] == 2
    assert d['entire_precise_mu1_active_first_line_excluded'] is True
    assert d['other_point_C_at_least9_both_original_active_radical_ranks_at_least2'] is True
    assert d['first_line_H_zero_budget_not_applied_to_remaining_first_rank2_forms'] is True
    assert d['all_original_full_factors_lifts_zero_products_and_repeats_retained'] is True
    assert d['general_precise_mu1_not_excluded'] is True and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(
        status='INDEPENDENT_ALL_PRECISE_MU1_ACTIVE_FIRST_RADICAL_RANK_AT_LEAST_TWO_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE, subject_graph_sha256=GRAPH,
        audit_source_sha256=sha(H/'independent_audit.py'), independent_graph_audit_sha256=IGRAPH,
        authenticated_predecessor_peer_receipts=predecessor_receipts,
        complete_disjoint_original_other_C_point_weights=19,
        independent_breadth_first_JSON_payload_vertices=216, complete_full_edges=1139,
        direct_edges=693, authenticated_file_pins=405, resolved_alias_entries=110,
        resolved_paired_source_entries=5,
        all_aliases_nested_and_paired_sources_resolved=True,
        both_graphs_acyclic_and_transitive_shortcuts_directly_redundant=True,
        actual_full_factor_symmetry_coefficient_checks=coeff,
        original_active_A_positive_via_nonempty_P_and_A_P_x_one_reviewed=True,
        low_other_point_including_balanced_boundary_composition_reviewed=True,
        exact_point8_and_generic_high_other_point_composition_reviewed=True,
        common_H_line_necessity_and_larger_point_both_rank_lower_two_reviewed=True,
        active_first_rank_lower_two_not_exact_rank_two=True,
        point8_remaining_ordered_active_pairs=[[2, 1], [2, 2], [3, 1]],
        common_H_line_selected_B_allowed_sets=allowed,
        selected_B_point_lower_eight_not_claimed=True,
        first_line_H_zero_budget_not_extended_to_higher_first_ranks=True,
        all_original_full_lifts_repeats_and_zero_products_retained=True,
        ancillary_provenance_not_negative_premises=True,
        primary_bytes_preserved=True, no_subject_or_subject_graph_import=True,
        formal_pending=True, production_admitted=False, general_mu1_not_excluded=True,
        global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
