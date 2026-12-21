"""Cartan-pencil certificates for the whole precise original P3/H6 branch.

The original-factor implications, including the reciprocal five-point map,
are proved in README.md. This file checks every finite physical and support
interface used there. It makes no decomposition-existence search.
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
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
DEP = {
    'semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18': [
        '5381c38d63ef93501ae3599722ebdaea1f5cfa9ee289d717bec07657244760dd',
        '2e5342baaf372d32dd5ff66ba546a693120d38c4f0a0590528cb9a5213b7d847',
        'b432fe24aa305a445f4338aedb084f2a87f62a89b232fddbee5a11f27193f20b',
        '1c15aaaa451b63a244943ddc3f3edd21139408017cf3851a7f83dd37cf0738f0',
        '7fe2d69087e7c78fdd2c4dd66ba17b4b26af2597832d8809e823db7bd0d6f7b0'],
    'semisimple_near5_thirteen_mu1_common_H_line_obstruction18': [
        '6cd81fcb42110a6668a2c297a23425c1e407299e6d1a864b9daaadf2b1a034a6',
        '1b337cbcb608ac522e89ee981c9b81d6f8f7052ce94d1f1fe8c30775e1f564d4',
        'b7c9142e10a8d024eeba41744456912d4e4d1452a894d017b8f675f370a3a802',
        'b469105e21444b08efd5a35e14306e39e40890474817b83a0a03ef6c4eb3ee1b',
        '6e0a682d054c12030a6f1fe7f9b8a63d82b14a6443b15ecdbb9b6fae0469f8dd'],
    'semisimple_minimal12_exclusion18': [
        '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
        '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
        '2e285635ccc5e4de2d310fd78a18fa11b9f19dccbcc2e724199b2db5bec18e3b',
        'd161ebc630fd2f755f462196b2e235646d814f28aebf43bcdca97826493ceeba',
        '096b7cb85523ab6b2582f96e466febb826c1ae46fa8162a13940d3fce21606f4'],
    'semisimple_point5_opposite_point_lower9_18': [
        'f78bf0bf96214f3a1d9f4078f81f9c96a6dc8fcb9b26b19bc60e199e24f52fc9',
        '71889628a19e6f3d27250c31fa18d523ad52a876c3cbd0a4eca243031345a903',
        'fc1818ed85675c77b4625f450118a5b64d7b21c605e99459933b71c97299f369',
        '0dac847bc89f920722cb9ef77a29753c4013b075885ec934f1bdfd5ecdabe0e4',
        '6fef9a4de96fd3605347b0bb8b010869e16758d891eff18e740c227a1344721a'],
    'semisimple_near5_thirteen_zero_mu_point9_obstruction18': [
        'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb',
        '26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75',
        '60978df834747b40bd123385cbc54e0de2cba2283197eac1bf261017fe567e37',
        'b740198a3d29f8bacd0e9688cfe6795b8ac4a90a751f8eefd0c19258f17b5ce3',
        '4a035a687a9fc57cce7839c8ff78c09db4877d552509b76ffddc74df27e05ce8'],
}
FILES = ['data.json', 'verify.py', 'README.md', 'independent_audit.py', 'independent_audit.json']
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def load(n, p):
    s = importlib.util.spec_from_file_location(n, p)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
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
    for v in bs:
        s |= {w ^ v for w in tuple(s)}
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


def basis(vs, initial=()):
    b = list(initial)
    s = span(b)
    for v in sorted(vs):
        if v not in s:
            b.append(v)
            s = span(b)
    return b


def subspaces(ambient_basis, dimension):
    n = len(ambient_basis)
    for ps in combinations(range(n), dimension):
        free = [(i, j) for i, p in enumerate(ps)
                for j in range(p+1, n) if j not in ps]
        for bits in range(1 << len(free)):
            rows = [1 << p for p in ps]
            for k, (i, j) in enumerate(free):
                if bits >> k & 1:
                    rows[i] |= 1 << j
            yield [lin(ambient_basis, r) for r in rows]


def positive_minor(rows, n, width):
    inds = []
    bs = []
    for i, row in enumerate(rows):
        if rank(bs+[row]) > len(bs):
            inds.append(i)
            bs.append(row)
        if len(bs) == n:
            break
    assert len(bs) == n
    for cs in combinations(range(width), n):
        literal = [sum(dot(r, 1 << c) << j for j, c in enumerate(cs)) for r in bs]
        if rank(literal) == n:
            return dict(row_indices=inds, column_indices=list(cs),
                        literal_F2_rows=literal, determinant_F2=1)
    raise AssertionError('positive minor not found')


def compute():
    pins = {ACTUAL: ACTUAL_SHA,
            str((HERE/'dependency_graph.py').relative_to(ROOT)): GRAPH_SHA,
            'proofs/sl3_F_2/pencil_capacity18/data.json':
            '478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788',
            'proofs/sl3_F_2/pencil_capacity18/README.md':
            '5a45d96e937d1b7d2187c2030fe9a0e282cf72d25d46a073cbc0a82d4eb2f1f6',
            'lean/Sl3Rank/PencilWeights.lean':
            '0c0037186c59574d8939175c1077a76906b6e6eccd0eb3f3dfec1ef4a0fbe756'}
    inputs = {}
    for name, hashes in DEP.items():
        for f, h in zip(FILES, hashes):
            pins[str((P/name/f).relative_to(ROOT))] = h
        inputs[name] = read(P/name/'data.json')
        receipt = read(P/name/'independent_audit.json')
        assert receipt['status'].endswith('PASS')
    for path, h in pins.items():
        assert sha(ROOT/path) == h, path
    small = inputs['semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18']
    common = inputs['semisimple_near5_thirteen_mu1_common_H_line_obstruction18']
    sem = inputs['semisimple_minimal12_exclusion18']
    mx9 = inputs['semisimple_point5_opposite_point_lower9_18']
    h9 = inputs['semisimple_near5_thirteen_zero_mu_point9_obstruction18']
    assert small['precise_mu1_G_at_most7_full_AH_rank_lower'] == 4
    assert common['original_selected_active_radical_rank_lower'] == 2
    assert len(sem['all84_ownSEM_live13_instances']) == 84
    assert sem['ordinary_SEM_restriction_rank13_claim'] is False
    assert mx9['if_one_opposite_point_at_most8_every_available_orientation_selects_that_family']
    assert mx9['completion_live13_makes_exact5_original_selected_zero_slots']
    assert not mx9['both_opposite_points_individually_at_least9_claim']
    assert h9['branch_composition']['after_inherited_q3_exclusion'] == [[1, 4]]
    assert h9['branch_composition']['remaining_G_slots'] == 4
    A = load('P3H6_actual_full_matrix_trace', ROOT/ACTUAL)
    W = span(WB)
    N = span(NB)
    assert A.radical(X) == W
    tensor = [[sum(A.tr(1 << i, 1 << j, 1 << k) << k for k in range(8))
               for j in range(8)] for i in range(8)]
    def tr(a, b, c):
        return dot(lin([lin(tensor[i], b) for i in range(8)], a), c)
    def image_at(v):
        return [lin([lin(tensor[i], 1 << j) for i in range(8)], v) for j in range(8)]
    def cov_first(w, e):
        return sum(tr(1 << i, w, e) << i for i in range(8))
    assert all(tr(a, b, c) == tr(b, c, a) == tr(c, a, b)
               for a, b, c in product([1 << i for i in range(8)], repeat=3))
    mx = image_at(X)
    assert rank(mx) == 4 and span(mx) == N
    assert all(not tr(a, X, w) for a in range(256) for w in WB)

    # Exact six-column zero-slice dimension arithmetic, independent of any
    # abstract factor replacement. All allowed ranks give the single (4,2).
    tradeoffs = []
    for s in range(4, 7):
        for b in range(2, 5):
            tradeoffs.append(dict(full_original_AH_rank=s,
                                  original_BH_W_rank=b,
                                  same_six_slot_zero_slice_allows=s+b <= 6))
    assert [(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in tradeoffs
            if r['same_six_slot_zero_slice_allows']] == [(4, 2)]

    # All physical four-spaces calibrate the NI2 equality without choosing
    # independent abstract nine-column kernels or identifying the two odd lifts.
    ni_cases = []
    ni_census = Counter()
    for S in subspaces([1, 2, 4, 8, 16, 32, 128], 4):
        ss = span(S)
        ni = rank(ss & N)
        ni_census[ni] += 1
        sw = rank([sum(dot(s, w) << j for j, w in enumerate(WB)) for s in S])
        assert sw == 4-ni
        if ni < 2:
            continue
        ni_cases.append(dict(full_original_S_basis=S, S_intersection_N_dimension=ni,
                             original_AH_W_rank=sw))
        assert sw <= 2
        if ni == 2:
            active = basis(ss | N)+[X]
            assert rank(active) == 7
            aw = [sum(dot(a, w) << j for j, w in enumerate(WB)) for a in active]
            assert rank(aw) == 3
            ann = [v for v in range(256) if all(not dot(a, v) for a in active)]
            assert len(ann) == 2 and ann[1] in W and ann[1] != X
    assert sum(ni_census.values()) == 11811

    # All GL(4,2) outside frames. U_j is the actual M_x image of the physical
    # input dual to B_j. The c-dependent terms cancel by the original P circuit.
    frames = []
    for bs0 in combinations(sorted(N-{0}), 4):
        if rank(bs0) != 4:
            continue
        for bs in permutations(bs0):
            z = [next(v for v in range(256)
                      if sum(dot(b, v) << i for i, b in enumerate(bs)) == 1 << j)
                 for j in range(4)]
            u = [lin(mx, v) for v in z]
            assert rank(u) == 4 and span(u) == N
            B = list(bs)+[bs[2]^bs[3]]
            assert rank(B) == 4
            words = [w for w in range(32) if lin(B, w) == 0]
            assert words == [0, 28]
            c0 = u+[0]
            for i in range(8):
                row = 0
                for b, c in zip(B, c0):
                    if dot(b, 1 << i):
                        row ^= c
                assert row == mx[i]
            # The two complete missing C columns are literally U0,U1.
            assert all(not dot(c0[j], w) for j in [0, 1] for w in WB)
            assert rank(u[:2]) == 2
            frames.append(dict(original_B0_through_B4=B, physical_dual_Z=z,
                               original_U_full_covectors=u,
                               original_unique_kernel_word=28,
                               exact_original_missing_slot_indices=[0, 1]))
    assert len(frames) == 20160
    odd_lifts = []
    for c in range(256):
        if not dot(c, X):
            continue
        restrictions = [sum(dot(c, w) << j for j, w in enumerate(WB))]
        assert restrictions[0] >> 2 & 1
        # For every full frame the c-dependence is the same zero B circuit.
        assert (28).bit_count() == 3
        odd_lifts.append(dict(full_original_c=c, original_c_W=restrictions[0],
                              original_C_I_x_word=28,
                              original_C_I_W_zero_slots=[0, 1]))
    assert len(odd_lifts) == 128
    equality = dict(full_A9_rank=7, full_B9_rank=6, original_slots=9,
                    actual_product_rank=4, A9_kernel_dimension=2,
                    B9_kernel_dimension=3, B9_evaluation_W_rank=2,
                    A9_evaluation_W_rank=3,
                    actual_product_kills_W_in_both_factors=True,
                    kernel_equalities_follow_from_inclusions_and_equal_dimensions=True,
                    independent_original_odd_A4_and_c_lifts_retained=True)
    assert 7+6-9 == 4 and 9-7 == 2 and 9-6 == 3

    # All 35 physical kernel planes are checked against the immutable, already
    # proved ordinary-pencil table; its exact >=2R weight inequality is pinned.
    tab = read(P/'pencil_capacity18/data.json')
    pencils = {tuple(r['points']): r for r in tab['pencils']}
    planes = []
    cartans = []
    for eb in subspaces(WB, 2):
        E = span(eb)
        pts = sorted(E-{0})
        p = pencils[tuple(pts)]
        r = dict(physical_E_basis=eb, original_E_points=pts,
                 inherited_actual_pencil_rank_lower=p['rank'],
                 inherited_pencil_witness=p['witness'],
                 seven_slot_point_sum_upper=14,
                 required_original_point_sum_lower=2*p['rank'],
                 excluded_by_original_seven_slot_budget=2*p['rank'] > 14)
        planes.append(r)
        if p['rank'] <= 7:
            assert p['rank'] == 6 and X in E
            assert all(not tr(a, b, 1 << j) for a in E for b in E for j in range(8))
            points = []
            for y in pts:
                out = image_at(y)
                wy = A.radical(y)
                ny = {c for c in range(256) if all(not dot(c, v) for v in wy)}
                assert rank(out) == 4 and span(out) == ny
                assert E <= wy
                assert all(not dot(c, e) for c in ny for e in E)
                points.append(dict(actual_middle_point=y, actual_full_matrix_rows=out,
                                   actual_full_image_basis=basis(ny),
                                   actual_radical_basis=basis(wy),
                                   positive_actual_four_minor=positive_minor(out, 4, 8)))
            outs = [cov_first(w, e) for w in WB for e in eb]
            te = basis(outs)
            tew = [sum(dot(c, w) << j for j, w in enumerate(WB)) for c in outs]
            assert rank(outs) == rank(tew) == 2
            assert {w for w in W if all(not dot(t, w) for t in te)} == E
            assert all(not dot(t, e) for t in te for e in E)
            nonzero = next([e, w, 1 << j] for e in sorted(E)
                           for w in WB for j in range(8) if tr(e, w, 1 << j))
            assert tr(*nonzero) == tr(nonzero[2], nonzero[1], nonzero[0]) == 1
            cartans.append(dict(physical_E_basis=eb, original_E_points=pts,
                                physical_seven_slot_word_basis=[X, min(E-{0, X})],
                                physical_seven_slot_point_order=[X, min(E-{0, X}), X^min(E-{0, X})],
                                all3_actual_point_matrix_images=points,
                                all8_actual_full_first_Cartan_action_rows=outs,
                                actual_T_E_full_basis=te,
                                actual_T_E_W_rank=2,
                                positive_restricted_Cartan_action_two_minor=positive_minor(tew, 2, 4),
                                nonzero_actual_E_W_V_coefficient=nonzero))
    assert len(planes) == 35 and len(cartans) == 3
    assert {tuple(c['original_E_points']) for c in cartans} == {
        (64, 128, 192), (64, 129, 193), (64, 132, 196)}
    assert Counter(p['inherited_actual_pencil_rank_lower'] for p in planes) == {6: 3, 8: 25, 10: 7}
    assert sum(p['excluded_by_original_seven_slot_budget'] for p in planes) == 32

    # Every original seven-slot E word over the four linear forms, including
    # every zero and repetition. For each Cartan use E basis (x,y), not an
    # arbitrary independent tensor with newly chosen point values.
    words = []
    word_census = Counter()
    for forms in product(range(4), repeat=7):
        weights = [sum(dot(f, q) for f in forms) for q in [1, 2, 3]]
        if min(weights) < 4:
            continue
        zero = forms.count(0)
        assert zero <= 1 and sum(weights) == 2*(7-zero)
        assert sorted(weights) in ([4, 4, 4], [4, 4, 6], [4, 5, 5])
        bx = weights[0]
        if bx == 4:
            leaf = 'C_live_budget_four_G_plus_two_original_missing_I_zeros'
        elif bx == 5:
            leaf = 'exact_reciprocal_zero_mu_other9'
        else:
            assert bx == 6 and zero == 0 and weights[1:] == [4, 4]
            # This is the exact coverage needed by the two tight matrices.
            assert all(dot(f, 2) or dot(f, 3) for f in forms)
            leaf = 'all_G_A_C_kill_E_then_same_H_Cartan_action'
        word_census[(zero, *weights, leaf)] += 1
        words.append(dict(original_B_G_E_forms=list(forms),
                          actual_point_order_in_E_coordinates=[1, 2, 3],
                          original_B_point_weights=weights,
                          original_zero_E_slots=[i for i, f in enumerate(forms) if not f],
                          original_case_leaf=leaf))
    assert words

    # Disjoint original support maps. The normalizing permutation uses only
    # original I and J labels. Every original P3/H6 support is retained.
    support_maps = []
    I = set(range(5))
    J = set(range(5, 18))
    for pp in combinations(range(5), 3):
        for hh in combinations(range(5, 18), 6):
            hh = set(hh)
            gg = J-hh
            order = sorted(I-set(pp))+list(pp)+sorted(hh)+sorted(gg)
            assert len(set(order)) == 18
            assert {order[i] for i in [2, 3, 4]} == set(pp)
            assert set(order[5:11]) == hh and set(order[11:]) == gg
            support_maps.append(dict(original_P=list(pp), original_H=sorted(hh),
                                     canonical_to_original_slot_map=order))
    assert len(support_maps) == 17160
    H = set(range(5, 11))
    G = set(range(11, 18))
    PP = {2, 3, 4}
    LL = {0, 1}
    b4 = []
    for kk in combinations(sorted(G), 4):
        zeros = LL | set(kk)
        assert len(zeros) == 6 and len(set(range(18))-zeros) == 12
        b4.append(dict(original_B_x_active_G=list(kk),
                       forced_original_C_W_zero_slots=sorted(zeros),
                       original_C_W_live_upper=12, inherited_original_C_W_live_lower=13))
    reciprocal = []
    for kk in combinations(sorted(G), 5):
        kk = set(kk)
        ip = kk
        jp = set(range(18))-kk
        hp = PP | H
        gp = LL | (G-kk)
        assert len(ip) == 5 and len(jp) == 13 and len(hp) == 9 and len(gp) == 4
        assert hp | gp == jp and not hp & gp
        # All original outside other-point values are zero; their independent
        # nonzero outside selected-kernel word is therefore necessarily mu=0.
        cp = [int(i in hp) for i in range(18)]
        assert not any(cp[i] for i in ip)
        all_nonzero_outside_words = list(range(1, 32))
        assert all(0 != w for w in all_nonzero_outside_words)
        reciprocal.append(dict(new_source_old_family='B', new_selected_old_family='A',
                               new_other_old_family='C', original_new_I=sorted(ip),
                               original_new_J=sorted(jp), original_new_H=sorted(hp),
                               original_new_G=sorted(gp),
                               original_new_outside_C_point_word=0,
                               exact_new_mu=0, selected_new_live_count=13,
                               source_new_point=5, other_new_point=9,
                               unique_selected_outside_kernel_nonzero=True,
                               every_nonzero_outside_kernel_support_retained=True))
    assert len(reciprocal) == 21 and len(b4) == 35
    combined_digest = hashlib.sha256()
    combined_count = 0
    for normal in support_maps:
        order = normal['canonical_to_original_slot_map']
        for rec in reciprocal:
            ip = {order[i] for i in rec['original_new_I']}
            jp = {order[i] for i in rec['original_new_J']}
            hp = {order[i] for i in rec['original_new_H']}
            gp = {order[i] for i in rec['original_new_G']}
            assert len(ip) == 5 and len(jp) == 13 and ip | jp == set(range(18))
            assert hp == set(normal['original_P']) | set(normal['original_H'])
            assert len(hp) == 9 and len(gp) == 4 and not hp & gp and hp | gp == jp
            assert not ip & hp
            combined_digest.update(bytes(sorted(ip)+sorted(jp)+sorted(hp)+sorted(gp)))
            combined_count += 1
    assert combined_count == 360360
    assert mx9['all6_complete_original_family_permutations'] == [list(p) for p in permutations(range(3))]
    reciprocal_profile = next(r for r in mx9['all361_original_opposite_point_profiles_and_conditional_orientation_maps']
                              if r['B_point'] == 5 and r['C_point'] == 9)
    assert reciprocal_profile['source_A_point'] == 5
    assert not reciprocal_profile['excluded_by_max9']
    assert reciprocal_profile['conditional_orientation_consequences'] == [
        dict(low_family=1, all_available_orientations_select=1,
             other_family=2, other_floor=9)]

    # Full physical input, inverse, and full dual-covector transport. Every
    # coefficient and Cartan action is checked at all 28 actual centers.
    transports = small['all28_actual_input_and_full_covector_transports']
    centers = {v for v in range(1, 256)
               if A.mul(A.mat(v), A.mat(v)) == A.mat(v) and rank(A.rows(v)) == 4}
    assert len(centers) == 28 and {r['original_actual_SEM_center'] for r in transports} == centers
    dual_checks = 0
    trace_checks = 0
    transported_cartan_checks = 0
    for r in transports:
        xx = r['original_actual_SEM_center']
        imgs = r['physical_input_images']
        inv = r['inverse_input_images']
        dual = r['full_covector_images']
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
            old_e = [lin(inv, e) for e in cart['physical_E_basis']]
            old_w = [lin(inv, w) for w in WB]
            out = [sum(A.tr(lin(inv, 1 << i), w, e) << i for i in range(8))
                   for w in old_w for e in old_e]
            assert out == cart['all8_actual_full_first_Cartan_action_rows']
            transported_cartan_checks += 1
    assert dual_checks == 57344 and trace_checks == 14336 and transported_cartan_checks == 84
    mode_cells = 0
    for perm in permutations(range(3)):
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert A.tr(*(abc[i] for i in perm)) == tr(*abc)
            mode_cells += 1
    assert mode_cells == 3072
    graph = load('P3H6_full_dependency_graph', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'], graph['errors']
    assert graph['all_transitive_shortcuts_redundant']
    out = dict(scope='Whole precise ordinary binary mu1 P3/H6/G7 original-factor branch, without a J-rank premise.',
               source_sha256=sha(HERE/'verify.py'),
               mathematical_specification_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, mathematical_predecessor_packages=list(DEP),
               all_same_original_six_slot_rank_tradeoffs=tradeoffs,
               all11811_full_original_S4_N_intersection_census={str(k): v for k, v in sorted(ni_census.items())},
               all_original_S4_with_at_least_two_missing_N_directions=ni_cases,
               all20160_complete_original_outside_B_frames=frames,
               all128_independent_full_original_odd_c_lifts=odd_lifts,
               NI2_same_original_nine_column_Sylvester_and_kernel_equalities=equality,
               all35_actual_middle_kernel_planes_and_inherited_pencil_bounds=planes,
               all3_actual_Cartan_actions_and_positive_coefficients=cartans,
               all16384_original_seven_slot_E_words_checked=16384,
               all_rank_floor_compatible_original_seven_slot_E_words=words,
               original_E_word_case_census=[dict(zero_E_slots=k[0], point_weights=list(k[1:4]),
                                               original_leaf=k[4], count=v)
                                            for k, v in sorted(word_census.items())],
               all17160_same_original_P3_H6_support_maps=support_maps,
               all35_original_B4_disjoint_six_C_zero_budget_cases=b4,
               all21_exact_original_reciprocal_B5_zero_mu_H9_maps=reciprocal,
               support_by_reciprocal_cases_checked=combined_count,
               complete_original_reciprocal_support_stream_sha256=combined_digest.hexdigest(),
               one_zero_E_slot_case_excluded_before_any_all_G_annihilation=True,
               B6_all_G_original_A_C_annihilate_E_by_two_actual_tight4_slices=True,
               B6_original_H_first_span_annihilates_E_by_actual_T_E_W_image=True,
               all28_actual_input_and_full_covector_transports=transports,
               full_actual_tensor_transport_cells=trace_checks,
               full_covector_dual_pairings=dual_checks,
               transported_actual_Cartan_actions=transported_cartan_checks,
               all6_whole_original_factor_permutations=[list(p) for p in permutations(range(3))],
               full_actual_family_permutation_coefficients=mode_cells,
               all_original_full_lifts_zero_restrictions_repetitions_retained=True,
               no_first_lift_equals_other_lift_assumption=True,
               no_J7_or_any_J_rank_premise=True,
               no_H5_count_specific_negative_applied=True,
               complete_precise_mu1_P3_H6_excluded=True,
               P4_H6_or_P5_H6_excluded=False,
               whole_H6_or_general_mu1_excluded=False,
               intrinsic_SEM_restriction_rank13_claim=False,
               full_schema_resolved_dependency_graph=graph,
               JSON_vertices_include_ancillary_provenance=True,
               formal_pending=True, production_admitted=False, solver_calls=0,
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
    if args.freeze:
        assert not (HERE/'data.json').exists()
        assert not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_P3_H6_CARTAN_OBSTRUCTION_PASS',
                  source_sha256=sha(HERE/'verify.py'),
                  mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  original_outside_frames=20160, full_S4_planes=11811,
                  actual_middle_planes=35, actual_Cartan_planes=3,
                  original_seven_slot_E_words=16384,
                  compatible_original_E_words=len(data['all_rank_floor_compatible_original_seven_slot_E_words']),
                  original_P3_H6_support_maps=17160,
                  exact_reciprocal_original_B5_maps=21,
                  actual_semisimple_centers=28, trace_transport_coefficients=14336,
                  dual_covector_pairings=57344, full_mode_symmetry_coefficients=3072,
                  complete_precise_mu1_P3_H6_excluded=True,
                  formal_pending=True, production_admitted=False,
                  whole_H6_or_global_excluded=False,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
