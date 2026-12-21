"""A local two-star count obstruction excludes the last beta-zero own-ten case."""
from pathlib import Path
from itertools import product, combinations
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
MAPS = P/'semisimple_avoiding_hyperplane_rank10_controls_F2/data.json'
MAPSPIN = 'cdad49c8ee9ec7f0d6c9269a8215fb183c37e8fa26791a6f4680ebf85ddc402a'
X = 64
W = [1, 4, 64, 128]
ODD = [4, 5, 6, 7, 12, 13, 14, 15]
EVEN = [1, 2, 3, 8, 9, 10, 11]
CENTERS = [7, 15]
LEAVES = [[4, 13, 14], [5, 6, 12]]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def rank(vs):
    piv = {}
    for v in vs:
        while v:
            j = v.bit_length()-1
            if j in piv:
                v ^= piv[j]
            else:
                piv[j] = v
                break
    return len(piv)


def compute():
    assert sha(ACTUAL) == ACTUALPIN and sha(MAPS) == MAPSPIN
    sp = importlib.util.spec_from_file_location('physical_beta_zero_ten', ACTUAL)
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    pm = {tuple(r['points']): r for r in read(P/'pencil_capacity18/data.json')['pencils']}
    physical_planes = A.planes(A.span(W))
    coord = {A.lin(W, i): i for i in range(16)}
    pencils = []
    graph = []
    for ps in physical_planes:
        pr = pm[ps]
        cp = [coord[v] for v in ps]
        pencils.append({'physical_points': list(ps), 'W_coordinate_points': cp,
                        'ordinary_rank_lower': pr['rank'], 'pencil_witness': pr['witness']})
        if pr['rank'] == 10:
            normals = [q for q in range(1, 16) if all(not A.dot(q, v) for v in cp)]
            odd = [q for q in normals if q in ODD]
            even = [q for q in normals if q in EVEN]
            assert len(odd) == 2 and len(even) == 1
            graph.append({'odd_covector_edge': odd, 'even_annihilator': even[0],
                          'physical_rank10_pencil': list(ps), 'pencil_witness': pr['witness']})
    assert len(pencils) == 35 and len(graph) == 7
    edges = {tuple(sorted(r['odd_covector_edge'])) for r in graph}
    outer = {tuple(sorted((c, q))) for c, leaves in zip(CENTERS, LEAVES) for q in leaves}
    assert edges == outer | {(7, 15)}
    # Every count is at most2 by some edge. The six outer inequalities
    # give 10+2(n7+n15)<=12, so only the explicit23 patterns remain.
    patterns = []
    ls = LEAVES[0]+LEAVES[1]
    for bad in ls:
        n = {q: 2 for q in ls}
        n[bad] = 0
        n.update({7: 0, 15: 0})
        patterns.append([n[q] for q in ODD])
    for u, v in combinations(ls, 2):
        n = {q: 2 for q in ls}
        n[u] = n[v] = 1
        n.update({7: 0, 15: 0})
        patterns.append([n[q] for q in ODD])
    for active in range(2):
        n = {7: int(active == 0), 15: int(active == 1)}
        for j, leaves in enumerate(LEAVES):
            n.update({q: 1 if j == active else 2 for q in leaves})
        patterns.append([n[q] for q in ODD])
    assert len(patterns) == len({tuple(p) for p in patterns}) == 23
    bounded = []
    for ns in product(range(3), repeat=8):
        if sum(ns) != 10:
            continue
        n = dict(zip(ODD, ns))
        if all(n[u]+n[v] <= 2 for u, v in outer):
            bounded.append(ns)
    assert set(bounded) == {tuple(p) for p in patterns}
    points = [{'W_input': v, 'physical_input': A.lin(W, v),
               'actual_matrix_rows8': A.rows(A.lin(W, v)),
               'actual_rank': rank(A.rows(A.lin(W, v)))} for v in range(1, 16)]
    assert all(r['actual_rank'] in (4, 6) for r in points)
    cases = []
    stats = Counter()
    for beta, ns in product(EVEN, patterns):
        first = [beta, beta]+[q for q, n in zip(ODD, ns) for _ in range(n)]
        assert len(first) == 12 and sum(A.dot(q, 4) for q in first) == 10
        weights = [sum(A.dot(q, v) for q in first) for v in range(1, 16)]
        fail = next((r for r in points if weights[r['W_input']-1] < r['actual_rank']), None)
        rec = {'even_covector_beta': beta, 'odd_multiplicities': ns,
               'all15_point_weights': weights}
        if fail is not None:
            rec.update(kind='POINT_RANK_NEGATIVE', W_input=fail['W_input'],
                       supplied_terms=weights[fail['W_input']-1],
                       required_actual_rank=fail['actual_rank'])
        else:
            pr = next(r for r in pencils
                      if sum(any(A.dot(q, v) for v in r['W_coordinate_points']) for q in first) < r['ordinary_rank_lower'])
            live = sum(any(A.dot(q, v) for v in pr['W_coordinate_points']) for q in first)
            rec.update(kind='PENCIL_RANK_NEGATIVE', physical_points=pr['physical_points'],
                       supplied_terms=live, required_ordinary_rank=pr['ordinary_rank_lower'],
                       pencil_witness=pr['pencil_witness'])
        stats[rec['kind']] += 1
        cases.append(rec)
    assert len(cases) == 161 and sum(stats.values()) == 161
    transports = []
    used = set()
    for r in read(MAPS)['all168_actual_transported_rank10_algorithms']:
        x = r['SEM_input']
        if x in used:
            continue
        used.add(x)
        fw, bw = r['full_input_forward_images8'], r['full_input_inverse_images8']
        assert rank(fw) == rank(bw) == 8 and A.lin(fw, X) == x
        assert all(A.lin(bw, A.lin(fw, 1 << i)) == 1 << i for i in range(8))
        ww = [A.lin(fw, w) for w in W]
        assert A.span(ww) == {v for v in range(256) if all(not A.dot(q, v) for q in A.rows(x))}
        for i, j, k in product(range(8), repeat=3):
            assert A.dot(A.image(fw[i], fw[j]), fw[k]) == A.dot(A.image(1 << i, 1 << j), 1 << k)
        transports.append({'SEM_input': x, 'radical_basis': ww,
                           'full_input_forward_images8': fw, 'full_input_inverse_images8': bw})
    assert len(used) == 28
    scalar = []
    for a, b in product(range(3), repeat=2):
        maximum = 12-2*(a+b)
        if maximum >= 10:
            assert a+b <= 1
        scalar.append({'center_count_7': a, 'center_count_15': b,
                       'odd_total_upper_from_six_outer_edges': maximum,
                       'compatible_with_odd_total10': maximum >= 10})
    paths = (ACTUAL, MAPS, P/'pencil_capacity18/data.json')
    return {
        'scope': 'No actualSEM one-mode12-term restriction has firstcovectors beta,beta withbeta(x)0 plus10forms evaluating1atx. This excludesmu1 point6 P3/H3 beta0 selectedB(x)10 after localH-merge.',
        'source_sha256': sha(HERE/'verify.py'),
        'immutable_dependencies': {str(p.relative_to(ROOT)): sha(p) for p in paths},
        'canonical_SEM_input': X, 'canonical_radical_basis': W,
        'all15_actual_point_rank_records': points,
        'all35_actual_pencil_rank_records': pencils,
        'all7_rank10_odd_edge_certificates': graph,
        'odd_covector_order': ODD, 'even_beta_choices': EVEN,
        'two_star_centers': CENTERS, 'two_star_leaf_sets': LEAVES,
        'all9_bounded_center_count_cases': scalar,
        'complete23_odd_multiplicity_patterns': patterns,
        'all161_local_count_contradictions': cases, 'counts': dict(stats),
        'all28_actual_SEM_transports': transports,
        'full_H_group_compression_is_local_only': True,
        'local_rank_at_most_two_H_sum_may_be_padded_with_zero_product': True,
        'uses_analytic_FLAG_no5': False, 'uses_analytic_SEM12_closure_after_own10_assumption': False,
        'uses_global_optimality': False, 'all_original_full_factor_lifts_retained': True,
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
    out = {'status': 'MU1_POINT6_P3_H3_BETA_ZERO_SELECTED10_IMPOSSIBLE_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           **d['counts'], 'odd_count_patterns': 23, 'complete_cases': 161,
           'actual_SEM_transports': 28, 'seconds': time.monotonic()-st}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
