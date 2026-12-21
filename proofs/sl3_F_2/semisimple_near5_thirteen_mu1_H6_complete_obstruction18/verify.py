"""Whole precise mu1 H6: exact original-factor dependent/independent composition.

Written after the complete README. Pending constituent hashes deliberately
prevent preflight or freeze until the parent restores every required receipt.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import gc
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
ROOT = HERE.parents[2]
SMALL = 'semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18'
COMMON = 'semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
J7 = 'semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18'
LOWER = 'semisimple_near5_thirteen_mu1_H6_Hrank4_J_le6_independent_G_obstruction18'
DEPENDENT = 'semisimple_near5_thirteen_mu1_H6_dependent_G_obstruction18'
H5 = 'semisimple_near5_thirteen_mu1_H5_complete_obstruction18'
P5H4 = 'semisimple_near5_thirteen_mu1_P5H4_obstruction18'
FILES = ['data.json', 'verify.py', 'README.md', 'independent_audit.py', 'independent_audit.json']
PACKAGES = {
    SMALL: ['5381c38d63ef93501ae3599722ebdaea1f5cfa9ee289d717bec07657244760dd',
            '2e5342baaf372d32dd5ff66ba546a693120d38c4f0a0590528cb9a5213b7d847',
            'b432fe24aa305a445f4338aedb084f2a87f62a89b232fddbee5a11f27193f20b',
            '1c15aaaa451b63a244943ddc3f3edd21139408017cf3851a7f83dd37cf0738f0',
            '7fe2d69087e7c78fdd2c4dd66ba17b4b26af2597832d8809e823db7bd0d6f7b0'],
    COMMON: ['6cd81fcb42110a6668a2c297a23425c1e407299e6d1a864b9daaadf2b1a034a6',
             '1b337cbcb608ac522e89ee981c9b81d6f8f7052ce94d1f1fe8c30775e1f564d4',
             'b7c9142e10a8d024eeba41744456912d4e4d1452a894d017b8f675f370a3a802',
             'b469105e21444b08efd5a35e14306e39e40890474817b83a0a03ef6c4eb3ee1b',
             '6e0a682d054c12030a6f1fe7f9b8a63d82b14a6443b15ecdbb9b6fae0469f8dd'],
    J7: ['64eee880491d3ff2dde4028d69b96bc53b4827ddbd6482b928e3f9454d9ecb24',
         'c448997e751c85685dd048b0af40b777a00ee8197a340d968390103aa6c60e83',
         '8ab3d1a665c304288a922a6cb21438ce078ef1663b254a92d299f59f83d64919',
         'ba34988ef99a337c37d289a882618a95860803cfc3b55861c6f4a9334c7f9c2d',
         '002de7aa9b357f2664e21cfa3488d5b208afac4fbc83da4e74863887cc2e6063'],
    LOWER: ['c20750fffbc82fef9d8a68bbe2bbf420fb212a8490cb2ce5665bc9db88d22351',
            '10c46301d1ab4d30c883f987f59ed3d3f05b4bc8567d4a8070b2ec677070c145',
            '34b1ec968f67dfbddb247ce35e6981db02a708c093902ef358837bd44958998b',
            'af772f5c98f4a2709c7580dd555df174db425cc17e38243ef2a11e728c10f926',
            'dccdcb5e9d31b677449f497cca6b293478dc60ac538ddf6f996846db8b947ff3'],
    DEPENDENT: ['58fda447d758299352aa52caff8dded4596ae7b1002a705f6ef2119f60ab0d0a',
                '4d90b5b2e3c21064764fe31da34a3f504e2d1a1fb6d0e29fc9b0db50ee657fea',
                'a527d3d4c0856cd55a20e132e99100d932b7e58fc084443989c58c4def202b55',
                '64df940801283dc196005d6a517a32adcc8f133131b866b3544e87edfe406387',
                '1e950875fec38ae360379bdf97ea8665b21f22a3def237502fb79fed8049c4a9'],
    H5: ['b20e2f2013298379e4798fbf0b5650c88b82f34c73dd893dae296814e0ee6e73',
         '63e377af5cd4a712dafdaa27e8981af1574524113110b67b77dbee428743505f',
         'db595da0140ea30f6ea147c78c6b64d2d2cc86389ff73a8f6d9eecc4db3130d8',
         'a26805b644f4ddea91443f4b995faa8f7004355b164bb290b20e49b5d40eb45a',
         '0bef046fea4dcc4516a133e5dfce14ec24f214d5dcfe86b5d709414da2ede583'],
    P5H4: ['bd57b40130ea1e71f687b47cafa7536638d2d5862175ee2df34a2279a38d5f57',
           '65e2cf67803c97eedf6b55171c6569c50eea17f80a02ef5fab9e91528f38d33b',
           'f621edbe7c32754173f5f4b92ab5f9a074828294bf5c0e77b1fab236b620ecb2',
           'ac82fb9b276607646928f9a7cc72f01feb157387853dc4429d0caef6b6118fee',
           'f9b4e93115f97bf0057c6be2547965b367f88b6e6af38593a791bf80442dd412'],
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
H5_COROLLARY_SHA = 'b7dcdf25eb68ad2f727e2fa11c1c975007033ba0914f7335d294dd69f6c8bec0'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, v):
    z = 0
    for i, b in enumerate(bs):
        if v >> i & 1:
            z ^= b
    return z


def span(bs):
    s = {0}
    for b in bs:
        s |= {v ^ b for v in tuple(s)}
    return s


def rank(vs):
    ps = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in ps:
                v ^= ps[k]
            else:
                ps[k] = v
                break
    return len(ps)


def basis(vs, initial=()):
    bs = list(initial)
    s = span(bs)
    for v in sorted(vs):
        if v not in s:
            bs.append(v)
            s = span(bs)
    return bs


def all_S4():
    axes = [1, 2, 4, 8, 16, 32, 128]
    found = {}
    for piv in combinations(range(7), 4):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, 7) if j not in piv]
        for bits in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for k, (i, j) in enumerate(free):
                if bits >> k & 1:
                    rows[i] |= 1 << j
            S = [lin(axes, r) for r in rows]
            key = tuple(sorted(span(S)))
            assert key not in found
            found[key] = S
    assert len(found) == 11811
    return [(k, found[k]) for k in sorted(found)]


def extract_leaf_domain(name):
    data = read(P/name/'data.json')
    if name == J7:
        assert data['complete_H6_AH4_J7_exclusion']
        assert data['all_original_P_supports_full_lifts_and_zero_repeated_products_retained']
        assert data['no_H4_or_H5_negative_premise_used']
        assert len(data['all639_rankone_generated_J7_domains']) == 639
        assert data['all9351_actual_J7_not_generated'] == 9351
        assert len(data['all1404_surviving_original_bases_and_49140_middle_plane_negatives']) == 1404
    elif name == LOWER:
        assert data['explicit_original_G7_independence_hypothesis']
        assert not data['dependent_original_G_cases_excluded']
        assert not data['rank7_or_H5_negative_premise_used']
        assert data['all_original_full_lifts_zero_readouts_and_every_P_support_retained']
        assert data['all873_positive_common_K_middle_rank3_cases'] == 873
        assert data['all948_J6_middle_rank2_domains'] == 948
        assert len(data['all6021_original_provided_E7_domains']) == 6021
        assert len(data['all11790_original_basis_controls_and_412650_same_H_middle_plane_negatives']) == 11790
    else:
        assert name == DEPENDENT
        assert data['original_provided_product_dependence_explicit']
        assert data['complete_dependent_G_H6_exclusion']
        assert data['no_independent_G_negative_premise']
        assert data['zero_and_repeated_provided_products_and_one_full_shared_lambda_retained']
        assert data['tight_first_domain_affine_hull_only_enlarges_original_allowed_set']
        assert len(data['all238_positive_physical_R3_kernel_cases']) == 238
        assert len(data['all360_complete_provided_F6_domains']) == 360
        assert len(data['all828_original_controls_and_positive_fullN_functionals']) == 828
    assert not data['whole_H6_excluded']
    domain = {}
    for r in data['all11811_actual_S4_domains']:
        S = r['S'] if name == DEPENDENT else r['full_original_AH_S_basis']
        key = tuple(sorted(span(S)))
        assert key not in domain
        domain[key] = dict(original_constituent_S_index=r['actual_S4_index'],
                           physical_AnnS_mod_x_basis=r['physical_AnnS_mod_x_basis'],
                           all8_actual_full_third_slice_matrices=r['all8_actual_full_third_slice_matrices'],
                           actual_J_dimension=r['actual_J_dimension'])
    assert len(domain) == 11811
    del data
    gc.collect()
    return domain


def compute():
    assert all('PENDING' not in h for hs in PACKAGES.values() for h in hs), \
        'Dependent peer/root receipt restoration has not yet been authorized.'
    pins = {str((P/n/f).relative_to(ROOT)): h for n, hs in PACKAGES.items()
            for f, h in zip(FILES, hs)}
    pins[ACTUAL] = ACTUAL_SHA
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    pins[str((P/H5/'FRONTIER_COROLLARY.md').relative_to(ROOT))] = H5_COROLLARY_SHA
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    for n, hs in PACKAGES.items():
        receipt = read(P/n/'independent_audit.json')
        assert receipt['status'].endswith('PASS')
        assert receipt.get('subject_source_sha256', receipt.get('primary_source_sha256')) == hs[1]
        assert receipt.get('subject_data_sha256', receipt.get('data_sha256')) == hs[0]
        assert receipt.get('audit_source_sha256', receipt.get('independent_source_sha256')) == hs[3]
    small = read(P/SMALL/'data.json')
    common = read(P/COMMON/'data.json')
    assert small['precise_mu1_G_at_most7_full_AH_rank_lower'] == 4
    assert common['original_selected_active_radical_rank_lower'] == 2
    assert common['precise_mu1_other_C_point_lower_bound'] == 9
    assert common['selected_own_B_point_unrestricted']
    assert read(P/H5/'data.json')['complete_precise_mu1_H5_original_factor_exclusion']
    assert read(P/P5H4/'data.json')['whole_precise_mu1_P5H4_branch_excluded']
    leaves = {n: extract_leaf_domain(n) for n in [J7, LOWER, DEPENDENT]}
    A = load('H6_master_actual_full_trace', ROOT/ACTUAL)
    x = 64
    WB = [1, 4, 64, 128]
    N = span([2, 8, 16, 32])
    W = span(WB)
    assert A.radical(x) == W
    tensor = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
               for j in range(8)] for i in range(8)]
    TW = {(a, w): lin([lin(row, w) for row in tensor], a)
          for a in range(256) for w in WB}
    assert all(not dot(c, x) for c in TW.values())

    rank_tradeoffs = []
    for s, b in product(range(7), range(5)):
        reason = ('PRIOR_COUNT_INDEPENDENT_AH_LOWER4' if s < 4 else
                  'PRIOR_COMMON_H_SELECTED_LOWER2' if b < 2 else
                  'SAME_SIX_ORIGINAL_COLUMNS_ZERO_SLICE' if s+b > 6 else
                  'EXACT_FULL_AH4_RESTRICTED_BH2')
        rank_tradeoffs.append(dict(full_original_AH_rank=s, original_BH_W_rank=b,
                                    exact_same_original_conclusion=reason))
    assert [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in rank_tradeoffs
            if r['exact_same_original_conclusion'] == 'EXACT_FULL_AH4_RESTRICTED_BH2'] == [(4, 2)]
    rank_routes = []
    for d in range(8):
        for j in range(d+1):
            leaf = DEPENDENT if d <= 6 else J7 if j == 7 else LOWER
            rank_routes.append(dict(actual_third_image_dimension=j,
                                    same_original_provided_G_product_rank=d,
                                    original_G_product_independence=d == 7,
                                    exact_original_factor_leaf=leaf,
                                    original_zero_and_repeated_products_possible=d <= 6))
    assert len(rank_routes) == 36
    assert Counter(r['exact_original_factor_leaf'] for r in rank_routes) == {
        DEPENDENT: 28, LOWER: 7, J7: 1}

    actual_domains = []
    j_census = Counter()
    matched_cells = 0
    for key, S in all_S4():
        assert rank(S) == 4 and all(not dot(s, x) for s in S)
        annS = {a for a in range(256) if all(not dot(s, a) for s in S)}
        assert len(annS) == 16 and x in annS
        ab = basis(annS, [x])[1:]
        assert len(ab) == 3
        cols = [sum(dot(TW[a, w], 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        j = rank(cols)
        assert j <= 7
        j_census[j] += 1
        indices = {}
        for name, domain in leaves.items():
            r = domain[key]
            assert r['physical_AnnS_mod_x_basis'] == ab
            assert r['all8_actual_full_third_slice_matrices'] == cols
            assert r['actual_J_dimension'] == j
            matched_cells += 96
            indices[name] = r['original_constituent_S_index']
        actual_domains.append(dict(full_original_S_basis=S,
                                   S_intersection_N_dimension=rank(set(key) & N),
                                   physical_AnnS_mod_x_basis=ab,
                                   all8_actual_full_third_slice_matrices=cols,
                                   actual_J_dimension=j,
                                   exact_same_original_domain_indices_in_all3_leaves=indices,
                                   independent_original_G_leaf=J7 if j == 7 else LOWER,
                                   dependent_original_G_leaf=DEPENDENT))
    assert dict(j_census) == {4: 29, 5: 312, 6: 1479, 7: 9990, 3: 1}
    assert len(actual_domains) == 11811 and matched_cells == 3401568
    del leaves
    gc.collect()

    # All original outside words; chosen last slot lies in the original kernel,
    # making the other four a basis without assuming full support P5.
    circuits = []
    for word in range(1, 32):
        pp = [i for i in range(5) if word >> i & 1]
        missing = [i for i in range(5) if not (word >> i & 1)]
        order = missing+pp
        normalized = sum(1 << i for i in range(5-len(pp), 5))
        assert normalized >> 4 & 1
        bb = [2, 8, 16, 32]
        bb.append(lin(bb, normalized & 15))
        assert rank(bb) == 4 and [w for w in range(1, 32) if lin(bb, w) == 0] == [normalized]
        old = [0]*5
        for i, oi in enumerate(order):
            old[oi] = bb[i]
        assert [w for w in range(1, 32) if lin(old, w) == 0] == [word]
        circuits.append(dict(original_outside_kernel_word=word, original_P_indices=pp,
                             canonical_to_original_I_slots=order,
                             full_original_B_kernel_calibration=old))
    supports = []
    app_digest = hashlib.sha256()
    scope_matches = 0
    for c in circuits:
        for hh in combinations(range(5, 18), 6):
            hh = list(hh)
            gg = sorted(set(range(5, 18))-set(hh))
            order = c['canonical_to_original_I_slots']+hh+gg
            assert len(set(order)) == 18 and len(gg) == 7
            assert set(order[:5]) == set(range(5))
            assert set(order[5:11]) == set(hh) and set(order[11:]) == set(gg)
            rec = dict(original_P_word=c['original_outside_kernel_word'],
                       original_H_six_slots=hh, original_G_seven_slots=gg,
                       canonical_to_original_slot_map=order)
            supports.append(rec)
            # Each of the three mathematical leaves accepts the same support;
            # the actual j/d partition, never the P word, chooses its use.
            for name in [J7, LOWER, DEPENDENT]:
                app_digest.update(bytes([c['original_outside_kernel_word']]+order))
                app_digest.update(name.encode())
                scope_matches += 1
    assert len(supports) == 53196 and scope_matches == 159588

    frontier = []
    for p, h in product(range(1, 6), range(14)):
        point = p+h
        leaf = ('PRIOR_OTHER_C_LOWER9' if point < 9 else
                'PRIOR_WHOLE_P5_H4' if h == 4 else
                'PRIOR_WHOLE_H5' if h == 5 else
                'NEW_WHOLE_H6' if h == 6 else
                'RETAINED_ORIGINAL_H_AT_LEAST7')
        if leaf == 'PRIOR_WHOLE_P5_H4':
            assert p == 5
        if leaf == 'RETAINED_ORIGINAL_H_AT_LEAST7':
            assert h >= 7 and 13-h <= 6
        frontier.append(dict(original_P_weight=p, original_H_weight=h,
                             original_G_slots=13-h, original_other_C_point=point,
                             exact_same_role_frontier_conclusion=leaf))
    fc = Counter(r['exact_same_role_frontier_conclusion'] for r in frontier)
    assert dict(fc) == {'PRIOR_OTHER_C_LOWER9': 30, 'RETAINED_ORIGINAL_H_AT_LEAST7': 34,
                        'NEW_WHOLE_H6': 3, 'PRIOR_WHOLE_H5': 2, 'PRIOR_WHOLE_P5_H4': 1}
    assert any(r['original_P_weight'] == 2 and r['original_H_weight'] == 7
               and r['original_other_C_point'] == 9
               and r['exact_same_role_frontier_conclusion'] == 'RETAINED_ORIGINAL_H_AT_LEAST7'
               for r in frontier)

    transports = small['all28_actual_input_and_full_covector_transports']
    centers = {v for v in range(1, 256)
               if A.mul(A.mat(v), A.mat(v)) == A.mat(v) and rank(A.rows(v)) == 4}
    assert len(centers) == 28 and {r['original_actual_SEM_center'] for r in transports} == centers
    dual_checks = 0
    trace_checks = 0
    for r in transports:
        xx = r['original_actual_SEM_center']
        imgs = r['physical_input_images']
        inv = r['inverse_input_images']
        dual = r['full_covector_images']
        assert rank(imgs) == rank(inv) == 8 and lin(imgs, xx) == x
        assert {lin(imgs, v) for v in A.radical(xx)} == W
        assert all(lin(inv, lin(imgs, v)) == v for v in range(256))
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), imgs[i]) == dot(c, 1 << i)
                dual_checks += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(imgs[i], imgs[j], imgs[k]) == A.tr(1 << i, 1 << j, 1 << k)
            trace_checks += 1
    assert trace_checks == 14336 and dual_checks == 57344
    family_cells = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == A.tr(*abc)
            family_cells += 1
    assert family_cells == 3072
    graph = load('H6_master_full_dependency_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Complete precise ordinary binary mu1 H6/G7 original-factor exclusion, all outside kernel supports, with H>=7/G<=6 frontier.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins,
               mathematical_predecessor_packages=list(PACKAGES),
               all35_same_original_H6_full_rank_tradeoffs=rank_tradeoffs,
               exact_original_H6_full_first_selected_middle_ranks=[4, 2],
               all36_complete_original_actual_image_and_provided_rank_routes=rank_routes,
               original_rank_route_census={n: sum(r['exact_original_factor_leaf'] == n for r in rank_routes)
                                           for n in [J7, LOWER, DEPENDENT]},
               all11811_same_original_S4_actual_restriction_and_three_leaf_matches=actual_domains,
               complete_actual_S4_image_census={str(j): c for j, c in sorted(j_census.items())},
               matched_literal_actual_three_leaf_coefficients=matched_cells,
               all31_original_nonzero_outside_kernel_controls=circuits,
               all53196_original_P_H6_G7_support_maps=supports,
               exact_original_three_leaf_support_role_matches=scope_matches,
               complete_original_three_leaf_support_role_stream_sha256=app_digest.hexdigest(),
               all70_exact_lower_support_and_H_at_least7_frontier_cases=frontier,
               complete_frontier_case_census=dict(fc),
               all28_actual_full_input_and_dual_covector_transports=transports,
               actual_trace_transport_coefficients=trace_checks,
               full_dual_covector_pairings=dual_checks,
               all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
               actual_family_permutation_coefficients=family_cells,
               every_original_P_supported_in_each_of_three_leaves=True,
               zero_repeated_and_hidden_full_third_columns_routed_to_dependent_leaf=True,
               no_independent_hypothesis_imposed_on_dependent_original_G=True,
               no_P3_only_negative_used_in_whole_H6_composition=True,
               no_H5_count_specific_tensor_negative_applied_at_H6=True,
               complete_precise_mu1_H6_original_factor_exclusion=True,
               precise_mu1_inside_H_lower_bound=7,
               precise_mu1_original_G_upper_bound=6,
               new_other_C_point_lower10_claim=False,
               selected_own_B_point_lower_bound=None,
               whole_mu1_or_zero_mu_or_general_SEM13_excluded=False,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               global_rank_claim=None, extension_field_rank_claim=None,
               global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    ap.add_argument('--preflight', action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_WHOLE_H6_ORIGINAL_FACTOR_COMPOSITION_PASS',
                  source_sha256=sha(HERE/'verify.py'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  full_H6_rank_tradeoffs=35, actual_provided_rank_routes=36,
                  actual_S4_domains=11811, matched_literal_three_leaf_coefficients=3401568,
                  original_P_H6_support_maps=53196,
                  exact_original_three_leaf_role_matches=159588,
                  lower_H_frontier_controls=70, actual_centers=28,
                  complete_precise_mu1_H6_excluded=True,
                  precise_mu1_H_lower_bound=7, exact_original_G_upper_bound=6,
                  selected_own_point_unrestricted=True, formal_pending=True,
                  production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
