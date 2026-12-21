"""Independent actual full-middle embedding and original pair-form review."""
from pathlib import Path
from itertools import product
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = 'b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9'
SOURCE = 'c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'
GRAPH = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
IGRAPH = 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELP = 'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):
    return json.loads(p.read_text())

def load(name, p):
    s = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m

def span(vs):
    out = {0}
    for v in vs:
        out |= {v ^ w for w in tuple(out)}
    return out

def dot(a, b):
    return (a & b).bit_count() % 2

def lin(vs, word):
    v = 0
    for i, q in enumerate(vs):
        if word >> i & 1:
            v ^= q
    return v

def pair(a, c):
    return (c if a & 1 else 0) ^ ((c << 3) if a & 2 else 0)

def main():
    st = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE and before['dependency_graph.py'] == GRAPH
    d = read(H/'data.json')
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    assert sha(gp) == IGRAPH
    G = load('p3h5_pair_independent_bfs', gp)
    graph = d['full_schema_resolved_dependency_graph']
    pins, dag = G.independent_graph(d['immutable_dependencies'], graph)
    assert (len(dag), sum(map(len, dag.values())), graph['direct_edges'], len(pins)) == (219, 1147, 701, 413)
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELP
    A = load('p3h5_pair_independent_actual', hp)
    base = read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
    generic = read(P/'alternating_2x3x3_rankone_extensions_F2/data.json')
    for directory, peer in (
        ('semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18', '29920c761d8253627684f3f2358259c36fe66f2b46527c40fdc50c485caea875'),
        ('alternating_2x3x3_rankone_extensions_F2', '360d6fd24abb4f3efa0949801b269b02fc2779726c53c151144418a7208608fe')):
        assert sha(P/directory/'independent_audit.py') == peer
        assert read(P/directory/'independent_audit.json')['audit_source_sha256'] == peer
    K = span([32, 4, 10])
    admissible = {e['representative_extra_matrix']: e for e in generic['complete_four_dimensional_extensions']
                  if e['rankone_span_dimension'] == 4}
    assert set(admissible) == {2, 3, 18}
    domains = d['all3_complete_original_projected_pair_domains']
    assert len(domains) == 3
    seen = set()
    factor_pairs = 0
    for r in domains:
        rep = r['extension_extra_representative']
        assert rep in admissible and rep not in seen
        seen.add(rep)
        S = set(r['full_pair_space'])
        assert S == set(admissible[rep]['full_space'])
        f = r['functional_defining_unique_original_full_BG_kernel']
        assert {p for p in S if not dot(f, p)} == K
        expected = {(a, c) for a, c in product(range(4), range(8)) if pair(a, c) in S}
        got = {}
        for p in r['all18_original_projected_factor_pairs_including11_zero_products']:
            a, c = p['original_A_U_coordinates'], p['original_C_W_coordinates']
            assert (a, c) not in got and (a, c) in expected
            got[a, c] = p
            assert p['original_pair_product'] == pair(a, c)
            assert p['original_full_BG_relation_bit'] == dot(f, pair(a, c))
        assert set(got) == expected and len(got) == 18
        zero_pairs = {(a, c) for a, c in expected if not pair(a, c)}
        assert zero_pairs == {(a, c) for a, c in product(range(4), range(8)) if not a or not c}
        assert len(zero_pairs) == 11
        assert len({pair(a, c) for a, c in expected if pair(a, c)}) == 7
        masks = [1, 16, 27]
        vanishing = [g for g in masks if all(not dot(g, p) for p in S)]
        assert len(vanishing) == 2 and len(span(vanishing)) == 4
        assert {g for g in range(64) if all(not dot(g, p) for p in S)} == span(vanishing)
        assert vanishing == r['two_independent_identically_zero_original_self_evaluation_masks']
        nonzero = next(g for g in masks if g not in vanishing)
        assert nonzero == r['remaining_self_evaluation_mask_defining_same_unique_full_BG_kernel']
        assert all(dot(nonzero, p) == dot(f, p) for p in S)
        for a, c in product(range(4), range(8)):
            assert dot(1, pair(a, c)) == dot(a, 1)*dot(c, 1)
            assert dot(16, pair(a, c)) == dot(a, 2)*dot(c, 2)
            assert dot(27, pair(a, c)) == dot(a, 3)*dot(c, 3)
        assert r['original_first_w_bit_free'] is True and r['all_original_full_N_lifts_free'] is True
        factor_pairs += len(got)
    assert seen == {2, 3, 18} and factor_pairs == 54
    transports = {r['SEM_center']: r for r in base['all28_actual_simultaneous_transports']}
    crosses = {r['original_H_beta_W_coordinates']: r for r in base['all7_actual_cross_ordinary_rank4_positive_classifications']}
    records = d['all196_actual_physical_coordinate_cases']
    assert len(records) == 196
    expected_keys = set(product(transports, crosses))
    seen = set()
    basis_bits = 0
    full_vectors = 0
    for r in records:
        x = r['SEM_center_x']
        beta = r['original_H_beta_W_coordinates_at_canonical_center']
        assert (x, beta) in expected_keys and (x, beta) not in seen
        seen.add((x, beta))
        fw = transports[x]['full_input_forward_images8']
        canonical = crosses[beta]['effective_U_mod_x_basis']
        u, v = r['physical_U_mod_x_basis']
        assert [u, v] == [lin(fw, q) for q in canonical]
        assert r['physical_W_mod_x_basis'][:2] == [u, v]
        w = r['physical_W_mod_x_basis'][2]
        W = {z for z in range(256) if not A.image(x, z)}
        assert span([x, u, v, w]) == W and len(W) == 16 and len(span([x, u, v])) == 8
        h = r['full_actual_middle_embedding_columns']
        assert h == [A.image(v, w), A.image(w, u), A.image(u, v)] and len(span(h)) == 8
        assert r['literal_effective_pair_image_basis'] == [32, 4, 10]
        assert r['self_evaluation_mask_physical_inputs'] == {'1': u, '16': v, '27': u ^ v}
        for a, c in product(range(8), range(16)):
            ap, cp = a >> 1, c >> 1
            coeff = int(bool(ap & 2) and bool(cp & 4))
            coeff |= int(bool(ap & 1) and bool(cp & 4)) << 1
            coeff |= (int(bool(ap & 1) and bool(cp & 2)) ^ int(bool(ap & 2) and bool(cp & 1))) << 2
            assert A.image(lin([x, u, v], a), lin([x, u, v, w], c)) == lin(h, coeff)
            full_vectors += 1
        pair_rows = []
        for j in range(8):
            pair_rows.append(sum(A.tau(q, 1 << j, z) << (3*i+k)
                                 for i, q in enumerate([u, v]) for k, z in enumerate([u, v, w])))
        assert span(pair_rows) == K
        for a, c, j in product([x, u, v], [x, u, v, w], range(8)):
            av = 0 if a == x else 1 if a == u else 2
            cv = 0 if c == x else 1 if c == u else 2 if c == v else 4
            b = pair(av, cv)
            expected_vector = lin(h, int(bool(b & 32)) | (int(bool(b & 4)) << 1) |
                                  (int(bool(b & 2)) ^ int(bool(b & 8))) << 2)
            assert A.tau(a, 1 << j, c) == (expected_vector >> j & 1)
            basis_bits += 1
    assert seen == expected_keys and basis_bits == d['actual_full_middle_coefficient_checks'] == 18816
    assert full_vectors == 25088
    assert d['exact_full_original_BG_kernel_word_is_functional_of_original_pair_products'] is True
    assert d['original_kernel_nonzero_and_weight_at_least2_from_nonzero_full_B_factors'] is True
    assert d['all8_original_slots_ordered_retained'] is True and d['projected_pair_form_complete'] is True
    assert d['branch_excluded'] is False and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_ACTUAL_POINT8_P3H5_TWO_TWO_ORIGINAL_G_PAIR_FORM_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE, audit_source_sha256=sha(H/'independent_audit.py'),
        independent_graph_audit_sha256=IGRAPH, authenticated_file_pins=413,
        independent_breadth_first_JSON_payload_vertices=219, complete_full_edges=1147, direct_edges=701,
        complete_actual_center_beta_coordinate_cases=196, literal_actual_basis_coefficients=18816,
        additional_full_actual_opposite_input_covector_checks=25088,
        full_middle_embeddings_independent_and_actual_pair_image_exact_K=True,
        complete_projected_factor_domains=3, total_projected_factor_pairs=54,
        zero_product_factor_pairs_retained_per_domain=11,
        both_zero_orientations_free_first_w_bit_and_full_N_lifts_retained=True,
        intrinsic_self_masks_1_16_27_checked_on_all_projected_factors=True,
        two_vanishing_masks_span_full_annihilator_and_third_is_original_kernel_functional=True,
        same_full_original_BG_kernel_weight_at_least2_from_selected_nonzero_not_global_minimality=True,
        original_rank7_and_generic_classification_physical_bridge_reviewed=True,
        original_eight_slots_repeats_and_zero_products_retained=True,
        primary_bytes_preserved=True, no_subject_verifier_or_subject_resolver_import=True,
        formal_pending=True, production_admitted=False, complete_branch_not_excluded=True,
        global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
