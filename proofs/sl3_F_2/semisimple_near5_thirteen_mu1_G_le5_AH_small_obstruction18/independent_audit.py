"""Separate count-independent G<=5 physical and original-slot interface audit.

Does not import or execute the subject verifier, its actual helper, or the
H7 calibration verifier. The inherited LRAT lower12 is authenticated, not
newly checked. High-pivot domains and descending physical coordinates are
independent of the subject's enumeration and chosen physical bases.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
import hashlib
import importlib.util
import json
import re
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
SOURCE = 'cb07518055b9d4e5413925562e6fbf38b6c9464da80241cdfd6eca2ab0000cf9'
DATA = '243d92ce95699c3a31b6199c6ede7643f3ad9919741755c65db1dce192f7fc1f'
SPEC = '9005c47ddd8844319304082ff89ed153de6018ff6076e463d71f863036fca3b9'
PRIMARY = '551009f4267ae4a88b1c6b355cf6643ea06bc3b3111848a7c24bab69de127a67'
B3 = 'semisimple_near5_thirteen_mu1_H7_Hrank4_middle_rank3_obstruction18'


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def load(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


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
    for name, wanted in [('verify.py', SOURCE), ('data.json', DATA), ('README.md', SPEC), ('verification.json', PRIMARY)]:
        pin((HERE / name).relative_to(ROOT), wanted)
    ordinary_path = Path('results/sl3_F_2') / HERE.name / 'ordinary_replay.json'
    pin(ordinary_path, 'd8795954c7dbcef7049b0f0e9d02b0a5908f9a481d4c8d65d826418d6fcac98b')
    ordinary = json.loads((ROOT / ordinary_path).read_text())
    assert ordinary['full_frozen_payload_equality']
    assert ordinary['historical_primary_receipt_byte_identical']
    d = json.loads((HERE / 'data.json').read_text())
    assert d['source_sha256'] == SOURCE and d['mathematical_specification_sha256'] == SPEC
    helper = P / 'semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18/independent_geometry.py'
    matrix_helper = P / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    graph_helper = P / 'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    for path, wanted in [(helper, '202c12aaaf38c5a5fef6184dc190785d452b943d577b321225d1872cd354da90'),
                         (matrix_helper, 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e'),
                         (graph_helper, 'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')]:
        pin(path.relative_to(ROOT), wanted)
    inherited, adjacency = load('G5_separate_graph', graph_helper).independent_graph(
        d['immutable_dependencies'], d['full_schema_resolved_dependency_graph'])
    for path, wanted in inherited.items():
        pin(path, wanted)
    F = load('G5_separate_high_pivot_geometry', helper)
    G, T = F.G, F.T
    par, rank, lin = G.parity, G.rank, G.linear
    def key(rows):
        return tuple(sorted(G.span(rows)))
    def tr(a, b, c):
        return par(T[a][b], c)
    wb, nb = [1, 4, 64, 128], [2, 8, 16, 32]
    W, N = set(G.span(wb)), set(G.span(nb))
    assert G.ann(wb) == N and {v for v in range(256) if T[64][v] == 0} == W

    # Authenticate the exact old ordinary FIRST-W lower12 restriction, not
    # a completion13 statement. The accepted LRAT/native theorem is inherited.
    fd = (ROOT / 'lean/Sl3Rank/FiniteData.lean').read_text()
    def lean_list(name):
        m = re.search(r'def ' + name + r'\s*:[^\n]*? := (\[[^\n]+\])', fd)
        assert m, name
        return json.loads(m.group(1))
    w, u, old = [lean_list(n) for n in ['wBasisH1', 'uIdxH1', 'sTabH1']]
    assert w == wb and u == [0, 1, 2, 3, 4, 5, 7]
    reduced = [[sum(tr(a, 1 << j, 1 << k) << t for t, k in enumerate(u)) for j in u] for a in w]
    assert reduced == old
    intrinsic = d['precise_existing_intrinsic12_interface']
    assert intrinsic['all196_actual_H1_reduced_tensor_coefficients'] == reduced
    assert intrinsic['full_actual_firstW_tensor_slices'] == [[T[a][1 << j] for j in range(8)] for a in wb]
    assert intrinsic['canonical_actual_center'] == 64 and intrinsic['actual_first_radical_basis'] == wb
    assert intrinsic['exact_existing_H1_reduced_middle_third_indices'] == u
    assert intrinsic['exact_intrinsic_ordinary_lower_bound'] == 12
    assert intrinsic['existing_intrinsic_theorem'] == 'Sl3Rank.Sl3.rrank_radical_H1'
    assert intrinsic['existing_all_rank4_transport_theorem'] == 'Sl3Rank.Sl3.rrank_radical_ge_12'
    assert intrinsic['existing_reduced_tensor_lower_theorem'] == 'Sl3Rank.Sat.twelve_le_rank_of_unsat'
    assert intrinsic['existing_actual_restriction_map_theorem'] == 'Sl3Rank.Sl3.rank_S_H1_le'
    assert intrinsic['existing_intrinsic_bound_inherited_not_reproved']
    assert intrinsic['H1_LRAT_and_accepted_native_checker_source_authenticated']
    assert not intrinsic['completion_live13_theorem_used'] and not intrinsic['intrinsic_rank13_claim']
    lower = (ROOT / 'lean/Sl3Rank/LowerBound.lean').read_text()
    finite = (ROOT / 'lean/Sl3Rank/Finite.lean').read_text()
    sound = (ROOT / 'lean/Sl3Rank/Sat/CentralizerSound.lean').read_text()
    assert 'theorem rrank_radical_H1 : 12 ≤ tau.rrank (radical tau (Bits.vec 8 64)) ⊤ ⊤' in lower
    assert '(twelve_le_rank_of_unsat sTabH1 symOK_H1 radOK_H1 unsat_H1).trans rank_S_H1_le' in lower
    assert 'theorem rank_S_H1_le : (sTensor sTabH1).rank ≤ tau.rrank (radical tau (bvec 8 64)) ⊤ ⊤' in finite
    assert 'Tensor3.rank_map_le_rrank tau _ _ _ wBasisH1_mem' in finite
    assert 'theorem twelve_le_rank_of_unsat' in sound and ': 12 ≤ (sT st).rank := by' in sound

    # This calibration's geometry is rederived below. None of its H7
    # tensor-negative/count-specific conclusions enter the implication.
    b3 = json.loads((P / B3 / 'data.json').read_text())
    assert b3['negative_mathematical_predecessors'] == []
    assert d['unconditional_calibration_package'] == B3
    assert d['negative_mathematical_predecessors'] == []
    assert d['only_unconditional_actual_domain_and_positive_prefix_witnesses_used']
    assert not d['H7_tensor_negative_conclusion_or_H7_count_premise_used']
    for path, wanted in b3['immutable_unconditional_geometry_sources'].items():
        assert d['immutable_dependencies'][path] == pins[path] == wanted
    old_cases = {key(r['full_original_AH_S_basis']): r for r in b3['all11811_actual_original_S4_domains']}
    records = {key(r['full_original_S4_basis']): r for r in d['all11811_actual_S4_restrictions_and_unconditional_generated_space_controls']}
    assert len(old_cases) == len(records) == 11811
    rankones = {sum(b << (4*i) for i in range(3) if a >> i & 1) for a in range(1, 8) for b in range(1, 16)}
    assert len(rankones) == 105
    seen, census, routes = set(), Counter(), Counter()
    cells = minors = line_count = pairings = 0
    for S in F.planes4():
        sk = key(S)
        assert sk not in seen
        seen.add(sk)
        rec, old_rec = records[sk], old_cases[sk]
        ab = rec['physical_AnnS_mod_x_basis']
        assert len(ab) == rank(ab) == 3 and G.span([64]+ab) == G.ann(S)
        cols = F.columns(ab, wb)
        assert cols == rec['all8_actual_full_third_slice_matrices'] == old_rec['all8_actual_full_third_slice_matrices']
        assert ab == old_rec['physical_AnnS_mod_x_basis']
        assert rec['unconditional_geometric_source_index'] == old_rec['actual_S4_index']
        j = rank(cols)
        assert j == rec['actual_image_dimension'] == old_rec['actual_J_dimension']
        # A second full computation uses descending physical AnnS and W bases.
        other_ab = F.descending(G.ann(S), [64])[1:]
        assert rank(F.columns(other_ab, G.W)) == j
        cells += 96
        census[str(j)] += 1
        route = rec['unconditional_at_most5_product_route']
        if j >= 6:
            assert route == 'ACTUAL_IMAGE_DIMENSION_AT_LEAST6'
            m = rec['positive_actual_six_minor']
            ri, ci = m['actual_slice_indices'], m['actual_matrix_coordinate_indices']
            assert len(set(ri)) == len(set(ci)) == 6
            literal = [sum(((cols[i] >> k) & 1) << t for t, k in enumerate(ci)) for i in ri]
            assert literal == m['literal_six_by_six_rows'] and rank(literal) == 6 and m['determinant_F2'] == 1
            minors += 1
            routes['ACTUAL_DIMENSION_GE6'] += 1
        elif j in (4, 5):
            image = set(G.span(cols))
            inside = rankones & image
            assert inside == set(rec['all_actual_rankone_points_inside_image'])
            assert len(inside) == len(rec['all_actual_rankone_points_inside_image']) and rank(inside) < j
            f, target = rec['positive_actual_image_not_generated']
            assert target in image and par(f, target) == 1 and all(par(f, p) == 0 for p in inside)
            pairings += len(inside)+1
            if j == 5:
                assert route == 'ACTUAL_J5_NOT_RANKONE_GENERATED'
                routes['J5_NOT_GENERATED'] += 1
            else:
                assert route == 'ACTUAL_J4_HAS_NO_GENERATED_FIVE_EXTENSION'
                # Low-pivot independent quotient cosets produce every occupied
                # line; compare actual physical extension SETS, not directions.
                base = G.basis(cols)
                groups = defaultdict(set)
                for point in rankones - image:
                    groups[G.remainder(point, base)].add(point)
                expected = {key(cols+[q]): inside | ps for q, ps in groups.items()}
                got = set()
                for e in rec['all_occupied_quotient_extensions_and_positive_witnesses']:
                    ek = key(e['provided_five_space_basis'])
                    assert ek not in got and ek in expected and len(ek) == 32
                    got.add(ek)
                    points = rankones & set(ek)
                    assert points == expected[ek] == set(e['all_actual_rankone_points'])
                    assert len(points) == len(e['all_actual_rankone_points']) and rank(points) < 5
                    f, target = e['positive_actual_proper_span_functional'], e['actual_target']
                    assert target in ek and par(f, target) == 1 and all(par(f, p) == 0 for p in points)
                    pairings += len(points)+1
                assert got == set(expected)
                assert rec['empty_quotient_directions_have_no_rankone_generator'] == 255-len(expected)
                line_count += len(expected)
                routes['J4_MINIMUM_AT_LEAST6'] += 1
        else:
            assert j == 3 and set(sk) == N and route == 'UNIQUE_PHYSICAL_S4_IS_N'
            routes['UNIQUE_S4_N'] += 1
    assert seen == set(records) == set(old_cases)
    assert dict(census) == {'3': 1, '4': 29, '5': 312, '6': 1479, '7': 9990}
    assert dict(routes) == d['exact_count_independent_S4_prefix_census']
    assert cells == d['literal_actual_S4_interface_coefficients'] == 1133856
    assert minors == 11469 and line_count == d['all2166_occupied_J4_five_space_positive_tests'] == 2166
    assert pairings == d['direct_positive_proper_span_pairings'] == 11006

    # Exhaustively build the 67 actual subspaces of N by extension of sets.
    levels = [{(0,)}]
    for dim in range(1, 5):
        levels.append({tuple(sorted(set(V) | {w ^ v for w in V}))
                       for V in levels[-1] for v in N-set(V)})
        assert all(len(V) == 1 << dim for V in levels[-1])
    all_N = {V: dim for dim, spaces in enumerate(levels) for V in spaces}
    assert [len(v) for v in levels] == [1, 15, 35, 15, 1] and len(all_N) == 67
    ns = d['all67_possible_original_AH_subspaces_inside_N_and_firstW_annihilation']
    assert len(ns) == 67 and {key(r['possible_original_AH_basis_inside_N']) for r in ns} == set(all_N)
    for r in ns:
        bs = r['possible_original_AH_basis_inside_N']
        assert rank(bs) == r['full_original_AH_rank'] == all_N[key(bs)]
        assert r['original_H_first_W_zero'] and all(par(a, w) == 0 for a in bs for w in W)
    supports = d['all2380_original_G_at_most5_H_complement_and_intrinsic_rank12_count_maps']
    expected = {tuple(gg) for g in range(6) for gg in combinations(range(5, 18), g)}
    assert len(expected) == len(supports) == 2380
    assert {tuple(r['original_G']) for r in supports} == expected
    J = set(range(5, 18))
    support_order = []
    for g in range(6):
        for gg in combinations(range(5, 18), g):
            support_order.append((list(gg), sorted(J-set(gg))))
    assert [(r['original_G'], r['original_H']) for r in supports] == support_order
    for r in supports:
        gg, hh = r['original_G'], r['original_H']
        assert set(gg).isdisjoint(hh) and set(gg) | set(hh) == J
        assert r['original_I'] == list(range(5))
        assert r['firstW_remaining_original_slots'] == list(range(5))+gg
        assert r['firstW_original_term_upper'] == 5+len(gg) <= 10 < r['inherited_firstW_rank_lower'] == 12
    circuits = d['all31_original_outside_P_circuit_calibrations']
    assert len(circuits) == 31 and {r['original_P_word'] for r in circuits} == set(range(1, 32))
    digest = hashlib.sha256()
    joins = 0
    for r in circuits:
        pp, bs = r['original_P_word'], r['full_original_B_I']
        assert rank(bs) == 4 and G.span(bs) == N
        assert [z for z in range(32) if lin(bs, z) == 0] == [0, pp]
        for gg, hh in support_order:
            digest.update(bytes([pp]+gg+[255]+hh))
            joins += 1
    assert joins == d['all73780_exact_original_P_support_role_joins'] == 73780
    assert digest.hexdigest() == d['exact_original_P_support_role_stream_sha256']

    def matrix(v):
        return (((v >> 6) & 1, v & 1, (v >> 1) & 1),
                ((v >> 2) & 1, ((v >> 6) ^ (v >> 7)) & 1, (v >> 3) & 1),
                ((v >> 4) & 1, (v >> 5) & 1, (v >> 7) & 1))
    actual_centers = {x for x in range(1, 256) if G.multiply(matrix(x), matrix(x)) == matrix(x) and rank(T[x]) == 4}
    transports = d['all28_actual_full_input_inverse_and_covector_transports']
    assert len(actual_centers) == len(transports) == 28
    assert {r['actual_semisimple_center'] for r in transports} == actual_centers
    trace_cells = dual_cells = 0
    for r in transports:
        x, images, inverse, dual = [r[k] for k in ['actual_semisimple_center', 'full_input_images', 'full_inverse_input_images', 'full_original_covector_images']]
        assert rank(images) == rank(inverse) == rank(dual) == 8 and lin(images, x) == 64
        radical = {v for v in range(256) if T[x][v] == 0}
        assert {lin(images, v) for v in radical} == W
        assert all(lin(inverse, lin(images, v)) == v and lin(images, lin(inverse, v)) == v for v in range(256))
        for a in range(256):
            for j in range(8):
                assert par(lin(dual, a), images[j]) == par(a, 1 << j)
                dual_cells += 1
        for i, j, k in product(range(8), repeat=3):
            assert tr(images[i], images[j], images[k]) == tr(1 << i, 1 << j, 1 << k)
            trace_cells += 1
    perms = list(permutations(range(3)))
    assert d['all6_whole_original_family_permutations'] == [list(v) for v in perms]
    mode_cells = 0
    for perm in perms:
        for abc in product([1 << i for i in range(8)], repeat=3):
            assert tr(*(abc[i] for i in perm)) == tr(*abc)
            mode_cells += 1
    assert trace_cells == d['actual_trace_transport_coefficients'] == 14336
    assert dual_cells == d['full_dual_covector_pairings'] == 57344
    assert mode_cells == d['actual_whole_mode_symmetry_coefficients'] == 3072
    assert d['original_G_at_most5_forces_full_original_AH_rank_lower'] == 5
    assert not d['count_specific_H_negative_theorem_used'] and not d['actual_H8_or_general_mu1_excluded']
    assert d['all_original_zero_repeated_products_and_full_hidden_third_lifts_retained']
    assert [[s, b] for s, b in product(range(5, 9), range(3, 5)) if s+b <= 8] == d['conditional_H8_rank_pair_if_same_original_middle_rank_at_least3'] == [[5, 3]]
    assert d['intrinsic_rank12_inherited_actual_theorem_not_newly_reproved']
    assert not d['intrinsic_SEM_restriction_rank13_claim'] and d['selected_own_B_point_lower_bound'] is None
    assert not d['other_C_lower10_claim'] and d['formal_pending'] and not d['production_admitted']
    assert d['global_rank_claim'] is None and d['extension_field_rank_claim'] is None
    assert d['global_certified_interval'] == [18, 19] and d['solver_calls'] == 0
    for path, wanted in pins.items():
        assert sha(ROOT / path) == wanted, path
    assert sha(__file__) == own
    out = dict(status='INDEPENDENT_COUNT_INDEPENDENT_G_LE5_FULL_AH_GE5_PASS',
               audit_source_sha256=own, subject_source_sha256=SOURCE,
               subject_data_sha256=DATA, mathematical_specification_sha256=SPEC,
               primary_receipt_sha256=PRIMARY, authenticated_file_pins=pins,
               authenticated_file_count=len(pins), dependency_JSON_vertices=len(adjacency),
               dependency_edges=sum(len(v) for v in adjacency.values()),
               independent_actual_S4_domains=len(seen), actual_image_dimension_census=dict(census),
               unconditional_generated_space_route_census=dict(routes),
               literal_actual_coefficients=cells, actual_positive_six_minors=minors,
               actual_J5_positive_proper_span_witnesses=312,
               complete_actual_J4_occupied_line_witnesses=line_count,
               direct_positive_proper_span_pairings=pairings,
               all_actual_N_subspaces=67, exact_inherited_H1_reduced_coefficients=196,
               inherited_intrinsic_FIRST_W_ordinary_lower12_only=True,
               LRAT_native_checker_authenticated_not_reexecuted=True,
               H7_negative_and_completion13_not_premises=True,
               exact_original_support_count_controls=2380, exact_original_P_support_joins=joins,
               exact_original_role_stream_sha256=digest.hexdigest(),
               actual_semisimple_centers=28, trace_transport_coefficients=trace_cells,
               full_dual_pairings=dual_cells, whole_original_family_symmetry_coefficients=mode_cells,
               original_G_le5_forces_full_AH_rank_at_least=5,
               conditional_H8_rank_pair_only=[[5, 3]], H8_or_whole_mu1_excluded=False,
               original_full_lifts_zero_repetitions_and_every_P_retained=True,
               prior_independent_geometry_and_H7_reviews_disclosed=True,
               no_subject_or_constituent_verifier_exporter_compiler_solver_replayed=True,
               no_protected_process_or_proof_operation=True, all_frozen_bytes_preserved=True,
               formal_pending=True, production_admitted=False,
               global_rank_claim=None, extension_field_rank_claim=None,
               seconds=time.monotonic()-start)
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
