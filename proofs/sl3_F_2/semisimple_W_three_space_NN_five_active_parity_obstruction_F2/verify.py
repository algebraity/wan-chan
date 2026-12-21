"""Literal binary five-source-active parity calibration after full proof.

Only the pinned actual matrix/trace arithmetic is imported. No negative
helper, exploratory output, or H9 assumption is evaluated or used.
"""
from pathlib import Path
from itertools import product, combinations, permutations
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ACTUAL = 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
X = 64
WB = [1, 4, 64, 128]
NB = [2, 8, 16, 32]
UNITS = [1 << i for i in range(8)]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    out = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            out ^= b
    return out


def span(bs):
    out = {0}
    for b in bs:
        out |= {v ^ b for v in tuple(out)}
    return out


def rank(vs):
    rows = {}
    for v in vs:
        while v:
            k = v.bit_length()-1
            if k in rows:
                v ^= rows[k]
            else:
                rows[k] = v
                break
    return len(rows)


def physical(space, start=()):
    bs = list(start)
    old = span(bs)
    for v in sorted(space):
        if v not in old:
            bs.append(v)
            old = span(bs)
    assert old == set(space)
    return bs


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def positive_minor(rows, dimension):
    assert dimension > 0
    chosen = []
    for i, row in enumerate(rows):
        if rank([rows[j] for j in chosen]+[row]) > len(chosen):
            chosen.append(i)
        if len(chosen) == dimension:
            break
    assert len(chosen) == dimension
    literal = [rows[i] for i in chosen]
    cs = next(cs for cs in combinations(range(4), dimension)
              if rank([sum(((row >> j) & 1) << k for k, j in enumerate(cs))
                       for row in literal]) == dimension)
    square = [sum(((row >> j) & 1) << k for k, j in enumerate(cs)) for row in literal]
    return dict(original_middle_N_basis_row_indices=chosen,
                original_third_N_basis_column_indices=list(cs),
                literal_full_rows=literal, literal_square_rows=square,
                determinant_F2=1)


def load_actual():
    assert sha(ROOT/ACTUAL) == ACTUAL_SHA
    spec = importlib.util.spec_from_file_location('pinned_actual_matrix_arithmetic', ROOT/ACTUAL)
    A = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(A)
    # Only these literal arithmetic functions are called; never core or main.
    assert [A.mat(u) for u in UNITS] == [
        [0,1,0,0,0,0,0,0,0], [0,0,1,0,0,0,0,0,0],
        [0,0,0,1,0,0,0,0,0], [0,0,0,0,0,1,0,0,0],
        [0,0,0,0,0,0,1,0,0], [0,0,0,0,0,0,0,1,0],
        [1,0,0,0,1,0,0,0,0], [0,0,0,0,1,0,0,0,1]]
    return A


def code_A(A, w):
    m = A.mat(w)
    assert m[2] == m[5] == m[6] == m[7] == 0
    assert m[8] == (m[0] ^ m[4])
    return m[0] | m[1] << 1 | m[3] << 2 | m[4] << 3


def det_A(a):
    return ((a & 1) & (a >> 3 & 1)) ^ ((a >> 1 & 1) & (a >> 2 & 1))


def trace_A(a):
    return (a ^ (a >> 3)) & 1


def adj_A(a):
    return (a >> 3 & 1) | (a >> 1 & 1) << 1 | (a >> 2 & 1) << 2 | (a & 1) << 3


def apply_A(a, v):
    return dot(a & 3, v) | dot((a >> 2) & 3, v) << 1


def row_apply_A(w, a):
    return dot((a & 1) | (a >> 2 & 1) << 1, w) | dot((a >> 1 & 1) | (a >> 3 & 1) << 1, w) << 1


def n_parts(A, n):
    m = A.mat(n)
    assert all(m[j] == 0 for j in [0,1,3,4,8])
    return m[2] | m[5] << 1, m[6] | m[7] << 1


def n_matrix(v, w):
    return [0,0,v & 1,0,0,v >> 1 & 1,w & 1,w >> 1 & 1,0]


def actual_W_block(A):
    W, N = span(WB), span(NB)
    assert len(W) == len(N) == 16 and W & N == {0}
    assert W == ann(NB) and N == ann(WB)
    assert all(A.coord(A.mat(v)) == v for v in range(256))
    assert {v for v in range(256) if all(not A.tr(X, v, c) for c in UNITS)} == W
    assert code_A(A, X) == 9
    data, by_point = [], {}
    commutators, coefficients = 0, 0
    for w in sorted(W):
        ac = code_A(A, w)
        adj = adj_A(ac)
        assert adj_A(adj) == ac
        arank = rank([ac & 3, ac >> 2 & 3])
        assert rank([adj & 3, adj >> 2 & 3]) == arank
        assert det_A(ac ^ 9) == (det_A(ac) ^ trace_A(ac) ^ 1)
        rows = [sum(A.tr(w, b, c) << j for j, c in enumerate(NB)) for b in NB]
        rho = rank(rows)
        assert rho == 2*arank
        if w:
            assert rho in (2, 4)
        else:
            assert rho == 0
        for n in sorted(N):
            v, r = n_parts(A, n)
            first = A.mul(A.mat(w), A.mat(n))
            second = A.mul(A.mat(n), A.mat(w))
            assert [a ^ b for a, b in zip(first, second)] == n_matrix(apply_A(adj, v), row_apply_A(r, adj))
            commutators += 1
            for np in sorted(N):
                vp, rp = n_parts(A, np)
                expected = dot(rp, apply_A(adj, v)) ^ dot(r, apply_A(adj, vp))
                assert A.tr(w, n, np) == expected
                coefficients += 1
        rec = dict(actual_physical_W_point=w, Mat2_code=ac,
                   full_trace_zero_3x3_matrix=A.mat(w), actual_adjugate_Mat2_code=adj,
                   Mat2_trace=trace_A(ac), Mat2_determinant=det_A(ac),
                   Mat2_rank=arank, all4_actual_N_by_N_matrix_rows=rows,
                   actual_N_by_N_rank=rho,
                   positive_literal_rank_minor=positive_minor(rows, rho) if rho else None)
        data.append(rec)
        by_point[w] = rec
    assert {r['Mat2_code'] for r in data} == set(range(16))
    assert by_point[X]['actual_N_by_N_rank'] == 4
    assert (commutators, coefficients) == (256, 4096)
    for a, b in product(range(16), repeat=2):
        assert adj_A(a ^ b) == (adj_A(a) ^ adj_A(b))
    return data, by_point, commutators, coefficients


def seven_E_activity(A, by_point):
    result, controls = [], []
    failures = Counter()
    # The seven physical hyperplanes of W containing x are enumerated directly.
    xword = 4
    hyperplanes = [q for q in range(1, 16) if not dot(q, xword)]
    assert len(hyperplanes) == 7
    seen = set()
    for ei, q in enumerate(hyperplanes):
        space = {lin(WB, v) for v in range(16) if not dot(q, v)}
        eb = physical(space, [X])
        assert len(eb) == 3 and len(space) == 8 and X in space
        key = tuple(sorted(space))
        assert key not in seen
        seen.add(key)
        ranks = [by_point[lin(eb, v)]['actual_N_by_N_rank'] for v in range(8)]
        assert ranks[0] == 0 and ranks[1] == 4 and all(r in (2, 4) for r in ranks[1:])
        tracezero = {v for v in space if trace_A(code_A(A, v)) == 0}
        assert len(tracezero) >= 4 and X in tracezero
        d = min(tracezero-{0, X})
        assert d ^ X in tracezero-{0, X}
        detd, detdx = det_A(code_A(A, d)), det_A(code_A(A, d ^ X))
        assert detd ^ detdx == 1
        extra = d if detd else d ^ X
        inv = [v for v in sorted(space-{0}) if det_A(code_A(A, v))]
        assert X in inv and extra in inv and X != extra and len(inv) >= 2
        rank_sum = sum(ranks)
        assert rank_sum >= 18 and all(r % 2 == 0 for r in ranks)
        s5 = physical(ann(eb))
        assert len(s5) == 5 and span(NB) <= span(s5) and X in ann(s5)
        rec = dict(actual_E3_index=ei, W_hyperplane_covector_word=q,
                   physical_E3_basis_with_x_first=eb, all7_nonzero_physical_E_points=[lin(eb, v) for v in range(1, 8)],
                   all8_actual_point_ranks_in_E_basis=ranks,
                   actual_seven_point_rank_sum=rank_sum,
                   physical_tracezero_subspace_basis=physical(tracezero),
                   chosen_tracezero_non_I_point_D=d, other_pair_point_D_plus_I=d ^ X,
                   determinant_D=detd, determinant_D_plus_I=detdx,
                   extra_invertible_point_distinct_from_I=extra, all_nonzero_invertible_E_points=inv,
                   corresponding_full_first_annihilator_S5_basis=s5,
                   exact_universal_activity_sum_for_five_active_forms=20,
                   nonzero_sum_form_has_exactly4_ones=True,
                   parity_strengthened_required_activity_sum=rank_sum+4,
                   complete_ordered_original_activity_controls=1024)
        result.append(rec)
        for forms in product([1, 3, 5, 7], repeat=5):
            assert all(dot(f, 1) == 1 for f in forms)
            total_form = 0
            for f in forms:
                total_form ^= f
            assert total_form & 1
            weights = [sum(dot(f, v) for f in forms) for v in range(8)]
            lvalues = [dot(total_form, v) for v in range(8)]
            assert sum(weights) == 20 and sum(lvalues) == 4
            assert all((weights[v] & 1) == lvalues[v] for v in range(8))
            assert rank_sum+sum(lvalues) >= 22 > sum(weights)
            bad = next(v for v in range(1, 8) if weights[v] < ranks[v])
            point = lin(eb, bad)
            actual = by_point[point]
            assert actual['actual_N_by_N_rank'] > weights[bad]
            controls.append(dict(actual_E3_index=ei,
                                 original_five_labeled_first_form_words=list(forms),
                                 original_source_active_slot_labels=[0,1,2,3,4],
                                 sum_first_form_word=total_form,
                                 all8_integer_activity_weights=weights,
                                 literal_failure_E_point_word=bad, literal_failure_physical_point=point,
                                 original_active_term_count_at_witness=weights[bad],
                                 actual_N_by_N_rank=ranks[bad],
                                 positive_actual_rank_minor=actual['positive_literal_rank_minor']))
            failures[str(weights[bad])+'<'+str(ranks[bad])] += 1
    assert len(result) == 7 and len(controls) == 7168 and len(seen) == 7
    return result, controls, dict(failures)


def transports(A, blocks, Es):
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = [cols[j] >> i & 1 for i, j in product(range(3), repeat=2)]
        inverse = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = [inverse[j] >> i & 1 for i, j in product(range(3), repeat=2)]
        gl.append((g, gi))
    assert len(gl) == 168
    out, tc, dc, bc, ec = [], 0, 0, 0, 0
    for x in range(1, 256):
        rowsx = [sum(A.tr(x, a, b) << j for j, b in enumerate(UNITS)) for a in UNITS]
        if A.mul(A.mat(x), A.mat(x)) != A.mat(x) or rank(rowsx) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl if A.mul(A.mul(g, A.mat(x)), gi) == A.mat(X))
        images = [A.coord(A.mul(A.mul(g, A.mat(a)), gi)) for a in UNITS]
        back = [A.coord(A.mul(A.mul(gi, A.mat(a)), g)) for a in UNITS]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[a] for a in UNITS]
        assert lin(images, x) == X and rank(images) == rank(back) == 8
        assert all(lin(back, lin(images, v)) == v for v in range(256))
        wx, nx = [lin(back, w) for w in WB], [lin(back, n) for n in NB]
        assert span(wx) == ann(rowsx) and span(wx) & span(nx) == {0}
        for n in nx:
            left, right = A.mul(A.mat(x), A.mat(n)), A.mul(A.mat(n), A.mat(x))
            assert [a ^ b for a, b in zip(left, right)] == A.mat(n)
        for i, j, k in product(range(8), repeat=3):
            assert A.tr(images[i], images[j], images[k]) == A.tr(UNITS[i], UNITS[j], UNITS[k])
            tc += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dc += 1
        for b in blocks:
            w = lin(back, b['actual_physical_W_point'])
            for i, j in product(range(4), repeat=2):
                assert A.tr(w, nx[i], nx[j]) == (b['all4_actual_N_by_N_matrix_rows'][i] >> j & 1)
                bc += 1
        eimages = []
        for e in Es:
            eb = [lin(back, v) for v in e['physical_E3_basis_with_x_first']]
            assert len(span(eb)) == 8 and x in span(eb) and span(eb) <= span(wx)
            for v in range(1, 8):
                assert lin(images, lin(eb, v)) == lin(e['physical_E3_basis_with_x_first'], v)
                ec += 1
            eimages.append(eb)
        out.append(dict(actual_semisimple_center=x, full_input_images_to_canonical=images,
                        full_inverse_input_images_from_canonical=back,
                        full_original_covector_images_to_canonical=dual,
                        transported_physical_W_basis=wx, transported_offblock_input_N_basis=nx,
                        all7_transported_E3_physical_bases=eimages))
    assert len(out) == 28 and (tc, dc, bc, ec) == (14336, 57344, 7168, 1372)
    return out, tc, dc, bc, ec


def compute():
    A = load_actual()
    blocks, by_point, commutators, coeffs = actual_W_block(A)
    Es, controls, failures = seven_E_activity(A, by_point)
    tr, tc, dc, bc, ec = transports(A, blocks, Es)
    sym = 0
    for perm in permutations(range(3)):
        for args in product(UNITS, repeat=3):
            assert A.tr(*args) == A.tr(*(args[perm[i]] for i in range(3)))
            sym += 1
    assert sym == 3072
    out = dict(schema_version=1,
               mathematical_scope='F2 only: five first factors all active at x cannot supply E3 x N x N',
               canonical_semisimple_point=X, actual_W_input_basis=WB, actual_offblock_N_input_basis=NB,
               immutable_dependencies={ACTUAL: ACTUAL_SHA}, negative_mathematical_predecessors=[],
               imported_actual_helper_functions_called=['mat','mul','coord','tr'],
               imported_negative_core_or_main_called=False,
               all16_actual_W_Mat2_block_rank_calibrations=blocks,
               literal_full_commutator_identities_checked=commutators,
               literal_actual_offblock_matrix_coefficients_checked=coeffs,
               all256_Mat2_adjugate_linearity_checks=True,
               all7_physical_E3_and_invertibility_parity_interfaces=Es,
               all7168_ordered_original_five_active_first_form_controls=controls,
               exact_activity_failure_count_census=failures,
               integer_double_count_activity_total=20,
               universal_parity_required_activity_total_lower=22,
               every_original_first_form_active_at_the_same_specified_x=True,
               all_repeated_first_forms_and_zero_or_repeated_opposite_factors_retained=True,
               same_original_factor_application=dict(original_I_size=5,
                   all_original_A_I_at_x_one=True, original_H_first_span_S5_contains_covector_N=True,
                   E_is_physical_AnnS3_inside_W_and_contains_x=True,
                   original_C_G_annihilate_physical_N_is_a_required_hypothesis=True,
                   H_vanishes_in_first_E_and_G_in_third_N=True,
                   no_resampling_reorientation_or_replacement_of_original_factors=True,
                   every_original_nonzero_P_word_retained=list(range(1,32)),
                   H9_prefix_independent_readout_not_assumed_or_proved_here=True),
               all28_actual_simultaneous_input_inverse_and_full_covector_transports=tr,
               actual_trace_transport_coefficients=tc, full_original_covector_dual_pairings=dc,
               transported_actual_N_matrix_coefficients=bc, transported_nonzero_E_points=ec,
               all6_whole_original_family_permutations=[list(p) for p in permutations(range(3))],
               actual_whole_mode_symmetry_coefficients=sym,
               five_source_active_restricted_expression_excluded=True,
               unrestricted_five_term_or_intrinsic_rank10_claim=False,
               H9_negative_or_H9_decomposition_search_input_used=False,
               H9_or_whole_mu1_or_global_exclusion_claim=False,
               extension_field_rank_claim=False, formal_pending=True,
               production_admitted=False, solver_calls=0, global_certified_interval=[18,19])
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
        assert data == json.loads((HERE/'data.json').read_text())
    result = dict(status='BINARY_E3_NN_FIVE_ORIGINAL_SOURCE_ACTIVE_PARITY_OBSTRUCTION_PASS',
                  source_sha256=sha(HERE/'verify.py'), mathematical_specification_sha256=sha(HERE/'README.md'),
                  data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
                  actual_W_block_matrix_controls=16, actual_E3_through_x=7,
                  ordered_five_original_activity_controls=7168,
                  positive_actual_failure_minors=7168,
                  actual_semisimple_transports=28,
                  exact_integer_activity_total=20, universal_parity_required_total_lower=22,
                  zero_repeated_factors_retained=True,
                  no_unrestricted_intrinsic10_H9_global_or_extension_claim=True,
                  formal_pending=True, production_admitted=False,
                  seconds=time.monotonic()-start)
    if args.freeze:
        (HERE/'verification.json').write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
