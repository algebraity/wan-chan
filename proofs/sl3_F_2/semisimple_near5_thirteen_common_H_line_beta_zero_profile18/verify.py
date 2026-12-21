"""Complete support bounds for a common selected H line with beta(x)=0.

The formal determinant calculations retain ordinary powers.  The finite
calibration contains positive minors, complete rank cases, and exact local
compression identities; it is not a full SEM13 negative.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
PINNED = {
    'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':
        '849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
    'semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':
        '6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
    'semisimple_minimal12_exclusion18/data.json':
        '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
    'semisimple_minimal12_exclusion18/verify.py':
        '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
    'semisimple_near5_thirteen_zero_mu_small_support18/data.json':
        'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
    'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':
        'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
    'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json':
        '24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96',
    'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/verify.py':
        '8643bf996e7c890da2cee555fb6b89dc2043dacc7da0f917188c9b0d5c37c2be',
}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def positive_two_minor(rows, columns):
    for rr, cc in product(combinations(range(len(rows)), 2),
                          combinations(range(columns), 2)):
        i, j = rr
        u, v = cc
        if ((rows[i] >> u & 1)*(rows[j] >> v & 1) ^
                (rows[i] >> v & 1)*(rows[j] >> u & 1)):
            return [list(rr), list(cc)]
    raise AssertionError('missing positive two-minor')


def compute():
    for rel, pin in PINNED.items():
        assert sha(P/rel) == pin, rel
    actual = P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
    sp = importlib.util.spec_from_file_location('common_H_beta_zero_actual', actual)
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    small = read(actual.with_name('data.json'))
    formal = A.formal_alt3_geometry()
    assert formal == small['formal_Alt3_rank_certificates']
    assert len(formal['all7_first_plane_restrictions']) == 7
    assert len(formal['all27_nonzero_form_products']) == 27
    assert formal['squares_reduced'] is False

    ps = A.planes(range(8))
    plane_pairs = []
    line_planes = []
    for pa, pb in product(ps, repeat=2):
        ba, bb = A.basis(pa), A.basis(pb)
        rows = [sum(A.volume(a, b, 1 << k) << (3*j+k)
                    for j, b in enumerate(bb) for k in range(3)) for a in ba]
        assert A.rank(rows) == 2
        plane_pairs.append({'first_plane': list(pa), 'middle_plane': list(pb),
                            'first_flattening_rows6': rows,
                            'positive_two_minor': positive_two_minor(rows, 6),
                            'ordinary_rank_lower': 2})
    for a, pb in product(range(1, 8), ps):
        bb = A.basis(pb)
        rows = [sum(A.volume(a, b, 1 << k) << k for k in range(3)) for b in bb]
        j, k = next((j, k) for j, k in product(range(2), range(3)) if rows[j] >> k & 1)
        line_planes.append({'first_line_input': a, 'middle_plane': list(pb),
                            'matrix_rows3': rows, 'positive_entry': [j, k],
                            'ordinary_rank_lower': 1})
    assert len(plane_pairs) == len(line_planes) == 49

    physical = []
    for rec in small['all28_actual_SEM_records']:
        x, W, U = rec['SEM_input'], rec['W_basis'], rec['quotient_basis']
        ws = A.span(W)
        assert ws == A.span([x]+U)
        assert A.rank([x]+U) == 4
        # All27 literal quotient coefficients are the nonzero volume.
        assert all(A.dot(A.image(U[i], U[j]), U[k]) == A.volume(1 << i, 1 << j, 1 << k)
                   for i, j, k in product(range(3), repeat=3))
        for beta in range(1, 8):
            qb = A.basis([u for u in range(8) if not A.dot(beta, u)])
            E = [x]+[A.lin(U, u) for u in qb]
            assert A.rank(E) == 3 and A.span(E) <= ws
            # beta is an arbitrary nonzero covector on W/x, hence beta(x)=0.
            coeff = [A.dot(A.image(U[i], E[j+1]), U[k])
                     for i, j, k in product(range(3), range(2), range(3))]
            assert coeff == [A.volume(1 << i, qb[j], 1 << k)
                             for i, j, k in product(range(3), range(2), range(3))]
            physical.append({'SEM_input': x, 'radical_basis': W,
                             'quotient_basis': U, 'even_beta_quotient_mask': beta,
                             'selected_kernel_E_basis3': E,
                             'actual_3_by2_by3_coefficients': coeff,
                             'ordinary_rank_lower': 4})
    assert len(physical) == 196
    assert len({(r['SEM_input'], r['even_beta_quotient_mask']) for r in physical}) == 196

    # Scalar identity in every coordinate of the weighted middle factor.
    compressions = 0
    for amask, cmask, bmask in product(range(64), repeat=3):
        direct = sum((amask >> i & 1)*(cmask >> i & 1)*(bmask >> i & 1)
                     for i in range(6)) % 2
        weighted = (amask & cmask & bmask).bit_count() % 2
        assert direct == weighted
        compressions += 1
    assert compressions == 262144

    scalar = []
    positives = []
    supports = set()
    for h in range(3, 14):
        g = 13-h
        for k in range(4, g+1):
            r = {'H_size': h, 'G_size': g, 'selected_point_weight': k,
                 'remaining_R_size': g-k}
            if k == 4:
                r.update(required_rank=4, supplied_terms=g-k,
                         status='RETAIN' if g-k >= 4 else 'NEGATIVE',
                         reason='tight4_kills_K_on_W_times_ker_beta_times_W')
                if r['status'] == 'RETAIN':
                    supports.add((h, k))
            elif k == 5:
                r.update(status='ORIENTED_MU0_TRANSFER',
                         surviving_selected_mode='A', surviving_third_mode='C',
                         third_point_weight_lower=8,
                         excluded_C_zero_orientation='sourceB5_selectedC13_thirdA5_mu0')
                supports.add((h, k))
            else:
                local = []
                for a, c in product(range(1, 4), repeat=2):
                    if a+c > k-4:
                        continue
                    z = dict(r, active_A_K_rank=a, active_C_K_rank=c)
                    if k == 10:
                        assert h == 3
                        z.update(status='NEGATIVE', reason='H3_full_sum_zero_local_merge_and_161_count')
                    elif k == 6:
                        assert (a, c) == (1, 1)
                        z.update(required_rank=4, supplied_terms=1+g-k,
                                 status='RETAIN' if 1+g-k >= 4 else 'NEGATIVE',
                                 reason='K6_compresses_to_one_weighted_middle_product')
                    else:
                        m = min(a, c)
                        assert 1 <= m <= 2
                        lower = 2 if m == 1 else 1
                        z.update(required_rank=lower, supplied_terms=g-k,
                                 status='RETAIN' if g-k >= lower else 'NEGATIVE',
                                 reason='kill_K_in_opposite_kernel_and_H_in_selected_kernel')
                    if z['status'] == 'RETAIN':
                        supports.add((h, k))
                    local.append(z)
                assert local
                positives.extend(local)
                r.update(status='RETAIN_SOME_ACTIVE_RANKS' if any(z['status'] == 'RETAIN' for z in local)
                         else 'NEGATIVE_ALL_ACTIVE_RANKS')
            scalar.append(r)
    expected = {(3, k) for k in range(4, 10)} | {(4, k) for k in range(4, 9)} | {
        (5, 4), (5, 5), (6, 5), (7, 5), (8, 5)}
    assert supports == expected
    # All outside-kernel sizes are retained, including the unit case.
    transfers = []
    for h, t in product(range(3, 9), range(1, 6)):
        m = h+t
        transfers.append({'H_size': h, 'original_outside_kernel_weight': t,
                          'original_third_point_weight': m,
                          'k5_result': 'NEGATIVE_NEW_MU0_WEIGHT_BELOW8' if m < 8
                          else 'NEW_ORIENTED_MU0_AT_SAME_SEM_INPUT',
                          'new_source': 'B', 'new_selected': 'A', 'new_third': 'C',
                          'new_outside_point_evaluation_mu': 0})
    assert len(transfers) == 30
    last = read(P/'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json')
    assert len(last['complete23_odd_multiplicity_patterns']) == 23
    assert len(last['all161_local_count_contradictions']) == 161
    assert last['counts'] == {'POINT_RANK_NEGATIVE': 123, 'PENCIL_RANK_NEGATIVE': 38}
    pins = {str((P/p).relative_to(ROOT)): pin for p, pin in PINNED.items()}
    return {
        'scope': 'Precise nonzero mu1 SEM13 common H line beta(x)0: complete support/rank bounds and correctly oriented k5-to-mu0 transfer; not a whole-branch exclusion.',
        'field': 'F2', 'source_sha256': sha(HERE/'verify.py'),
        'immutable_dependencies': pins,
        'all196_actual_even_beta_kernel_restrictions': physical,
        'formal_Alt3_plane_rank4_certificates': formal,
        'all49_two_plane_rank2_certificates': plane_pairs,
        'all49_line_plane_nonzero_certificates': line_planes,
        'weighted_K6_compression_scalar_identities': compressions,
        'all_point_weight_support_cases': scalar,
        'all_positive_active_rank_cases': positives,
        'retained_H_k_pairs': [list(z) for z in sorted(supports)],
        'all30_k5_outside_kernel_cases': transfers,
        'k6_strengthened_H_upper': 4,
        'H_upper': 8, 'H_at_least6_forces_selected_weight5_and_mu0_transfer': True,
        'k10_merge_uses_only_full_sum_AH_zero_not_radical_AH_zero': True,
        'local_merge_not_full_eighteen_term_rewrite': True,
        'k5_selectedC_orientation_excluded_by_precise_mu0_h5': True,
        'k5_remaining_selectedA_orientation_has_new_third_weight_at_least8': True,
        'outside_kernel_weights_including_unit_retained': [1, 2, 3, 4, 5],
        'all_original_full_lifts_zeros_repeats_retained': True,
        'formal_squares_reduced': False,
        'uses_analytic_SEM12_live13': True,
        'uses_global_lower18_after_precise_hypotheses': False,
        'global_minimum_six_assumed': False,
        'solver_calls': 0, 'formal_pending': True,
        'global_rank_claim': None, 'global_certified_interval': [18, 19],
    }


def main():
    st = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    data = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(data, indent=2)+'\n')
    else:
        assert data == read(HERE/'data.json')
    out = {'status': 'COMMON_H_LINE_BETA_ZERO_PROFILE_PASS',
           'source_sha256': sha(HERE/'verify.py'), 'data_sha256': sha(HERE/'data.json'),
           'physical_even_beta_kernels': 196, 'positive_two_plane_minors': 49,
           'positive_line_plane_entries': 49, 'weighted_K6_identities': 262144,
           'support_cases': len(data['all_point_weight_support_cases']),
           'active_rank_cases': len(data['all_positive_active_rank_cases']),
           'retained_H_k_pairs': data['retained_H_k_pairs'],
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
