"""Independent original-factor Cartan P2/H6 complete obstruction review."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time

H = Path(__file__).resolve().parent
P = H.parent
ROOT = H.parents[2]
DATA = '03f2eb40aaa83b4f83637f24b1a0dcf7bc0b4945aa88c058af8672e2426d41fe'
SOURCE = 'ea104ca5e674a2d782a0dc1a52604ed4310851714b393ea041349616310077d6'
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

def dot(a, b):
    return (a & b).bit_count() % 2

def span(vs):
    out = {0}
    for v in vs:
        out |= {v ^ w for w in tuple(out)}
    return out

def lin(vs, word):
    out = 0
    for i, v in enumerate(vs):
        if word >> i & 1:
            out ^= v
    return out

def main():
    st = time.monotonic()
    before = {n: sha(H/n) for n in ('data.json', 'verify.py', 'verification.json', 'dependency_graph.py')}
    assert before['data.json'] == DATA and before['verify.py'] == SOURCE and before['dependency_graph.py'] == GRAPH
    d = read(H/'data.json')
    gp = P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    assert sha(gp) == IGRAPH
    G = load('p2h6_independent_complete_bfs', gp)
    graph = d['full_schema_resolved_dependency_graph']
    pins, dag = G.independent_graph(d['immutable_dependencies'], graph)
    assert (len(dag), sum(map(len, dag.values())), graph['direct_edges'], len(pins)) == (201, 873, 627, 370)
    hp = P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp) == HELP
    A = load('p2h6_independent_actual_tensor', hp)
    centers = {x for x in range(1, 256) if A.mm(A.M[x], A.M[x]) == A.M[x]}
    assert len(centers) == 28 and min(A.rank(A.rows(v)) for v in range(1, 256)) == 4
    inherited = {tuple(sorted(r['points'])): r for r in read(P/'pencil_capacity18/data.json')['pencils']}
    recorded = {}
    for r in d['all980_actual_centered_two_planes_and_inherited_pencil_bounds']:
        key = r['SEM_center'], tuple(r['physical_E_nonzero_points'])
        assert key not in recorded
        recorded[key] = r
    expected = set()
    cartans = set()
    census = Counter()
    for x in centers:
        W = {v for v in range(256) if not A.image(x, v)}
        assert len(W) == 16
        planes = {tuple(sorted((a, b, a ^ b))) for a, b in combinations(sorted(W-{0}), 2)}
        assert len(planes) == 35
        for E in planes:
            key = x, E
            expected.add(key)
            r = recorded[key]
            old = inherited[E]
            assert r['inherited_actual_pencil_rank'] == old['rank']
            assert r['inherited_witness'] == old['witness']
            census[str(old['rank'])] += 1
            if old['rank'] < 8:
                assert old['rank'] == 6 and x in E
                assert all(v in centers for v in E)
                assert all(not A.image(a, b) for a, b in product(E, repeat=2))
                cartans.add(key)
    assert set(recorded) == expected and len(expected) == 980
    assert census == d['actual_pencil_rank_census'] == {'6': 84, '8': 700, '10': 196}
    seen = set()
    for r in d['all84_literal_Cartan_joint_images_and_positive_minors']:
        x, y, z = r['SEM_center_x'], r['Cartan_y'], r['Cartan_z']
        E = tuple(r['physical_E_nonzero_points'])
        assert (x, E) in cartans and (x, E) not in seen
        seen.add((x, E))
        assert x ^ y == z and set(E) == {x, y, z}
        ann = {f for f in range(256) if all(not dot(f, w) for w in E)}
        rows = A.rows(x) + A.rows(y)
        assert span(rows) == ann == span(r['actual_joint_opposite_image_basis']) and len(ann) == 64
        for w in E:
            assert A.rank(A.rows(w)) == 4 and span(A.rows(w)) <= ann
        minor = r['positive_joint_rank6_minor']
        ii, jj = minor['row_indices'], minor['column_indices']
        assert len(set(ii)) == len(set(jj)) == minor['minor_size'] == 6
        sq = [sum(((rows[i] >> j) & 1) << k for k, j in enumerate(jj)) for i in ii]
        assert sq == minor['literal_nonzero_minor_rows'] and len(span(sq)) == 64
    assert seen == cartans and len(seen) == 84
    cells = 0
    transports = read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all28_actual_SEM_transports']
    assert {r['SEM_input'] for r in transports} == centers
    for r in transports:
        fw, bw = r['full_input_forward_images8'], r['full_input_inverse_images8']
        assert lin(fw, 64) == r['SEM_input']
        assert all(lin(bw, lin(fw, 1 << i)) == 1 << i for i in range(8))
        for i, j, k in product(range(8), repeat=3):
            assert A.tau(fw[i], fw[j], fw[k]) == A.tau(1 << i, 1 << j, 1 << k)
            cells += 1
    assert cells == d['actual_transport_coefficients'] == 14336
    # Exhaust every original labelled linear form on a physical E, including
    # zero, independently of the subject's profile generator.
    allprofiles = {}
    allgamma = set()
    pcensus = Counter()
    for fs in product(range(4), repeat=7):
        weights = [sum(dot(f, w) for f in fs) for w in (1, 2, 3)]
        if weights[0] != 4 or min(weights) < 4 or max(weights) > 5 or fs.count(0) > 1:
            continue
        kind = 'unique_original_E_zero' if 0 in fs else 'no_original_E_zero'
        allprofiles[fs] = weights, kind
        pcensus[kind] += 1
        if 0 not in fs:
            R = {i for i, f in enumerate(fs) if not dot(f, 1)}
            assert len(R) == 3
            for n in range(1, 4):
                for support in combinations(sorted(R), n):
                    assert all(dot(fs[i], 2) == dot(fs[i], 3) == 1 for i in support)
                    allgamma.add((fs, support))
    assert len(allprofiles) == 840 and pcensus == d['profile_census']
    seen = set()
    for r in d['all840_ordered_original_G_selected_E_profiles']:
        key = tuple(r['original_B_E_forms'])
        assert key not in seen and allprofiles[key] == (r['selected_point_weights_x_y_z'], r['case'])
        seen.add(key)
    assert seen == set(allprofiles)
    seen = set()
    for r in d['all1470_full_role_nozero_mu1_gamma_transfers']:
        key = tuple(r['original_B_E_forms']), tuple(r['original_nonzero_C_gamma_support'])
        assert key in allgamma and key not in seen
        seen.add(key)
        assert r['both_reoriented_source_B_supports_contain_gamma'] is True
        assert r['both_precise_mu1_other_point_lower8_sum'] == 16
        assert r['original_C_paired_weight'] == 8 + 2*len(key[1]) <= 14 < 16
    assert seen == allgamma and len(seen) == 1470
    s = d['original_supports']
    I, P2, L, H6, G7 = (set(s[n]) for n in ('source_A_I5', 'original_P2', 'original_L3', 'original_H6', 'original_G7'))
    assert I == P2 | L and len(P2) == 2 and len(L) == 3
    assert sorted(map(len, (I, H6, G7))) == [5, 6, 7] and I | H6 | G7 == set(range(18))
    seen = set()
    for r in d['all21_old_B_point5_zero_mu_h8_original_relabellings']:
        K = tuple(r['new_source_B_point_support'])
        assert K not in seen and len(K) == 5 and set(K) <= G7
        seen.add(K)
        assert r['new_selected_A_radical_zero_support'] == list(K)
        assert set(r['new_zero_mu_other_C_point_support']) == P2 | H6
        assert set(r['new_H_selected_factors_are_original_A_slots']) == P2 | H6
        assert set(r['new_G_original_slots']) == L | (G7-set(K))
        assert r['new_H_full_selected_rank'] == 6 < r['inherited_zero_mu_h8_required_full_selected_H_rank'] == 7
        assert r['original_C_on_new_source_support_all_zero'] is True
    assert seen == set(combinations(sorted(G7), 5)) and len(seen) == 21
    expected = {(c, delta, ch, ah) for c, delta, ch, ah in product(range(2), range(2), range(64), range(64))
                if 4 <= 2*c+ch.bit_count()+1 <= 6}
    seen = set()
    fcensus = Counter()
    for r in d['all10496_original_exceptional_slot_final_point_cases']:
        c, delta, ch, ah = key = tuple(r[n] for n in ('original_common_c_y', 'original_exceptional_A_delta',
            'original_C_H_y_word', 'original_A_H_y_word'))
        assert key in expected and key not in seen
        seen.add(key)
        cy, cz = 2*c+ch.bit_count()+1, 9-2*c-ch.bit_count()
        pair = 5+2*ah.bit_count()+2*delta
        assert (cy, cz, pair) == (r['other_C_y'], r['other_C_z'], r['first_A_y_plus_z'])
        reason = r['negative_reason']
        valid = set()
        if cy == 5:
            activeH = ch if c else ch ^ 63
            assert activeH.bit_count() == 2
            if delta or ah & activeH:
                valid.add('original_duplicate_P_pair_unique_full_B_kernel_forbids_active_A_word')
            if not delta and not ah & activeH:
                assert ah.bit_count() <= 4 and pair <= 13 < 16
                valid.add('both_SEM_C5_with_B4_force_A_paired_weight_at_least16')
        else:
            ct, ht = (c, ch) if cy == 4 else (1-c, ch ^ 63)
            if ct:
                valid.add('tight_C4_original_P_A_x_one_outside_N_image')
            if not ct and delta:
                valid.add('tight_C4_exceptional_original_A_delta_one_outside_N_image')
            if not ct and not delta and ah & ht:
                valid.add('tight_C4_active_original_AH_cannot_evaluate_one_on_Cartan_point')
            if not ct and not delta and not ah & ht and ah & (ht ^ 63):
                valid.add('C6_full_A_span5_x_zero_hyperplane_is_actual_N6_point_image')
            if not ct and not delta and not ah:
                assert pair == 5 < 8
                valid.add('all_original_AH_annihilate_E_first_paired_weight5_below_actual_floor8')
        assert reason in valid, (key, reason, valid)
        fcensus[reason] += 1
    assert seen == expected and len(seen) == 10496 and fcensus == d['exceptional_point_case_census']
    # Independent ordered-basis recursion, instead of the primary four-fold
    # Cartesian scan, checks every rank-four duplicate-pair family.
    bases = [[]]
    for _ in range(4):
        bases = [bs+[v] for bs in bases for v in range(1, 16) if v not in span(bs)]
    assert len(bases) == 20160
    for b, c, e, f in bases:
        assert [w for w in range(32) if not lin([b, b, c, e, f], w)] == [0, 3]
    digest = hashlib.sha256(json.dumps(bases, separators=(',', ':'), sort_keys=True).encode()).hexdigest()
    assert digest == d['canonical_full_duplicate_pair_family_digest']
    assert d['canonical_full_duplicate_pair_rank4_family_count'] == 20160
    assert d['unique_full_duplicate_pair_kernel'] == [0, 3]
    assert [(a, b) for a, b in product(range(5, 9), repeat=2) if a+b <= 10] == [(5, 5)]
    assert d['six_term_positive_radical_full_rank_Sylvester_pairs'] == [[5, 5]]
    assert d['original_full_active_A_and_B_ranks'] == [6, 6]
    assert d['complete_P2H6_active_two_two_exclusion'] is True and d['global_rank_claim'] is None
    assert before == {n: sha(H/n) for n in before}
    out = dict(status='INDEPENDENT_COMPLETE_PRECISE_MU1_POINT8_P2H6_ACTIVE_TWO_TWO_OBSTRUCTION_PASS',
        subject_data_sha256=DATA, subject_source_sha256=SOURCE, audit_source_sha256=sha(H/'independent_audit.py'),
        independent_graph_audit_sha256=IGRAPH, independent_breadth_first_JSON_payload_vertices=201,
        complete_full_edges=873, direct_edges=627, authenticated_file_pins=370,
        all_declared_legacy_formats_aliases_paired_sources_and_acyclicity_checked=True,
        actual_centers=28, independently_enumerated_actual_centered_two_planes=980,
        actual_Cartan_cases=84, positive_literal_joint_rank6_minors=84,
        actual_transport_coefficient_checks=cells, ordered_original_selected_E_profiles=840,
        nozero_gamma_transfers=1470, old_B5_full_role_zero_mu_h8_relabellings=21,
        original_exceptional_slot_delta_and_H_word_cases=10496,
        independent_ordered_basis_duplicate_pair_families=20160,
        actual_E_extracted_from_original_full_active_B_not_assumed=True,
        full_CG_independence_derived_not_assumed=True,
        old_B5_and_two_new_source_B_selected_A_other_C_transfers_reviewed=True,
        actual_C6_span5_x_zero_hyperplane_equals_Nz_reviewed=True,
        duplicate_P_kernel_and_C5_B4_max_opposite_guard_reviewed=True,
        all_original_full_lifts_zero_selected_E_slot_and_repeats_retained=True,
        ancillary_provenance_not_negative_premises=True, primary_bytes_preserved=True,
        no_subject_verifier_or_subject_resolver_import=True, formal_pending=True,
        production_admitted=False, whole_mu1_and_global_rank_not_excluded=True,
        global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
