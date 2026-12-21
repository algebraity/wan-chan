"""Whole precise H9: full original-factor composition after proof-first specification.

AH5 peer pins were bound only after explicit final root restoration.
No constituent negative verifier is imported or executed.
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
PRIOR = 'semisimple_near5_thirteen_mu1_H8_complete_obstruction18'
SMALL = 'semisimple_near5_thirteen_mu1_G_le5_AH_small_obstruction18'
CAPACITY = 'semisimple_radical_shared_middle_capacity_char2'
AH5 = 'semisimple_near5_thirteen_mu1_H9_Hrank5_obstruction18'
AH6 = 'semisimple_near5_thirteen_mu1_H9_Hrank6_middle_rank3_obstruction18'
PARITY = 'semisimple_W_three_space_NN_five_active_parity_obstruction_F2'
FILES = ['data.json', 'verify.py', 'README.md', 'independent_audit.py', 'independent_audit.json']
PACKAGES = {
    PRIOR: ['c19aa33232c55c7f3ee9a4cafd85c080de034f6d2d272009d1f96f5a50ebb38c', '3c93688a276ec6e0f2eaee6bd2f2c46c49050dbad4d2fbda45260f06c47b4f04', '414fd2e2aa2bff96b8a087622db404a9e289e7e14abb0273b7d21d0780a4e95c', 'e8361b1819c39e8eeccf1258789edda7445f6d70f279e6b37121ee2eff3bf8de', '15b6d79c19defd85cf12b8954011684f89ee13a1aebf4529c270fa0f02db6c36'],
    SMALL: ['243d92ce95699c3a31b6199c6ede7643f3ad9919741755c65db1dce192f7fc1f', 'cb07518055b9d4e5413925562e6fbf38b6c9464da80241cdfd6eca2ab0000cf9', '9005c47ddd8844319304082ff89ed153de6018ff6076e463d71f863036fca3b9', 'f7f803d8a9042092624145b93af5e7c808c5158675408b04c73a0cbf33388cb4', '2ba76d7385135c16dfbaa6d9e8c860e7a827a9a41bbff091d80e22a0aa5c76dc'],
    CAPACITY: ['a79008576c83852b349e29cab06ebff229fce519724eb44e48c5b1d86a896ae7', '93bd002bb1c62050fb1cc8acae60815bf241497f463a1d67aced8b7080306cd5', 'fbbfb2a313dcd6e1b2e5d57dbadca037d09797117d9d00ed8d46758a4c6ea1ac', 'b3910ddbf0737f7d674fd7da84dfa9cad2c698c1d4d46bbc4e0034dba96446ff', 'b147a04fa3bdb9d2ad6730a60eb62347dca8ad0cf485e566005efd52d39c87c0'],
    AH5: ['6c61e92e0730e9d62f11ad4f670e17debe2197aee0b7ffb12ece61a05d56d19c', '37df212ca2f3f276627aa188c26999796f5b0ef304a06c55ddcdc3ddf7062d51', '2c40af3397275ac23bf4438074dfe36c51884bc71777c32eb4aaa06c35792be9', '271ee403bb5ed45e6e006497fe9e023295fcb18c525e9a6727fdf8857ba05cfc', '9d91aea888d10a83898da5c5adc71b3e8eabbe7ea901d43d5fcfdf7df7e38262'],
    AH6: ['c0ed6db3e870401a1d2b263a6ec26a04ce7ee1c1231553c5897118a2d44fbea8', '0788eeb60ea9a6405d43ea0aea760e4713cae137a697cdbbbb01580cada0e424', '9aaa8b6aaa3f612f01dec854eeebcd3805ec680b5e74850cc6d67f513eac67c9', '77360294015a2e61ea490f08f9d32be037ddbd5302f736ca4f06a5f343b81f57', '94fc0c74e39f4f746ba0a58a8c59a3cca2682e55c0814b41eab6e8f83bf08c97'],
    PARITY: ['075535e711125b85a68af548f6c8231ad3dfd2545d364cccfac7f952dcf487ae', 'f7ec75860194299e741bb964d1a8bb1569fed6cd82d9a29c8e850f78428a58c4', '29d978ed9c829e047866a1f00d4564a22ad238497e4db5a6c3ed9e09e4eb7c6a', '2c99241db83a9435b4da350b862d465069ca3135f3da34f733843ea1498eae35', '33927ff3638899af0082b530fc00257e5f74a2f5ee039aff73b02ba1bf3224ac'],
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


def remainder(value, rows):
    for k in sorted(rows, reverse=True):
        if value >> k & 1:
            value ^= rows[k]
    return value


def annihilator(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def fullN_lifts(a, c):
    return [sum(c << (32*i+8*j) for i in range(8) if a >> i & 1) for j in range(4)]


def fixed_fullN(S, T):
    units = [1 << i for i in range(8)]
    cols = [sum(T(X, n) << (32*i+8*j) for i in range(8) if a >> i & 1
                for j, n in enumerate(NB)) for a in units]
    cols += [sum(c << (32*i+8*j) for i, a in enumerate(units)
                 for j, n in enumerate(NB) if dot(T(a, n), X)) for c in units]
    for a, c in product(NB, NB):
        cols.extend(fullN_lifts(a, c))
    for a, c in product(S, units):
        cols.extend(fullN_lifts(a, c))
    ni = physical(span(S) & span(NB))
    for a, c in product(units, ni):
        cols.extend(fullN_lifts(a, c))
    return cols


def compute():
    assert all('PENDING' not in h for hs in PACKAGES.values() for h in hs), \
        'AH5 final root and historical receipt restoration are still pending.'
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
        if n in (AH5, PARITY):
            anchors = r['subject_hashes']
            assert set(anchors) == {'verify.py','README.md','data.json','verification.json'}
            assert anchors['verify.py'] == hs[1] and anchors['README.md'] == hs[2]
            assert anchors['data.json'] == hs[0]
            receipt = str((P/n/'verification.json').relative_to(ROOT))
            assert sha(ROOT/receipt) == anchors['verification.json']
            pins[receipt] = anchors['verification.json']
        else:
            assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == hs[1]
            assert r.get('subject_data_sha256', r.get('data_sha256')) == hs[0]
        if n == AH6:
            assert r['mathematical_specification_sha256'] == hs[2]
            receipt = str((P/n/'verification.json').relative_to(ROOT))
            assert sha(ROOT/receipt) == r['primary_receipt_sha256']
            pins[receipt] = r['primary_receipt_sha256']
        assert r.get('audit_source_sha256', r.get('independent_source_sha256')) == hs[3]
    prior, small, capacity, ah5, ah6, parity = (inputs[n] for n in [PRIOR, SMALL, CAPACITY, AH5, AH6, PARITY])
    assert prior['complete_precise_mu1_H8_original_factor_exclusion']
    assert prior['precise_mu1_inside_H_lower_bound'] == 9
    assert prior['precise_mu1_original_G_upper_bound'] == 4
    assert prior['precise_mu1_fixed_other_C_point_lower_bound'] == 10
    assert small['original_G_at_most5_forces_full_original_AH_rank_lower'] == 5
    assert not small['H7_tensor_negative_conclusion_or_H7_count_premise_used']
    assert small['negative_mathematical_predecessors'] == []
    assert capacity['same_H_supplies_entire_common_kernel_tensor']
    assert capacity['full_original_CG_annihilator_kept_without_pair_independence']
    assert dict((r['physical_R_dimension_lower'], r['joint_middle_image_dimension_lower'])
                for r in capacity['all_joint_middle_capacity_dimension_implications'])[3] == 3
    assert ah5['scoped_H9_full_AH_rank5_excluded'] and not ah5['whole_H9_excluded']
    assert ah5['zero_and_repeated_projected_G_products_retained_until_rank4_derived']
    assert ah5['full_CG_rank_not_assumed_before_provided_lower_and_kernel_cover']
    assert ah6['H9_full_AH_rank6_middle_rank3_excluded']
    assert not ah6['H8_or_other_H9_tensor_negative_conclusion_used']
    assert ah6['negative_mathematical_predecessors'] == []
    assert parity['five_source_active_restricted_expression_excluded']
    assert not parity['unrestricted_five_term_or_intrinsic_rank10_claim']
    tradeoffs = []
    for s, b in product(range(8), range(5)):
        route = ('COUNT_INDEPENDENT_FULL_AH_LOWER5' if s < 5 else
                 'SAME_ORIGINAL_CG_KERNEL_SHARED_MIDDLE_LOWER3' if b < 3 else
                 'SAME_NINE_ORIGINAL_H_COLUMNS_ZERO_PRODUCT' if s+b > 9 else
                 AH5 if s == 5 else AH6)
        tradeoffs.append(dict(full_original_AH_rank=s, original_BH_W_rank=b,
                              exact_same_original_rank_route=route))
    allowed = [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in tradeoffs
               if r['exact_same_original_rank_route'] in (AH5, AH6)]
    assert allowed == [(5,3),(5,4),(6,3)]

    A = load('whole_H9_literal_actual_arithmetic', ROOT/ACTUAL)
    W = span(WB)
    assert A.radical(X) == W and annihilator(WB) == span(NB)
    primitive = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
                  for j in range(8)] for i in range(8)]
    @cache
    def T(a, b):
        return lin([lin(row, b) for row in primitive], a)
    assert all(T(X, w) == 0 for w in W)

    # First-space catalogue S5: never a replacement for the C_G kernel.
    expected5 = {tuple(sorted(span(r['full_original_AH_S5_basis']))): r
                 for r in ah5['all2667_actual_original_AH_S5_domains']}
    rankones = [sum(b << (4*i) for i in range(2) if a >> i & 1)
                for a in range(1,4) for b in range(1,16)]
    domains5, own5, jc5, cells5 = [], {}, Counter(), 0
    for S in subspaces(ANNX, 5):
        old = expected5.pop(tuple(sorted(span(S))))
        ab = physical(annihilator(S), [X])[1:]
        assert len(ab) == 2 and [X]+ab == old['exact_full_first_annihilator_basis']
        cols = [sum(dot(T(a,w), 1 << k) << (4*i+j)
                    for i,a in enumerate(ab) for j,w in enumerate(WB)) for k in range(8)]
        assert cols == old['all8_actual_projected_slice_columns']
        rows = pivots(cols)
        j = len(rows)
        assert j == old['actual_J_rank']
        groups = {}
        for point in rankones:
            groups.setdefault(remainder(point, rows), []).append(point)
        inside = groups.pop(0, [])
        rho = (j if rank(inside) == j else j+1
               if any(rank(inside+v) == j+1 for v in groups.values()) else j+2)
        assert rho == old['necessary_provided_rank_lower_only'] and rho >= 4
        q = physical(span(T(a,w) for a in ab for w in WB))
        assert span(q) == span(old['actual_full_third_Q_basis']) and len(q) == j
        rec = dict(full_original_AH_S5_basis=S, exact_original_AH5_leaf_S5_index=old['actual_S5_index'],
                   exact_full_first_annihilator_basis=[X]+ab, all8_actual_projected_slice_columns=cols,
                   actual_full_third_Q_basis=q, actual_J_rank=j, unconditional_provided_rank_lower=rho)
        domains5.append(rec)
        own5[old['actual_S5_index']] = rec
        jc5[j] += 1
        cells5 += 64
    assert not expected5 and len(domains5) == 2667 and cells5 == 170688
    kernels5 = []
    for old in ah5['all66_original_full_CG_kernel_controls']:
        rec = own5[old['actual_S5_index']]
        rb = old['full_original_CG_common_kernel_R_basis']
        rdim = 4+rec['unconditional_provided_rank_lower']-rec['actual_J_rank']
        assert len(rb) == rank(rb) == rdim and X in span(rb)
        assert span(rb) <= annihilator(rec['actual_full_third_Q_basis'])
        assert span(old['full_AnnR_covector_basis']) == annihilator(rb)
        kernels5.append(dict(exact_original_AH5_leaf_S5_index=old['actual_S5_index'],
                             full_original_CG_common_kernel_R_basis=rb,
                             derived_kernel_dimension_lower=rdim, exact_leaf_route=old['outcome']))
    assert len(kernels5) == 66
    exact5 = 0
    for domain in ah5['all18_J4_domains_with630_subsets_and378_unique_full_readouts']:
        rec = own5[domain['actual_S5_index']]
        ab = rec['exact_full_first_annihilator_basis'][1:]
        for f in domain['all_four_element_subsets']:
            if f['actual_provided_rank'] != 4:
                continue
            products = f['original_projected_G4_products']
            cg, ag, bw = (f[k] for k in ['all4_unique_full_original_CG_covectors',
                                         'all4_canonical_full_original_AG_lifts','all4_original_nonzero_B_G_W_words'])
            assert rank(products) == rank(cg) == 4 and span(cg) == span(rec['actual_full_third_Q_basis'])
            assert all(not dot(a,X) for a in ag) and all(not dot(c,X) for c in cg)
            for i in range(4):
                assert products[i] == sum(bw[i] << (4*j) for j,e in enumerate(ab) if dot(ag[i],e))
            for k,column in enumerate(rec['all8_actual_projected_slice_columns']):
                assert lin(products, sum((c >> k & 1) << i for i,c in enumerate(cg))) == column
            exact5 += 1
    assert exact5 == 378
    parity_E = {tuple(sorted(span(r['physical_E3_basis_with_x_first']))):r
                for r in parity['all7_physical_E3_and_invertibility_parity_interfaces']}
    parity_matches = []
    for old in ah5['all7_same_original_five_active_parity_applications']:
        rec = own5[old['actual_S5_index']]
        S, q = rec['full_original_AH_S5_basis'], rec['actual_full_third_Q_basis']
        E = annihilator(S)
        assert span(NB) <= span(S) and span(q) <= annihilator(NB)
        assert E <= W and len(E) == 8 and X in E
        e = parity_E[tuple(sorted(E))]
        assert old['exact_completed_parity_E3_index'] == e['actual_E3_index']
        assert old['full_original_CG_span_equals_actual_Q_from_derived_G_rank4']
        assert rec['unconditional_provided_rank_lower'] == 4 and rec['actual_J_rank'] == 3
        parity_matches.append(dict(exact_original_AH5_leaf_S5_index=old['actual_S5_index'],
                                  exact_completed_parity_E3_index=e['actual_E3_index'],
                                  same_original_source_active_I=list(range(5)), exact_E_input_points=sorted(E)))
    assert len(parity_matches) == len(parity_E) == 7

    # Independently reconstruct every S6, all ten tight u, and all1270
    # same-factor necessary controls; no leaf verifier/helper is imported.
    expected6 = {tuple(sorted(span(r['full_original_AH_S6_basis']))):r
                 for r in ah6['all127_original_full_AH_S6_domains']}
    point_data = {r['actual_H_middle_kernel_point']:r
                  for r in ah6['all15_actual_nonzero_H_middle_kernel_points_and_full_matrices']}
    tight, point_matches = {}, []
    for u in sorted(W-{0}):
        fullrows = [T(1 << i,u) for i in range(8)]
        nu = physical(span(fullrows))
        radical = annihilator(nu)
        old = point_data[u]
        assert fullrows == old['full_actual_contraction_rows']
        assert rank(fullrows) == old['actual_full_matrix_rank']
        assert sorted(radical) == old['all_actual_radical_points']
        if len(nu) == 4:
            tight[u] = (nu, radical)
        else:
            assert len(nu) == 6
        point_matches.append(dict(actual_H_middle_kernel_point=u, full_actual_contraction_rows=fullrows,
                                  actual_rank=len(nu), full_tight_image_basis=nu))
    assert len(tight) == 10 and len(point_matches) == 15
    old_controls = {(r['actual_S6_index'],r['actual_tight_middle_point']):r
                    for r in ah6['all1270_complete_original_S6_tight_point_necessary_controls']}
    domains6, controls6, outcomes6, cells6, pairings6 = [], [], Counter(), 0, 0
    TN = sum(T(1 << i,n) << (32*i+8*j) for i in range(8) for j,n in enumerate(NB))
    for S in subspaces(ANNX, 6):
        old = expected6.pop(tuple(sorted(span(S))))
        v = min(annihilator(S)-{0,X})
        outputs = [T(v,w) for w in WB]
        assert old['exact_full_first_annihilator_basis'] == [X,v]
        assert outputs == old['all4_actual_nontrivial_first_W_output_covectors']
        domains6.append(dict(full_original_AH_S6_basis=S, exact_original_AH6_leaf_S6_index=old['actual_S6_index'],
                             exact_full_first_annihilator_basis=[X,v], all4_actual_full_third_outputs=outputs))
        cells6 += 32
        fixed = fixed_fullN(S,T)
        for u,(nu,radical) in tight.items():
            c = old_controls.pop((old['actual_S6_index'],u))
            outcome = c['outcome']
            qinside = all(q in span(nu) for q in outputs)
            if not qinside:
                assert outcome == 'positive_actual_output_space_contradiction'
                w,z = c['actual_middle_input_w'],c['actual_third_input_z']
                assert c['actual_first_input_v'] == v and w in W and z in radical
                assert c['actual_full_output_covector'] == T(v,w) and dot(T(v,w),z) == 1
            elif v in radical:
                assert outcome == 'positive_actual_first_kernel_contradiction'
                assert c['actual_first_input_v'] == v
                w,z = c['actual_middle_input_w'],c['actual_third_input_z']
                assert w in W and dot(T(v,w),z) == 1 and all(not dot(a,v) for a in nu)
            else:
                assert outcome == 'positive_actual_fullN_contradiction' and u == X
                f = c['positive_original_fullN_functional']
                generators = fixed+[g for a,z in product(nu,nu) for g in fullN_lifts(a,z)]
                assert dot(f,TN) == 1 and all(not dot(f,g) for g in generators)
                pairings6 += len(generators)+1
            outcomes6[outcome] += 1
            controls6.append(dict(exact_original_AH6_leaf_S6_index=old['actual_S6_index'],
                                  actual_same_original_H_middle_kernel_point=u, exact_leaf_route=outcome))
    assert not expected6 and not old_controls and len(domains6) == 127 and len(controls6) == 1270
    assert cells6 == 4064 and outcomes6 == ah6['exact_positive_complete_control_census']

    # This is a SEPARATE physical C-kernel family. For G4 its actual full
    # kernel has dimension>=4 and contains at least one such R3 through x.
    capacities, seenR, capacity_census = [], set(), Counter()
    for qp in subspaces(ANNX,2):
        rb = [X]+qp
        key = tuple(sorted(span(rb)))
        assert key not in seenR and rank(rb) == 3
        seenR.add(key)
        labels = [[1 << i,r] for i in range(8) for r in rb]
        rows = [sum(dot(T(a,w),r) << j for j,w in enumerate(WB)) for a,r in labels]
        m = rank(rows)
        assert m >= 3
        capacity_census[m] += 1
        capacities.append(dict(physical_full_CG_kernel_R3_basis=rb, actual_row_labels=labels,
                               all_actual_joint_middle_rows=rows, actual_middle_rank=m,
                               positive_actual_three_minor=positive_three_minor(rows)))
    assert len(capacities) == len(seenR) == 2667

    small_supports = {tuple(r['original_G']):r for r in
                      small['all2380_original_G_at_most5_H_complement_and_intrinsic_rank12_count_maps']
                      if len(r['original_G']) == 4}
    support5 = {(r['original_P_word'],tuple(r['original_H'])):r for r in ah5['all22165_original_P_H9_G4_support_maps']}
    support6 = {(r['original_P_word'],tuple(r['original_H'])):r for r in ah6['all22165_original_P_H9_G4_support_maps']}
    supports, digest = [], hashlib.sha256()
    assert len(small_supports) == 715 and len(support5) == len(support6) == 22165
    for p in range(1,32):
        for hh in combinations(range(5,18),9):
            gg = sorted(set(range(5,18))-set(hh))
            order = list(range(5))+list(hh)+gg
            a,b,prior_map = support5[p,hh],support6[p,hh],small_supports[tuple(gg)]
            assert a['canonical_to_original_whole_slot_order'] == b['canonical_to_original_slot_order'] == order
            assert a['original_G'] == b['original_G'] == gg
            assert a['original_H'] == b['original_H'] == prior_map['original_H'] == list(hh)
            assert prior_map['original_I'] == list(range(5))
            routes = [[5,3,AH5],[5,4,AH5],[6,3,AH6]]
            supports.append(dict(original_P_word=p, original_H=list(hh), original_G=gg,
                                 canonical_to_original_whole_slot_order=order,
                                 all_same_original_full_first_middle_rank_routes=routes,
                                 same_original_source_selected_other_roles=[0,1,2]))
            stream(digest,[p,list(hh),gg,order,routes,[0,1,2]])
    assert len(supports) == 22165
    circuits = []
    c5 = {r['original_P_word']:r['all5_full_original_BI'] for r in ah5['all31_original_outside_P_circuit_calibrations']}
    c6 = {r['original_P_word']:r['all5_full_original_B_I_columns'] for r in ah6['all31_original_outside_P_circuit_calibrations']}
    for p in range(1,32):
        bs = c5[p]
        assert bs == c6[p] and rank(bs) == 4 and [w for w in range(32) if not lin(bs,w)] == [0,p]
        circuits.append(dict(original_nonzero_P_word=p, all5_full_original_BI=bs, unique_nonzero_kernel_word=p))
    frontiers, fc = [], Counter()
    for p,h in product(range(1,6),range(14)):
        route = 'PRIOR_WHOLE_H8_H_AT_LEAST9' if h < 9 else 'NEW_WHOLE_H9_EXCLUSION' if h == 9 else 'RETAINED_H_AT_LEAST10'
        if h >= 10:
            assert 13-h <= 3 and p+h >= 11
        fc[route] += 1
        frontiers.append(dict(original_nonzero_P_weight=p, original_H_count=h, original_G_count=13-h,
                              exact_original_fixed_other_C_point=p+h, exact_original_frontier_route=route))
    assert fc == {'PRIOR_WHOLE_H8_H_AT_LEAST9':45,'NEW_WHOLE_H9_EXCLUSION':5,'RETAINED_H_AT_LEAST10':20}
    transports = ah5['all28_actual_input_inverse_and_full_original_covector_transports']
    tc = dc = 0
    for r in transports:
        x,images,back,dual = (r[k] for k in ['actual_semisimple_center','full_input_images','full_inverse_input_images','full_original_covector_images'])
        assert lin(images,x) == X and rank(images) == rank(back) == 8
        assert {lin(images,v) for v in A.radical(x)} == W
        assert all(lin(back,lin(images,v)) == v for v in range(256))
        for c,i in product(range(256),range(8)):
            assert dot(lin(dual,c),images[i]) == dot(c,1 << i)
            dc += 1
        for i,j,k in product(range(8),repeat=3):
            assert A.tr(images[i],images[j],images[k]) == A.tr(1 << i,1 << j,1 << k)
            tc += 1
    assert len(transports) == 28 and (tc,dc) == (14336,57344)
    modes = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)],repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == A.tr(*abc)
            modes += 1
    assert modes == 3072
    graph = load('whole_H9_complete_dependency_graph',HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'] and graph['all_transitive_shortcuts_redundant'],graph['errors']
    out = dict(scope='Complete precise ordinary binary mu1 H9/G4 same-original-factor composition.',
               source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, mathematical_predecessor_packages=list(PACKAGES),
               all40_same_nine_original_H_columns_rank_routes=tradeoffs,
               exact_original_H9_possible_full_first_middle_rank_pairs=[[5,3],[5,4],[6,3]],
               all2667_actual_original_AH_S5_literal_leaf_matches=domains5,
               actual_S5_J_rank_census={str(k):v for k,v in sorted(jc5.items())}, literal_S5_interface_coefficients=cells5,
               all66_original_AH5_full_C_kernel_interface_controls=kernels5,
               derived_AH5_full_C_readout_frames_checked=exact5,
               all7_same_original_parity_E3_interfaces=parity_matches,
               all127_actual_original_AH_S6_literal_leaf_matches=domains6,
               literal_S6_interface_coefficients=cells6,
               all15_actual_H_middle_kernel_point_matrix_matches=point_matches,
               all1270_exact_original_AH6_tight_point_interfaces=controls6,
               exact_AH6_route_census=dict(outcomes6), direct_AH6_fullN_generator_pairings=pairings6,
               all2667_SEPARATE_physical_full_CG_kernel_R3_capacity_controls=capacities,
               separate_C_kernel_joint_middle_rank_census={str(k):v for k,v in sorted(capacity_census.items())},
               original_AH_candidate_annihilators_not_identified_with_actual_CG_kernel=True,
               G4_full_C_kernel_dimension_at_least4_contains_one_of_all_R3=True,
               all31_original_P_full_circuit_calibrations=circuits,
               all22165_original_P_H9_G4_support_maps_and_exact_leaf_applications=supports,
               exact_same_original_rank_role_application_count=66495,
               exact_original_support_stream_sha256=digest.hexdigest(),
               all70_original_count_frontiers_and_fixed_other_C_values=frontiers,
               exact_original_count_frontier_census=dict(fc),
               all28_actual_input_inverse_and_full_original_covector_transports=transports,
               actual_trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
               all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
               actual_whole_mode_symmetry_coefficients=modes,
               full_schema_resolved_dependency_graph=graph, no_constituent_negative_verifier_executed=True,
               all_original_zero_repeated_products_and_full_lifts_retained=True,
               complete_precise_mu1_H9_original_factor_exclusion=True,
               precise_mu1_inside_H_lower_bound=10, precise_mu1_original_G_upper_bound=3,
               precise_mu1_fixed_other_C_point_lower_bound=11,
               other_C_lower11_uses_nonzero_P_only_after_new_H_lower10=True,
               selected_own_B_point_lower_bound=None, both_individual_opposite_point_lower11_claim=False,
               MAX11_or_zero_mu_whole_mu1_general_SEM13_claim=False,
               formal_pending=True, production_admitted=False, solver_calls=0,
               global_rank_claim=None, extension_field_rank_claim=None, global_certified_interval=[18,19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze',action='store_true')
    ap.add_argument('--preflight',action='store_true')
    args = ap.parse_args()
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_WHOLE_H9_SAME_ORIGINAL_FACTOR_COMPOSITION_PASS',
                  source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  full_nine_original_H_column_rank_controls=40, exact_allowed_rank_pairs=[[5,3],[5,4],[6,3]],
                  actual_AH_S5_domains=2667, actual_AH_S6_domains=127, actual_tight_middle_points=10,
                  exact_original_AH6_controls=1270, separate_actual_full_CG_kernel_R3_domains=2667,
                  original_P_H9_G4_supports=22165, exact_original_rank_role_matches=66495,
                  precise_mu1_H_lower_bound=10, precise_mu1_G_upper_bound=3,
                  precise_mu1_fixed_other_C_point_lower_bound=11,
                  selected_own_point_unrestricted=True, formal_pending=True,
                  production_admitted=False, whole_mu1_or_global_claim=False,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__ == '__main__':
    main()


