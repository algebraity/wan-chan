"""Whole original H10: positive rank prefix plus completed same-slot leaves.

The full corrected proof and calibration plan preceded this source. Only the
pinned positive arithmetic/prefix and pure provenance helpers are imported.
No constituent negative producer is imported or executed.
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
ROOT = HERE.parents[2]
P = HERE.parent
RESULTS = ROOT / 'results/sl3_F_2'
PRIOR = 'semisimple_near5_thirteen_mu1_H9_complete_obstruction18'
CAPACITY = 'semisimple_radical_shared_middle_capacity_char2'
J3 = 'semisimple_near5_thirteen_mu1_H10_J3_complete_obstruction18'
FLAGREG = 'semisimple_near5_thirteen_mu1_H10_J2_FLAG_regular_obstruction18'
CARTAN = 'semisimple_near5_thirteen_mu1_H10_J2_Cartan_complete_obstruction18'
SEM45 = 'semisimple_near5_thirteen_mu1_H10_J2_noncommuting_SEM4_or5_obstruction18'
FLAG4 = 'semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_obstruction18'
PUREFLAG = 'semisimple_near5_thirteen_mu1_H10_J2_noncommuting_FLAG4_nine_ten_relation_map_obstruction18'
LEAVES = [J3, FLAGREG, CARTAN, SEM45, FLAG4]
BINDINGS_SHA = '42aa8845b5b6d293ba90184529ff31fca6b10ec7d64d2cc36da894cec2f1766b'
PREFIX_SHA = '4ee1b853b3523ffd929123d0077647b9309b97316497853b210fc8cbad1b95cb'
GRAPH_SHA = '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
X = 64
UNITS = [1 << i for i in range(8)]
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
FORMAL = 'lean/sl3_F_2/flag_near5_exclusion18/'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_text())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(basis, word):
    out = 0
    for i, value in enumerate(basis):
        if word >> i & 1:
            out ^= value
    return out


def pivots(rows):
    out = {}
    for value in rows:
        while value:
            bit = value.bit_length()-1
            if bit in out:
                value ^= out[bit]
            else:
                out[bit] = value
                break
    return out


def rank(rows):
    return len(pivots(rows))


def span(rows):
    basis = list(pivots(rows).values())
    return {lin(basis, word) for word in range(1 << len(basis))}


def basis(rows, start=()):
    out = list(start)
    current = span(out)
    for value in sorted(set(rows)):
        if value not in current:
            out.append(value)
            current = span(out)
    return out


def ann(rows):
    return {v for v in range(256) if all(not dot(v, row) for row in rows)}


def minor(rows, size):
    selected, indices = [], []
    for i, row in enumerate(rows):
        if rank(selected + [row]) > len(selected):
            selected.append(row)
            indices.append(i)
        if len(selected) == size:
            break
    assert len(selected) == size
    columns = sorted(pivots(selected))
    square = [sum((row >> column & 1) << j for j, column in enumerate(columns))
              for row in selected]
    assert len(columns) == size and rank(square) == size
    return dict(row_indices=indices, column_indices=columns,
                literal_square_rows=square, determinant_F2=1)


def stream(hasher, value):
    hasher.update(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()+b'\n')


def semantic(receipt):
    return {k: v for k, v in receipt.items() if k != 'seconds'}


def authenticate():
    assert sha(HERE/'completed_inputs.json') == BINDINGS_SHA
    manifest = read(HERE/'completed_inputs.json')
    pins = dict(manifest['immutable_dependencies'])
    pins[str((HERE/'completed_inputs.json').relative_to(ROOT))] = BINDINGS_SHA
    assert manifest['all_constituent_explicit_root_restoration_signals_received']
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    assert sha(HERE/'positive_s5_prefix.py') == PREFIX_SHA
    assert sha(HERE/'dependency_graph.py') == GRAPH_SHA
    data, gates = {}, []
    assert set(manifest['packages']) == set([PRIOR, CAPACITY, PUREFLAG]+LEAVES)
    for name, anchors in manifest['packages'].items():
        home, result = P/name, RESULTS/name
        d, primary = read(home/'data.json'), read(home/'verification.json')
        peer = read(home/anchors['peer_receipt'])
        ordinary, parent = read(result/'ordinary_replay.json'), read(result/'parent_audit.json')
        assert primary['status'].endswith('PASS') and peer['status'].endswith('PASS')
        assert primary['source_sha256'] == anchors['source_sha256']
        assert primary['data_sha256'] == anchors['data_sha256']
        if 'source_sha256' in d:
            assert d['source_sha256'] == anchors['source_sha256']
        proof_anchor = d.get('proof_sha256', d.get('mathematical_specification_sha256'))
        assert proof_anchor == anchors['specification_sha256']
        assert peer['audit_source_sha256'] == anchors['peer_source_sha256']
        if 'subject_hashes' in peer:
            subject = peer['subject_hashes']
            assert subject['verify.py'] == anchors['source_sha256']
            assert subject['data.json'] == anchors['data_sha256']
            assert subject['README.md'] == anchors['specification_sha256']
            assert subject['verification.json'] == anchors['primary_receipt_sha256']
            for filename, expected in subject.items():
                assert pins[str((home/filename).relative_to(ROOT))] == expected
        else:
            assert peer['subject_source_sha256'] == anchors['source_sha256']
            assert peer['subject_data_sha256'] == anchors['data_sha256']
        frozen = next(ordinary[key] for key in
                      ['all_frozen_file_sha256', 'frozen_pins', 'frozen_file_pins', 'frozen_sha256']
                      if isinstance(ordinary.get(key), dict))
        for filename, expected in frozen.items():
            assert pins[str((home/filename).relative_to(ROOT))] == expected
        full_ordinary = next((ordinary[key] for key in
                             ['full_ordinary_receipt', 'ordinary_complete_result', 'receipt']
                             if isinstance(ordinary.get(key), dict)), None)
        if full_ordinary is not None:
            assert semantic(full_ordinary) == semantic(primary)
        if name == PRIOR:
            assert ordinary['full_frozen_payload_regenerated_and_equal']
            assert ordinary['JSON_roundtrip_guard_passed']
            assert ordinary['historical_primary_verification_bytes_unchanged']
        elif name == CAPACITY:
            assert ordinary['status'] == 'COMPLETE_ORDINARY_PASS'
        elif name == J3:
            assert ordinary['complete_semantic_receipt_match_except_timing']
            assert ordinary['all_frozen_bytes_unchanged']
        else:
            assert ordinary['complete_computed_payload_rebuilt_and_compared']
            assert ordinary['full_receipts_equal_except_seconds']
        assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        assert parent['historical_frozen_bytes_and_receipts_preserved']
        assert parent['full_primary_specification_source_helpers_and_peer_read']
        assert parent['full_mathematical_original_factor_scope_review_pass']
        assert len(parent['runs']) == 2 and all(r['complete_semantic_receipt_match'] for r in parent['runs'])
        for filename, expected in parent['frozen_pins'].items():
            assert pins[str((home/filename).relative_to(ROOT))] == expected
        if name in [CARTAN, SEM45, FLAG4, PUREFLAG]:
            assert parent['historical_primary_receipt_restored_before_peer']
        if name == PUREFLAG:
            assert parent['complete_peer_written_receipt_compared']
            seeds = d['immutable_local_dependencies']
            assert seeds == manifest['pure_FLAG_explicit_custom_three_seeds'] and len(seeds) == 3
            for filename, expected in seeds.items():
                assert pins[str((home/filename).relative_to(ROOT))] == expected
        gates.append(dict(completed_package=name, exact_source_sha256=anchors['source_sha256'],
                          exact_data_sha256=anchors['data_sha256'],
                          exact_restored_parent_sha256=anchors['restored_parent_sha256'],
                          primary_ordinary_separate_root_semantics_authenticated=True))
        data[name] = d
    assert data[PRIOR]['complete_precise_mu1_H9_original_factor_exclusion']
    assert data[PRIOR]['precise_mu1_inside_H_lower_bound'] == 10
    assert data[CAPACITY]['full_original_CG_annihilator_kept_without_pair_independence']
    assert data[CAPACITY]['same_H_supplies_entire_common_kernel_tensor']
    implications = {r['physical_R_dimension_lower']: r['joint_middle_image_dimension_lower']
                    for r in data[CAPACITY]['all_joint_middle_capacity_dimension_implications']}
    assert implications[5] == 4
    assert data[J3]['complete_precise_H10_J3_excluded'] and not data[J3]['J2_excluded']
    assert data[J3]['identical_original_interface'] == dict(
        I_count=5, H_count=10, G_count=3, source='original_A', selected='original_B', other='original_C',
        full_AH_rank=6, restricted_BH_Wx_rank=4, all_BH_Wx_nonzero=True,
        C_H_x=1, C_G_x=0, A_I_x=1, A_H_G_x=0, B_I_Wx_zero=True, original_H_zero_AB_product=True)
    assert data[FLAGREG]['complete_precise_mu1_H10_J2_FLAG_regular_exclusion']
    assert data[CARTAN]['complete_precise_Cartan_J2_original_factor_exclusion']
    assert data[SEM45]['complete_precise_noncommuting_SEM4_or5_obstruction']
    assert not data[SEM45]['SEM7_FLAG4_excluded']
    assert data[SEM45]['original_selected_B_thirteen_live_is_explicit_premise']
    assert data[SEM45]['same_original_H_D6_equals_kernel_B4_and_maps_onto_actual_L5']
    assert data[FLAG4]['complete_precise_noncommuting_FLAG4_obstruction']
    assert data[FLAG4]['original_selected_B_thirteen_live_is_explicit_premise']
    assert data[FLAG4]['exact_same_H_D6_equals_kernel_B4_and_maps_onto_actual_FLAG_L5']
    # Preserve the completed actual r<=18, D.eval=tau theorem interface.
    formal = read(ROOT/(FORMAL+'actual_verification.json'))
    actual_parent = read(ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json')
    assert formal['status'] == 'ACTUAL_UNIVERSAL_NO_FLAG_FIVE_AND_FLAG_LIVE_FOURTEEN_LEAN_VERIFIED'
    assert 'Sl3Rank.Sl3.FlagNoFive.all_weights_ne_five' in formal['theorems']
    assert formal['formal_source_hashes'][FORMAL+'Main.lean'] == pins[FORMAL+'Main.lean']
    assert formal['axiom_count'] == len(actual_parent['qualified_axioms']) == 74
    assert sorted(formal['qualified_axioms']) == sorted(actual_parent['qualified_axioms'])
    assert formal['new_native_premises'] == actual_parent['new_native_premises'] == 0
    assert actual_parent['actual_no_FLAG_five_complete']
    assert actual_parent['original_frozen_composition_receipt_preserved']
    main = (ROOT/(FORMAL+'Main.lean')).read_text()
    assert 'theorem all_weights_ne_five' in main
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in main
    return data, pins, gates


def compute():
    children, pins, gates = authenticate()
    A = load('whole_H10_positive_literal_prefix', HERE/'positive_s5_prefix.py')
    positive = A.compute()
    assert positive['unconditional_minimum_provided_space_dimension'] == 4
    assert not positive['count_specific_H9_negative_or_legacy_data_used']
    primitive, T, gram = A.actual_tensor()
    assert primitive == positive['all512_actual_trace_coefficients'] and rank(gram) == 8
    point_rows = [[T[v][u] for u in UNITS] for v in range(256)]
    point_rank = [rank(rows) for rows in point_rows]
    packed = [lin(A.MATRIX_BASIS, v) for v in range(256)]
    sem = {v for v in range(1, 256) if A.multiply(packed[v], packed[v]) == packed[v]}
    flags = {v for v in range(1, 256) if A.multiply(packed[v], packed[v]) == 0}
    assert len(sem) == 28 and len(flags) == 21 and sem.isdisjoint(flags)
    assert all(point_rank[v] == 4 for v in sem | flags)
    assert all(point_rank[v] == 6 for v in set(range(1, 256))-sem-flags)
    assert ann(point_rows[X]) == span(WB) and ann(WB) == span(NB)

    # Compare only the old packet's unconditional physical prefix fields.
    old5 = {tuple(sorted(span(r['full_original_AH_S5_basis']))): r
            for r in children[PRIOR]['all2667_actual_original_AH_S5_literal_leaf_matches']}
    matches5, cells5 = [], 0
    for r in positive['all2667_positive_S5_domains']:
        key = tuple(sorted(span(r['full_S5_covector_basis'])))
        old = old5.pop(key)
        ab = old['exact_full_first_annihilator_basis'][1:]
        assert span([X]+ab) == span(r['full_first_annihilator_E3_basis'])
        columns = [sum(dot(T[a][w], u) << (4*i+j)
                       for i, a in enumerate(ab) for j, w in enumerate(WB)) for u in UNITS]
        assert columns == old['all8_actual_projected_slice_columns']
        assert rank(columns) == old['actual_J_rank'] == r['actual_image_rank']
        assert old['unconditional_provided_rank_lower'] == r['necessary_provided_space_dimension_lower']
        matches5.append(dict(full_original_S5_covector_basis=r['full_S5_covector_basis'],
                             exact_completed_positive_reference_index=old['exact_original_AH5_leaf_S5_index'],
                             actual_image_rank=r['actual_image_rank'], necessary_provided_lower=r['necessary_provided_space_dimension_lower']))
        cells5 += 64
    assert not old5 and len(matches5) == 2667 and cells5 == 170688

    # The C_G common kernel is arbitrary, not Ann(A_H). If its dimension
    # is>=5, any missing middle direction u would force R5 into rad(M_u),
    # contradicted by these fifteen actual positive rank-four minors.
    capacities = []
    for u in sorted(span(WB)-{0}):
        rows = point_rows[u]
        assert point_rank[u] >= 4 and 8-point_rank[u] <= 4
        capacities.append(dict(actual_nonzero_middle_kernel_point=u, all8_actual_matrix_rows=rows,
                               actual_rank=point_rank[u], positive_four_minor=minor(rows, 4)))
    assert len(capacities) == 15
    rank_routes = []
    for s, b in product(range(8), range(5)):
        route = ('UNCONDITIONAL_POSITIVE_S5_RHO_AT_LEAST4_AGAINST_G3' if s < 6 else
                 'ARBITRARY_FULL_CG_KERNEL_DIMENSION_AT_LEAST5_FORCES_MIDDLE4' if b < 4 else
                 'SAME_TEN_ORIGINAL_H_COLUMNS_ZERO_AB_PRODUCT' if s+b > 10 else 'EXACT_AH6_BH4')
        rank_routes.append(dict(full_original_AH_rank=s, restricted_original_BH_rank=b, route=route))
    assert [(r['full_original_AH_rank'], r['restricted_original_BH_rank']) for r in rank_routes
            if r['route'] == 'EXACT_AH6_BH4'] == [(6, 4)]

    schemas = {
        J3: ('all127_actual_S6_planes', 'full_E2_basis', 'full_original_S6_basis', 'all4_actual_Wx_full_third_outputs', 'actual_J_rank'),
        FLAGREG: ('all127_actual_original_S6_E2_domains', 'actual_E2_basis', 'full_S6_annihilator_basis', 'actual_all4_full_third_outputs', 'actual_small_image_rank'),
        CARTAN: ('all127_actual_first_kernel_domains', 'full_actual_E2_points', 'full_original_AH_span_basis', 'actual_small_output_rows', 'actual_small_rank'),
        SEM45: ('all127_actual_original_E2_S6_domains', 'actual_E2_nonzero_points', 'full_AH_S6_basis', 'all4_actual_G_only_third_outputs', 'actual_output_rank'),
        FLAG4: ('all127_actual_original_S6_E2_domains', 'actual_E2_nonzero_points', 'full_original_AH_S6_basis', 'actual_all4_G_only_full_third_outputs', 'actual_J_rank'),
    }
    leaf_domains = {name: {tuple(sorted(span(r[ek]))): r for r in children[name][dk]}
                    for name, (dk, ek, sk, qk, jk) in schemas.items()}
    assert all(len(rows) == 127 for rows in leaf_domains.values())
    j3_bound = {tuple(sorted(span(r['full_E2_basis']))): r
                for r in children[J3]['all36_canonical_same_original_leaf_bindings']}
    flagreg_bound = {tuple(sorted(span(r['actual_E2_basis']))): r
                    for r in children[FLAGREG]['all3_actual_FLAG_regular_J2_targets']}
    cartan_bound = {tuple(sorted([0, X, y, z])) for y, z in children[CARTAN]['all6_ordered_Cartan_roles']}
    sem_charts = {r['actual_SEM_s']: r for r in children[SEM45]['all6_actual_SEM_cross_charts_and_FLAG_controls']}
    flag_charts = {r['actual_FLAG_f']: r for r in children[FLAG4]['all6_actual_Uf_FLAG_L5_full_first_kernel_charts']}
    domains, bykey, partition, literal_leaf_cells = [], {}, Counter(), 0
    for v in range(1, 256):
        if v & X:
            continue
        E, outputs = [X, v], [T[v][w] for w in WB]
        key, S, j = tuple(sorted(span(E))), basis(ann(E)), rank(outputs)
        z = v ^ X
        ranks = sorted([point_rank[v], point_rank[z]])
        if j == 4:
            route = 'ACTUAL_FULL_THIRD_OUTPUT_RANK4_EXCEEDS_THREE_G'
        elif j == 3:
            route = J3
            assert key in j3_bound
        else:
            assert j == 2
            if ranks == [6, 6]:
                route = 'REGULAR_REGULAR_J2_ACTIVITY_11_BELOW_12'
            elif key in cartan_bound:
                route = CARTAN
                assert v in sem and z in sem and T[X][v] == 0
            elif key in flagreg_bound:
                route = FLAGREG
                assert ranks == [4, 6]
            else:
                route = 'NONCOMMUTING_EXACT_FLAG4_OR_SEM4_OR5_PHYSICAL_LEAVES'
                f = v if v in flags else z
                s0 = f ^ X
                assert f in flags and s0 in sem and T[X][s0] != 0
                assert s0 in sem_charts and f in flag_charts
        for name, (_, _, sk, qk, jk) in schemas.items():
            old = leaf_domains[name].pop(key)
            assert span(old[sk]) == span(S) and old[qk] == outputs and old[jk] == j
            literal_leaf_cells += 32
        rec = dict(actual_E2_basis=E, full_original_AH_S6_basis=S,
                   all4_actual_full_third_outputs=outputs, actual_output_rank=j,
                   actual_non_source_point_ranks=[point_rank[v], point_rank[z]], exact_original_route=route)
        if j == 4:
            rec['positive_four_output_minor'] = minor(outputs, 4)
        if route == 'REGULAR_REGULAR_J2_ACTIVITY_11_BELOW_12':
            rec['positive_v_rank_six_minor'] = minor(point_rows[v], 6)
            rec['positive_z_rank_six_minor'] = minor(point_rows[z], 6)
            rec['same_original_A_activity_sum_upper'] = 11
            rec['actual_rank_floor_sum'] = 12
        domains.append(rec)
        bykey[key] = rec
        partition[route] += 1
    assert all(not d for d in leaf_domains.values()) and len(domains) == 127
    assert partition == {'ACTUAL_FULL_THIRD_OUTPUT_RANK4_EXCEEDS_THREE_G': 78, J3: 36,
                         FLAGREG: 3, 'REGULAR_REGULAR_J2_ACTIVITY_11_BELOW_12': 1,
                         CARTAN: 3, 'NONCOMMUTING_EXACT_FLAG4_OR_SEM4_OR5_PHYSICAL_LEAVES': 6}
    assert literal_leaf_cells == 20320

    # Both distinct physical relation-map interfaces are checked literally.
    charts = []
    for s0, sr in sorted(sem_charts.items()):
        f, fr = s0 ^ X, flag_charts[s0 ^ X]
        E, Q = [X, s0], span(T[s0][w] for w in WB)
        assert rank(Q) == 2 and Q <= span(NB)
        for kind, old, point, uk, rk, mk, tk, ak, rowk in [
            ('SEM4_OR5', sr, s0, 'full_G_third_U3_basis', 'full_R5_ann_U_basis', 'actual_middle_Wx_chart_basis', 'actual_third_complement_chart_basis', 'actual_first_chart_basis', 'all8_actual_cross_first_rows'),
            ('FLAG4', fr, f, 'full_G_third_Uf3_basis', 'full_Rf5_basis', 'actual_middle_chart_basis', 'actual_third_complement_chart_basis', 'actual_first_chart_basis', 'all8_literal_FLAG_cross_first_rows')]:
            U, R = old[uk], old[rk]
            assert span(U) == span(point_rows[point]) & ann([X]) and len(U) == 3
            assert span(R) == ann(U) and X in span(R)
            assert span(old[mk]) == span(WB) and span([X]+old[tk]) == span(R)
            actual = [sum(dot(T[a][w], r) << (4*i+j)
                          for i, w in enumerate(old[mk]) for j, r in enumerate(old[tk])) for a in old[ak]]
            assert actual == old[rowk] and rank(actual) == 5
            F = {a for a in range(256) if all(not dot(T[a][w], r) for w in WB for r in R)}
            assert len(F) == 8 and span(E) <= F
            charts.append(dict(exact_physical_leaf_kind=kind, actual_original_source_point=point,
                               actual_original_E2_basis=E, full_same_original_CG_U3_basis=U,
                               full_third_kernel_R5_basis=R, all8_actual_chart_rows=actual,
                               exact_full_first_kernel_F3_basis=basis(F)))
    assert len(charts) == 12
    words, wc = [], Counter()
    sem_words = {(r['original_I_s_word'], r['original_G_s_word']): r
                 for r in children[SEM45]['all256_original_two_point_activity_words']}
    flag_words = {(r['original_I_f_word'], r['original_G_f_word']): r
                  for r in children[FLAG4]['all256_original_first_activity_word_controls']}
    for iw, gw in product(range(32), range(8)):
        g, ay, af = gw.bit_count(), iw.bit_count()+gw.bit_count(), 5-iw.bit_count()+gw.bit_count()
        assert ay+af == 5+2*g
        if g < 2:
            route = 'ACTUAL_Q2_REQUIRES_AT_LEAST_TWO_ORIGINAL_G'
        elif min(ay, af) < 4:
            route = 'ACTUAL_RANK_FOUR_POINT_FLOOR'
        elif af == 5:
            route = 'COMPLETED_ACTUAL_SOURCE_A_FLAG_NO_FIVE_R_LE18'
        elif af == 4:
            route = FLAG4
        else:
            assert g == 3 and (ay, af) in [(4, 7), (5, 6)]
            route = SEM45
        sw, fw = sem_words[iw, gw], flag_words[iw ^ 31, gw]
        assert sw['source_SEM_activity'] == fw['source_SEM_activity'] == ay
        assert sw['source_FLAG_activity'] == fw['source_FLAG_activity'] == af
        assert sw['active_G'] == fw['actual_active_G'] == g
        words.append(dict(original_I_SEM_word=iw, exact_same_original_I_FLAG_word=iw ^ 31,
                          original_G_both_points_word=gw, source_SEM_activity=ay, source_FLAG_activity=af,
                          same_original_activity_sum=5+2*g, exact_completed_or_positive_route=route))
        wc[route] += 1
    assert len(words) == 256 and wc[FLAG4] and wc[SEM45]

    circuits, c_count, circuit_cells = [], 0, 0
    old_circuits = {r['original_kernel_word']: r for r in children[FLAGREG]['all31_original_selected_circuit_frames']}
    for p in range(1, 32):
        pivot = next(i for i in range(5) if p >> i & 1)
        rest = [i for i in range(5) if i != pivot]
        bs, base_c = [0]*5, [0]*5
        for i, b in zip(rest, NB):
            bs[i], base_c[i] = b, T[X][b]
        bs[pivot] = lin(bs, p)
        assert rank(bs) == 4 and [q for q in range(32) if not lin(bs, q)] == [0, p]
        assert bs == old_circuits[p]['canonical_full_BI_columns']
        families = []
        for c in range(256):
            if not dot(c, X):
                continue
            cs = [base_c[i] ^ (c if p >> i & 1 else 0) for i in range(5)]
            assert all(dot(cs[i], X) == (p >> i & 1) for i in range(5))
            assert all(sum(dot(bs[t], a)*dot(cs[t], b) for t in range(5)) % 2 == dot(T[X][a], b)
                       for a, b in product(UNITS, repeat=2))
            families.append(dict(original_arbitrary_common_C=c, all5_full_original_CI=cs))
            c_count += 1
            circuit_cells += 64
        circuits.append(dict(original_nonzero_P_word=p, all5_full_original_BI=bs,
                             unique_nonzero_original_kernel_word=p, all128_full_shared_C_families=families))
    assert c_count == 3968 and circuit_cells == 253952
    supports, support_hash = [], hashlib.sha256()
    for p in range(1, 32):
        for hh in combinations(range(5, 18), 10):
            gg = sorted(set(range(5, 18))-set(hh))
            order = list(range(5))+list(hh)+gg
            inverse = [order.index(i) for i in range(18)]
            assert sorted(order) == list(range(18)) and len(gg) == 3
            assert all(order[inverse[i]] == i for i in range(18))
            r = dict(original_nonzero_P_word=p, original_I=list(range(5)), original_H=list(hh), original_G=gg,
                     canonical_to_original_whole_slot_order=order, full_inverse_whole_slot_order=inverse,
                     all5_same_original_completed_leaf_applications=LEAVES,
                     same_original_source_selected_other=['A', 'B', 'C'])
            supports.append(r)
            stream(support_hash, r)
    assert len(supports) == 8866

    normalizations = children[J3]['all28_full_input_inverse_covector_normalizations']
    transports, physical, tc, dc, pc = [], [], 0, 0, Counter()
    old_j3_phys = {(r['original_SEM_x'], tuple(sorted(span(r['full_original_E2_basis']))))
                   for r in children[J3]['all1008_original_physical_J3_plane_bindings']}
    sem_phys = {(r['actual_SEM_source'], q['actual_SEM_s'], q['actual_FLAG_f'])
                for r in children[SEM45]['all168_physical_original_pair_bindings']
                for q in r['all6_original_noncommuting_pair_bindings']}
    flag_phys = {(r['actual_SEM_source'], q['actual_SEM_s'], q['actual_FLAG_f'])
                 for r in children[FLAG4]['all168_same_original_physical_FLAG_pair_bindings']
                 for q in r['all6_same_original_FLAG_pair_bindings']}
    assert len(sem_phys) == len(flag_phys) == 168 and sem_phys == flag_phys
    matched_j3, matched_noncomm = set(), set()
    for ni, old in enumerate(normalizations):
        x, im, back, dual = (old[k] for k in ['actual_semisimple_center', 'full_input_images',
                                             'full_inverse_input_images', 'full_original_covector_images'])
        assert x in sem and lin(im, x) == X and rank(im) == rank(back) == rank(dual) == 8
        assert all(lin(back, lin(im, v)) == v for v in range(256))
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), im[i]) == dot(c, 1 << i)
            dc += 1
        for a, b, c in product(UNITS, repeat=3):
            assert dot(T[lin(im, a)][lin(im, b)], lin(im, c)) == dot(T[a][b], c)
            tc += 1
        wx = [lin(back, w) for w in WB]
        assert span(wx) == ann(point_rows[x])
        for key, d in bykey.items():
            E = {lin(back, e) for e in key}
            v = min(E-{0, x})
            S, Q = basis(ann(E)), span(T[v][w] for w in wx)
            assert {lin(dual, c) for c in span(S)} == span(d['full_original_AH_S6_basis'])
            assert {lin(dual, c) for c in Q} == span(d['all4_actual_full_third_outputs'])
            assert sorted([point_rank[v], point_rank[v ^ x]]) == sorted(d['actual_non_source_point_ranks'])
            route = d['exact_original_route']
            if route == J3:
                matched_j3.add((x, tuple(sorted(E))))
            if route == 'NONCOMMUTING_EXACT_FLAG4_OR_SEM4_OR5_PHYSICAL_LEAVES':
                f = v if v in flags else v ^ x
                matched_noncomm.add((x, f ^ x, f))
            physical.append(dict(actual_original_SEM_source=x, actual_original_E2_basis=[x, v],
                                 full_original_AH_S6_basis=S, full_actual_Q_basis=basis(Q),
                                 source_normalization_index=ni, exact_same_original_route=route))
            pc[route] += 1
        transports.append(old)
    assert {r['actual_semisimple_center'] for r in transports} == sem
    assert len(physical) == 3556 and len(transports) == 28
    assert (tc, dc) == (14336, 57344) and matched_j3 == old_j3_phys and matched_noncomm == sem_phys
    assert pc == Counter({k: 28*v for k, v in partition.items()})
    modes = 0
    for perm in permutations(range(3)):
        for abc in product(UNITS, repeat=3):
            assert dot(T[abc[perm[0]]][abc[perm[1]]], abc[perm[2]]) == dot(T[abc[0]][abc[1]], abc[2])
            modes += 1
    assert modes == 3072
    frontier, fc = [], Counter()
    for p, h in product(range(1, 6), range(14)):
        route = 'COMPLETED_PRIOR_WHOLE_H9_H_AT_LEAST10' if h < 10 else 'NEW_WHOLE_H10_EXCLUSION' if h == 10 else 'RETAINED_H11_H12_H13'
        if h >= 11:
            assert 13-h <= 2 and p+h >= 12
        fc[route] += 1
        frontier.append(dict(original_nonzero_P_weight=p, original_H_count=h, original_G_count=13-h,
                             exact_fixed_other_C_point_weight=p+h, exact_original_frontier_route=route))
    assert fc == {'COMPLETED_PRIOR_WHOLE_H9_H_AT_LEAST10': 50, 'NEW_WHOLE_H10_EXCLUSION': 5, 'RETAINED_H11_H12_H13': 15}
    graph = load('whole_H10_pure_dependency_authentication', HERE/'dependency_graph.py').compute(pins)
    assert not graph['errors'] and graph['all_transitive_shortcuts_redundant'], graph['errors']
    counts = dict(positive_S5_domains=2667, positive_S5_reference_scalar_matches=cells5,
                  canonical_S6_E2_planes=127, actual_output_rank4=78, complete_J3=36,
                  FLAG_regular_J2=3, regular_regular_J2=1, Cartan_J2=3, noncommuting_J2=6,
                  literal_same_original_leaf_scalar_matches=literal_leaf_cells,
                  separate_common_C_kernel_capacity_point_minors=15, exact_original_rank_controls=40,
                  noncommuting_actual_CG_charts=12, original_noncommuting_word_controls=256,
                  same_original_six_plane_activity_applications=1536,
                  nonzero_original_P_words=31, full_shared_C_families=c_count,
                  direct_full_source_slice_coefficients=circuit_cells,
                  original_H10_G3_supports=286, exact_original_P_support_normalizations=8866,
                  same_original_leaf_family_role_joins=8866*5*6, physical_source_normalizations=28,
                  all_physical_source_plane_incidences=3556, actual_trace_transport_coefficients=tc,
                  full_original_covector_pairings=dc, whole_family_symmetry_coefficients=modes,
                  original_fixed_other_C_frontiers=70, declared_JSON_vertices=graph['data_nodes'],
                  declared_dependency_edges=graph['all_edges'], declared_file_pins=graph['unique_file_pins'])
    out = dict(scope='Complete binary precise same-original mu1 I5/H10/G3 composition; H11+ remain separate.',
               field='F2', source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
               immutable_dependencies=pins, declared_dependency_graph=graph,
               all_completed_primary_ordinary_separate_restored_root_interfaces=gates,
               completed_child_negative_producer_calls=0, full_positive_S5_prefix=positive,
               all2667_exact_completed_positive_S5_reference_matches=matches5,
               count_specific_H9_negative_used_for_AH_rank_reduction=False,
               all15_SEPARATE_arbitrary_CG_kernel_middle_capacity_positive_controls=capacities,
               actual_CG_kernel_never_identified_with_original_AH_annihilator=True,
               same_three_original_G_full_C_kernel_dimension_lower=5,
               all40_same_ten_original_H_zero_product_rank_routes=rank_routes,
               exact_original_full_AH_and_restricted_BH_rank_pair=[6, 4],
               all127_actual_original_S6_E2_domains_and_exact_routes=domains,
               exact_disjoint_canonical_plane_partition=dict(partition),
               all12_same_original_noncommuting_CG_U3_and_actual_L5_interfaces=charts,
               all256_original_I_G_activity_words_and_exact_physical_leaf_routes=words,
               noncommuting_original_word_route_census=dict(wc),
               completed_actual_FLAG_no_five_interface=children[FLAGREG]['completed_actual_no_FLAG_five_interface'],
               inherited9372_formal_snapshot_not_claimed_fresh_replayed=True,
               pure_FLAG_custom_three_local_proof_seeds_explicitly_authenticated=True,
               all31_original_P_circuits_and_full_shared_C_families=circuits,
               all8866_original_P_H10_G3_whole_slot_normalizations=supports,
               exact_original_support_stream_sha256=support_hash.hexdigest(),
               all28_actual_input_inverse_full_covector_source_normalizations=transports,
               all3556_original_physical_source_plane_bindings=physical,
               exact_physical_route_census=dict(pc),
               all6_whole_original_family_role_permutations=[list(p) for p in permutations(range(3))],
               all70_original_fixed_other_C_frontiers=frontier, original_frontier_census=dict(fc),
               exact_counts=counts, all_original_zero_repeats_full_lifts_and_fixed_roles_retained=True,
               complete_precise_mu1_H10_original_factor_exclusion=True,
               precise_mu1_inside_H_lower_bound=11, precise_mu1_original_G_upper_bound=2,
               precise_mu1_fixed_other_C_point_lower_bound=12,
               fixed_other_C12_uses_nonzero_P_only_after_H_at_least11=True,
               selected_own_B_point_lower_bound=None, MAX12_or_both_individual_opposite12_claim=False,
               H11_H12_H13_or_whole_mu1_general_SEM13_excluded=False,
               actual_Lean_assembly_complete=False, production_admitted=False,
               solver_calls=0, global_rank_claim=None, extension_field_rank_claim=None,
               global_certified_interval=[18, 19])
    assert out == json.loads(json.dumps(out))
    return out


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    parser.add_argument('--preflight', action='store_true')
    args = parser.parse_args()
    assert not (args.freeze and args.preflight)
    start = time.monotonic()
    data = compute()
    if args.freeze:
        assert not (HERE/'data.json').exists() and not (HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    elif not args.preflight:
        assert data == read(HERE/'data.json')
    result = dict(status='COMPLETE_PRECISE_MU1_WHOLE_H10_SAME_ORIGINAL_COMPOSITION_PASS',
                  source_sha256=sha(HERE/'verify.py'), proof_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  exact_counts=data['exact_counts'], complete_precise_mu1_H10_excluded=True,
                  precise_mu1_H_lower_bound=11, precise_mu1_G_upper_bound=2,
                  precise_mu1_fixed_other_C_lower_bound=12,
                  selected_own_B_point_unrestricted=True,
                  H11_plus_or_whole_mu1_global_extension_Lean_admission_claim=False,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
