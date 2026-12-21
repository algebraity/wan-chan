"""Separate explicit-matrix, original-support and kernel-code H7/b2 audit.

No subject verifier, primary actual helper, exporter, compiler or solver import.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import hashlib, importlib.util, json, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SUBJECT = {
    'verify.py': 'ff62dd3093335cc2ca076dafa032ff1d6d798c4f3ad6d768b6a67f31ffafdf51',
    'data.json': '6cf02edbf3bbabaacb8901f1598d5be64d2997b9b5750b4cea5dec5b581558ce',
    'README.md': 'db1edec6e6db8928d9fa28116cd14d2ec2960ea129ba510b96577451a0135efc',
    'verification.json': '0e21af25cacd00d03e4f2523e992ddcc137b52ac21146aa7a060470d847d8f84',
}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def matrix(v):
    return (((v >> 6) & 1, v & 1, (v >> 1) & 1),
            ((v >> 2) & 1, ((v >> 6) ^ (v >> 7)) & 1, (v >> 3) & 1),
            ((v >> 4) & 1, (v >> 5) & 1, (v >> 7) & 1))


def main():
    start = time.monotonic()
    own = sha(__file__)
    pins = {}
    def pin(path, wanted):
        path = str(path)
        if path in pins:
            assert pins[path] == wanted, path
        else:
            assert sha(ROOT / path) == wanted, path
            pins[path] = wanted
    for file, wanted in SUBJECT.items():
        pin((HERE / file).relative_to(ROOT), wanted)
    d = json.loads((HERE / 'data.json').read_text())
    actual_helper = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    graph_helper = HERE.parent / 'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    pin(actual_helper.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    pin(graph_helper.relative_to(ROOT), 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
    G = load('H7_b2_separate_explicit_matrix', actual_helper)
    graph = load('H7_b2_separate_schema_graph', graph_helper)
    inherited, adjacency = graph.independent_graph(d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    for path, wanted in inherited.items():
        pin(path, wanted)
    T = G.actual()
    parity, rank = G.parity, G.rank
    units = [1 << i for i in range(8)]
    Wbasis = [128, 64, 4, 1]
    W = set(G.span(Wbasis))
    X = 64
    def tr(a, b, c):
        return parity(T[a][b], c)
    def ann(columns):
        columns = tuple(columns)
        return {v for v in range(256) if all(not parity(v, c) for c in columns)}
    def check_minor(rows, item, degree):
        rr, cc = item['row_indices'], item['column_indices']
        assert len(rr) == len(set(rr)) == len(cc) == len(set(cc)) == degree
        literal = [sum(((rows[i] >> c) & 1) << j for j, c in enumerate(cc)) for i in rr]
        assert literal == item['literal_F2_rows'] and rank(literal) == degree and item['determinant_F2'] == 1
    def stream(h, record):
        h.update(json.dumps(record, sort_keys=True, separators=(',', ':')).encode() + b'\n')

    # Directly inspect the precise predecessor interfaces; do not rerun leaves.
    names = ['semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18',
             'semisimple_near5_thirteen_mu1_common_H_line_obstruction18',
             'semisimple_minimal12_exclusion18', 'semisimple_point5_opposite_point_lower9_18',
             'semisimple_near5_thirteen_mu1_H6_complete_obstruction18']
    small, common, sem, max9, h6 = [json.loads((HERE.parent / n / 'data.json').read_text()) for n in names]
    assert small['precise_mu1_G_at_most7_full_AH_rank_lower'] == 4
    assert common['original_selected_active_radical_rank_lower'] == 2
    assert len(sem['all84_ownSEM_live13_instances']) == 84 and not sem['ordinary_SEM_restriction_rank13_claim']
    assert max9['completion_live13_makes_exact5_original_selected_zero_slots']
    assert max9['if_one_opposite_point_at_most8_every_available_orientation_selects_that_family']
    assert not max9['both_opposite_points_individually_at_least9_claim']
    assert h6['precise_mu1_inside_H_lower_bound'] == 7 and h6['precise_mu1_original_G_upper_bound'] == 6
    assert h6['selected_own_B_point_lower_bound'] is None
    ranks = {(s, b) for s in range(8) for b in range(5) if s >= 4 and b >= 2 and s + b <= 7}
    assert ranks == {(4, 2), (4, 3), (5, 2)}
    assert {(r['full_original_AH_rank'], r['original_BH_W_rank']) for r in d['all40_original_seven_slot_rank_tradeoffs']
            if r['allowed_after_same_seven_slot_zero_relation']} == ranks

    # Enumerate planes by unordered vector pairs, with no RREF/helper overlap.
    planes = {tuple(sorted((u, v, u ^ v))) for u in W - {0} for v in W - {0, u}}
    assert len(planes) == 35
    pencil_data = json.loads((HERE.parent / 'pencil_capacity18/data.json').read_text())
    pencil_bounds = {tuple(sorted(r['points'])): r['rank'] for r in pencil_data['pencils']}
    stored_planes = {tuple(sorted(r['physical_E_points'])): r for r in d['all35_physical_middle_kernel_planes_and_pencil_bounds']}
    assert set(stored_planes) == planes
    for points, r in stored_planes.items():
        assert set(G.span(r['physical_E_basis'])) == {0, *points}
        assert r['inherited_actual_pencil_rank'] == pencil_bounds[points]
        assert r['six_original_G_can_supply'] == (pencil_bounds[points] <= 6)
    cartan_points = {p for p in planes if pencil_bounds[p] <= 6}
    assert cartan_points == {(64, 128, 192), (64, 129, 193), (64, 132, 196)}
    point_count = action_count = odd_image_extensions = abelian_cells = 0
    for cart in d['all3_actual_Cartan_planes_point_images_actions_and_positive_coefficients']:
        points = tuple(sorted(cart['physical_E_points']))
        assert points in cartan_points
        E = {0, *points}
        assert set(G.span(cart['physical_E_basis'])) == E
        for r in cart['all3_actual_point_images_and_positive_four_minors']:
            v = r['actual_semisimple_point']
            assert v in E - {0}
            rows = [T[v][w] for w in units]
            radical = ann(rows)
            image = set(G.span(rows))
            assert rank(rows) == 4 and len(radical) == 16 and E <= radical
            assert G.multiply(matrix(v), matrix(v)) == matrix(v)
            assert set(G.span(r['physical_radical_basis'])) == radical
            assert set(G.span(r['actual_full_image_basis'])) == image == ann(radical)
            assert rows == r['actual_full_matrix_rows']
            check_minor(rows, r['positive_actual_four_minor'], 4)
            for full_column in range(256):
                if parity(full_column, v):
                    assert full_column not in image and rank(list(image) + [full_column]) == 5
                    odd_image_extensions += 1
            point_count += 1
        for action in cart['both_actual_rank_two_W_actions']:
            v, wb = action['actual_noncentral_Cartan_point'], action['physical_middle_basis']
            assert v in E - {0, X}
            rows = [sum(tr(a, b, v) << j for j, b in enumerate(wb)) for a in units]
            outputs = [sum(tr(a, b, v) << i for i, a in enumerate(units)) for b in wb]
            assert rows == action['actual_V_by_W_matrix_rows'] and rank(rows) == 2
            assert set(G.span(outputs)) == set(G.span(action['actual_full_first_image_basis'])) <= ann(E)
            check_minor(rows, action['positive_actual_two_minor'], 2)
            for a in range(256):
                for b in wb:
                    assert tr(a, b, v) == tr(v, b, a)
            action_count += 1
        zeros = [tr(a, b, c) for a, b, c in product(cart['physical_E_basis'], units, cart['physical_E_basis'])]
        assert zeros == cart['all32_actual_abelian_E_by_V_by_E_zero_coefficients'] and not any(zeros)
        abelian_cells += len(zeros)
        a, b, c = cart['positive_actual_E_by_W_by_V_coefficient']
        assert a in E and b in W and tr(a, b, c) == 1
    assert point_count == 9 and action_count == 6 and odd_image_extensions == 1152 and abelian_cells == 96

    # Use the swapped (y,x) E basis; normalize forms only when comparing data.
    def swap2(form):
        return ((form & 1) << 1) | (form >> 1)
    words = {}
    for f in product(range(3, -1, -1), repeat=6):
        weights = [sum(parity(a, q) for a in f) for q in [2, 1, 3]]
        if min(weights) < 4:
            continue
        assert weights == [4, 4, 4] and Counter(f) == {1: 2, 2: 2, 3: 2}
        active = [tuple(i for i, a in enumerate(f) if parity(a, q)) for q in [2, 1, 3]]
        assert all(set(active[i]) | set(active[j]) == set(range(6)) for i, j in combinations(range(3), 2))
        words[tuple(swap2(a) for a in f)] = active
    assert len(words) == 90
    stored_words = d['all90_original_G_E_words_with_point_floors']
    assert {tuple(r['original_six_G_middle_E_forms']) for r in stored_words} == set(words)
    for r in stored_words:
        assert tuple(map(tuple, r['original_tight_four_active_sets'])) == tuple(words[tuple(r['original_six_G_middle_E_forms'])])
    budget_keys = set()
    budget_census = Counter()
    for r in d['all2790_original_P_by_G_E_live_C_budget_cases']:
        p, wi = r['original_P_word'], r['original_G_E_word_index']
        assert 1 <= p < 32 and 0 <= wi < 90 and (p, wi) not in budget_keys
        budget_keys.add((p, wi))
        zeros = 9 - p.bit_count()
        assert r['disjoint_original_C_W_zero_count'] == zeros
        expected_case = 'C_LIVE13_CONTRADICTION' if zeros >= 6 else 'RETAIN_P4_OR_P5'
        assert r['original_case'] == expected_case
        budget_census[expected_case] += 1
    assert len(budget_keys) == 2790 and budget_census == {'C_LIVE13_CONTRADICTION': 2250, 'RETAIN_P4_OR_P5': 540}
    ah, ch = hashlib.sha256(), hashlib.sha256()
    for iw in range(32):
        for hw in range(128):
            left, right = iw.bit_count() + hw.bit_count(), (31 ^ iw).bit_count() + hw.bit_count()
            assert left + right == 5 + 2 * hw.bit_count()
            stream(ah, [iw, hw, left, right])
    for pp, cv, hw in product(range(1, 32), range(2), range(128)):
        left, right = pp.bit_count() * cv + hw.bit_count(), pp.bit_count() * (1 - cv) + (127 ^ hw).bit_count()
        assert left + right == pp.bit_count() + 7
        stream(ch, [pp, cv, hw, left, right])
    assert ah.hexdigest() == d['all4096_exact_original_paired_A_count_stream_sha256']
    assert ch.hexdigest() == d['all7936_exact_original_paired_C_count_stream_sha256']
    scalar_keys, scalar_census = set(), Counter()
    for r in d['all1920_exact_chosen_point_scalar_count_controls']:
        p, i, a, c = [r[k] for k in ['original_P_weight', 'original_I_A_v_weight', 'original_H_A_v_weight', 'original_H_C_v_weight']]
        key = p, i, a, c
        assert key not in scalar_keys and 1 <= p <= 5 and 0 <= i <= 5 and 0 <= a <= 7 and 0 <= c <= 7
        scalar_keys.add(key)
        av, au, cv, cu = i+a, 5-i+a, c, p+7-c
        assert r['original_A_pair'] == [av, au] and r['original_C_pair'] == [cv, cu] and r['common_c_v'] == 0
        if min(av, au, cv, cu) < 4: leaf = 'ACTUAL_FOUR_FLOOR'
        elif 4 in (av, au): leaf = 'A4_TIGHTNESS_KILLS_ALL_H_ON_E'
        elif 5 in (av, au): leaf = 'A5_MAX9_AND_OTHER_C_FLOOR_EXCEEDS_PAIR_BUDGET'
        elif 7-c < 2: leaf = 'LITERAL_RANK2_ACTION_AT_C_COMMON_ONE_POINT'
        elif c == 4: leaf = 'C4_TIGHTNESS_FORCES_AH_POINT_AT_MOST3'
        elif av < 9: leaf = 'C5_MAX9_WITH_OPPOSITE_B4'
        else: leaf = 'EXACT_C5_OLD_B_SELECTED_PRECISE_MU1'
        assert r['exact_original_case'] == leaf
        if min(av, au) >= 6: assert a >= 4
        if leaf == 'EXACT_C5_OLD_B_SELECTED_PRECISE_MU1': assert c == 5 and av >= 9
        scalar_census[leaf] += 1
    assert len(scalar_keys) == 1920 and scalar_census == d['exact_chosen_point_scalar_case_census']
    odd_keys = set()
    for r in d['all384_full_odd_c_lifts_and_actual_c_zero_point_choices']:
        ci, c = r['Cartan_index'], r['full_original_common_c']
        points = d['all3_actual_Cartan_planes_point_images_actions_and_positive_coefficients'][ci]['physical_E_points']
        v, u = r['chosen_actual_common_c_zero_point'], r['other_actual_common_c_one_point']
        assert (ci, c) not in odd_keys and parity(c, X) == 1 and {u, v} == set(points) - {X}
        assert v ^ u == X and parity(c, u) == 1 and parity(c, v) == 0
        odd_keys.add((ci, c))
    assert len(odd_keys) == 384

    # Enumerate the original C5 maps by the two omitted H positions, retaining
    # proper new kernel words and both independent outside-lift words.
    H, I, oldG = set(range(5, 12)), set(range(5)), set(range(12, 18))
    near_keys = set()
    for omitted in combinations(range(7), 2):
        rm = sum(1 << i for i in omitted)
        for hw, iw in product(range(128), range(32)):
            if hw.bit_count()+iw.bit_count() >= 9 and (hw & rm).bit_count()+iw.bit_count() >= 7:
                near_keys.add((127 ^ rm, iw, hw))
    assert len(near_keys) == 546
    stored_near, relation_checks = set(), 0
    for r in d['all546_exact_original_C5_mu1_support_role_maps']:
        km, iw, hw = r['original_K_H_coordinate_word'], r['original_I_A_v_word'], r['original_H_A_v_word']
        assert (km, iw, hw) in near_keys and (km, iw, hw) not in stored_near
        stored_near.add((km, iw, hw))
        K = {5+i for i in range(7) if km >> i & 1}; R = H-K
        rm = 127 ^ km
        kw = sum(((hw >> i) & 1) << j for j, i in enumerate(sorted(x-5 for x in K)))
        assert iw == 31 and hw & rm == rm and kw.bit_count() >= 2
        assert r['original_K'] == sorted(K) and r['original_R'] == sorted(R)
        assert r['original_R_H_coordinate_word'] == rm and r['exact_new_nonzero_kernel_word'] == kw
        assert [r['new_source_old_family'], r['new_selected_old_family'], r['new_other_old_family']] == ['C', 'B', 'A']
        assert r['new_family_permutation'] == [2, 1, 0] and r['exact_new_mu'] == 1
        assert r['original_new_I'] == sorted(K) and r['original_new_J'] == sorted(I | R | oldG)
        assert r['original_new_H'] == sorted(I | R) and r['original_new_G'] == sorted(oldG)
        assert r['same_full_original_A_K_rank'] == 5 and r['exact_new_inside_H_count'] == 7
        assert r['full_original_B_relation_coefficient_word'] == rm
        for b_coordinate_word in range(128):
            assert parity(hw, b_coordinate_word) ^ parity(hw & km, b_coordinate_word) == parity(rm, b_coordinate_word)
            relation_checks += 1
    assert stored_near == near_keys and relation_checks == 69888

    # A different complete two-code enumeration, directly by vector-pair XOR.
    codes = {tuple(sorted((0, u, v, u ^ v))) for u in range(1, 128) for v in range(u+1, 128)}
    assert len(codes) == 2667 and codes == set(map(tuple, d['all2667_dimension_two_seven_coordinate_kernel_codes']))
    witnesses = {(tuple(r['original_R_H_coordinates']), tuple(r['exact_two_dimensional_full_AH_kernel_code'])): r
                 for r in d['all13671_positive_nonzero_K_supported_original_kernel_witnesses']}
    assert len(witnesses) == 13671
    expected_witness_keys = set()
    for i, j in combinations(range(7), 2):
        pair_census = Counter()
        rm = (1 << i) | (1 << j)
        for code in codes:
            if any(((word >> i) ^ (word >> j)) & 1 for word in code): continue
            projection_rank = rank([word & rm for word in code])
            pair_census[projection_rank] += 1
            key = ((i, j), code); expected_witness_keys.add(key)
            r = witnesses[key]
            witness = r['positive_nonzero_full_original_relation_supported_in_K']
            assert witness in code and witness and not witness & rm and r['original_BH_row_code_same_as_AH_kernel_at_s5']
        assert pair_census == {0: 155, 1: 496}
    assert set(witnesses) == expected_witness_keys
    assert len(d['all21_original_R_pair_code_censuses']) == 21
    assert {tuple(r['original_R_H_coordinates']) for r in d['all21_original_R_pair_code_censuses']} == set(combinations(range(7), 2))
    for r in d['all21_original_R_pair_code_censuses']:
        assert r['projection_rank0'] == 155 and r['projection_rank1'] == 496 and r['all_codes_with_original_B_R_equal'] == 651

    circuit_keys = set()
    for r in d['all31_full_original_outside_P_circuit_and_E_cancellation_controls']:
        pp, columns = r['original_nonzero_P_word'], r['original_full_B_I']
        assert pp not in circuit_keys and 1 <= pp < 32 and rank(columns) == 4
        assert set(columns) <= ann(W)
        assert [w for w in range(32) if G.linear(columns, w) == 0] == [0, pp]
        assert r['original_B_unique_kernel_words'] == [0, pp]
        values = []
        for e, f in product(range(4), repeat=2):
            coeff = sum((parity(3, e) & ((pp >> i) & 1) & parity(1, f)) << i for i in range(5))
            values.append(G.linear(columns, coeff))
        assert values == r['all16_full_middle_E_by_V_by_E_I_cancellation_covectors'] and not any(values)
        assert r['unit_P_zero_full_column_control_is_relaxed'] == (pp.bit_count() == 1)
        circuit_keys.add(pp)
    assert circuit_keys == set(range(1, 32))

    expected_H = {sum(1 << i for i in hh) for hh in combinations(range(5, 18), 7)}
    support_keys, joined, count = set(), hashlib.sha256(), 0
    for r in d['all53196_original_P_H7_support_maps']:
        pp, hs = r['original_P_word'], r['original_H']
        hm = sum(1 << i for i in hs)
        assert 1 <= pp < 32 and hm in expected_H and (pp, hm) not in support_keys
        support_keys.add((pp, hm))
        gs = set(range(5, 18))-set(hs)
        order = list(range(5)) + sorted(hs) + sorted(gs)
        assert r['canonical_to_original_slot_map'] == order and len(set(order)) == 18
        kernels = sorted(tuple(sorted(set(hs)-set(rr))) for rr in combinations(hs, 2))
        for kk in kernels:
            rr = set(hs)-set(kk)
            jp, hp = set(range(18))-set(kk), I | rr
            assert hp | gs == jp and not hp & gs and len(hp) == 7 and len(gs) == 6
            stream(joined, [pp, list(kk), sorted(jp), sorted(hp), sorted(gs)])
            count += 1
    assert len(support_keys) == 53196 and count == 1117116
    assert support_keys == {(p, h) for p in range(1, 32) for h in expected_H}
    assert joined.hexdigest() == d['complete_original_support_by_C5_role_join_stream_sha256']

    centers = {v for v in range(1, 256) if G.multiply(matrix(v), matrix(v)) == matrix(v) and rank(T[v][u] for u in units) == 4}
    transports = d['all28_actual_input_and_full_dual_covector_transports']
    assert len(centers) == len(transports) == 28 and {r['original_actual_SEM_center'] for r in transports} == centers
    trace_count = dual_count = transported = 0
    for r in transports:
        center, images, inverse, dual = [r[k] for k in ['original_actual_SEM_center', 'physical_input_images', 'inverse_input_images', 'full_covector_images']]
        assert G.linear(images, center) == X and rank(images) == rank(inverse) == 8
        assert {G.linear(images, v) for v in ann(T[center][u] for u in units)} == W
        for v in range(256): assert G.linear(inverse, G.linear(images, v)) == v
        for cov, i in product(range(256), range(8)):
            assert parity(G.linear(dual, cov), images[i]) == ((cov >> i) & 1)
            dual_count += 1
        for a, b, c in product(units, repeat=3):
            assert tr(G.linear(images, a), G.linear(images, b), G.linear(images, c)) == tr(a, b, c)
            trace_count += 1
        for cart in d['all3_actual_Cartan_planes_point_images_actions_and_positive_coefficients']:
            for action in cart['both_actual_rank_two_W_actions']:
                v = G.linear(inverse, action['actual_noncentral_Cartan_point'])
                wb = action['physical_middle_basis']
                rows = [sum(tr(G.linear(inverse, a), G.linear(inverse, b), v) << j for j, b in enumerate(wb)) for a in units]
                assert rows == action['actual_V_by_W_matrix_rows'] and rank(rows) == 2
                transported += 1
    mode_count = 0
    for perm in permutations(range(3)):
        for abc in product(units, repeat=3):
            assert tr(*(abc[i] for i in perm)) == tr(*abc)
            mode_count += 1
    assert (trace_count, dual_count, transported, mode_count) == (14336, 57344, 168, 3072)
    assert d['complete_precise_mu1_H7_middle_rank2_excluded']
    assert d['exact_H7_full_first_selected_middle_rank_frontier_after_b2_exclusion'] == [4, 3]
    assert not d['whole_H7_or_general_mu1_excluded'] and not d['other_C_lower10_claim']
    assert d['selected_own_B_point_lower_bound'] is None
    assert d['no_27_pattern_or_fullN_experimental_catalogue_premise'] and d['whole_H6_frontier_used_only_at_exact_new_precise_mu1_orientation']
    for path, wanted in pins.items(): assert sha(ROOT / path) == wanted, path
    assert sha(__file__) == own
    out = dict(status='SEPARATE_COMPLETE_PRECISE_MU1_H7_MIDDLE_RANK2_ORIGINAL_FACTOR_REVIEW_PASS',
               audit_source_sha256=own, subject_source_sha256=SUBJECT['verify.py'], subject_data_sha256=SUBJECT['data.json'],
               subject_specification_sha256=SUBJECT['README.md'], authenticated_unique_file_pins=len(pins),
               dependency_JSON_vertices=len(adjacency), dependency_edges=sum(map(len, adjacency.values())),
               explicit_matrix_trace_helper_only=True, no_primary_verifier_or_helper_imported=True,
               all40_same_seven_slot_rank_tradeoffs_checked=True, original_middle_planes=35, Cartan_planes=3,
               literal_Cartan_point_images_and_positive_four_minors=point_count, full_point_one_rank5_extensions=odd_image_extensions,
               literal_rank2_W_actions=action_count, actual_abelian_E_V_E_zero_cells=abelian_cells,
               all4096_six_original_G_E_words_independently_rebuilt=True, exact_compatible_words=90,
               original_P_by_G_E_live_budget_controls=2790, paired_A_words=4096, paired_C_words=7936,
               exact_chosen_point_scalar_controls=1920, all384_independent_full_common_c_lifts_checked=True,
               all86016_C5_original_point_words_covered=True, exact_C5_mu1_original_role_maps=546,
               full_original_B_R_equality_coordinate_checks=relation_checks, original_two_dimensional_kernel_codes=2667,
               all21_equal_R_code_censuses_checked=True, positive_original_K_supported_relation_witnesses=len(witnesses),
               original_full_P_circuit_calibrations=31, original_P_H7_support_maps=len(support_keys),
               exact_original_C5_support_joins=count, exact_original_join_stream_sha256=joined.hexdigest(),
               actual_semisimple_centers=28, trace_transport_coefficients=trace_count, full_dual_pairings=dual_count,
               transported_rank2_actions=transported, original_whole_family_symmetry_coefficients=mode_count,
               MAX9_is_only_a_maximum_and_new_orientation_uses_original_C_B_A=True,
               original_full_lifts_zero_words_and_repetitions_retained=True, no_outside_A_C_lift_identification=True,
               no_27_or_fullN_catalogue_negative_used=True, previous_same_H_conceptual_contribution_disclosed=True,
               whole_H7_or_mu1_excluded=False, remaining_H7_full_AH_and_BH_W_ranks=[4, 3],
               formal_pending=True, production_admitted=False, all_frozen_bytes_preserved=True,
               global_rank_claim=None, extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
