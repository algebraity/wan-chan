"""The four equal selected H-lines contradict the avoiding-hyperplane pencil."""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
PINS = {
    'semisimple_near5_thirteen_mu1_six_rank3_defect18/data.json':
        '3dc13b77ad5b4755695ae743556049ba931c571a97be3793e2062a2ba2fbb548',
    'semisimple_near5_thirteen_mu1_six_rank3_defect18/verify.py':
        'd7ac10005114631a4f18ef5d19e25112fe999fcebc8f005508ae7578feac83d4',
    'semisimple_near5_thirteen_zero_mu_small_support18/data.json':
        'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
    'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':
        'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def compute():
    for path, pin in PINS.items():
        assert sha(P/path) == pin
    s = importlib.util.spec_from_file_location(
        'pinned_actual_SEM_geometry', P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
    A = importlib.util.module_from_spec(s)
    s.loader.exec_module(A)
    prior = read(P/'semisimple_near5_thirteen_mu1_six_rank3_defect18/data.json')
    small = read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')
    pencil = read(P/'pencil_capacity18/data.json')
    pm = {tuple(r['points']): r for r in pencil['pencils']}
    assert prior['outside_P_size'] == 2 and prior['inside_H_size'] == 4
    assert prior['common_B_H_line_at_x'] == 1
    assert small['selected_W_covector_multiplicity_upper_if_qx_one'] == 3
    records = []
    for r in small['all28_actual_SEM_records']:
        x, W = r['SEM_input'], r['W_basis']
        ws = A.span(W)
        coord = {A.lin(W, q): q for q in range(16)}
        assert len(ws) == 16 and x in ws and A.rank(A.rows(x)) == 4
        expected = {q for q in range(1, 16) if A.dot(q, coord[x])}
        parents = r['all8_avoiding_hyperplane_rank10_witnesses']
        assert {z['normal_on_W'] for z in parents} == expected and len(parents) == 8
        for z in parents:
            q = z['normal_on_W']
            kernel = sorted(v for v in ws if not A.dot(q, coord[v]))
            ps = z['rank10_pencil']
            assert len(kernel) == 8 and x not in kernel
            assert len(ps) == 3 and ps[0] ^ ps[1] == ps[2]
            assert set(ps) <= set(kernel)
            pr = pm[tuple(ps)]
            assert pr['rank'] == 10 and pr['witness'] == z['witness']
            records.append({
                'SEM_input': x, 'radical_basis': W,
                'selected_common_H_covector_on_W': q,
                'selected_common_H_covector_at_x': 1,
                'all8_kernel_inputs': kernel,
                'rank10_physical_pencil': ps,
                'pencil_witness': z['witness'],
                'outside_selected_zero_slots': 5,
                'equal_H_slots': 4,
                'surviving_terms_upper': 9,
                'ordinary_pencil_rank_lower': 10,
            })
    assert len(records) == 224
    assert sorted({z['SEM_input'] for z in records}) == prior['all28_actual_SEM_inputs']
    deps = {str((P/path).relative_to(ROOT)): pin for path, pin in PINS.items()}
    deps[str((P/'pencil_capacity18/data.json').relative_to(ROOT))] = sha(P/'pencil_capacity18/data.json')
    return {
        'scope': 'SEM13 near-five mu1, C(x)=6, outside P2 and inside H4 is impossible; P3/H3 remains open.',
        'source_sha256': sha(HERE/'verify.py'),
        'immutable_dependencies': deps,
        'all224_actual_equal_H_line_contradictions': records,
        'beta_x_zero_excluded_by_prior_full_factor_argument': True,
        'beta_x_one_excluded_here_by_rank10_pencil': True,
        'outside_P_size': 2, 'inside_H_size': 4,
        'whole_P2_H4_branch_excluded': True,
        'whole_mu1_point6_branch_excluded': False,
        'uses_global_lower18_after_P2_H4_assumption': False,
        'uses_analytic_SEM12_closure_in_beta_zero_dependency': True,
        'inherits_analytic_FLAG_chain': True,
        'all_original_full_factor_lifts_retained': True,
        'zero_and_repeated_full_factors_allowed': True,
        'global_minimum_six_assumed': False,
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
    out = {'status': 'SEM13_MU1_POINT6_P2_H4_IMPOSSIBLE_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           'actual_SEM_inputs': 28, 'equal_H_line_cases': 224,
           'whole_P2_H4_branch_excluded': True,
           'whole_mu1_point6_branch_excluded': False,
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
