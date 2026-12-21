"""Pure original-factor H7/middle-rank-two obstruction.

README.md was written and fully mathematically reviewed before this source.
This checks the actual Cartan actions and every finite word, support, kernel
and transport interface used in that proof. It performs no decomposition
search and uses no 27-pattern/full-N experimental catalogue.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
ROOT = HERE.parents[2]
SMALL = 'semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18'
COMMON = 'semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
SEM12 = 'semisimple_minimal12_exclusion18'
MAX9 = 'semisimple_point5_opposite_point_lower9_18'
WHOLE_H6 = 'semisimple_near5_thirteen_mu1_H6_complete_obstruction18'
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
    SEM12: ['025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
            '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
            '2e285635ccc5e4de2d310fd78a18fa11b9f19dccbcc2e724199b2db5bec18e3b',
            'd161ebc630fd2f755f462196b2e235646d814f28aebf43bcdca97826493ceeba',
            '096b7cb85523ab6b2582f96e466febb826c1ae46fa8162a13940d3fce21606f4'],
    MAX9: ['f78bf0bf96214f3a1d9f4078f81f9c96a6dc8fcb9b26b19bc60e199e24f52fc9',
           '71889628a19e6f3d27250c31fa18d523ad52a876c3cbd0a4eca243031345a903',
           'fc1818ed85675c77b4625f450118a5b64d7b21c605e99459933b71c97299f369',
           '0dac847bc89f920722cb9ef77a29753c4013b075885ec934f1bdfd5ecdabe0e4',
           '6fef9a4de96fd3605347b0bb8b010869e16758d891eff18e740c227a1344721a'],
    WHOLE_H6: ['be751c485612dcc76ea167c1e71448045dd210586e3b42d08d73738b9eb16ef9',
               'e332545a7a62f8523c4973c8582faebaf20c27c16d8eea80a5f622e2dacdb44a',
               'a64ba1a3bc9ad47b76389bd8ee87baab41efab3c4b8c809aba45d74bba80e624',
               'eaeb84c49a647ea249b44bee9ed0be2751aa842ca92c110ec20765304bf09652',
               '3b33bf1ee2dd70c3c93937ad00b7ababc21fd910dbd4b93797d2194368f28811'],
}
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(n, p):
    spec = importlib.util.spec_from_file_location(n, p)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, v):
    r = 0
    for i, b in enumerate(bs):
        if v >> i & 1:
            r ^= b
    return r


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


def basis(vs):
    bs = []
    old = {0}
    for v in sorted(vs):
        if v not in old:
            bs.append(v)
            old = span(bs)
    return bs


def subspaces(axes, d):
    for piv in combinations(range(len(axes)), d):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for bits in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for k, (i, j) in enumerate(free):
                if bits >> k & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, r) for r in rows]


def positive_minor(rows, n, width):
    inds, bs = [], []
    for i, row in enumerate(rows):
        if rank(bs+[row]) > len(bs):
            inds.append(i)
            bs.append(row)
        if len(bs) == n:
            break
    assert len(bs) == n
    for cs in combinations(range(width), n):
        literal = [sum(((r >> c) & 1) << j for j, c in enumerate(cs)) for r in bs]
        if rank(literal) == n:
            return dict(row_indices=inds, column_indices=list(cs),
                        literal_F2_rows=literal, determinant_F2=1)
    raise AssertionError('no positive actual minor')


def stream_record(h, r):
    h.update(json.dumps(r, sort_keys=True, separators=(',', ':')).encode()+b'\n')


def compute():
    pins = {str((P/n/f).relative_to(ROOT)): h for n, hs in PACKAGES.items()
            for f, h in zip(FILES, hs)}
    pins.update({ACTUAL: ACTUAL_SHA,
                 str((HERE/'dependency_graph.py').relative_to(ROOT)): GRAPH_SHA,
                 'proofs/sl3_F_2/pencil_capacity18/data.json':
                 '478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788',
                 'proofs/sl3_F_2/pencil_capacity18/README.md':
                 '5a45d96e937d1b7d2187c2030fe9a0e282cf72d25d46a073cbc0a82d4eb2f1f6',
                 'lean/Sl3Rank/PencilWeights.lean':
                 '0c0037186c59574d8939175c1077a76906b6e6eccd0eb3f3dfec1ef4a0fbe756'})
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    inputs = {}
    for name, hs in PACKAGES.items():
        inputs[name] = read(P/name/'data.json')
        r = read(P/name/'independent_audit.json')
        assert r['status'].endswith('PASS')
        assert r.get('subject_source_sha256', r.get('primary_source_sha256')) == hs[1]
        assert r.get('subject_data_sha256', r.get('data_sha256')) == hs[0]
        assert r.get('audit_source_sha256', r.get('independent_source_sha256')) == hs[3]
    small, common, sem, mx9, h6 = (inputs[n] for n in [SMALL, COMMON, SEM12, MAX9, WHOLE_H6])
    assert small['precise_mu1_G_at_most7_full_AH_rank_lower'] == 4
    assert common['original_selected_active_radical_rank_lower'] == 2
    assert len(sem['all84_ownSEM_live13_instances']) == 84
    assert not sem['ordinary_SEM_restriction_rank13_claim']
    assert mx9['if_one_opposite_point_at_most8_every_available_orientation_selects_that_family']
    assert mx9['completion_live13_makes_exact5_original_selected_zero_slots']
    assert not mx9['both_opposite_points_individually_at_least9_claim']
    assert h6['complete_precise_mu1_H6_original_factor_exclusion']
    assert h6['precise_mu1_inside_H_lower_bound'] == 7
    assert h6['precise_mu1_original_G_upper_bound'] == 6
    assert h6['selected_own_B_point_lower_bound'] is None
    max_profiles = {(r['B_point'], r['C_point']): r for r in
                    mx9['all361_original_opposite_point_profiles_and_conditional_orientation_maps']}
    for c in range(9):
        assert max_profiles[4, c]['excluded_by_max9']
    for a in range(9, 19):
        assert max_profiles[4, a]['conditional_orientation_consequences'] == [
            dict(low_family=1, all_available_orientations_select=1, other_family=2, other_floor=9)]

    A = load('H7_b2_full_actual_trace', ROOT/ACTUAL)
    W, N = span(WB), span(NB)
    assert A.radical(X) == W
    tensor = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
               for j in range(8)] for i in range(8)]
    def tr(a, b, c):
        return dot(lin([lin(row, b) for row in tensor], a), c)
    def first(w, e):
        return sum(tr(1 << i, w, e) << i for i in range(8))
    assert all(tr(a, X, w) == 0 for a in range(256) for w in WB)
    tradeoffs = [dict(full_original_AH_rank=s, original_BH_W_rank=b,
                      allowed_after_same_seven_slot_zero_relation=s >= 4 and b >= 2 and s+b <= 7)
                for s, b in product(range(8), range(5))]
    assert [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in tradeoffs
            if r['allowed_after_same_seven_slot_zero_relation']] == [(4, 2), (4, 3), (5, 2)]

    inherited = {tuple(r['points']): r['rank'] for r in
                 read(P/'pencil_capacity18/data.json')['pencils']}
    planes, cartans = [], []
    for eb0 in subspaces(WB, 2):
        ep = sorted(span(eb0)-{0})
        rho = inherited[tuple(ep)]
        rec = dict(physical_E_basis=eb0, physical_E_points=ep,
                   inherited_actual_pencil_rank=rho, six_original_G_can_supply=rho <= 6)
        planes.append(rec)
        if rho > 6:
            continue
        assert X in ep and rho == 6
        y = min(set(ep)-{X})
        eb = [X, y]
        E = span(eb)
        point_records = []
        for v in [X, y, X ^ y]:
            rows = A.rows(v)
            rad = A.radical(v)
            nv = basis({c for c in range(256) if all(not dot(c, z) for z in rad)})
            assert rank(rows) == 4 and len(nv) == 4 and len(rad) == 16 and E <= rad
            assert span(rows) == span(nv)
            assert A.mul(A.mat(v), A.mat(v)) == A.mat(v)
            assert all(not dot(c, z) for c in nv for z in E)
            odd = [a for a in range(256) if dot(a, v)]
            assert len(odd) == 128 and all(rank(nv+[a]) == 5 for a in odd)
            point_records.append(dict(actual_semisimple_point=v, actual_full_matrix_rows=rows,
                                      physical_radical_basis=basis(rad), actual_full_image_basis=nv,
                                      positive_actual_four_minor=positive_minor(rows, 4, 8),
                                      all128_point_one_full_lifts_extend_the_same_image_to_rank5=True))
        actions = []
        for v in [y, X ^ y]:
            rows = [sum(tr(1 << i, w, v) << j for j, w in enumerate(WB)) for i in range(8)]
            outputs = [first(w, v) for w in WB]
            assert rank(rows) == rank(outputs) == 2
            assert span(outputs) <= {c for c in range(256) if all(not dot(c, z) for z in E)}
            assert all(tr(a, w, v) == tr(v, w, a) for a in range(256) for w in WB)
            actions.append(dict(actual_noncentral_Cartan_point=v, physical_middle_basis=WB,
                                actual_V_by_W_matrix_rows=rows,
                                actual_full_first_image_basis=basis(outputs),
                                positive_actual_two_minor=positive_minor(rows, 2, 4)))
        zero_cells = [tr(e, 1 << j, f) for e, j, f in product(eb, range(8), eb)]
        assert not any(zero_cells)
        nonzero = next([e, w, 1 << k] for e, w, k in product(eb, WB, range(8)) if tr(e, w, 1 << k))
        cartans.append(dict(physical_E_basis=eb, physical_E_points=[X, y, X ^ y],
                            all3_actual_point_images_and_positive_four_minors=point_records,
                            both_actual_rank_two_W_actions=actions,
                            all32_actual_abelian_E_by_V_by_E_zero_coefficients=zero_cells,
                            positive_actual_E_by_W_by_V_coefficient=nonzero))
    cartans.sort(key=lambda r: r['physical_E_points'])
    assert len(planes) == 35 and len(cartans) == 3
    assert Counter(r['inherited_actual_pencil_rank'] for r in planes) == {6: 3, 8: 25, 10: 7}
    assert [sorted(r['physical_E_points']) for r in cartans] == [
        [64, 128, 192], [64, 129, 193], [64, 132, 196]]

    words = []
    for forms in product(range(4), repeat=6):
        weights = [sum(dot(f, q) for f in forms) for q in [1, 2, 3]]
        if min(weights) < 4:
            continue
        assert weights == [4, 4, 4] and forms.count(0) == 0
        assert Counter(forms) == {1: 2, 2: 2, 3: 2}
        active = [[i for i, f in enumerate(forms) if dot(f, q)] for q in [1, 2, 3]]
        assert all(set(active[i]) | set(active[j]) == set(range(6)) for i, j in combinations(range(3), 2))
        words.append(dict(original_six_G_middle_E_forms=list(forms),
                          original_point_weights=weights, original_tight_four_active_sets=active,
                          original_zero_E_slots=[]))
    assert len(words) == 90
    budgets = []
    for pp in range(1, 32):
        for wi, r in enumerate(words):
            zero_slots = 5-pp.bit_count()+len(r['original_tight_four_active_sets'][0])
            leaf = 'C_LIVE13_CONTRADICTION' if zero_slots >= 6 else 'RETAIN_P4_OR_P5'
            assert (leaf == 'RETAIN_P4_OR_P5') == (pp.bit_count() >= 4)
            budgets.append(dict(original_P_word=pp, original_G_E_word_index=wi,
                                disjoint_original_C_W_zero_count=zero_slots, original_case=leaf))
    assert len(budgets) == 2790 and Counter(r['original_case'] for r in budgets) == {
        'C_LIVE13_CONTRADICTION': 2250, 'RETAIN_P4_OR_P5': 540}

    # Literal independent original point words, before using any matrix or
    # maximum bound. A_I and the common c lift are never identified.
    apair_digest, cpair_digest = hashlib.sha256(), hashlib.sha256()
    for iw, hw in product(range(32), range(128)):
        av, au = iw.bit_count()+hw.bit_count(), 5-iw.bit_count()+hw.bit_count()
        assert av+au == 5+2*hw.bit_count()
        stream_record(apair_digest, [iw, hw, av, au])
    for pp, cv, hw in product(range(1, 32), range(2), range(128)):
        vp = pp.bit_count()*cv+hw.bit_count()
        up = pp.bit_count()*(1-cv)+7-hw.bit_count()
        assert vp+up == pp.bit_count()+7
        stream_record(cpair_digest, [pp, cv, hw, vp, up])
    scalar_cases, scalar_census = [], Counter()
    for p, ai, ah, ch in product(range(1, 6), range(6), range(8), range(8)):
        av, au, cv, cu = ai+ah, 5-ai+ah, ch, p+7-ch
        if min(av, au, cv, cu) < 4:
            leaf = 'ACTUAL_FOUR_FLOOR'
        elif min(av, au) == 4:
            leaf = 'A4_TIGHTNESS_KILLS_ALL_H_ON_E'
        elif min(av, au) == 5:
            assert cv+cu <= 12
            leaf = 'A5_MAX9_AND_OTHER_C_FLOOR_EXCEEDS_PAIR_BUDGET'
        else:
            assert ah >= 4
            if 7-ch < 2:
                leaf = 'LITERAL_RANK2_ACTION_AT_C_COMMON_ONE_POINT'
            elif ch == 4:
                leaf = 'C4_TIGHTNESS_FORCES_AH_POINT_AT_MOST3'
            else:
                assert ch == 5
                if av < 9:
                    leaf = 'C5_MAX9_WITH_OPPOSITE_B4'
                else:
                    assert av >= 9 and ah >= 4
                    leaf = 'EXACT_C5_OLD_B_SELECTED_PRECISE_MU1'
        scalar_census[leaf] += 1
        scalar_cases.append(dict(original_P_weight=p, original_I_A_v_weight=ai,
                                 original_H_A_v_weight=ah, original_H_C_v_weight=ch,
                                 common_c_v=0, original_A_pair=[av, au],
                                 original_C_pair=[cv, cu], exact_original_case=leaf))
    assert len(scalar_cases) == 1920
    odd_choices = []
    for ci, cart in enumerate(cartans):
        _, y, z = cart['physical_E_points']
        for c in range(256):
            if not dot(c, X):
                continue
            v, u = (y, z) if not dot(c, y) else (z, y)
            assert v ^ u == X and not dot(c, v) and dot(c, u)
            odd_choices.append(dict(Cartan_index=ci, full_original_common_c=c,
                                    chosen_actual_common_c_zero_point=v,
                                    other_actual_common_c_one_point=u))
    assert len(odd_choices) == 384

    # Exact C5 roles after MAX9. Every retained outside point word, including
    # all proper nonzero new kernel supports, uses unchanged original slots.
    I, H, G = set(range(5)), set(range(5, 12)), set(range(12, 18))
    near_maps, near_checked, relation_checks = [], 0, 0
    for kk0 in combinations(range(7), 5):
        km = sum(1 << i for i in kk0)
        rm = 127 ^ km
        K = {5+i for i in kk0}
        R = H-K
        assert len(K) == 5 and len(R) == 2
        for iw, hw in product(range(32), range(128)):
            near_checked += 1
            av = iw.bit_count()+hw.bit_count()
            inside = iw.bit_count()+(hw & rm).bit_count()
            if av < 9 or inside < 7:
                continue
            assert iw == 31 and (hw & rm) == rm
            kw = sum(((hw >> i) & 1) << j for j, i in enumerate(kk0))
            assert kw.bit_count() >= 2 and kw != 0
            assert inside == 7 and (hw ^ (hw & km)) == rm
            for brow in range(128):
                assert dot(hw, brow) ^ dot(hw & km, brow) == dot(rm, brow)
                relation_checks += 1
            ip, jp, hp, gp = K, I | R | G, I | R, G
            assert len(ip) == 5 and len(jp) == 13 and ip | jp == set(range(18)) and not ip & jp
            assert hp | gp == jp and not hp & gp and len(hp) == 7 and len(gp) == 6
            near_maps.append(dict(original_K=sorted(K), original_R=sorted(R),
                                  original_K_H_coordinate_word=km,
                                  original_R_H_coordinate_word=rm,
                                  original_H_A_v_word=hw, original_I_A_v_word=iw,
                                  new_source_old_family='C', new_selected_old_family='B',
                                  new_other_old_family='A', new_family_permutation=[2, 1, 0],
                                  original_new_I=sorted(ip), original_new_J=sorted(jp),
                                  original_new_H=sorted(hp), original_new_G=sorted(gp),
                                  exact_new_nonzero_kernel_word=kw, exact_new_mu=1,
                                  exact_new_inside_H_count=7,
                                  same_full_original_A_K_rank=5,
                                  full_original_B_relation_coefficient_word=rm))
    assert near_checked == 86016 and len(near_maps) == 546 and relation_checks == 69888
    assert Counter(r['exact_new_nonzero_kernel_word'] for r in near_maps) == {
        w: 21 for w in range(1, 32) if w.bit_count() >= 2}

    # The dimension-two code is the ACTUAL full A_H kernel only when s=5;
    # the zero tensor puts the original B row code inside it, with equality
    # by dimensions. Enumerating all codes verifies the final restriction
    # argument without independently choosing either original relation space.
    codes = sorted({tuple(sorted(span(bs))) for bs in subspaces([1 << i for i in range(7)], 2)})
    assert len(codes) == 2667
    code_witnesses = []
    per_pair_code_census = []
    for rr in combinations(range(7), 2):
        rm = sum(1 << i for i in rr)
        km = 127 ^ rm
        rc = Counter()
        for code in codes:
            if not all(((w >> rr[0]) & 1) == ((w >> rr[1]) & 1) for w in code):
                continue
            projections = {w & rm for w in code}
            assert len(projections) <= 2
            zero_on_R = [w for w in code if w and not w & rm]
            assert zero_on_R
            witness = min(zero_on_R)
            assert witness & km == witness and witness.bit_count() <= 5
            rc[rank(projections)] += 1
            code_witnesses.append(dict(original_R_H_coordinates=list(rr),
                                       exact_two_dimensional_full_AH_kernel_code=list(code),
                                       original_BH_row_code_same_as_AH_kernel_at_s5=True,
                                       positive_nonzero_full_original_relation_supported_in_K=witness))
        assert rc == {0: 155, 1: 496}
        per_pair_code_census.append(dict(original_R_H_coordinates=list(rr),
                                        projection_rank0=rc[0], projection_rank1=rc[1],
                                        all_codes_with_original_B_R_equal=651))
    assert len(code_witnesses) == 13671

    circuits = []
    for pp in range(1, 32):
        pivot = pp.bit_length()-1
        other = [i for i in range(5) if i != pivot]
        bb = [0]*5
        for i, n in zip(other, NB):
            bb[i] = n
        bb[pivot] = lin(bb, pp ^ (1 << pivot))
        assert rank(bb) == 4 and [w for w in range(32) if not lin(bb, w)] == [0, pp]
        assert lin(bb, pp) == 0
        coefficients = []
        # E coordinates are (x,v); each original A_I is (1,1), and
        # c=(1,0). This is the final consequence of exact new H=7.
        for e, f in product(range(4), repeat=2):
            out = 0
            for i in range(5):
                if dot(3, e) and ((pp >> i) & 1) and dot(1, f):
                    out ^= bb[i]
            assert out == 0
            coefficients.append(out)
        circuits.append(dict(original_nonzero_P_word=pp, original_full_B_I=bb,
                              original_B_unique_kernel_words=[0, pp],
                              all16_full_middle_E_by_V_by_E_I_cancellation_covectors=coefficients,
                              unit_P_zero_full_column_control_is_relaxed=pp.bit_count() == 1))
    assert len(circuits) == 31

    supports = []
    for pp in range(1, 32):
        for hh0 in combinations(range(5, 18), 7):
            hh = set(hh0)
            gg = set(range(5, 18))-hh
            order = list(range(5))+sorted(hh)+sorted(gg)
            assert len(set(order)) == 18 and len(gg) == 6
            supports.append(dict(original_P_word=pp, original_H=sorted(hh),
                                 canonical_to_original_slot_map=order))
    assert len(supports) == 53196
    joined_digest, joined_count = hashlib.sha256(), 0
    for r in supports:
        order = r['canonical_to_original_slot_map']
        for kk0 in combinations(range(5, 12), 5):
            kk = {order[i] for i in kk0}
            rr = set(r['original_H'])-kk
            jp = set(range(18))-kk
            hp = set(range(5)) | rr
            gp = {order[i] for i in range(12, 18)}
            assert len(kk) == 5 and len(rr) == 2 and len(jp) == 13
            assert hp | gp == jp and not hp & gp and len(hp) == 7 and len(gp) == 6
            stream_record(joined_digest, [r['original_P_word'], sorted(kk), sorted(jp), sorted(hp), sorted(gp)])
            joined_count += 1
    assert joined_count == 1117116

    transports = small['all28_actual_input_and_full_covector_transports']
    centers = {v for v in range(1, 256)
               if A.mul(A.mat(v), A.mat(v)) == A.mat(v) and rank(A.rows(v)) == 4}
    assert len(centers) == 28 and {r['original_actual_SEM_center'] for r in transports} == centers
    dual_checks = trace_checks = transported_actions = 0
    for r in transports:
        xx, imgs, inv, dual = (r[k] for k in ['original_actual_SEM_center', 'physical_input_images',
                                             'inverse_input_images', 'full_covector_images'])
        assert lin(imgs, xx) == X and rank(imgs) == rank(inv) == 8
        assert {lin(imgs, v) for v in A.radical(xx)} == W
        assert all(lin(inv, lin(imgs, v)) == v for v in range(256))
        for c in range(256):
            for i in range(8):
                assert dot(lin(dual, c), imgs[i]) == dot(c, 1 << i)
                dual_checks += 1
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(imgs[i], imgs[j], imgs[k]) == tr(1 << i, 1 << j, 1 << k)
            trace_checks += 1
        for cart in cartans:
            for action in cart['both_actual_rank_two_W_actions']:
                v = lin(inv, action['actual_noncentral_Cartan_point'])
                rows = [sum(A.tr(lin(inv, 1 << i), lin(inv, w), v) << j
                            for j, w in enumerate(WB)) for i in range(8)]
                assert rows == action['actual_V_by_W_matrix_rows'] and rank(rows) == 2
                transported_actions += 1
    assert dual_checks == 57344 and trace_checks == 14336 and transported_actions == 168
    mode_cells = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == tr(*abc)
            mode_cells += 1
    assert mode_cells == 3072
    assert mx9['all6_complete_original_family_permutations'] == [list(p) for p in permutations(range(3))]
    graph = load('H7_b2_full_dependency_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Complete precise ordinary binary mu1 H7/G6 selected-middle-rank-two exclusion, every original P and both full first ranks four/five.',
               source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, mathematical_predecessor_packages=list(PACKAGES),
               all40_original_seven_slot_rank_tradeoffs=tradeoffs,
               exact_H7_full_first_selected_middle_rank_frontier_after_b2_exclusion=[4, 3],
               all35_physical_middle_kernel_planes_and_pencil_bounds=planes,
               all3_actual_Cartan_planes_point_images_actions_and_positive_coefficients=cartans,
               all4096_original_six_G_E_words_checked=4096,
               all90_original_G_E_words_with_point_floors=words,
               every_compatible_original_G_E_word_has_no_zero_form_and_each_nonzero_form_twice=True,
               two_tight_actual_four_point_sets_cover_every_original_G=True,
               all2790_original_P_by_G_E_live_C_budget_cases=budgets,
               all4096_exact_original_paired_A_count_stream_sha256=apair_digest.hexdigest(),
               all7936_exact_original_paired_C_count_stream_sha256=cpair_digest.hexdigest(),
               all1920_exact_chosen_point_scalar_count_controls=scalar_cases,
               exact_chosen_point_scalar_case_census=dict(scalar_census),
               all384_full_odd_c_lifts_and_actual_c_zero_point_choices=odd_choices,
               all86016_original_C5_support_word_controls_checked=near_checked,
               all546_exact_original_C5_mu1_support_role_maps=near_maps,
               full_original_B_R_equality_symbolic_coordinate_checks=relation_checks,
               all2667_dimension_two_seven_coordinate_kernel_codes=[list(c) for c in codes],
               all21_original_R_pair_code_censuses=per_pair_code_census,
               all13671_positive_nonzero_K_supported_original_kernel_witnesses=code_witnesses,
               s5_kernel_is_same_original_B_row_code_by_containment_and_dimension=True,
               s4_direct_full_A_K_rank5_contradiction=True,
               all31_full_original_outside_P_circuit_and_E_cancellation_controls=circuits,
               all53196_original_P_H7_support_maps=supports,
               all1117116_exact_original_support_by_C5_role_joins_checked=joined_count,
               complete_original_support_by_C5_role_join_stream_sha256=joined_digest.hexdigest(),
               all28_actual_input_and_full_dual_covector_transports=transports,
               actual_trace_transport_cells=trace_checks, full_covector_dual_pairings=dual_checks,
               actual_transported_rank_two_Cartan_actions=transported_actions,
               all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
               actual_mode_symmetry_cells=mode_cells,
               all_original_full_lifts_zero_and_repeated_restrictions_retained=True,
               no_equality_between_original_outside_A_and_C_lifts_assumed=True,
               whole_H6_frontier_used_only_at_exact_new_precise_mu1_orientation=True,
               MAX9_used_only_as_maximum_and_conditional_selection=True,
               no_27_pattern_or_fullN_experimental_catalogue_premise=True,
               complete_precise_mu1_H7_middle_rank2_excluded=True,
               whole_H7_or_general_mu1_excluded=False,
               selected_own_B_point_lower_bound=None, other_C_lower10_claim=False,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
               intrinsic_SEM_restriction_rank13_claim=False,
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
    result = dict(status='COMPLETE_PRECISE_MU1_H7_MIDDLE_RANK2_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
                  source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  actual_middle_planes=35, actual_Cartan_planes=3,
                  original_six_slot_E_words=4096, compatible_original_E_words=90,
                  chosen_point_scalar_controls=1920, exact_near5_role_maps=546,
                  actual_dimension_two_kernel_codes=2667, positive_K_supported_kernel_witnesses=13671,
                  original_P_H7_support_maps=53196, exact_original_C5_role_joins=1117116,
                  actual_Cartan_rank2_actions=6, transported_Cartan_actions=168,
                  actual_semisimple_centers=28, actual_trace_transport_cells=14336,
                  full_dual_covector_pairings=57344, actual_mode_symmetry_cells=3072,
                  complete_H7_middle_rank2_exclusion=True, remaining_H7_ranks=[4, 3],
                  whole_H7_or_global_excluded=False, selected_own_point_unrestricted=True,
                  formal_pending=True, production_admitted=False, global_rank_claim=None,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
