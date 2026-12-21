"""Fresh original H11/G2 calibration at full AH rank six.

The complete proof and two mathematical reviews preceded code. H10 count
negatives are not premises. Only pinned positive arithmetic/frame helpers
and a pure provenance walker are imported; no negative producer is run.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
O = ROOT/'results/sl3_F_2'
X, WB, NB = 64, [1, 4, 64, 128], [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]
BINDINGS = 'a7f34cc627776627bb58ef772a2966a4257dc047d4f63a48807fe1ce6d5b0753'
ARITHMETIC = 'b489769b34323c517f89849af6468c410d0f504850d6e4376ae79dcf52ef98b7'
POSITIVE = 'a4545f953a07d8d0076546654667dedd1105b6904e3e3d519da17a40f39d3057'
GRAPH = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
SEM13 = 'semisimple_minimal12_exclusion18'
SMALL = 'semisimple_near5_thirteen_zero_mu_small_support18'
ZERO8 = 'semisimple_near5_thirteen_zero_mu_point8_obstruction18'
ZERO9 = 'semisimple_near5_thirteen_zero_mu_point9_obstruction18'
MU1 = 'semisimple_near5_thirteen_mu1_H9_complete_obstruction18'
FORMAL = 'lean/sl3_F_2/flag_near5_exclusion18/'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_text())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def semantic(receipt):
    return {k: v for k, v in receipt.items() if k != 'seconds'}


def stream(hasher, value):
    hasher.update(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()+b'\n')


def authenticate():
    assert sha(HERE/'completed_inputs.json') == BINDINGS
    manifest = read(HERE/'completed_inputs.json')
    pins = dict(manifest['immutable_dependencies'])
    pins[str((HERE/'completed_inputs.json').relative_to(ROOT))] = BINDINGS
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    assert sha(HERE/'arithmetic.py') == ARITHMETIC
    assert sha(HERE/'positive_cartan_frames.py') == POSITIVE
    assert sha(HERE/'dependency_graph.py') == GRAPH
    assert set(manifest['packages']) == {SEM13, SMALL, ZERO8, ZERO9, MU1}
    assert manifest['positive_arithmetic_source_history_only']['H10_negative_conclusion_used'] is False
    children, gates = {}, []
    for name, anchors in manifest['packages'].items():
        home, result = P/name, O/name
        data, primary, peer = (read(home/f) for f in ['data.json', 'verification.json', 'independent_audit.json'])
        parent = read(result/'parent_audit.json')
        assert primary['status'].endswith('PASS') and peer['status'].endswith('PASS')
        assert primary['data_sha256'] == anchors['data_sha256']
        assert primary.get('source_sha256', primary.get('verifier_sha256')) == anchors['source_sha256']
        assert peer.get('subject_data_sha256', peer.get('data_sha256')) == anchors['data_sha256']
        assert peer.get('subject_source_sha256', peer.get('primary_source_sha256')) == anchors['source_sha256']
        assert peer.get('audit_source_sha256', peer.get('independent_source_sha256')) == anchors['peer_source_sha256']
        assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        if anchors['parent_schema'] == 'legacy_embedded_primary_and_independent':
            assert parent['mathematical_argument_read_and_reviewed']
            assert parent['frozen_receipts_preserved'] and parent['semantic_receipts_unchanged']
            assert semantic(parent['primary']) == semantic(primary)
            assert semantic(parent['independent']) == semantic(peer)
            for filename, expected in parent['pins'].items():
                assert pins[str((home/filename).relative_to(ROOT))] == expected
        else:
            assert anchors['parent_schema'] == 'explicit_runs'
            assert parent['historical_frozen_bytes_and_receipts_preserved']
            assert parent['full_primary_specification_source_helpers_and_peer_read']
            assert parent['full_mathematical_original_factor_scope_review_pass']
            assert len(parent['runs']) == 2 and all(r['complete_semantic_receipt_match'] for r in parent['runs'])
            for filename, expected in parent['frozen_pins'].items():
                assert pins[str((home/filename).relative_to(ROOT))] == expected
            ordinary = read(result/'ordinary_replay.json')
            assert ordinary['full_frozen_payload_regenerated_and_equal']
            assert ordinary['JSON_roundtrip_guard_passed']
            assert ordinary['historical_primary_verification_bytes_unchanged']
        gates.append(dict(completed_package=name, exact_source_sha256=anchors['source_sha256'],
                          exact_data_sha256=anchors['data_sha256'], exact_restored_parent_sha256=anchors['restored_parent_sha256'],
                          exact_historical_schema=anchors['parent_schema'], completed_semantic_gate_authenticated=True))
        children[name] = data
    sem = children[SEM13]
    assert len(sem['all84_ownSEM_live13_instances']) == 84
    assert sem['inherited_ordinary_SEM_restriction_lower'] == 12
    assert not sem['ordinary_SEM_restriction_rank13_claim'] and not sem['solver_result_used_as_premise']
    assert 'weights5,6,7 excluded' in children[SMALL]['scope']
    assert children[ZERO8]['complete_precise_zero_mu_otherC8_exclusion']
    assert children[ZERO8]['precise_zero_mu_other_C_point_lower_bound'] == 9
    assert 'exclude precise zero-mu Cx9' in children[ZERO9]['scope']
    assert children[MU1]['complete_precise_mu1_H9_original_factor_exclusion']
    assert children[MU1]['precise_mu1_inside_H_lower_bound'] == 10
    assert children[MU1]['selected_own_B_point_lower_bound'] is None
    formal = read(ROOT/(FORMAL+'actual_verification.json'))
    parent = read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    assert formal['status'] == 'ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert 'Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five' in formal['theorems']
    assert formal['formal_source_hashes'][FORMAL+'Main.lean'] == pins[FORMAL+'Main.lean']
    assert formal['axiom_count'] == len(parent['qualified_axioms']) == 74
    assert sorted(formal['qualified_axioms']) == sorted(parent['qualified_axioms'])
    assert formal['new_native_premises'] == parent['new_native_premises'] == 0
    assert parent['actual_no_FLAG_five_complete'] and parent['original_frozen_composition_receipt_preserved']
    main = (ROOT/(FORMAL+'Main.lean')).read_text()
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    graph = load('H11_positive_provenance_walker', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'] and graph['all_transitive_shortcuts_redundant'], graph['errors']
    return children, pins, gates, graph


def compute():
    children, pins, gates, graph = authenticate()
    A = load('arithmetic', HERE/'arithmetic.py')
    positive = load('H11_positive_original_Cartan_frames', HERE/'positive_cartan_frames.py').compute()
    matrices, primitive, T, gram = (positive[k] for k in ['matrices', 'primitive', 'table', 'gram'])
    sems, Nx, Wx, Ji = (positive[k] for k in ['semisimple_points', 'Nx', 'Wx', 'inverse_lifts'])
    dot, lin, basis, rank, span, ann = (getattr(A, k) for k in ['dot', 'lin', 'basis', 'rank', 'span', 'ann'])
    rows = [[T[v][u] for u in UNITS] for v in range(256)]
    ranks = [rank(r) for r in rows]
    flags = {v for v in range(1, 256) if A.mul(matrices[v], matrices[v]) == 0}
    assert len(flags) == 21 and all(ranks[v] == 4 for v in flags | set(sems))
    planes = positive['all127_actual_S6_planes']
    roles = positive['all6_ordered_Cartan_roles']
    frames = positive['all1512_original_BI_affine_CI_frames']
    roots = positive['all216_coupled_tight_G_pairs']
    odd = positive['odd_full_common_C_parameters']
    routes, noncomm, prefix_cells = Counter(), [], 0
    for rec in planes:
        v = min(set(rec['actual_E2_nonzero_points'])-{X})
        z, j = v ^ X, rec['actual_small_image_rank']
        assert rec['actual_small_full_outputs'] == [T[v][w] for w in WB]
        assert j == rank(rec['actual_small_full_outputs'])
        rec['positive_full_output_minor'] = A.positive_minor(rec['actual_small_full_outputs'], j)
        prefix_cells += 32
        if j > 2:
            route = 'ACTUAL_FULL_THIRD_IMAGE_RANK_EXCEEDS_TWO_ORIGINAL_G'
        elif rec.get('Cartan_two_active_G_target'):
            route = 'CARTAN_FRESH_ELEVEN_H_COUNT_ARGUMENT'
        elif [ranks[v], ranks[z]] == [6, 6]:
            route = 'REGULAR_REGULAR_POINT_FLOORS_12_EXCEED_ORIGINAL_ACTIVITY9'
        elif sorted([ranks[v], ranks[z]]) == [4, 6]:
            assert (v in flags) != (z in flags)
            route = 'FLAG_REGULAR_POINT_FLOORS_10_EXCEED_ORIGINAL_ACTIVITY9'
        else:
            s = v if v in sems else z
            f = s ^ X
            assert s in sems and f in flags and T[X][s] != 0
            Q, Ns = basis(T[s][w] for w in WB), basis(rows[s])
            assert len(Q) == 2 and set(span(Q)) <= set(span(Nx))
            assert rank(Nx+Ns) == 6 and rank(Ns) == 4
            actual_T_controls = []
            for c in odd:
                assert rank(Nx+[c]) == 5 and rank(Nx+Ns) > rank(Nx+[c])
                actual_T_controls.append(dict(original_full_common_C=c, full_T_basis=Nx+[c],
                                              actual_Ns_mod_Nx_dimension=2, full_T_mod_Nx_dimension=1))
            noncomm.append(dict(actual_SEM_s=s, actual_FLAG_f=f, full_actual_Q2_basis=Q,
                                full_actual_Ns_basis=Ns, full_Q_contained_in_Nx=True,
                                all128_actual_full_T_quotient_controls=actual_T_controls,
                                positive_Nx_plus_Ns_rank6_minor=A.positive_minor(basis(Nx+Ns), 6),
                                FLAG_five_uses_completed_original_source_A_theorem=True,
                                SEM5_FLAG4_uses_full_Ns_not_subset_T_contradiction=True))
            route = 'NONCOMMUTING_FLAG5_OR_FULL_Ns_QUOTIENT_CONTRADICTION'
        rec['exact_fresh_H11_original_factor_route'] = route
        rec['actual_non_source_point_ranks'] = [ranks[v], ranks[z]]
        routes[route] += 1
    assert prefix_cells == 4064 and len(noncomm) == 6
    assert routes == {'ACTUAL_FULL_THIRD_IMAGE_RANK_EXCEEDS_TWO_ORIGINAL_G': 114,
                      'CARTAN_FRESH_ELEVEN_H_COUNT_ARGUMENT': 3,
                      'REGULAR_REGULAR_POINT_FLOORS_12_EXCEED_ORIGINAL_ACTIVITY9': 1,
                      'FLAG_REGULAR_POINT_FLOORS_10_EXCEED_ORIGINAL_ACTIVITY9': 3,
                      'NONCOMMUTING_FLAG5_OR_FULL_Ns_QUOTIENT_CONTRADICTION': 6}

    # Reconstruct every new source-z full outside map using the SAME old
    # I_z and G columns. Shared affine C freedom cancels by the old P circuit.
    byroot = {}
    for r in roots:
        byroot.setdefault((r['actual_role_index'], r['ordered_Ky_B_basis_index']), []).append(r)
    new_frames, new_cells, full_lift_coverage = [], 0, 0
    for frame in frames:
        ri = frame['actual_role_index']
        role = roles[ri]
        y, z = role['actual_tight_y'], role['actual_new_source_z']
        old_B = frame['full_original_BI_columns']
        old_C = frame['exact_full_CI_at_first_odd_parameter']
        p3 = frame['original_unique_P_word'] >> 2
        assert p3 and frame['original_unique_P_word'] & 3 == 0
        for r in byroot[ri, frame['ordered_Ky_B_basis_index']]:
            B = old_B[2:] + r['same_original_BGon']
            C = old_C[2:] + r['same_original_CGon']
            assert rank(B) == 4 and set(span(B)) == set(span(role['full_Nz_basis']))
            assert rank(C) == 5 and [w for w in range(1, 32) if not lin(B, w)] == [p3]
            total = 0
            for b, c in zip(B, C):
                total ^= A.outer8(b, c)
            assert total == sum(T[z][u] << (8*i) for i, u in enumerate(UNITS))
            assert [dot(c, z) for c in C] == [((p3 >> i) & 1)*dot(old_C[frame['common_C_pivot_slot']], z) for i in range(5)]
            assert lin(B, p3) == 0
            for d in UNITS:
                variation = 0
                for i, b in enumerate(B):
                    if p3 >> i & 1:
                        variation ^= A.outer8(b, d)
                assert variation == 0
            new_frames.append(dict(actual_role_index=ri, old_BI_frame_index=len(new_frames)//6,
                                   exact_same_original_new_outside_B=B, exact_same_original_new_outside_C=C,
                                   unique_full_new_selected_kernel_word=p3,
                                   full_selected_outside_image_equals_actual_Nz=True,
                                   common_C_all128_lifts_preserved_by_exact_old_P_relation=True))
            new_cells += 64
            full_lift_coverage += 128
    assert len(new_frames) == 9072 and new_cells == 580608 and full_lift_coverage == 1161216

    activities, activity_census = [], Counter()
    for iw, gw in product(range(32), range(4)):
        g = gw.bit_count()
        av, az = iw.bit_count()+g, 5-iw.bit_count()+g
        if g < 2:
            route = 'ACTUAL_Q2_FORCES_BOTH_ORIGINAL_G_ACTIVE_AND_FULL_CG_BASIS'
        elif av < 4 or az < 4:
            route = 'ACTUAL_RANK_FOUR_POINT_FLOOR'
        else:
            assert av+az == 9 and sorted([av, az]) == [4, 5]
            route = 'EXACT_TIGHT_FOUR_AND_FIVE_CARTAN_POINT_LABELS'
        activities.append(dict(original_I_v_word=iw, original_G_v_word=gw,
                               original_A_v=av, original_A_v_plus_x=az, exact_original_route=route))
        activity_census[route] += 1
    assert len(activities) == 128
    assert activity_census == {'ACTUAL_Q2_FORCES_BOTH_ORIGINAL_G_ACTIVE_AND_FULL_CG_BASIS': 96,
                              'ACTUAL_RANK_FOUR_POINT_FLOOR': 12,
                              'EXACT_TIGHT_FOUR_AND_FIVE_CARTAN_POINT_LABELS': 20}
    maps, joins = [], []
    for Iy in combinations(range(5), 2):
        Iz = [i for i in range(5) if i not in Iy]
        outside = Iz+[16, 17]
        live = list(Iy)+list(range(5, 16))
        assert len(outside) == 5 and len(live) == 13 and sorted(outside+live) == list(range(18))
        maps.append(dict(old_original_Iy=list(Iy), old_original_Iz=Iz, old_original_H=list(range(5, 16)),
                         old_original_G=[16, 17], new_same_original_outside_I_prime=outside,
                         new_same_original_selected_live_J_prime=live,
                         new_original_source_selected_other_roles=['oldA', 'oldB', 'oldC'],
                         new_kernel_P_support_positions=[0, 1, 2], inactive_G_slot_exists=False))
        for p in range(1, 32):
            supported = all(not (p >> i & 1) for i in Iy)
            pprime = sum((p >> i & 1) << j for j, i in enumerate(Iz))
            if supported:
                assert pprime and pprime.bit_count() == p.bit_count()
            joins.append(dict(original_Iy=list(Iy), original_P_word=p,
                              exact_original_route='FULL_TIGHT_CIy_X_ZERO_VS_PI_ONE' if not supported else 'SAME_OLD_P_SUPPORTED_ON_Iz',
                              new_P_word_when_supported=pprime if supported else None))
    assert len(maps) == 10 and len(joins) == 310
    assert sum(r['new_P_word_when_supported'] is not None for r in joins) == 70

    # Fresh eleven-H count equations: there is no old inactive-G bit.
    counts, cc = [], Counter()
    for p3, hword, mu in product(range(1, 8), range(2048), range(2)):
        p, h = p3.bit_count(), hword.bit_count()
        inside = 11-h
        Cz, Cy = p*mu+inside, p*(1-mu)+h
        if inside < 10:
            code = 0 if mu else 1
            if not mu:
                assert Cz < 10
        elif mu:
            assert h <= 1 and Cy == h <= 1 < 4
            code = 2
        else:
            assert h <= 1 and Cy <= p+1 < p+3
            code = 3
        counts.append([p3, hword, mu, inside, Cz, Cy, code])
        cc[code] += 1
    assert len(counts) == 28672 and cc == {0: 14252, 1: 14252, 2: 84, 3: 84}
    supports, support_hash = [], hashlib.sha256()
    for p in range(1, 32):
        for hh in combinations(range(5, 18), 11):
            gg = sorted(set(range(5, 18))-set(hh))
            order = list(range(5))+list(hh)+gg
            bindings = []
            for m in maps:
                outside = [order[i] for i in m['new_same_original_outside_I_prime']]
                live = [order[i] for i in m['new_same_original_selected_live_J_prime']]
                assert len(outside) == 5 and len(live) == 13 and sorted(outside+live) == list(range(18))
                bindings.append(dict(original_Iy=m['old_original_Iy'], exact_same_original_new_outside=outside,
                                     exact_same_original_new_selected_live=live))
            rec = dict(original_nonzero_P_word=p, original_I=list(range(5)), original_H=list(hh), original_G=gg,
                       canonical_to_original_whole_slot_order=order, all10_exact_same_original_reorientations=bindings)
            supports.append(rec)
            stream(support_hash, rec)
    assert len(supports) == 2418

    # Literal actual conjugations and duals, not arbitrary GL4 tensor maps.
    gl3 = [g for g in range(512) if rank((g >> (3*i)) & 7 for i in range(3)) == 3]
    inverse3 = {g: next(h for h in gl3 if A.mul(g, h) == A.mul(h, g) == 273) for g in gl3}
    norms = {}
    for g in gl3:
        gi = inverse3[g]
        units = [A.encode(A.mul(A.mul(g, a), gi)) for a in A.BM]
        norms.setdefault(lin(units, X), (g, gi, units))
    assert set(norms) == set(sems) and len(gl3) == 168
    sem13 = {(r['SEM_input'], r['selected_mode']): r for r in children[SEM13]['all84_ownSEM_live13_instances']}
    transports, pairs, tensor_cells, dual_cells, plane_incidence = [], [], 0, 0, 0
    for center in sorted(norms):
        g, gi, units = norms[center]
        invunits = [A.encode(A.mul(A.mul(gi, a), g)) for a in A.BM]
        inputs = [lin(units, v) for v in range(256)]
        inverses = [lin(invunits, v) for v in range(256)]
        covectors = [sum(dot(c, inverses[u]) << i for i, u in enumerate(UNITS)) for c in range(256)]
        assert all(inverses[inputs[v]] == v for v in range(256))
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[units[i]][units[j]], units[k]) == (primitive[i][j] >> k & 1)
            tensor_cells += 1
        for c, u in product(range(256), UNITS):
            assert dot(covectors[c], inputs[u]) == dot(c, u)
            dual_cells += 1
        plane_bindings = []
        actual_w = [inputs[w] for w in WB]
        for rec in planes:
            e = [inputs[v] for v in rec['actual_E2_nonzero_points']]
            actual_v = min(set(e)-{center})
            q = basis(T[actual_v][w] for w in actual_w)
            S = [covectors[c] for c in rec['actual_original_S6_basis']]
            assert set(ann(S)) == set([0]+e) and rank(q) == rec['actual_small_image_rank']
            assert set(span(q)) == {covectors[c] for c in span(rec['actual_small_full_outputs'])}
            plane_bindings.append(dict(actual_E2_nonzero_points=sorted(e), full_original_S6_basis=S,
                                       actual_Q_basis=q, exact_fresh_H11_original_route=rec['exact_fresh_H11_original_factor_route']))
            plane_incidence += 1
        bindings = []
        for role in roles:
            y, z = inputs[role['actual_tight_y']], inputs[role['actual_new_source_z']]
            assert y in sems and z in sems and y ^ z == center and not T[center][y]
            for label, a, b in [('Ky', center, y), ('Kz', center, z), ('Q', y, z)]:
                K = basis(set(span(rows[a])) & set(span(rows[b])))
                assert set(span(K)) == {covectors[c] for c in span(role['full_'+label+'_basis'])}
            selected = sem13[z, 1]
            assert selected['necessary_live_lower'] == 13 and set(span(selected['radical_basis'])) == set(ann(rows[z]))
            bindings.append(dict(actual_old_source=center, actual_tight_y=y, actual_new_source_z=z,
                                 canonical_tight_y=role['actual_tight_y'], all10_same_original_Iy_role_map_indices=list(range(10)),
                                 completed_analytic_SEM13_selected_old_B_instance=[z, 1]))
            pairs.append((center, y))
        transports.append(dict(actual_old_source=center, physical_conjugating_matrix=g, physical_inverse_matrix=gi,
                               full_input_map=inputs, full_inverse_input_map=inverses, full_original_covector_map=covectors,
                               all127_actual_plane_bindings=plane_bindings, all6_same_original_tight_new_source_bindings=bindings))
    assert set(pairs) == {(x, y) for x in sems for y in sems if x != y and not T[x][y] and (x ^ y) in sems}
    assert len(pairs) == 168 and plane_incidence == 3556
    assert tensor_cells == 14336 and dual_cells == 57344
    mode_cells, modes = 0, []
    for perm in permutations(range(3)):
        for a, b, c in product(range(8), repeat=3):
            args = [1 << a, 1 << b, 1 << c]
            assert dot(T[args[perm[0]]][args[perm[1]]], args[perm[2]]) == (primitive[a][b] >> c & 1)
            mode_cells += 1
        for transport in transports:
            for binding in transport['all6_same_original_tight_new_source_bindings']:
                assert sem13[binding['actual_new_source_z'], perm[1]]['necessary_live_lower'] == 13
        modes.append(list(perm))
    assert mode_cells == 3072
    out = dict(scope='Fresh precise binary original mu1 I5/H11/G2 exclusion at full original AH rank six only.',
               field='F2', source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, declared_dependency_graph=graph,
               exact_completed_negative_interface_gates=gates,
               negative_mathematical_predecessors=[SEM13, SMALL, ZERO8, ZERO9, MU1, 'compiled_actual_FLAG_no_five'],
               H10_count_specific_or_whole_H10_negative_used=False,
               predecessor_negative_verifier_imported_or_executed=False,
               literal_matrix_basis=A.BM, all512_actual_trace_coefficients=primitive, actual_trace_Gram_rows=gram,
               all127_actual_original_S6_planes_and_fresh_H11_routes=planes, exact_fresh_actual_plane_routes=dict(routes),
               all6_noncommuting_full_Q_Ns_T_quotient_controls=noncomm,
               all6_ordered_Cartan_tight_y_new_source_z_roles=roles,
               all1512_full_original_BI_and_affine_CI_frames=frames,
               all128_original_shared_full_C_parameters=odd,
               all193536_full_source_lift_stream_sha256=positive['full_lift_stream_sha256'],
               all216_coupled_full_original_G_tight_pairs=roots,
               all9072_same_original_new_source_full_outside_frames=new_frames,
               all128_original_I5_G2_point_activity_words=activities, point_activity_route_census=dict(activity_census),
               all10_exact_original_new_outside_and_live_maps=maps,
               all310_original_Iy_P_circuit_support_joins=joins,
               all28672_labeled_ELEVEN_H_mu_P_count_controls=counts,
               exact_new_count_control_schema=['original_P_on_Iz_word', 'old_ELEVEN_H_y_word', 'new_mu',
                                              'inside_H_prime_EQUALS_11_minus_h_y', 'total_C_z', 'total_C_y', 'contradiction_code'],
               fresh_count_contradiction_census={str(k): v for k, v in sorted(cc.items())},
               all2418_original_P_H11_G2_whole_slot_support_maps=supports, exact_support_stream_sha256=support_hash.hexdigest(),
               all28_actual_input_inverse_full_original_covector_transports=transports,
               all6_whole_original_family_roles=modes,
               completed_analytic_SEM_full_decomposition_live_lower=13, intrinsic_SEM_restriction_rank13_claim=False,
               new_inside_H_lower_in_mu1=10, new_total_other_C_lower_in_zero_mu=10,
               new_inside_and_total_other_point_counts_kept_distinct=True,
               inactive_third_original_G_slot_exists=False,
               all_original_full_lifts_zeros_repetitions_and_roles_retained=True,
               exact_counts=dict(actual_S6_planes=127, positive_output_scalar_coefficients=4064,
                                output_rank3_or4_deficits=114, rank2_planes=13, Cartan_planes=3,
                                FLAG_regular_planes=3, regular_regular_planes=1, noncommuting_planes=6,
                                full_noncommuting_quotient_controls=768, ordered_Cartan_roles=6,
                                original_full_BI_frames=1512, full_shared_C_lifts=193536,
                                essential_full_source_readouts=3024, coupled_full_tight_G_pairs=216,
                                exact_new_outside_full_frames=9072, exact_new_source_scalar_coefficients=new_cells,
                                new_source_shared_full_C_lift_coverage=full_lift_coverage,
                                original_I_G_words=128, original_Iy_P_joins=310, supported_Iy_P_joins=70,
                                exact_reorientation_slot_maps=10, fresh_ELEVEN_H_mu_P_controls=28672,
                                canonical_original_H11_supports=78, original_P_support_maps=2418,
                                exact_same_original_reorientation_support_joins=24180,
                                physical_source_centers=28, physical_ordered_Cartan_pairs=168,
                                physical_source_plane_incidences=3556, actual_tensor_transport_coefficients=tensor_cells,
                                full_original_covector_pairings=dual_cells, whole_family_symmetry_coefficients=mode_cells,
                                declared_JSON_vertices=graph['data_nodes'], declared_edges=graph['all_edges'], declared_pins=graph['unique_file_pins']),
               precise_mu1_H11_full_original_AH_rank6_excluded=True,
               H11_full_AH_rank7_or_H12_H13_or_whole_H11_excluded=False,
               whole_mu1_general_SEM13_or_actual_Lean_production_global_extension_claim=False,
               global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--preflight', action='store_true')
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    assert not (args.preflight and args.freeze)
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='FRESH_PRECISE_H11_FULL_AH6_SAME_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
                  source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  exact_counts=data['exact_counts'], precise_mu1_H11_AH6_excluded=True,
                  H10_negative_count_transfer_used=False,
                  H11_AH7_H12_H13_whole_H11_mu1_global_Lean_production_claim=False,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
