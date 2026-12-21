"""Whole precise H8: count-independent rank reduction and exact original leaf.

The complete README was written and reviewed before this code. The exact H8
peer pins were bound only after the final leaf root gate explicitly restored
and authenticated both historical receipts.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
from functools import cache
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
H7 = 'semisimple_near5_thirteen_mu1_H7_complete_obstruction18'
SMALL = 'semisimple_near5_thirteen_mu1_G_le5_AH_small_obstruction18'
CAPACITY = 'semisimple_radical_shared_middle_capacity_char2'
LEAF = 'semisimple_near5_thirteen_mu1_H8_Hrank5_middle_rank3_obstruction18'
FILES = ['data.json', 'verify.py', 'README.md', 'independent_audit.py', 'independent_audit.json']
PACKAGES = {
    H7: ['625357c027bb374c9d45b86dcfbaa59ebb32797b8a8b2034752a670f2714b9fa',
         '4a45aa5c4e5ed5e88e66ec83cb439586dcb201d0ca62f48fd68297fe2f072045',
         '0a842aba5f49d364f7fa5083860c2a36e8a560a045e1535da01c77c716a57341',
         'b7c311565e3568c3a8f0f8a7fbb8658b669e3ba5d8dda2af518bd040a8984eef',
         '424b187c5b4a04acdb577d7259063ce8ad2294602114df3eca000f35c9c3dc97'],
    SMALL: ['243d92ce95699c3a31b6199c6ede7643f3ad9919741755c65db1dce192f7fc1f',
            'cb07518055b9d4e5413925562e6fbf38b6c9464da80241cdfd6eca2ab0000cf9',
            '9005c47ddd8844319304082ff89ed153de6018ff6076e463d71f863036fca3b9',
            'f7f803d8a9042092624145b93af5e7c808c5158675408b04c73a0cbf33388cb4',
            '2ba76d7385135c16dfbaa6d9e8c860e7a827a9a41bbff091d80e22a0aa5c76dc'],
    CAPACITY: ['a79008576c83852b349e29cab06ebff229fce519724eb44e48c5b1d86a896ae7',
               '93bd002bb1c62050fb1cc8acae60815bf241497f463a1d67aced8b7080306cd5',
               'fbbfb2a313dcd6e1b2e5d57dbadca037d09797117d9d00ed8d46758a4c6ea1ac',
               'b3910ddbf0737f7d674fd7da84dfa9cad2c698c1d4d46bbc4e0034dba96446ff',
               'b147a04fa3bdb9d2ad6730a60eb62347dca8ad0cf485e566005efd52d39c87c0'],
    LEAF: ['ced97fc62fd9c5d48ce32d01dbfd0bc728323c7c2746652944810b59272b7091',
           '9da3b0549b835d147e78c95c246470d3c70c5e85d00739bbe0d62a3066971520',
           'e8f01693cfbd8bbdac43d1074e3b9f5d0beea8197cb6ebc49aa3bb0efc8c4b50',
           '1f673e04d4ad70004fa7d0d9e035514632ed45cacb102d8d74fa2590e4e1a378',
           '696d312644ff3720152b9851f5fbd1b5a38f8a14ee7e6a75a4b1023bb43ec69a'],
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
ANNX = [1, 2, 4, 8, 16, 32, 128]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(n, p):
    spec = importlib.util.spec_from_file_location(n, p)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, w):
    out = 0
    for i, b in enumerate(bs):
        if w >> i & 1:
            out ^= b
    return out


def span(bs):
    out = {0}
    for b in bs:
        out |= {v ^ b for v in tuple(out)}
    return out


def pivots(vs):
    rows = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in rows:
                v ^= rows[k]
            else:
                rows[k] = v
                break
    return rows


def rank(vs):
    return len(pivots(vs))


def physical(space, start=()):
    bs = list(start)
    old = span(bs)
    for v in sorted(space):
        if v not in old:
            bs.append(v)
            old = span(bs)
    assert old == set(space)
    return bs


def subspaces(axes, dimension):
    for ps in combinations(range(len(axes)), dimension):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, len(axes)) if j not in ps]
        for word in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if word >> k & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, r) for r in rows]


def positive_three_minor(rows):
    selected, indices = [], []
    for i, row in enumerate(rows):
        if rank(selected+[row]) > len(selected):
            selected.append(row)
            indices.append(i)
        if len(selected) == 3:
            break
    assert len(selected) == 3
    cs = sorted(pivots(selected))
    literal = [sum(((v >> c) & 1) << j for j, c in enumerate(cs)) for v in selected]
    assert rank(literal) == 3
    return dict(actual_row_indices=indices, middle_coordinate_indices=cs,
                literal_three_by_three_rows=literal, determinant_F2=1)


def stream(h, value):
    h.update(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()+b'\n')


def compute():
    assert all('PENDING' not in h for hs in PACKAGES.values() for h in hs), \
        'H8 leaf peer/final-root receipts have not yet been authorized and restored.'
    pins = {str((P/n/f).relative_to(ROOT)): h for n, hs in PACKAGES.items()
            for f, h in zip(FILES, hs)}
    pins[ACTUAL] = ACTUAL_SHA
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    inputs = {}
    for n, hs in PACKAGES.items():
        inputs[n] = read(P/n/'data.json')
        r = read(P/n/'independent_audit.json')
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == hs[1]
        assert r.get('subject_data_sha256', r.get('data_sha256')) == hs[0]
        assert r.get('audit_source_sha256', r.get('independent_source_sha256')) == hs[3]
    h7, small, capacity, leaf = (inputs[n] for n in [H7, SMALL, CAPACITY, LEAF])
    assert h7['complete_precise_mu1_H7_original_factor_exclusion']
    assert h7['precise_mu1_inside_H_lower_bound'] == 8 and h7['precise_mu1_original_G_upper_bound'] == 5
    assert small['original_G_at_most5_forces_full_original_AH_rank_lower'] == 5
    assert small['negative_mathematical_predecessors'] == []
    assert not small['H7_tensor_negative_conclusion_or_H7_count_premise_used']
    assert not small['precise_existing_intrinsic12_interface']['completion_live13_theorem_used']
    assert small['precise_existing_intrinsic12_interface']['exact_intrinsic_ordinary_lower_bound'] == 12
    assert capacity['same_H_supplies_entire_common_kernel_tensor']
    assert capacity['full_original_CG_annihilator_kept_without_pair_independence']
    assert dict((r['physical_R_dimension_lower'], r['joint_middle_image_dimension_lower'])
                for r in capacity['all_joint_middle_capacity_dimension_implications'])[3] == 3
    assert leaf['complete_precise_mu1_H8_AH5_BHW3_original_factor_exclusion']
    assert leaf['negative_mathematical_predecessors'] == []
    assert leaf['no_H7_count_negative_or_exploratory_catalogue_input']
    assert leaf['dependent_full_C_parameter_is_one_shared_full_lambda']
    assert leaf['projected_zero_middle_choice_retained_by_safe_full_C_enlargement']
    assert not leaf['whole_H8_or_general_mu1_or_global_excluded']
    tradeoffs = []
    for s, b in product(range(8), range(5)):
        route = ('PRIOR_COUNT_INDEPENDENT_FULL_AH_LOWER5' if s < 5 else
                 'SAME_ORIGINAL_FULL_CG_KERNEL_SHARED_MIDDLE_LOWER3' if b < 3 else
                 'SAME_EIGHT_ORIGINAL_H_COLUMNS_ZERO_PRODUCT' if s+b > 8 else LEAF)
        tradeoffs.append(dict(full_original_AH_rank=s, original_BH_W_rank=b,
                              exact_same_original_rank_route=route))
    allowed = [r for r in tradeoffs if r['exact_same_original_rank_route'] == LEAF]
    assert [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in allowed] == [(5, 3)]

    A = load('whole_H8_literal_actual_trace', ROOT/ACTUAL)
    W = span(WB)
    assert A.radical(X) == W
    primitive = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
                  for j in range(8)] for i in range(8)]
    @cache
    def T(a, b):
        return lin([lin(row, b) for row in primitive], a)
    assert all(T(X, w) == 0 for w in W)

    # Original AH candidate spaces: these are NOT C_G kernel choices.
    expected = {tuple(sorted(span(r['full_original_AH_S_basis']))): r
                for r in leaf['all2667_actual_original_S5_domains']}
    assert len(expected) == 2667
    domains, jc, cells = [], Counter(), 0
    for S in subspaces(ANNX, 5):
        key = tuple(sorted(span(S)))
        assert key in expected
        old = expected.pop(key)
        annihilator = {v for v in range(256) if all(not dot(a, v) for a in S)}
        ab = physical(annihilator, [X])[1:]
        assert len(ab) == 2 and ab == old['physical_AnnS_mod_x_basis']
        cols = [sum(dot(T(a, w), 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        assert cols == old['all8_actual_full_third_slice_matrices']
        j = rank(cols)
        assert j == old['actual_J_dimension']
        jc[j] += 1
        cells += 64
        domains.append(dict(full_original_AH_S_basis=S,
                            exact_original_H8_leaf_S5_index=old['actual_S5_index'],
                            physical_AnnS_mod_x_basis=ab,
                            all8_actual_full_third_slice_matrices=cols, actual_J_dimension=j))
    assert not expected and len(domains) == 2667 and cells == 170688
    assert jc == {7: 1044, 6: 864, 5: 615, 4: 135, 3: 7, 2: 2}

    # A SEPARATE exhaustive family: every physical R3 through x. For any
    # candidate G5, choose one inside its actual full C_G annihilator. No
    # chosen R here is equated to the annihilator of that candidate's AH.
    kernel_capacity, kc, seenR = [], Counter(), set()
    for quotient_plane in subspaces(ANNX, 2):
        rb = [X]+quotient_plane
        key = tuple(sorted(span(rb)))
        assert key not in seenR and rank(rb) == 3 and X in key
        seenR.add(key)
        labels = [[1 << i, r] for i in range(8) for r in rb]
        rows = [sum(dot(T(a, w), r) << j for j, w in enumerate(WB)) for a, r in labels]
        m = rank(rows)
        assert m >= 3
        kc[m] += 1
        kernel_capacity.append(dict(physical_full_CG_common_kernel_three_subspace_basis=rb,
                                    all_actual_full_first_third_row_labels=labels,
                                    all_actual_joint_middle_W_rows=rows,
                                    actual_joint_middle_image_rank=m,
                                    positive_actual_middle_three_minor=positive_three_minor(rows)))
    assert len(kernel_capacity) == len(seenR) == 2667
    # Check that the late readouts carry the same full C_G slots into that
    # capacity interface. Rank five is DERIVED in these late controls only;
    # no such rank is imposed on an original candidate before its prefix.
    late_C_checks = 0
    for r in leaf['all27_residual_domains_and_complete_original_five_slot_families']:
        for p in r['all_original_five_slot_profiles']:
            for c in p.get('all_original_full_lift_controls', []):
                cg = c['all5_full_original_C_covectors']
                rb = c['exact_common_C_kernel_R_basis']
                assert len(cg) == 5 and len(rb) == 3 and rank(cg) == 5
                assert tuple(sorted(span(rb))) in seenR
                assert all(not dot(v, X) for v in cg)
                assert all(not dot(v, r) for v in cg for r in rb)
                late_C_checks += 1
    assert late_C_checks == 64812

    small_supports = {tuple(r['original_G']): r for r in
                      small['all2380_original_G_at_most5_H_complement_and_intrinsic_rank12_count_maps']
                      if len(r['original_G']) == 5}
    leaf_supports = {(r['original_P_word'], tuple(r['original_H'])): r
                     for r in leaf['all39897_original_P_H8_G5_support_maps']}
    assert len(small_supports) == 1287 and len(leaf_supports) == 39897
    supports, digest, applications = [], hashlib.sha256(), 0
    for pp in range(1, 32):
        for hh0 in combinations(range(5, 18), 8):
            hh = set(hh0)
            gg = sorted(set(range(5, 18))-hh)
            old = leaf_supports[pp, tuple(hh0)]
            prior = small_supports[tuple(gg)]
            order = list(range(5))+list(hh0)+gg
            assert old['canonical_to_original_whole_slot_order'] == order
            assert old['original_G'] == gg and old['original_H'] == list(hh0)
            assert prior['original_H'] == list(hh0) and prior['original_I'] == list(range(5))
            assert len(hh) == 8 and len(gg) == 5 and set(order) == set(range(18))
            assert not hh & set(gg) and hh | set(gg) == set(range(5, 18))
            supports.append(dict(original_P_word=pp, original_H=list(hh0), original_G=gg,
                                 canonical_to_original_whole_slot_map=order,
                                 exact_original_H8_leaf_rank_pair=[5, 3],
                                 same_original_source_selected_other_roles=[0, 1, 2]))
            stream(digest, [pp, list(hh0), gg, order, [5, 3], [0, 1, 2]])
            applications += 1
    assert len(supports) == applications == 39897
    circuits = []
    lc = {r['original_P_word']: r for r in leaf['all31_original_P_circuit_calibrations']}
    sc = {r['original_P_word']: r for r in small['all31_original_outside_P_circuit_calibrations']}
    for pp in range(1, 32):
        last = pp.bit_length()-1
        bs = [0]*5
        for i, n in zip([i for i in range(5) if i != last], NB):
            bs[i] = n
        bs[last] = lin(bs, pp ^ (1 << last))
        assert rank(bs) == 4 and [w for w in range(32) if not lin(bs, w)] == [0, pp]
        assert lc[pp]['all5_full_original_selected_B_columns'] == sc[pp]['full_original_B_I'] == bs
        circuits.append(dict(original_nonzero_P_word=pp, full_original_B_I=bs,
                             all_kernel_words=[0, pp]))

    frontier, fc = [], Counter()
    for p, h in product(range(1, 6), range(14)):
        route = ('PRIOR_WHOLE_H7_FRONTIER_H_AT_LEAST8' if h < 8 else
                 'NEW_WHOLE_H8_EXCLUSION' if h == 8 else 'RETAINED_H_AT_LEAST9')
        if route == 'RETAINED_H_AT_LEAST9':
            assert h >= 9 and 13-h <= 4 and p+h >= 10
        fc[route] += 1
        frontier.append(dict(original_nonzero_P_weight=p, original_inside_H_count=h,
                             original_G_count=13-h, exact_original_other_C_point=p+h,
                             exact_original_frontier_route=route))
    assert fc == {'PRIOR_WHOLE_H7_FRONTIER_H_AT_LEAST8': 40,
                  'NEW_WHOLE_H8_EXCLUSION': 5, 'RETAINED_H_AT_LEAST9': 25}

    transports = leaf['all28_actual_input_inverse_and_full_covector_transports']
    tc = dc = 0
    for r in transports:
        x, images, inverse, dual = (r[k] for k in ['actual_semisimple_center', 'full_input_images',
                                                   'full_inverse_input_images', 'full_original_covector_images'])
        assert A.mul(A.mat(x), A.mat(x)) == A.mat(x) and rank(A.rows(x)) == 4
        assert rank(images) == rank(inverse) == 8 and lin(images, x) == X
        assert {lin(images, v) for v in A.radical(x)} == W
        assert all(lin(inverse, lin(images, v)) == v for v in range(256))
        for v in range(256):
            for i in range(8):
                assert dot(lin(dual, v), images[i]) == dot(v, 1 << i)
                dc += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(images[i], images[j], images[k]) == A.tr(1 << i, 1 << j, 1 << k)
            tc += 1
    assert len(transports) == 28 and (tc, dc) == (14336, 57344)
    modes = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == A.tr(*abc)
            modes += 1
    assert modes == 3072
    graph = load('whole_H8_exact_provenance_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Complete precise ordinary binary mu1 H8/G5 original-factor exclusion, every P; H>=9/G<=4 and fixed-other C>=10 frontier.',
               source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, mathematical_predecessor_packages=list(PACKAGES),
               all40_same_original_eight_slot_full_first_middle_rank_routes=tradeoffs,
               unique_original_H8_leaf_full_first_middle_rank_pair=[5, 3],
               all2667_original_AH_S5_domains_and_literal_leaf_interface_matches=domains,
               literal_actual_AH_S5_leaf_interface_coefficients=cells,
               actual_S5_full_third_image_census={str(k): v for k, v in sorted(jc.items())},
               all2667_SEPARATE_physical_full_CG_kernel_R3_capacity_controls=kernel_capacity,
               separate_full_CG_kernel_R3_joint_middle_rank_census={str(k): v for k, v in sorted(kc.items())},
               candidate_AH_S5_not_identified_with_full_CG_common_kernel_R3=True,
               original_G5_capacity_uses_arbitrary_R3_inside_its_actual_full_CG_annihilator=True,
               late_exact_original_full_CG_kernel_interface_controls_checked=late_C_checks,
               late_full_CG_rank5_not_assumed_before_original_leaf_prefix=True,
               all31_original_full_selected_outside_kernel_calibrations=circuits,
               all39897_original_P_H8_G5_support_maps_and_exact_leaf_applications=supports,
               exact_original_H8_leaf_role_stream_sha256=digest.hexdigest(),
               all70_original_lower_H_new_frontier_and_fixed_other_C_count_controls=frontier,
               exact_original_lower_H_frontier_census=dict(fc),
               all28_actual_input_inverse_and_full_original_covector_transports=transports,
               actual_trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
               all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
               actual_whole_mode_symmetry_coefficients=modes,
               all_original_P_full_lifts_zero_repeated_products_and_shared_lambda_retained=True,
               no_H7_count_specific_tensor_negative_applied_at_H8=True,
               complete_precise_mu1_H8_original_factor_exclusion=True,
               precise_mu1_inside_H_lower_bound=9, precise_mu1_original_G_upper_bound=4,
               precise_mu1_fixed_other_C_point_lower_bound=10,
               other_C_lower10_uses_only_nonzero_P_and_H_at_least9_after_new_exclusion=True,
               selected_own_B_point_lower_bound=None, both_opposite_individual_point_lower10_claim=False,
               MAX10_or_zero_mu_or_whole_mu1_or_general_SEM13_claim=False,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               global_rank_claim=None, extension_field_rank_claim=None, global_certified_interval=[18, 19])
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
    result = dict(status='COMPLETE_PRECISE_MU1_WHOLE_H8_SAME_ORIGINAL_FACTOR_COMPOSITION_PASS',
                  source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  original_eight_slot_rank_controls=40, exact_original_leaf_rank_pair=[5, 3],
                  actual_AH_S5_domains=2667, matched_actual_AH_S5_coefficients=170688,
                  separate_full_CG_kernel_R3_capacity_domains=2667,
                  late_full_CG_interface_controls=64812,
                  original_P_H8_support_and_leaf_maps=39897, lower_H_frontier_controls=70,
                  actual_semisimple_centers=28,
                  complete_precise_mu1_H8_excluded=True,
                  precise_mu1_H_lower_bound=9, precise_mu1_G_upper_bound=4,
                  precise_mu1_fixed_other_C_point_lower_bound=10,
                  selected_own_point_unrestricted=True,
                  no_MAX10_or_whole_mu1_or_global_claim=True,
                  formal_pending=True, production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
