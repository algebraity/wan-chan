"""56 actual SEM avoiding hyperplanes have ordinary restriction rank>=11."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
ACTUAL = P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
ACTUALPIN = 'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def compute():
    assert sha(ACTUAL) == ACTUALPIN
    sp = importlib.util.spec_from_file_location('physical_hyperplane_rank11', ACTUAL)
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    geometry = read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')
    pm = {tuple(r['points']): r for r in read(P/'pencil_capacity18/data.json')['pencils']}
    assert all(A.rank(A.rows(v)) >= 4 for v in range(1, 256))
    records = []
    covered = []
    types = Counter()
    for r in geometry['all28_actual_SEM_records']:
        x, W = r['SEM_input'], r['W_basis']
        wc = {A.lin(W, i): i for i in range(16)}
        for q in range(1, 16):
            if not A.dot(q, wc[x]):
                continue
            hs = {v for v in A.span(W) if not A.dot(q, wc[v])}
            HB = A.basis(hs)
            assert len(HB) == 3 and x not in hs
            hc = {A.lin(HB, i): i for i in range(8)}
            ps = A.planes(hs)
            assert len(ps) == 7
            high = [p for p in ps if pm[p]['rank'] == 10]
            assert len(high) in (1, 4)
            allowed = [a for a in range(1, 8)
                       if all(any(A.dot(a, hc[v]) for v in p) for p in high)]
            out = {'SEM_input': x, 'radical_basis': W, 'normal_on_W': q,
                   'avoiding_hyperplane_basis3': HB,
                   'all_rank10_pencils': [{'physical_points': list(p), 'witness': pm[p]['witness']}
                                          for p in high],
                   'all_allowed_nonzero_first_covectors_in_H_coordinates': allowed}
            if len(high) == 4:
                assert len(allowed) == 3 and A.rank(allowed) == 3
                dual = [next(v for v in range(1, 8)
                             if [A.dot(a, v) for a in allowed] == [int(i == j) for j in range(3)])
                        for i in range(3)]
                physical = [A.lin(HB, v) for v in dual]
                matrices = [A.rows(v) for v in physical]
                ranks = [A.rank(m) for m in matrices]
                assert ranks == [4, 4, 4]
                out.update(kind='ORDINARY_RESTRICTION_RANK_AT_LEAST11',
                           dual_group_isolating_inputs=physical,
                           actual_point_matrix_rows8=matrices,
                           actual_group_count_lower=ranks,
                           required_terms_if_at_most10=12,
                           ordinary_restriction_lower=11)
                covered.append([x, q])
            else:
                assert len(allowed) == 6
                out.update(kind='RETAINED_WITH_OLD_PENCIL_LOWER10', ordinary_restriction_lower=10)
            types[out['kind']] += 1
            records.append(out)
    assert len(records) == 224 and len(covered) == 56
    assert types == {'ORDINARY_RESTRICTION_RANK_AT_LEAST11': 56,
                     'RETAINED_WITH_OLD_PENCIL_LOWER10': 168}
    assert all(sum(t == x for t, _ in covered) == 2 for x in {r['SEM_input'] for r in records})
    paths = [P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json',
             ACTUAL, P/'pencil_capacity18/data.json']
    return {
        'scope': 'Exactly56 explicitly covered actualSEM avoiding hyperplanes have one-mode ordinary binary restriction rank>=11; other168 retain inherited lower10 only.',
        'source_sha256': sha(HERE/'verify.py'),
        'immutable_dependencies': {str(p.relative_to(ROOT)): sha(p) for p in paths},
        'all224_SEM_avoiding_hyperplane_records': records,
        'complete56_rank11_pairs_input_normal': covered,
        'counts': dict(types),
        'selected_W_live13_covector_multiplicity_upper_on_covered_normals': 2,
        'mu1_P3_H3_beta_one_covered_normals_excluded': True,
        'uses_full_expression_term_limit18': False,
        'uses_analytic_SEM12_closure': False,
        'uses_analytic_FLAG_no5': False,
        'uses_global_lower18': False,
        'all_zero_and_repeated_full_factors_retained': True,
        'binary_covector_cover_not_extension_field_generic': True,
        'solver_calls': 0, 'formal_pending': True, 'global_rank_claim': None,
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
    out = {'status': 'ACTUAL56_SEM_AVOIDING_HYPERPLANES_RANK_GE11_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           **d['counts'], 'complete_hyperplane_cover': 224,
           'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
