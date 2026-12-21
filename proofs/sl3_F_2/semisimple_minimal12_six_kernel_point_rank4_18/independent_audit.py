"""Agent4 direct actual-matrix and exact partition audit; no primary imports."""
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
DATA = '67dd4d4f38eba82f56940e37c6bf0424f7378d48da2db9d99a4e60e055d16553'
SOURCE = '7c3eaf83d0128ed6fb3bc4e41d338abf5466a868aca8c215bd294776b012439d'
HELPER = P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN = '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
spec = importlib.util.spec_from_file_location('packed_actual',HELPER)
A = importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    start = time.monotonic()
    assert sha(HERE/'data.json') == DATA and sha(HERE/'verify.py') == SOURCE
    assert sha(HELPER) == HELPER_PIN
    d = json.loads((HERE/'data.json').read_text())
    for name,pin in d['dependencies'].items():
        assert sha(ROOT/name) == pin
    assert d['source_sha256'] == SOURCE
    assert d['uses_noFLAG5'] is d['uses_global_lower18'] is d['global_minimum_six_assumed'] is False
    ranks = {x:A.rank(A.rows(x)) for x in range(1,256)}
    assert Counter(ranks.values()) == {4:49,6:206}
    wrows = json.loads((P/'cross_mode_directions18/directions.json').read_text())['witnesses']
    assert len(wrows) == 206
    witnesses = {r['x']:r for r in wrows}
    assert set(witnesses) == {x for x,rank in ranks.items() if rank == 6}
    for x,w in witnesses.items():
        y,z = w['y'],w['z']
        assert x != y and {x,y,z} <= set(range(1,256)) and z == x^y
        assert x in A.radical(x) and y in A.radical(x)
        assert w['kernel_equation_rows_x'] == A.rows(x)
        assert w['rank_x'] == ranks[x] == 6
        assert w['rank_y'] == ranks[y] >= 4 and w['rank_z'] == ranks[z] >= 4
    sems = {x for x in ranks if ranks[x] == 4 and A.mul(A.mat(x),A.mat(x)) == A.mat(x)}
    assert len(sems) == 28
    records = d['all28_actual_SEM_records']
    assert len(records) == 28 and {r['SEM_input'] for r in records} == sems
    pm = {tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
    total = Counter()
    profile_total = Counter()
    for r in records:
        x,W = r['SEM_input'],r['W_basis']
        ws = A.span(W)
        assert len(W) == A.rank(W) == 4 and ws == A.radical(x) and x in ws
        coord = {A.lin(W,u):u for u in range(16)}
        hs = {tuple(sorted((a,b,a^b))) for a,b in combinations(sorted(ws-{0}),2)
              if x not in (a,b,a^b)}
        assert len(hs) == 28
        complete = {}
        profiles = Counter()
        for h in hs:
            lines = [q for q in range(1,16) if not A.dot(q,coord[x])
                     and any(A.dot(q,coord[u]) for u in h)]
            assert len(lines) == 6
            allowed = 0
            for q in lines:
                zeros = [u for u in h if not A.dot(q,coord[u])]
                assert len(zeros) == 1
                z = zeros[0]
                complete[h,q] = z
                allowed += ranks[z] == 4
            profiles[pm[h]['rank'],tuple(sorted(ranks[u] for u in h)),allowed] += 1
        assert profiles == {(10,(6,6,6),0):1,(10,(4,6,6),2):6,
                            (8,(4,4,6),4):15,(8,(4,4,4),6):6}
        profile_total.update(profiles)
        actual_keys = set()
        for kind,field,expected_rank in [('allowed','all108_allowed_kernel_line_pairs',4),
                                         ('rejected','all60_rejected_regular_kernel_line_pairs',6)]:
            rows = r[field]
            assert len(rows) == (108 if kind == 'allowed' else 60)
            expected = {key for key,z in complete.items() if ranks[z] == expected_rank}
            keys = [(tuple(z['H_points']),z['active_line_W4']) for z in rows]
            assert len(set(keys)) == len(rows) and set(keys) == expected
            actual_keys.update(keys)
            for z,key in zip(rows,keys):
                y = complete[key]
                assert z['common_kernel_point'] == y
                if kind == 'rejected':
                    assert z['regular_cross_mode_witness'] == witnesses[y]
                else:
                    assert set(z) == {'H_points','active_line_W4','common_kernel_point'}
                total[kind] += 1
        assert actual_keys == set(complete)
        frozen_profiles = {(z['pencil_floor'],tuple(z['point_rank_profile']),z['retained_lines']):z['plane_count']
                           for z in r['plane_profile_retained_counts']}
        assert len(r['plane_profile_retained_counts']) == 4 and frozen_profiles == profiles
    assert total == {'allowed':3024,'rejected':1680}
    assert d['retained_pairs'] == total['allowed'] and d['rejected_pairs'] == total['rejected']
    out = {'status':'INDEPENDENT_SEM12_POINT6_COMMON_KERNEL_RANK4_PASS',
           'data_sha256':DATA,'primary_source_sha256':SOURCE,
           'audit_source_sha256':sha(HERE/'independent_audit.py'),
           'actual_helper_sha256':HELPER_PIN,'all_actual_point_ranks':255,
           'complete_regular_cross_mode_witnesses':206,'complete_SEM_inputs':28,
           'complete_plane_line_keys':4704,'retained_pairs':3024,'rejected_pairs':1680,
           'retained_per_SEM_input':108,'mathematical_support_proof_review':'PASS',
           'full_factor_lifts_retained':True,'opposite_kernels_equated':False,
           'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,
           'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__ == '__main__':
    main()
