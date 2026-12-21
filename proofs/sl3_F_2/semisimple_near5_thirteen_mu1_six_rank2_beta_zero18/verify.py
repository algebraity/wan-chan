"""The mu1 P3/H3 beta-zero branch forces selected point weight10."""
from pathlib import Path
from itertools import product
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
    'semisimple_near5_thirteen_zero_mu_small_support18/data.json':
        'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
    'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':
        'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
    'alt3_two_plane_block_rank3/data.json':
        '8ef94433ba27b32ab8ef4ab2a7027c3f737161ef402f051e545b389068d1a48b',
    'alt3_two_plane_block_rank3/verify.py':
        'e6fdc02e3a58caa30e580e73eae15c6f09858dca873f3430e179d83ef9a7200e',
    'binary_two_jordan_pencil_rank6/actual_data.json':
        '1682e0841cd7f39743e8b83036c9b06527f90021c30c4b584fd1dc7824562491',
    'binary_two_jordan_pencil_rank6/actual_sem_action.py':
        'f764e51c35b61111643a1188e736a2eb572abd29e6c131acac1f2c1cf187a10e',
    'binary_two_jordan_pencil_rank6/verify.py':
        '7eac5f726557e40ddf4764140103a6c2013f6d17a05bcb9c946b28fef4aa8e8c',
    'binary_two_jordan_pencil_rank6/data.json':
        'b5e89938cc7a1e64e499ab09d2f4c3f0531fb733abcf44cc12a3ad88b46c730f',
}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def mm4(a, b):
    return [sum((sum((a[i] >> k & 1)*(b[k] >> j & 1) for k in range(4)) % 2) << j
                for j in range(4)) for i in range(4)]


def compute():
    for path, pin in PINNED.items():
        assert sha(P/path) == pin
    sp = importlib.util.spec_from_file_location(
        'pinned_actual_mu1_rank2', P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    small = read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')
    parent = read(P/'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json')
    block = read(P/'alt3_two_plane_block_rank3/data.json')
    altpath = P/'alternating_three_rank5_F2'
    alt = read(altpath/'data.json')
    assert alt['local_ordinary_rank'] == 5
    assert len(block['all49_binary_plane_pairs']) == 49
    cases = []
    left = []
    for k in range(4, 11):
        for p, q in product(range(1, 4), repeat=2):
            if p+q > k-4:
                continue
            remaining = 10-k
            r = {'selected_point_weight': k, 'active_A_W_rank': p,
                 'active_C_W_rank': q, 'remaining_R_slots': remaining}
            m = min(p, q)
            if m <= 2 and remaining < (4 if m == 1 else 2):
                r.update(reason='kernel_volume_rank', required_rank=4 if m == 1 else 2)
            elif (k, p, q) == (8, 2, 2):
                r.update(reason='two_plane_block_requires_three_outside_terms', required_outside_terms=3)
            elif (k, p, q) == (6, 1, 1):
                r.update(reason='minimal_five_double_W_forces_full_B_R_into_D_then_action_rank6')
            else:
                assert (k, p, q) == (10, 3, 3)
                r.update(reason='RETAINED_OPEN')
                left.append([k, p, q])
            cases.append(r)
    assert left == [[10, 3, 3]]
    action = read(P/'binary_two_jordan_pencil_rank6/actual_data.json')
    byx = {r['SEM_input']: r for r in small['all28_actual_SEM_records']}
    seen = set()
    actions = []
    for r in action['all196_literal_actual_pencils']:
        x, E, O = r['SEM_input'], r['E_basis3'], r['O_basis4']
        W = byx[x]['W_basis']
        D = byx[x]['three_full_output_covectors']
        assert x in A.span(E) and len(A.span(E)) == 8 and A.span(E) <= A.span(W)
        assert A.rank(W+O) == 8 and len(O) == 4
        assert all(not A.dot(d, o) for d, o in product(D, O))
        key = (x, tuple(sorted(A.span(E))))
        assert key not in seen
        seen.add(key)
        f = r['chosen_FLAG_input']
        assert f in A.span(E) and A.mul(A.lin(A.BS, f), A.lin(A.BS, f)) == 0
        mats = [[sum(A.dot(A.image(v, b), c) << j for j, c in enumerate(O)) for b in O]
                for v in (x, f)]
        assert mats == [r['Mx_OO_rows4'], r['MFLAG_OO_rows4']]
        inv = r['Mx_inverse_rows4']
        assert mm4(inv, mats[0]) == mm4(mats[0], inv) == [1, 2, 4, 8]
        N = mm4(inv, mats[1])
        assert N == r['relative_nilpotent_rows4'] and A.rank(N) == 2 and mm4(N, N) == [0]*4
        actions.append({'SEM_input': x, 'active_A_line_kernel_E_basis3': E,
                        'middle_and_third_O_basis4': O, 'chosen_FLAG_input': f,
                        'actual_two_slice_matrices_rows4': mats,
                        'invertible_x_slice_inverse_rows4': inv,
                        'relative_rank2_square_zero_matrix_rows4': N,
                        'ordinary_action_pencil_rank_lower': 6,
                        'surviving_outside_I_terms_upper': 5})
    expected = {(x, tuple(sorted(A.span([A.lin(r['W_basis'], u) for u in range(16)
                                        if not A.dot(q, u)]))))
                for x, r in byx.items() for q in range(1, 16)
                if not A.dot(q, {A.lin(r['W_basis'], v): v for v in range(16)}[x])}
    assert seen == expected and len(seen) == 196
    dependencies = {str((P/path).relative_to(ROOT)): pin for path, pin in PINNED.items()}
    dependencies.update({str((altpath/name).relative_to(ROOT)): sha(altpath/name)
                         for name in ('data.json', 'verify.py')})
    return {
        'scope': 'SEM13 near-five mu1 point-six P3/H3 with beta(x)=0 forces selected B(x)=10 and both active opposite W-ranks3; beta(x)=1 and this weight10 branch remain open.',
        'source_sha256': sha(HERE/'verify.py'), 'immutable_dependencies': dependencies,
        'outside_P_size': 3, 'inside_H_size': 3, 'beta_at_x': 0,
        'all_defect_admissible_point_rank_cases': cases,
        'only_retained_open_case_k_p_q': [10, 3, 3],
        'all196_actual_kernel_hyperplane_action_contradictions': actions,
        'K_compressed_middle_factor_is_weighted_full_sum': True,
        'full_B_R_in_D_follows_from_minimal_five_pair_independence': True,
        'final_action_first_space_is_active_A_line_kernel_not_entire_W': True,
        'uses_analytic_SEM12_closure_for_positive_active_ranks': True,
        'uses_global_lower18_after_P3_H3_assumption': False,
        'all_original_full_factor_lifts_retained': True,
        'zero_and_repeated_full_factors_allowed': True,
        'global_minimum_six_assumed': False,
        'whole_mu1_point6_branch_excluded': False,
        'solver_calls': 0, 'formal_pending': True,
        'global_certified_interval': [18, 19],
    }


def main():
    st = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    d = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(d, indent=2)+'\n')
    else:
        assert d == read(HERE/'data.json')
    out = {'status': 'MU1_POINT6_P3_H3_BETA_ZERO_FORCES_SELECTED10_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           'complete_defect_admissible_cases': len(d['all_defect_admissible_point_rank_cases']),
           'actual_kernel_action_pencils': 196, 'retained_open_k_p_q': [10, 3, 3],
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
