"""Separate explicit-matrix H9/s6/b3 tight-point and full-lift audit."""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SOURCE = '0788eeb60ea9a6405d43ea0aea760e4713cae137a697cdbbbb01580cada0e424'
DATA = 'c0ed6db3e870401a1d2b263a6ec26a04ce7ee1c1231553c5897118a2d44fbea8'
SPEC = '9aaa8b6aaa3f612f01dec854eeebcd3805ec680b5e74850cc6d67f513eac67c9'
PRIMARY = 'a0f98e863042c8c5bd80671cf7a416505a5fa7f8f4ca3a769ca9bc092e8da6b1'


def sha(path):
    h = hashlib.sha256()
    with Path(path).open('rb') as f:
        for data in iter(lambda: f.read(1 << 20), b''):
            h.update(data)
    return h.hexdigest()


def load(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def main():
    start, own = time.monotonic(), sha(__file__)
    pins = {}
    def pin(path, wanted):
        path = str(path)
        assert sha(ROOT / path) == wanted, path
        assert path not in pins or pins[path] == wanted
        pins[path] = wanted
    for f, h in [('verify.py', SOURCE), ('data.json', DATA), ('README.md', SPEC), ('verification.json', PRIMARY)]:
        pin((HERE / f).relative_to(ROOT), h)
    op = Path('results/sl3_F_2') / HERE.name / 'ordinary_replay.json'
    pin(op, '2ecdbaf04e465e1c2e98fa1432609d92d940102407f89701bbaddcdcabd8c661')
    ordinary = json.loads((ROOT / op).read_text())
    assert ordinary['full_frozen_payload_regenerated_and_equal'] and ordinary['JSON_roundtrip_guard_passed']
    assert ordinary['historical_primary_verification_bytes_unchanged']
    gh = HERE.parent / 'semisimple_near5_thirteen_mu1_H8_Hrank5_middle_rank3_obstruction18/independent_geometry.py'
    mh = HERE.parent / 'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
    pin(gh.relative_to(ROOT), '11c0ae60edc75e3bca031f350f6056caee9f8dbe261772a79bbf6ed6bfa26209')
    pin(mh.relative_to(ROOT), 'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
    F = load('H9_independent_explicit_matrix', gh)
    G, T = F.G, F.T
    rank, lin, par = G.rank, G.linear, G.parity
    def key(rows):
        return tuple(sorted(G.span(rows)))
    def tr(a, b, c):
        return par(T[a][b], c)
    def minor(rows, m, dimension):
        ri, ci = m['row_indices'], m['column_indices']
        assert len(set(ri)) == len(set(ci)) == dimension
        literal = [rows[i] for i in ri]
        small = [sum((r >> c & 1) << j for j, c in enumerate(ci)) for r in literal]
        assert literal == m['full_literal_rows'] and small == m['positive_square_rows']
        assert rank(small) == dimension and m['determinant_F2'] == 1
    d = json.loads((HERE / 'data.json').read_text())
    assert d['negative_mathematical_predecessors'] == [] and d['immutable_dependencies'] == {}
    floor = {r['actual_nonzero_point']: r for r in d['all255_actual_nonzero_contraction_floor4_calibrations']}
    assert set(floor) == set(range(1, 256))
    rank_census = Counter()
    for v, r in floor.items():
        rows = [T[a][v] for a in F.U]
        assert rows == r['all8_full_contraction_rows']
        actual_rank = rank(rows)
        assert actual_rank == r['actual_rank'] and actual_rank in (4, 6)
        rank_census[actual_rank] += 1
        minor(rows, r['positive_four_minor'], 4)
    W, N = G.span(F.W), G.span(G.N)
    assert G.ann(F.W) == N and {v for v in range(256) if T[64][v] == 0} == W
    points, tight = {}, set()
    pr = d['all15_actual_nonzero_H_middle_kernel_points_and_full_matrices']
    assert len(pr) == 15 and {r['actual_H_middle_kernel_point'] for r in pr} == W-{0}
    for r in pr:
        u = r['actual_H_middle_kernel_point']
        rows = [T[a][u] for a in F.U]
        nu = G.basis(rows)
        rad = G.ann(nu)
        assert rows == r['full_actual_contraction_rows'] and len(nu) == r['actual_full_matrix_rank']
        assert key(r['actual_full_first_and_third_image_basis']) == key(nu)
        assert sorted(rad) == r['all_actual_radical_points'] and G.ann(tuple(rad)) == G.span(nu)
        assert all(tr(a, u, b) == tr(b, u, a) for a, b in product(F.U, repeat=2))
        minor(rows, r['positive_full_rank_minor'], len(nu))
        points[u] = nu, rad
        if len(nu) == 4:
            assert len(rad) == 16 and 64 in rad
            tight.add(u)
    assert tight == {1, 4, 64, 69, 128, 129, 132, 192, 193, 196}
    source_domains = {key(r['full_original_AH_S6_basis']): r for r in d['all127_original_full_AH_S6_domains']}
    assert len(source_domains) == 127
    controls = {(r['actual_S6_index'], r['actual_tight_middle_point']): r for r in d['all1270_complete_original_S6_tight_point_necessary_controls']}
    assert len(controls) == 1270
    seen, outcomes = set(), Counter()
    pairings, actual_outputs = 0, 0
    target = G.target(T)
    final_witnesses = []
    for S in F.spaces([1, 2, 4, 8, 16, 32, 128], 6):
        sk = key(S)
        assert sk not in seen
        seen.add(sk)
        r = source_domains[sk]
        K = G.ann(S)
        assert len(K) == 4 and 64 in K and key(r['exact_full_first_annihilator_basis']) == tuple(sorted(K))
        v = next(a for a in K if a and a != 64 and not a & 64)
        assert r['exact_full_first_annihilator_basis'] == [64, v]
        outputs = [T[v][w] for w in F.W]
        assert outputs == r['all4_actual_nontrivial_first_W_output_covectors']
        assert key(outputs) == key(r['actual_full_Qv_basis'])
        assert key(r['S_intersection_N_basis']) == tuple(sorted(set(sk) & N))
        fixed, L = F.fixed(S)
        actual_outputs += 32
        for u in tight:
            rec = controls[r['actual_S6_index'], u]
            nu, rad = points[u]
            outside = any(G.remainder(q, nu) for q in outputs)
            if outside:
                assert rec['outcome'] == 'positive_actual_output_space_contradiction'
                assert rec['actual_first_input_v'] == v and rec['actual_middle_input_w'] in F.W
                w, z = rec['actual_middle_input_w'], rec['actual_third_input_z']
                assert rec['actual_full_output_covector'] == T[v][w] and z in rad
                assert tr(v, w, z) == rec['literal_actual_coefficient'] == 1
                assert all(not par(c, z) for c in nu)
                assert rec['every_tight_original_C_column_annihilates_z']
            else:
                generators = fixed+[a for first, third in product(nu, repeat=2) for a in G.ac(first, third)]
                b = G.basis(generators)
                assert len(b) == rec['universal_fullN_necessary_space_rank']
                negative = bool(G.remainder(target, b))
                if negative:
                    assert rec['outcome'] == 'positive_actual_fullN_contradiction' and u == 64
                    f = G.repack(rec['positive_original_fullN_functional'])
                    assert f and par(f, target) and all(not par(f, a) for a in generators)
                    assert rec['direct_generator_pairings'] == len(generators)+1
                    assert rec['original_fixed_generator_count'] == len(fixed)
                    assert rec['original_tight_image_generator_count'] == 64
                    pairings += len(generators)+1
                else:
                    assert rec['outcome'] == 'positive_actual_first_kernel_contradiction'
                    assert N <= set(sk) and v in W and v in rad
                    assert all(not par(a, v) for a in nu)
                    assert rec['actual_first_input_v'] == v and rec['actual_middle_input_w'] in F.W
                    w, z = rec['actual_middle_input_w'], rec['actual_third_input_z']
                    assert tr(v, w, z) == rec['literal_actual_coefficient'] == 1
                    assert rec['every_tight_original_A_column_annihilates_v']
                    final_witnesses.append([v, u, w, z])
            outcomes[rec['outcome']] += 1
    assert seen == set(source_domains) and len(seen) == 127
    assert set(controls) == set(product([r['actual_S6_index'] for r in source_domains.values()], tight))
    assert dict(outcomes) == d['exact_positive_complete_control_census']
    assert pairings == d['all_positive_fullN_direct_generator_pairings'] == 6495
    symbolic = F.symbolic_outside()
    identity = d['full_arbitrary_allP_outside_polynomial_identity']
    assert identity['all16_last_active_P_words'] and identity['arbitrary_full_variables_per_word'] == 112
    assert identity['all512_full_coefficients_per_monomial_checked']
    assert identity['repeated_powers_retained_no_Boolean_reduction'] and identity['missing_P_correction_retained']
    assert identity['monomial_counts'] == [7296+1024*p.bit_count() for p in range(16)]
    circuits = d['all31_original_outside_P_circuit_calibrations']
    assert len(circuits) == 31 and {r['original_P_word'] for r in circuits} == set(range(1, 32))
    for r in circuits:
        p, bs, order = r['original_P_word'], r['all5_full_original_B_I_columns'], r['normalized_full_slot_order']
        assert sorted(order) == list(range(5)) and p >> order[-1] & 1
        assert order[-1] == r['original_last_active_slot']
        assert sum((p >> order[j] & 1) << j for j in range(4)) == r['normalized_first4_P_word']
        assert rank(bs) == 4 and G.span(bs) == N and [z for z in range(32) if not lin(bs, z)] == [0, p]
        assert r['source_point_active_I'] == list(range(5))
    supports = d['all22165_original_P_H9_G4_support_maps']
    assert len(supports) == 22165
    assert {(r['original_P_word'], tuple(r['original_H'])) for r in supports} == set(product(range(1, 32), combinations(range(5, 18), 9)))
    for r in supports:
        i, h, g = [r[k] for k in ['original_I', 'original_H', 'original_G']]
        assert i == list(range(5)) and len(h) == 9 and len(g) == 4
        assert set(i).isdisjoint(h) and set(i).isdisjoint(g) and set(h).isdisjoint(g)
        assert sorted(i+h+g) == list(range(18)) and r['original_I_H_G_pairwise_disjoint']
        assert r['canonical_to_original_slot_order'] == i+h+g
    def matrix(v):
        return (((v >> 6) & 1, v & 1, (v >> 1) & 1),
                ((v >> 2) & 1, ((v >> 6) ^ (v >> 7)) & 1, (v >> 3) & 1),
                ((v >> 4) & 1, (v >> 5) & 1, (v >> 7) & 1))
    centers = {x for x in range(1, 256) if G.multiply(matrix(x), matrix(x)) == matrix(x) and rank(T[x]) == 4}
    transports = d['all28_actual_input_inverse_and_full_covector_transports']
    assert len(transports) == len(centers) == 28 and {r['actual_semisimple_center'] for r in transports} == centers
    tc = dc = mc = 0
    for r in transports:
        x, images, inverse, dual = [r[k] for k in ['actual_semisimple_center', 'full_input_images', 'full_inverse_input_images', 'full_original_covector_images']]
        assert rank(images) == rank(inverse) == rank(dual) == 8 and lin(images, x) == 64
        assert {lin(images, v) for v in range(256) if not T[x][v]} == W
        assert all(lin(inverse, lin(images, v)) == lin(images, lin(inverse, v)) == v for v in range(256))
        for c, i in product(range(256), range(8)):
            assert par(lin(dual, c), images[i]) == par(c, 1 << i)
            dc += 1
        for i, j, k in product(range(8), repeat=3):
            assert tr(images[i], images[j], images[k]) == tr(1 << i, 1 << j, 1 << k)
            tc += 1
    perms = list(permutations(range(3)))
    assert d['all6_whole_original_mode_permutations'] == [list(v) for v in perms]
    for p in perms:
        for abc in product(F.U, repeat=3):
            assert tr(*(abc[i] for i in p)) == tr(*abc)
            mc += 1
    assert tc == d['actual_trace_transport_coefficients'] == 14336
    assert dc == d['full_covector_dual_pairings'] == 57344
    assert mc == d['actual_whole_mode_symmetry_coefficients'] == 3072
    assert d['full_original_A_G_and_C_G_tight_image_derived_from_same_middle_u_matrix']
    assert d['projected_G_products_may_be_zero_or_repeated'] and d['all_original_middle_N_and_outside_and_H_lifts_retained']
    assert not d['independent_A_C_basis_enumeration_or_decomposition_search_used']
    assert not d['H8_or_other_H9_tensor_negative_conclusion_used']
    assert d['H9_full_AH_rank6_middle_rank3_excluded'] and not d['whole_H9_or_whole_mu1_exclusion_claimed']
    assert d['selected_own_point_lower_bound'] is None and d['formal_pending'] and not d['production_admitted']
    assert d['solver_calls'] == 0 and d['global_rank_claim'] is None and d['extension_field_rank_claim'] is None
    for p, h in pins.items():
        assert sha(ROOT / p) == h, p
    assert sha(__file__) == own
    out = dict(status='INDEPENDENT_PRECISE_H9_AH6_BHW3_COMPLETE_TIGHT_POINT_AND_FULL_LIFT_PASS',
               audit_source_sha256=own, subject_source_sha256=SOURCE, subject_data_sha256=DATA,
               mathematical_specification_sha256=SPEC, primary_receipt_sha256=PRIMARY,
               authenticated_file_pins=pins, actual_nonzero_point_floor_calibrations=255,
               actual_nonzero_contraction_rank_census=dict(rank_census), actual_W_middle_points=15,
               actual_full_tight_middle_points=10, actual_S6_domains=127, actual_output_coefficients=actual_outputs,
               complete_original_controls=1270, complete_control_outcome_census=dict(outcomes),
               direct_fullN_positive_generator_pairings=pairings, all9_actual_first_kernel_witnesses=sorted(final_witnesses),
               all16_free_vector_outside_identity_atom_censuses=symbolic,
               all31_original_P_words_and22165_H9_G4_supports=True,
               actual_semisimple_centers=28, trace_transport_coefficients=tc, full_covector_dual_pairings=dc,
               whole_original_mode_symmetry_coefficients=mc,
               same_original_tight_middle_u_forces_both_full_G_images_Nu=True,
               no_W_abelian_or_tight_u_semisimple_assumption=True,
               all_original_outside_H_and_middle_N_lifts_and_zero_projections_retained=True,
               independent_explicit_matrix_high_pivot_domains_and_reversed_fullN_coordinates=True,
               prior_peer_literal_geometry_and_free_vector_algebra_reuse_disclosed=True,
               no_subject_verifier_helper_exploration_compiler_solver_or_protected_process_operation=True,
               all_frozen_bytes_preserved=True, scoped_H9_AH6_BHW3_excluded=True,
               whole_H9_or_general_mu1_excluded=False, formal_pending=True, production_admitted=False,
               global_rank_claim=None, extension_field_rank_claim=None, seconds=time.monotonic()-start)
    (HERE / 'independent_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
