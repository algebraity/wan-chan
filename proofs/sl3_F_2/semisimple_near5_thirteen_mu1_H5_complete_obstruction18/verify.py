"""Complete precise mu1 H5 original-role composition, ordinary binary rank."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time
import gc

HERE = Path(__file__).resolve().parent
P = HERE.parent
ROOT = HERE.parents[2]
REF = 'semisimple_near5_thirteen_nonzero_relation_refinements18'
COMMON = 'semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
FIRST = 'semisimple_near5_thirteen_mu1_active_first_rank2_18'
AH2 = 'semisimple_near5_thirteen_mu1_H5_Hrank2_full_obstruction18'
J7 = 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18'
J6 = 'semisimple_near5_thirteen_mu1_H5_Hrank3_J6_obstruction18'
J5 = 'semisimple_AnnS3_radical_J5_rank8_common_kernel_middle_obstruction18'
CANCEL = 'semisimple_near5_common_C_quotient_defect_cancellation18'
PACKAGES = {
    REF: ('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
          '6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
          '77e43271ab63593020d1f232bcf47bda941b7305f3b1280b215067cf78aa89b2',
          'fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d',
          '5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),
    COMMON: ('6cd81fcb42110a6668a2c297a23425c1e407299e6d1a864b9daaadf2b1a034a6',
             '1b337cbcb608ac522e89ee981c9b81d6f8f7052ce94d1f1fe8c30775e1f564d4',
             'b7c9142e10a8d024eeba41744456912d4e4d1452a894d017b8f675f370a3a802',
             'b469105e21444b08efd5a35e14306e39e40890474817b83a0a03ef6c4eb3ee1b',
             '6e0a682d054c12030a6f1fe7f9b8a63d82b14a6443b15ecdbb9b6fae0469f8dd'),
    FIRST: ('115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963',
            '1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42',
            'c3010cc37d97253681998f3d40d0c134c8f9c0a8ed8959d7ae5279405fa4c41a',
            '481f33cfda7d8ae3a4573f915bf05a35227bcc940e9060fc51a0b50b18040ab7',
            '945b9269cba30dfacd8915acc2bf16ac78e13a543d26cf06206344be6e760875'),
    AH2: ('22bc05a1c5a4765f07122c497101801850542f77c6acde796e228e29043f1a59',
          'de5820186f94c1d6438080f619a44c9a34a6f5f3a11e48b9b2dc8c99000cfae2',
          'f663af513d0bbcc3a50627e13badaf70d07152ca0ab3629e2db9715a13b498e8',
          '10841101fb54b9ba42926f86b30af66535e771ddb6c3d051d6e4c969d74da015',
          '75840b918ad9f74d7999b49040e9351a58dd956ef6c60c2f115b52d968b5285d'),
    J7: ('04c17b82b1e217404cc0986a1964ea14f0c93629c6d2765ef06a88423e08f4ef',
         '1fdd0fd4c17be3e6b366767203a01b00524a6556805687e7b8bb356c1c36b7c1',
         'b37963524367f76ddffe4a06be05b492b8de03efb61f61a16155af52d3fe3b0b',
         'a209c88a0fb9b3d0400d29e56fa16144938de659a1b3cc38308d9abcd6a03f31',
         '2c2c97cdf61d56aa28ca234222f8892c2cd98e8a9371bbea5a5342141495be24'),
    J6: ('5f2e77e2ecb61b154a123119534305b81bedca49fc1416573a423ef9b97ef140',
         '923a7420732c0ca8892c99fa4f74f4aa3e0e6f6f11ada63d3ed08342727b2a02',
         '8ddb1ae67103b7741e53929331b979c5467b5644d7474d9394e671de5ebec0a3',
         'bdcd08717871151d03867a8e5fee1b3ce6dc26d903f48136aac753f42b8e65eb',
         '25e58e82bba8ed9969dd9a0a45e77abbaab5a9fd48853851c6f28418eba8faab'),
    J5: ('3335ba5d82768027baf20288b928587a0e4d4ba48b5aa5e67c2833cd21c8ba73',
         'f7b0cce82e973b9ae4ca0a3058ade0e827fa63c71b8bddd5aed0ba4b0e773dc5',
         '75c50ad5257bcd021a4de99d494ca907cd2fbf0b2bacfd50a70b0f773bde656b',
         'f35848876eb6e41d7a48cfc061b1270092b68387709664ee95781d3747b5d1ed',
         '0e68da18787258a0257f5b905fd00cdbd73c81a5819ae8884b94d978db112380'),
    CANCEL: ('70419de8959917c3e944f7caa64df7048ca14579fc55a2896c21c5149b0969b6',
             'd5082b9dde9e7178f2ac5c97a85ef3f91e1bad56c05a8ebd410aa853f1c1c110',
             '39512a984a8ff43cbee0bb356c59deb5e7a8e556b28408e5000dc3eab77c9cfc',
             'd2f819f06e29dc40c37d4601f2f712b226c059539bc1c62ca943af0175bedd3e',
             'bcc6697a8be72b4ae3d5dae709c1460977eef17d166b68d95c180722cdf2df1b'),
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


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
    p = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in p:
                v ^= p[k]
            else:
                p[k] = v
                break
    return len(p)


def basis(space, initial=()):
    out = list(initial)
    image = span(out)
    for v in sorted(space):
        if v not in image:
            out.append(v)
            image = span(out)
    return out


def all_S3():
    axes = [1, 2, 4, 8, 16, 32, 128]
    out = {}
    for ps in combinations(range(7), 3):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, 7) if j not in ps]
        for w in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if w >> k & 1:
                    rows[i] |= 1 << j
            ss = [lin(axes, v) for v in rows]
            key = tuple(sorted(span(ss)))
            assert key not in out
            out[key] = ss
    assert len(out) == 11811
    return [(key, out[key]) for key in sorted(out)]


def compute():
    assert not any('PENDING' in h for hs in PACKAGES.values() for h in hs)
    pins = {str((P/n/f).relative_to(ROOT)): h for n, hs in PACKAGES.items()
            for f, h in zip(('data.json', 'verify.py', 'README.md',
                             'independent_audit.py', 'independent_audit.json'), hs)}
    pins[ACTUAL] = ACTUAL_SHA
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    for n in PACKAGES:
        r = json.loads((P/n/'independent_audit.json').read_text())
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == PACKAGES[n][1]
        assert r.get('subject_data_sha256', r.get('data_sha256')) == PACKAGES[n][0]
        assert r.get('audit_source_sha256', r.get('independent_source_sha256')) == PACKAGES[n][3]
    # Retain only the complete physical geometry/readout interface of the
    # largest completed leaf after authenticating its entire immutable file.
    j7data = json.loads((P/J7/'data.json').read_text())
    assert j7data['complete_precise_mu1_P4_P5_H5_full_AH3_J7_exclusion']
    assert j7data['both_original_P4_P5_outside_expansions_retained']
    assert j7data['narrow_point8_P4H4_negative_used'] is False
    j7rows = {}
    for r in j7data['all11811_actual_S3_restrictions_and_complete_rank7_quotient_covers']:
        key = tuple(sorted(span(r['full_original_AH_S_basis'])))
        assert key not in j7rows
        j7rows[key] = dict(original_leaf_S_index=r['actual_S3_index'],
                          physical_AnnS_mod_x_basis=r['physical_AnnS_mod_x_basis'],
                          all8_actual_full_third_slice_matrices=r['all8_actual_full_third_slice_matrices'],
                          actual_third_image_rank=r['actual_third_image_rank'],
                          N_intersection_dimension=r['N_intersection_dimension'])
    assert len(j7rows) == 11811
    del r, j7data
    gc.collect()
    ds = {n: json.loads((P/n/'data.json').read_text()) for n in PACKAGES if n != J7}
    assert ds[REF]['full_defect_rank_interval'] == [2, 4]
    assert ds[COMMON]['precise_mu1_other_C_point_lower_bound'] == 9
    assert ds[COMMON]['original_selected_active_radical_rank_lower'] == 2
    assert ds[FIRST]['entire_precise_mu1_active_first_line_excluded']
    assert ds[AH2]['all_precise_mu1_H5_full_AH_rank2_excluded']
    assert ds[AH2]['seven_D2_input_used_only_for_unconditional_rank9_catalogue']
    assert ds[AH2]['no_H4_or_H3_term_count_negative_applied']
    assert ds[J6]['all246_actual_J6_contexts_excluded']
    assert ds[J5]['six_N_contained_J5_not_negative']
    assert len(ds[J5]['all56_actual_rank8_and_common_kernel_obstructions']) == 56
    A = load('H5_master_actual_full_matrix', ROOT/ACTUAL)
    x = 64
    WB = [1, 4, 64, 128]
    W = span(WB)
    N = span([2, 8, 16, 32])
    D = span([1, 4, 128])
    AX = {s for s in range(256) if not dot(s, x)}
    assert A.radical(x) == W
    tensor = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
               for j in range(8)] for i in range(8)]
    TW = {(a, w): lin([lin(row, w) for row in tensor], a)
          for a in range(256) for w in WB}
    arithmetic = []
    survivor_ranks = []
    for s, b, d in product(range(6), range(5), range(5)):
        reason = ('DEFECT_RANK_LOWER_TWO' if d < 2 else
                  'DEFECT_IMAGE_NOT_IN_FULL_AH_SPAN' if d > s else
                  'SELECTED_ACTIVE_RANK_LOWER_TWO' if b < 2 else
                  'SAME_ORIGINAL_H5_ZERO_RELATION' if s+b > 5 else
                  'FULL_AH_RANK_TWO_OR_THREE')
        if reason == 'FULL_AH_RANK_TWO_OR_THREE':
            assert s in (2, 3)
            survivor_ranks.append([s, b, d])
        arithmetic.append(dict(full_original_AH_rank=s, original_BH_W_rank=b,
                               original_full_defect_rank=d, exact_same_role_conclusion=reason))
    assert survivor_ranks == [[2, 2, 2], [2, 3, 2], [3, 2, 2], [3, 2, 3]]
    outside_weights = []
    for p in range(6):
        reason = ('UNIQUE_OUTSIDE_KERNEL_IS_NONZERO' if p == 0 else
                  'OTHER_C_POINT_LOWER_NINE' if p+5 < 9 else 'ORIGINAL_P4_OR_P5')
        if reason == 'ORIGINAL_P4_OR_P5':
            assert p in (4, 5)
        outside_weights.append(dict(original_P_weight=p, original_H_weight=5,
                                    original_other_C_point_weight=p+5,
                                    exact_same_role_conclusion=reason))
    # Exact original H5/G8 support and P4-missing-slot/P5 frame maps.
    supports = []
    for pword in [w for w in range(1, 32) if w.bit_count() in (4, 5)]:
        pp = [i for i in range(5) if pword >> i & 1]
        missing = [i for i in range(5) if not pword >> i & 1]
        iorder = missing+pp
        for hh in combinations(range(5, 18), 5):
            gg = [i for i in range(5, 18) if i not in hh]
            perm = iorder+list(hh)+gg
            assert len(gg) == 8 and sorted(perm) == list(range(18))
            canonical_p = list(range(1, 5)) if len(pp) == 4 else list(range(5))
            canonical_c = canonical_p+list(range(5, 10))
            assert {perm[i] for i in canonical_p} == set(pp)
            assert {perm[i] for i in range(5, 10)} == set(hh)
            assert {perm[i] for i in range(10, 18)} == set(gg)
            assert {perm[i] for i in canonical_c} == set(pp)|set(hh)
            assert len(canonical_c) in (9, 10)
            supports.append(dict(original_P_slots=pp, original_missing_I_slots=missing,
                                 original_H5_slots=list(hh), original_G8_slots=gg,
                                 canonical_to_original_simultaneous_slot_permutation=perm,
                                 canonical_P_slots=canonical_p,
                                 original_other_C_point_weight=len(canonical_c)))
    assert len(supports) == 7722
    ah2map = {tuple(r['same_full_original_S_points']): r
              for r in ds[AH2]['all2667_full_original_AH_planes_and_exact_leaves']}
    s2 = sorted({(0,)+tuple(sorted((a, b, a ^ b)))
                 for a, b in combinations(sorted(AX-{0}), 2)})
    assert len(s2) == 2667 and set(s2) == set(ah2map)
    rank2cases = []
    for key in s2:
        r = ah2map[key]
        assert rank(key) == 2
        ni = rank(set(key) & N)
        assert ni == r['S_intersection_N_dimension']
        rank2cases.append(dict(full_original_S_nonzero_points=list(key[1:]),
                               S_intersection_N_dimension=ni,
                               exact_completed_original_factor_leaf=AH2))
    j6rows = {tuple(sorted(span(r['full_original_S_basis']))): r
              for r in ds[J6]['all210_same_role_original_common_C_cancellation_cases']+
              ds[J6]['all36_same_original_H_middle_image_obstructions']}
    j5neg = {tuple(sorted(span(r['full_original_S_basis']))): r
             for r in ds[J5]['all56_actual_rank8_and_common_kernel_obstructions']}
    j5positive = {tuple(sorted(span(r['full_original_S_basis']))): r
                  for r in ds[J5]['all6_actual_rank7_positive_controls']}
    cancel = {tuple(sorted(span(r['full_original_S_basis']))): r
              for r in ds[CANCEL]['all309_actual_lower_J_contexts']}
    assert len(j6rows) == 246 and len(j5neg) == 56 and len(j5positive) == 6
    counts = Counter()
    spectrum = Counter()
    rank3cases = []
    j7cells = 0
    direct_cells = 0
    matched_j6 = set()
    matched_j5 = set()
    for index, (key, S) in enumerate(all_S3()):
        assert key in j7rows
        ni = rank(set(key) & N)
        annS = {v for v in range(256) if all(not dot(s, v) for s in S)}
        ab = basis(annS, [x])[1:]
        assert len(ab) == 4
        cols = [sum(dot(TW[a, w], 1 << k) << (4*i+j)
                    for i, a in enumerate(ab) for j, w in enumerate(WB)) for k in range(8)]
        jr = rank(cols)
        spectrum[f'J{jr}'] += 1
        direct_cells += 128
        inherited = j7rows[key]
        assert inherited['actual_third_image_rank'] == jr
        assert inherited['N_intersection_dimension'] == ni
        oldab = inherited['physical_AnnS_mod_x_basis']
        assert span([x]+oldab) == annS
        oldcols = [sum(dot(TW[a, w], 1 << k) << (4*i+j)
                       for i, a in enumerate(oldab) for j, w in enumerate(WB)) for k in range(8)]
        assert inherited['all8_actual_full_third_slice_matrices'] == oldcols
        j7cells += 128
        if jr == 6:
            r = j6rows[key]
            assert r['all8_actual_third_slice_matrices16'] == cols
            assert r['unconditional_actual_ordinary_rank_lower'] == 8
            matched_j6.add(key)
        elif jr == 5:
            r = j5neg[key] if ni == 2 else j5positive[key]
            assert r['all8_actual_full_third_slice_matrices'] == cols
            matched_j5.add(key)
            if ni == 3:
                assert r['actual_rank8_claim'] is False
                assert len(r['complete_rankone_containing_space_cover']['all_positive_generated_seven_space_controls']) == 8
        if ni == 3:
            assert set(key) <= N and jr in (5, 6)
            leaf = FIRST
            reason = 'S_INSIDE_N_FORCES_SAME_ORIGINAL_FIRST_LINE'
        elif jr == 7:
            leaf = J7
            reason = 'EXACT_ORIGINAL_P4_OR_P5_H5_J7_EXCLUSION'
        elif jr == 6:
            leaf = J6
            reason = 'EXACT_SAME_ORIGINAL_H5_J6_EXCLUSION'
        elif jr == 5:
            assert key in j5neg and ni == 2
            leaf = J5
            reason = 'JOINT_SAME_H_MIDDLE_IMAGE_RANK4_VERSUS2'
        else:
            assert jr == 4 and set(key) == D
            r = cancel[key]
            assert r['original_S3_index'] in ds[CANCEL]['all211_applicable_original_S3_indices']
            assert r['rho_actual_ordinary_rank_lower'] == 6 and r['k_dimension'] == 4
            assert 6+4 >= 8+2
            assert r['all8_actual_third_slice_matrices16'] == cols
            leaf = CANCEL
            reason = 'COMMON_C_QUOTIENT_DEFECT_RHO6_K4_G8'
        counts[leaf] += 1
        rank3cases.append(dict(full_original_S_basis=S, same_full_original_S_points=list(key),
                               S_intersection_N_dimension=ni, actual_full_third_image_rank=jr,
                               own_physical_AnnS_mod_x_basis=ab,
                               all8_own_actual_full_third_slice_matrices=cols,
                               inherited_J7_domain_index=inherited['original_leaf_S_index'],
                               exact_completed_same_original_factor_leaf=leaf,
                               exact_same_original_factor_reason=reason))
    assert matched_j6 == set(j6rows)
    assert matched_j5 == set(j5neg)|set(j5positive)
    assert spectrum == {'J7': 11502, 'J6': 246, 'J5': 62, 'J4': 1}
    assert counts == {FIRST: 15, J7: 11502, J6: 237, J5: 56, CANCEL: 1}
    assert len(rank3cases) == 11811 and direct_cells == j7cells == 1511808
    # The same full actual transports were checked in the H5/AH2 input;
    # reconstruct every basis coefficient with the new literal primitive.
    maps = ds[AH2]['all28_actual_simultaneous_full_input_and_covector_transports']
    assert len(maps) == 28
    trace_checks = 0
    dual_checks = 0
    for r in maps:
        xx = r['actual_SEM_center']
        imgs = r['full_input_images']
        back = r['inverse_input_images']
        dual = r['full_covector_images']
        assert lin(imgs, xx) == x and rank(imgs) == rank(back) == 8
        assert all(lin(back, lin(imgs, v)) == v for v in range(256))
        assert {lin(imgs, v) for v in A.radical(xx)} == W
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(imgs[i], imgs[j], imgs[k]) == A.tr(1 << i, 1 << j, 1 << k)
            trace_checks += 1
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), imgs[i]) == dot(c, 1 << i)
                dual_checks += 1
    assert trace_checks == 14336 and dual_checks == 57344
    graph = load('H5_master_complete_legacy_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Entire precise ordinary binary mu1 H5 branch excluded, exact original P4/H5/G8 or P5/H5/G8 after otherC>=9; full factor roles and all lifts retained.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins,
               mathematical_predecessor_packages=list(PACKAGES),
               all150_complete_H5_full_rank_arithmetic_cases=arithmetic,
               all4_remaining_original_H_rank_triples=survivor_ranks,
               all6_original_P_weight_and_other_C_point_cases=outside_weights,
               all7722_exact_original_P4_or_P5_H5_G8_slot_maps=supports,
               all2667_full_AH_rank2_physical_leaf_maps=rank2cases,
               all11811_full_AH_rank3_actual_physical_leaf_maps=rank3cases,
               complete_actual_S3_third_image_census=dict(spectrum),
               complete_disjoint_original_AH_rank3_leaf_census=dict(counts),
               own_actual_S3_restriction_coefficients_checked=direct_cells,
               inherited_J7_actual_restriction_coefficients_checked=j7cells,
               all246_J6_contexts_matched_before_disjoint_assignment=True,
               all56_negative_and6_positive_J5_contexts_matched=True,
               six_J5_positive_controls_and9_J6_N_cases_go_to_firstline=True,
               same_P4_missing_slot_and_P5_full_outside_frame_roles=True,
               all28_same_full_original_input_and_covector_transports=maps,
               full_trace_transport_cells=trace_checks,
               full_covector_dual_pairings=dual_checks,
               complete_precise_mu1_H5_original_factor_exclusion=True,
               complete_precise_mu1_P4H5_and_P5H5_exclusions=True,
               selected_own_B_point_unrestricted=True,
               all_original_full_lifts_projected_zeros_and_repetitions_retained=True,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               entire_mu1_or_zero_mu_or_general_SEM13_excluded=False,
               extension_field_rank_claim=None, global_rank_claim=None,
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
    r = dict(status='COMPLETE_PRECISE_MU1_H5_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
             source_sha256=sha(HERE/'verify.py'),
             mathematical_specification_sha256=sha(HERE/'README.md'),
             full_rank_arithmetic_cases=150, original_support_maps=7722,
             full_AH_rank2_planes=2667, full_AH_rank3_planes=11811,
             disjoint_AH_rank3_leaf_counts=data['complete_disjoint_original_AH_rank3_leaf_census'],
             total_same_actual_restriction_coefficients_checked=3023616,
             complete_precise_mu1_H5_original_factor_exclusion=True,
             selected_own_B_point_unrestricted=True,
             entire_mu1_or_global_rank_claim=False,
             formal_pending=True, production_admitted=False, global_rank_claim=None,
             seconds=time.monotonic()-start)
    if args.preflight:
        assert not args.freeze
        print(json.dumps(dict(r, preflight_only=True), indent=2))
        return
    if args.freeze:
        assert not (HERE/'data.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == json.loads((HERE/'data.json').read_text())
    r['data_sha256'] = sha(HERE/'data.json')
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(r, indent=2)+'\n')
    print(json.dumps(r, indent=2))


if __name__ == '__main__':
    main()
