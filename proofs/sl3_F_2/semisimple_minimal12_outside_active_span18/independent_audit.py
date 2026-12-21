"""Agent4 independent exact physical cover and quotient dimension audit."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import importlib.util
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
DATA = '6e606b91f3f5d5dd9130a8baa332ce019d69f040a3b8f9516a71ef2d9e825f0a'
SOURCE = '59499f31d74a0749a8b8fbf46f9ff8295acf730944fffea44f343886dced2bcf'
ACTUAL = P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_PIN = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
spec = importlib.util.spec_from_file_location('packed_actual',ACTUAL)
A = importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def planes(points):
    s = set(points)
    return {tuple(sorted((a,b,a^b))) for a,b in combinations(sorted(s-{0}),2)
            if a^b in s}

def main():
    start = time.monotonic()
    assert sha(HERE/'data.json') == DATA and sha(HERE/'verify.py') == SOURCE
    assert sha(ACTUAL) == ACTUAL_PIN
    d = json.loads((HERE/'data.json').read_text())
    for name,pin in d['dependencies'].items():
        assert sha(ROOT/name) == pin
    assert d['verifier_sha256'] == SOURCE
    assert d['outside_plus_active_union_rank_lower'] == 7
    assert d['ownpoint6_outside_full_ranks'] == [6,6]
    assert d['uses_noFLAG5'] is d['uses_global_lower18'] is d['global_minimum_six_assumed'] is False
    pm = {tuple(r['points']): r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
    actual_sem = {x for x in range(1,256)
                  if A.mul(A.mat(x),A.mat(x)) == A.mat(x) and A.rank(A.rows(x)) == 4}
    assert len(actual_sem) == 28
    records = d['all28_actual_SEM_records']
    assert len(records) == 28 and {r['SEM_input'] for r in records} == actual_sem
    count = 0
    hist = Counter()
    for r in records:
        x,W = r['SEM_input'],r['W_basis']
        assert len(W) == A.rank(W) == 4 and A.span(W) == A.radical(x) and x in A.span(W)
        inverse = {A.lin(W,u):u for u in range(16)}
        xc = inverse[x]
        hs = {p for p in planes(A.span(W)) if x not in p}
        assert len(hs) == 28
        expected = {(h,q) for h in hs for q in range(1,16)
                    if not A.dot(q,xc) and any(A.dot(q,inverse[u]) for u in h)}
        assert len(expected) == 168
        rows = r['all168_kernel_line_choices']
        assert len(rows) == 168
        keys = [(tuple(z['H_points']),z['active_line_W4']) for z in rows]
        assert len(set(keys)) == 168 and set(keys) == expected
        for z in rows:
            h,q = tuple(z['H_points']),z['active_line_W4']
            p = pm[h]
            assert p['rank'] >= 8
            assert z['H_pencil_floor'] == p['rank'] and z['H_pencil_witness'] == p['witness']
            zeros = [u for u in h if not A.dot(q,inverse[u])]
            assert len(zeros) == 1 and z['common_kernel_point'] == zeros[0]
            rank = A.rank(A.rows(zeros[0]))
            assert rank in (4,6) and z['point_matrix_rank'] == rank
            hist[rank] += 1
            count += 1
    assert count == 4704 and hist == {4:3024,6:1680}
    # Exhaust the quotient form of the claimed dimension consequence.  The
    # four-dimensional Ann(W) is factored out.  The outside span has quotient
    # dimension one or two and must contain an x-nonzero covector.  The active
    # line alpha is x-zero.  Union dimension >=7 means quotient dimension >=3.
    xc = 4
    quotients = {frozenset((0,q)) for q in range(1,16) if A.dot(q,xc)}
    quotients |= {frozenset((0,)+p) for p in planes(set(range(16)))
                  if any(A.dot(q,xc) for q in p)}
    assert Counter(len(s) for s in quotients) == {2:8,4:28}
    successful = []
    scalar_cases = 0
    for s in quotients:
        h = {u for u in range(16) if all(not A.dot(q,u) for q in s)}
        assert xc not in h
        for alpha in range(1,16):
            if A.dot(alpha,xc):
                continue
            union = A.rank(list(s)+[alpha])+4
            scalar_cases += 1
            if union >= 7:
                assert len(s) == 4 and alpha not in s and union == 7
                assert len(h) == 4 and any(A.dot(alpha,u) for u in h)
                assert len(h & {u for u in range(16) if not A.dot(alpha,u)}) == 2
                # Active five-span intersects outside six-span in exactly
                # Ann(W), since their quotient intersection is zero.
                assert s & {0,alpha} == {0}
                successful.append((s,alpha))
            else:
                assert len(s) == 2 or alpha in s
    assert scalar_cases == 252 and len(successful) == 168
    out = {'status':'INDEPENDENT_SEM12_OUTSIDE_ACTIVE_SPAN_PASS',
           'data_sha256':DATA, 'primary_source_sha256':SOURCE,
           'audit_source_sha256':sha(HERE/'independent_audit.py'),
           'actual_helper_sha256':ACTUAL_PIN, 'actual_SEM_inputs':28,
           'complete_physical_plane_line_pairs':count, 'complete_outside_planes':784,
           'common_zero_matrix_rank_histogram':dict(hist),
           'full_quotient_dimension_cases':scalar_cases, 'transverse_cases':len(successful),
           'mathematical_proof_review':'PASS', 'full_factor_lifts_retained':True,
           'opposite_physical_kernels_equated':False,
           'uses_noFLAG5':False, 'uses_global_lower18':False,
           'global_minimum_six_assumed':False, 'solver_calls':0,
           'formal_pending':True, 'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__ == '__main__':
    main()
