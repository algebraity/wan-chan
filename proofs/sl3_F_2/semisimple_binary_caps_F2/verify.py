"""Exact SEM28 cap bound and attained eighteen-point control; no solver."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
GEOMETRY = HERE.parent/'rank4_segre_geometry_F2/data.json'
GEOMETRY_SHA = '06e115048651a9b04c188fa794b702d9b8a1d7d7432caf20064f2b9e6885f53b'
PLANES = HERE.parent/'rank4_segre_planes_F2/data.json'
PLANES_SHA = 'cd7cfee975d4c3a20b0ce26b094c782b203a914265a04712e4c0d91135dcc4c4'
spec = importlib.util.spec_from_file_location('OwnedDirectMatrices', HERE.parent/'rank4_segre_geometry_F2/verify.py')
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)

def main():
    started = time.monotonic()
    assert G.sha(GEOMETRY) == GEOMETRY_SHA and G.sha(PLANES) == PLANES_SHA
    sem = {}
    for u,v in product(range(1,8),repeat=2):
        if G.dot(u,v):
            m = [[(u >> i & 1)*(v >> j & 1) ^ (i == j) for j in range(3)] for i in range(3)]
            x = G.coordinates(m)
            assert x and x not in sem and G.mul(m,m) == m
            sem[x] = [u,v]
    assert len(sem) == 28
    lines = sorted({tuple(sorted([a,b,a^b])) for a,b in combinations(sem,2) if a^b in sem})
    assert len(lines) == 28
    degrees = {x:sum(x in line for line in lines) for x in sem}
    assert set(degrees.values()) == {3}
    # Every cap misses at least one point on every listed line. There are
    #28 lines, while any omitted point can cover exactly3 of them:
    #28 <=3*(28-|cap|), so the integer |cap| is at most18.
    witnesses = []
    for q in range(1,256):
        cap = sorted(x for x in sem if G.dot(q,x))
        if len(cap) == 18:
            assert all((a^b) not in cap for a,b in combinations(cap,2))
            witnesses.append((q,cap))
    assert len(witnesses) == 28
    q,cap = witnesses[0]
    inside_counts = Counter(sum(x in cap for x in line) for line in lines)
    assert inside_counts == {2:27,0:1}
    ruling = []
    for family in ('u','v'):
        index = (0 if family == 'u' else 1)
        for value in range(1,8):
            points = sorted(x for x,uv in sem.items() if uv[index] == value)
            assert len(points) == 4
            ruling.append({'family':family,'parameter':value,'sem_points':points,
                           'cap_points':sorted(set(points)&set(cap))})
    seven = cap[:7]
    assert len(seven) == 7 and all((a^b) not in seven for a,b in combinations(seven,2))
    assert G.rank(seven) == 7 and G.rank(cap) == 8
    rank_one = [1 << i for i in range(8)]
    bm = [G.matrix(x) for x in rank_one]
    tensors = [[[G.tau(a,b,c) for c in bm] for b in bm] for a in bm]
    point_records = []
    for x in sorted(sem):
        matrix_rows = [sum((sum((x >> i & 1)*tensors[i][j][k] for i in range(8))&1) << k
                           for k in range(8)) for j in range(8)]
        assert G.rank(matrix_rows) == 4
        point_records.append({'input':x,'u':sem[x][0],'v':sem[x][1],
                              'contraction_rows':matrix_rows,'cartan_line_degree':degrees[x]})
    data = {'scope':'Exact binary SEM-point cap geometry; no tensor decomposition or global rank claim',
            'dependencies':{'segre_geometry':GEOMETRY_SHA,'segre_planes':PLANES_SHA},
            'sem_points':point_records,'sem_triple_lines':lines,
            'upper_bound':18,'counting_identity':'28 <= 3*(28-cap_size)',
            'attaining_functional':q,'attaining_cap':cap,
            'attaining_cap_cartan_line_occupancy_histogram':dict(sorted(inside_counts.items())),
            'attaining_cap_ruling_incidences':ruling,'explicit_seven_point_subcap':seven,
            'attaining_cap_span_dimension':8,'seven_point_subcap_span_dimension':7,
            'functional_halfspace_caps_of_size18':len(witnesses),
            'formalization_pending':True,'global_rank_claim':False}
    path = HERE/'data.json'
    if path.exists():
        assert json.loads(path.read_text()) == json.loads(json.dumps(data))
    else:
        path.write_text(json.dumps(data,indent=2)+'\n')
    report = {'status':'SEM_BINARY_CAP_BOUND18_ATTAINED_PASS','sem_points':28,
              'cartan_triple_lines':28,'lines_per_sem_point':3,'maximum_sem_cap_size':18,
              'attaining_functional':q,'explicit_seven_point_subcap':seven,
              'attaining_cap_span_dimension':8,'seven_point_subcap_span_dimension':7,
              'ruling_count':14,'direct_actual_rank_checks':28,
              'data_sha256':G.sha(path),'source_sha256':G.sha(Path(__file__)),
              'seconds':time.monotonic()-started,'no_solver':True,
              'binary_geometry_only':True,'global_interval':[18,19]}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__':
    main()
