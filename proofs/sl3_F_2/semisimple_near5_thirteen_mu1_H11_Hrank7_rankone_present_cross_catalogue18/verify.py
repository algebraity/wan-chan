"""Clean original H11/AH7 rank-one-present catalogue and j7 obstruction.

Both complete mathematical reviews preceded this source. No exploratory
source/result or negative predecessor implementation is imported or run.
The j6 output is positive and minimal only, never original AH or a negative.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
import hashlib
import importlib.util
import json
import sys
import time

HERE = Path(__file__).resolve().parent
PINNED_LOCAL = {'arithmetic.py': 'b489769b34323c517f89849af6468c410d0f504850d6e4376ae79dcf52ef98b7', 'linear.py': '5ec9235218e5dafb54cccd09ee21964e8fdfba0e827849a4aa4c5f56455e2dd8', 'dependency_graph.py': '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79', 'cross_geometry.py': '0ecf500537d726ca3aecf98c91a57c67a27f20d8879a1f8e9725f92364755779', 'actual_maps.py': 'd8daf19969ba62a53d6b17c93df42a934608f0171c30b63808817163ce494c1d', 'membership.py': '851154a014623b77d98884d5c27adfe2e9b85a3d3a14aff2aa4df01756d97561', 'original_residual.py': '798a0802af01733c2a003db7b27eed795a98c40491e64105f302a73b00d5031f', 'provenance.py': 'aec301e0400585bb8fa12b4fd8ab5f4cd6803d8a09036521b7b3443f05ecc3b5'}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def compute():
    expected = {'arithmetic.py', 'linear.py', 'dependency_graph.py', 'cross_geometry.py',
                'actual_maps.py', 'membership.py', 'original_residual.py', 'provenance.py'}
    assert set(PINNED_LOCAL) == expected
    for name, anchor in PINNED_LOCAL.items():
        assert sha(HERE/name) == anchor, name
    A = load('present_literal_arithmetic', HERE/'arithmetic.py')
    L = load('present_positive_linear', HERE/'linear.py')
    G = load('present_literal_cross_geometry', HERE/'cross_geometry.py')
    M = load('present_actual_physical_maps', HERE/'actual_maps.py')
    C = load('present_coefficient_membership', HERE/'membership.py')
    O = load('present_original_residual', HERE/'original_residual.py')
    P = load('present_completed_provenance', HERE/'provenance.py')
    pins, instances, graph, formal_history = P.authenticate(PINNED_LOCAL)
    matrices, primitive, T, gram = A.actual()
    sems = [v for v in range(1, 256) if A.mul(matrices[v], matrices[v]) == matrices[v]]
    assert len(sems) == 28 and L.rank(gram) == 8
    slices, radicals = O.point_geometry(A, L, matrices, T, instances)
    spaces, domains, internal, capacity = G.catalogue(L, T)
    stabilizers, normalizations = M.construct(A, L, T, primitive, sems)
    orbits, representatives = G.orbit_cover(L, T, domains, internal, stabilizers)
    systems, models, low, zero_kernels = [], [], [], Counter()
    proper_by_j, full_by_j, surj_by_Q = Counter(), Counter(), Counter()
    row_masks = operator_count = 0
    for qi in representatives:
        domain = domains[qi]
        j = len(domain['L_basis'])
        for bs in internal[qi]['multisets']:
            certificate, surjections = C.membership(L, domain, bs)
            ii = len(systems)
            certificate.update(interface_index=ii, actual_domain_index=qi)
            systems.append(certificate)
            if certificate['route'] == 'POSITIVE_PROPER_IMAGE':
                proper_by_j[j] += 1
                row_masks += len(certificate['all_j_positive_membership_row_XOR_masks'])
                continue
            full_by_j[j] += 1
            zero_kernels[len(certificate['full_pointwise_zero_operator_kernel'])] += 1
            operator_count += certificate['all_induced_operators']
            assert surjections
            surj_by_Q[tuple(domain['Q_nonzero'])] += len(surjections)
            if j == 6:
                assert set(domain['Q_nonzero']) == {1, 4, 5}
                assert len(certificate['full_pointwise_zero_operator_kernel']) == 6
                first_kernel = L.kernel([sum(((v >> k) & 1) << i
                                            for i, v in enumerate(domain['actual_first_images']))
                                         for k in range(24)], 8)
                assert set(L.span(first_kernel)) == {0, 64, 128, 192}
                low.append(dict(interface_index=ii, actual_domain_index=qi,
                                actual_Q_basis=domain['Q_basis'],
                                minimal_B_occurrences=list(bs),
                                actual_cross_first_kernel=first_kernel,
                                all_surjective_operators=surjections,
                                all_original_first_lambda_lifts_are_still_required=True,
                                no_original_AH_or_full_CG_rank_inference=True))
                continue
            assert j == 7
            for op in surjections:
                AH, first_rows = C.recover_AH(L, domain, bs, certificate['original_D_basis'], op)
                model = dict(model_index=len(models), interface_index=ii,
                             operator_binary_word=op['operator_binary_word'],
                             actual_domain_index=qi, full_original_AH=AH,
                             original_BH_occurrences=list(bs),
                             all8_full_original_first_rows=first_rows)
                bad = O.radical_failure(L, AH, radicals)
                if bad is not None:
                    model.update(route='H_RADICAL_FAILURE', positive_H_radical_witness=bad)
                else:
                    model.update(route='J7_SAME_ORIGINAL_G_IMPOSSIBLE',
                                 same_G_residual=O.same_G(L, T, AH, bs, domain, radicals, slices))
                models.append(model)
    assert len(systems) == 17078
    assert proper_by_j == {6: 75, 7: 16729} and full_by_j == {6: 9, 7: 265}
    assert row_masks == 117553 and operator_count == 264800
    assert zero_kernels == {6: 267, 12: 7}
    assert surj_by_Q == {(1, 4, 5): 36, (1, 162, 163): 198,
                         (2, 16, 18): 7592, (2, 32, 34): 4512}
    assert len(low) == 9 and sum(len(r['all_surjective_operators']) for r in low) == 36
    routes = Counter(r['route'] for r in models)
    assert len(models) == 12302 and routes == {'H_RADICAL_FAILURE': 9424,
                                             'J7_SAME_ORIGINAL_G_IMPOSSIBLE': 2878}
    residuals = [m for m in models if m['route'] == 'J7_SAME_ORIGINAL_G_IMPOSSIBLE']
    assert sum(r['same_G_residual']['complete_original_factor_domain'] for r in residuals) == 5482590
    route_by_Q = Counter((tuple(domains[r['actual_domain_index']]['Q_nonzero']), r['route']) for r in models)
    assert route_by_Q == {((1, 162, 163), 'H_RADICAL_FAILURE'): 48,
                          ((1, 162, 163), 'J7_SAME_ORIGINAL_G_IMPOSSIBLE'): 150,
                          ((2, 16, 18), 'H_RADICAL_FAILURE'): 5760,
                          ((2, 16, 18), 'J7_SAME_ORIGINAL_G_IMPOSSIBLE'): 1832,
                          ((2, 32, 34), 'H_RADICAL_FAILURE'): 3616,
                          ((2, 32, 34), 'J7_SAME_ORIGINAL_G_IMPOSSIBLE'): 896}
    bindings = M.bind_sources(L, T, domains, normalizations, models, radicals, slices)
    original_supports = []
    for p in range(1, 32):
        for hh in combinations(range(5, 18), 11):
            gg = sorted(set(range(5, 18))-set(hh))
            order = list(range(5))+list(hh)+gg
            swapped = order[:16]+order[:15:-1]
            assert sorted(order) == sorted(swapped) == list(range(18))
            assert swapped[:16] == order[:16] and swapped[16:] == order[16:][::-1]
            original_supports.append([p, list(hh), gg, order, swapped])
    assert len(original_supports) == 2418
    counts = dict(all_actual_Q2=2667, rankone_present_Q2=847, rankone_free_controls=1820,
                  all65_middle_capacities_per_present_Q=True,
                  positive_quotient_capacity_minors=847*65,
                  complete_physical_minimal_multisets=119371,
                  physical_j6_multisets=192, physical_j7_multisets=119179,
                  complete_capacity_recursion_nodes=capacity['recursive_nodes'],
                  actual_x_fixing_tensor_maps=12, actual_Q_orbits=105,
                  representative_membership_systems=17078,
                  proper_image_systems=16804, proper_image_row_XOR_masks=117553,
                  full_operator_quotient_systems=274, zero_operator_kernel6_cases=267,
                  zero_operator_kernel12_cases=7, all_induced_operators=264800,
                  all_surjective_operators=12338, positive_j6_minimal_supports=9,
                  positive_j6_surjective_operators=36, original_j7_AH_models=12302,
                  positive_H_radical_failures=9424, fresh_residual_rank2_models=2878,
                  all_original_G_product_domains=5482590,
                  explicit_admissible_G_product_checks=sum(m['same_G_residual']['explicit_admissible_product_checks']
                                                           for m in residuals),
                  no_two_permissible_G_directions=2878,
                  original_P_H11_G2_support_maps=2418, ordered_G_support_maps=4836,
                  physical_SEM_source_normalizations=28, physical_present_Q_incidences=23716,
                  stabilizer_tensor_coefficients=6144, stabilizer_full_covector_pairings=24576,
                  source_tensor_coefficients=14336, source_full_covector_pairings=57344,
                  whole_family_mode_coefficients=3072,
                  declared_JSON_vertices=graph['data_nodes'], declared_edges=graph['all_edges'],
                  declared_immutable_file_pins=graph['unique_file_pins'])
    out = dict(scope='Original precise binary I5/H11/G2 mu1, fullAH7/BH4, any containingQ with rank-one-present actual cross.',
               field='F2', source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, local_positive_source_pins=PINNED_LOCAL,
               declared_dependency_graph=graph, completed_interface_semantics=formal_history,
               literal_matrix_basis=A.BM, trace_Gram_rows=gram,
               all512_actual_tensor_coefficients=primitive,
               all255_literal_slice_geometries=slices, all49_actual_SEM_FLAG_radicals=radicals,
               all65_middle_subspaces_and_exact_quotients=spaces,
               all2667_actual_cross_domains=domains, actual_domain_census=capacity['census'],
               all12_actual_x_fixing_maps=stabilizers, all105_exact_actual_Q_orbits=orbits,
               all17078_membership_certificates=systems, all12302_original_j7_models=models,
               positive_j6_nine_minimal_supports_and36_operators=low,
               all28_actual_source_normalizations=normalizations,
               all28_same_original_physical_bindings=bindings,
               all2418_original_P_H_G_whole_slot_maps=original_supports,
               exact_counts=counts, any_containing_Q_allowed_before_residual=True,
               full_CG_rank_two_is_never_an_initial_hypothesis=True,
               j6_output_is_positive_minimal_catalogue_only=True,
               j7_rankone_present_containing_Q_obstruction=True,
               noncommon_zero_operator_gauges_retained=True,
               original_invisible_middle_third_and_outside_lifts_unfixed=True,
               arbitrary_GL4_tensor_symmetry_or_independent_factor_sorting_used=False,
               rankfree_H10_AH6_selectedB_FLAG_no5_negative_used=False,
               exploratory_or_other_negative_implementation_executed=False,
               whole_H11_H12_H13_actual_Lean_production_claim=False,
               certified_interval=[18, 19])
    assert json.loads(json.dumps(out)) == out
    return out


if __name__ == '__main__':
    started = time.monotonic()
    data = compute()
    encoded = json.dumps(data, indent=2)+'\n'
    assert json.loads(encoded) == data
    (HERE/'data.json').write_text(encoded)
    receipt = dict(status='FRESH_ORIGINAL_H11_AH7_RANKONE_PRESENT_CATALOGUE_J7_OBSTRUCTION_PASS',
                   source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
                   data_sha256=sha(HERE/'data.json'), exact_counts=data['exact_counts'],
                   j7_rankone_present_containing_Q_only=True,
                   j6_positive_minimal_catalogue_only=True,
                   whole_H11_or_actual_Lean_or_production_claim=False,
                   seconds=time.monotonic()-started)
    (HERE/'verification.json').write_text(json.dumps(receipt, indent=2)+'\n')
    print(json.dumps(receipt, indent=2))
