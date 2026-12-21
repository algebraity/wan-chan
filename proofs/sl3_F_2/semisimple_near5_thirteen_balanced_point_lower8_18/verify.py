"""Actual SEM13 balanced-branch pencil witnesses; no solver or tensor bound lift."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import importlib.util
import hashlib
import json
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
ACTUAL = P / 'sem12_three_FLAG4_obstruction18/independent_audit.py'
spec = importlib.util.spec_from_file_location('packed_actual', ACTUAL)
A = importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def dependencies():
    paths = [ACTUAL, P/'semisimple_near5_thirteen_defect18/data.json',
             P/'semisimple_near5_thirteen_fullspan18/data.json',
             P/'semisimple_minimal12_point5_obstruction18/data.json',
             P/'minimal_restriction_live18/data.json',
             P/'pencil_capacity18/data.json']
    return {str(p.relative_to(ROOT)): sha(p) for p in paths}

def all_planes(points):
    s = set(points)
    return sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(sorted(s-{0}),2)
                   if a^b in s})

def compute():
    dirs = json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']
    sems = [r for r in dirs if r['type'] == 'semisimple_rank_four']
    assert len(sems) == 28
    pm = {tuple(r['points']): r for r in
          json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
    records = []
    histogram = Counter()
    line_histogram = Counter()
    for r in sems:
        x = r['x']
        W = r['radical_basis']
        ws = A.span(W)
        assert len(W) == A.rank(W) == 4 and ws == A.radical(x) and x in ws
        assert A.rank(A.rows(x)) == 4
        assert A.mul(A.mat(x), A.mat(x)) == A.mat(x)
        coords = {A.lin(W,u): u for u in range(16)}
        xc = coords[x]
        planes = all_planes(set(range(16)))
        assert len(planes) == 35
        avoiding = [ps for ps in planes if xc not in ps]
        assert len(avoiding) == 28
        assert Counter(pm[tuple(sorted(A.lin(W,u) for u in ps))]['rank']
                       for ps in avoiding) == {8:21, 10:7}
        hs = []
        for normal in range(1,16):
            if not A.dot(normal,xc):
                continue
            h = {u for u in range(16) if not A.dot(normal,u)}
            assert len(h) == 8 and xc not in h
            hplanes = all_planes(h)
            assert len(hplanes) == 7
            ranks = [pm[tuple(sorted(A.lin(W,u) for u in ps))]['rank'] for ps in hplanes]
            ten = [ps for ps,lower in zip(hplanes,ranks) if lower == 10]
            assert len(ten) in (1,4)
            histogram[len(ten)] += 1
            ps = ten[0]
            phys = tuple(sorted(A.lin(W,u) for u in ps))
            w = pm[phys]
            assert w['rank'] == 10
            line_rows = []
            for line in range(16):
                kernel = {u for u in h if not A.dot(line,u)}
                assert len(kernel) in (4,8) and xc not in kernel
                candidates = all_planes(kernel)
                assert candidates
                qs = candidates[0]
                qp = tuple(sorted(A.lin(W,u) for u in qs))
                z = pm[qp]
                assert z['rank'] >= 8
                assert all(not A.dot(line,u) for u in qs)
                line_histogram[z['rank']] += 1
                line_rows.append({'active_line': line,
                                  'kernel_dimension': 2 if len(kernel)==4 else 3,
                                  'local_pencil': list(qs), 'physical_pencil': list(qp),
                                  'lower': z['rank'], 'witness': z['witness']})
            hs.append({'outside_W_line': normal, 'kernel_locals': sorted(h),
                       'rank10_pencil_count': len(ten), 'rank10_local_pencil': list(ps),
                       'rank10_physical_pencil': list(phys), 'rank10_witness': w['witness'],
                       'all16_active_line_intersections': line_rows})
        assert len(hs) == 8
        records.append({'SEM_input': x, 'W_basis': W, 'center_local': xc,
                        'all8_outside_kernel_hyperplanes': hs})
    assert histogram == {1:168,4:56}
    assert sum(line_histogram.values()) == 3584
    scalar = [{'selected_point_weight': k, 'inside_slots': 13,
               'remaining_terms': 13-k, 'chosen_pencil_lower': 10 if k<=5 else 8,
               'active_opposite_W_rank_upper': 0 if k<=5 else 1}
              for k in range(4,8)]
    assert all(r['remaining_terms'] < r['chosen_pencil_lower'] for r in scalar)
    return {'scope': 'Balanced SEM13 (opposite point supports equal outside I5) forces selected point weight at least eight.',
            'field': 'F2', 'ordinary_term_limit': 18, 'dependencies': dependencies(),
            'source_sha256': sha(HERE/'verify.py'), 'all28_actual_SEM_records': records,
            'hyperplane_rank10_count_histogram': {str(k):v for k,v in sorted(histogram.items())},
            'line_intersection_pencil_histogram': {str(k):v for k,v in sorted(line_histogram.items())},
            'excluded_point_weights': scalar, 'uses_noFLAG5': False,
            'global_minimum_six_assumed': False, 'solver_calls': 0}

def main():
    start = time.monotonic()
    d = compute()
    if '--freeze' in sys.argv:
        (HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:
        assert d == json.loads((HERE/'data.json').read_text())
    out = {'status': 'BALANCED_SEM13_SELECTED_POINT_LOWER8_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           'actual_SEM_inputs': 28, 'complete_three_dimensional_outside_kernels': 224,
           'rank10_pencil_witnesses': 224, 'all_active_line_intersections': 3584,
           'excluded_point_weights': [4,5,6,7], 'uses_noFLAG5': False,
           'global_minimum_six_assumed': False, 'solver_calls': 0,
           'formal_pending': True, 'seconds': time.monotonic()-start}
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__ == '__main__':
    main()
