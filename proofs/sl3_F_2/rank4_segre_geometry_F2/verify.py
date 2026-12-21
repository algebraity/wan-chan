"""Exact49-point Segre parametrization and14-space K7,7 incidence replay."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
CAP=HERE.parent/'code20_six_exception_three_spaces18/data.json'
CAP_SHA='7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204'
OFF=[(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def matrix(x):
    b=[x>>i&1 for i in range(8)]
    return [[b[6],b[0],b[1]],[b[2],b[6]^b[7],b[3]],[b[4],b[5],b[7]]]
def coordinates(a):
    assert a[0][0]^a[1][1]^a[2][2]==0
    return sum(a[i][j]<<k for k,(i,j) in enumerate(OFF))|(a[0][0]<<6)|(a[2][2]<<7)
def mul(a,b):return [[sum(a[i][k]*b[k][j] for k in range(3))&1 for j in range(3)] for i in range(3)]
def tau(a,b,c):
    ab=mul(a,b);ba=mul(b,a);br=[[ab[i][j]^ba[i][j] for j in range(3)] for i in range(3)]
    p=mul(br,c);return sum(p[i][i] for i in range(3))&1
def span(vs):
    s={0}
    for v in vs:s|={x^v for x in s}
    return s
def rank(vs):
    b={}
    for v in vs:
        while v:
            i=v.bit_length()-1
            if i not in b:b[i]=v;break
            v^=b[i]
    return len(b)
def basis(vs):
    b=[];s={0}
    for v in sorted(vs):
        if v not in s:b.append(v);s=span(b)
    return b
def main():
    started=time.monotonic();assert sha(CAP)==CAP_SHA;cap=json.loads(CAP.read_text())
    b=[matrix(1<<i) for i in range(8)]
    t=[[[tau(a,z,c) for c in b] for z in b] for a in b]
    assert t==cap['actual_tensor_coefficients']
    ranks={}
    for x in range(1,256):
        rr=[sum((sum((x>>i&1)*t[i][j][k] for i in range(8))&1)<<k for k in range(8)) for j in range(8)]
        ranks[x]=rank(rr)
    assert Counter(ranks.values())==Counter({4:49,6:206})
    table=[];point={};flags=set();sem=set()
    for u,v in product(range(1,8),repeat=2):
        alpha=dot(u,v)
        a=[[(u>>i&1)*(v>>j&1)^(alpha if i==j else 0) for j in range(3)] for i in range(3)]
        x=coordinates(a);assert x and matrix(x)==a and ranks[x]==4
        assert x not in point;point[x]=(u,v)
        assert mul(a,a)==(a if alpha else matrix(0))
        (sem if alpha else flags).add(x)
        table.append({'u':u,'v':v,'dot_v_u':alpha,'physical_input':x,'matrix':a,'contraction_rank':4,'type':'SEM' if alpha else 'FLAG'})
    assert set(point)==set(cap['actual_rank4_inputs']) and len(flags)==21 and len(sem)==28
    spaces=[]
    for ruling in ['fixed_u','fixed_v']:
        for parameter in range(1,8):
            points=sorted(r['physical_input'] for r in table if r['u' if ruling=='fixed_u' else 'v']==parameter)
            assert len(points)==7 and rank(points)==3 and span(points)==set(points)|{0}
            assert len(set(points)&flags)==3 and len(set(points)&sem)==4
            spaces.append({'ruling':ruling,'parameter':parameter,'basis':basis(points),'nonzero_points':points})
    assert len({tuple(s['nonzero_points']) for s in spaces})==14
    known={tuple(s):i for i,s in enumerate(cap['all_actual_rank4_three_spaces'])}
    assert {tuple(s['nonzero_points']) for s in spaces}==set(known)
    for s in spaces:s['actual_capacity_space_index']=known[tuple(s['nonzero_points'])]
    intersections=[];edges=[];hist=Counter()
    for i,j in combinations(range(14),2):
        s,w=spaces[i],spaces[j];intersection=set(s['nonzero_points'])&set(w['nonzero_points'])
        if s['ruling']==w['ruling']:assert not intersection
        else:
            assert len(intersection)==1
            x=next(iter(intersection));assert point[x]==(s['parameter'],w['parameter'])
            edges.append([i,j])
        d=rank(intersection);hist[d]+=1
        intersections.append({'first_space':i,'second_space':j,'intersection_nonzero_points':sorted(intersection),'dimension':d})
    assert len(edges)==49 and hist==Counter({1:49,0:42})
    membership=[]
    for x,(u,v) in sorted(point.items()):
        containing=[i for i,s in enumerate(spaces) if x in s['nonzero_points']]
        assert containing==[u-1,7+v-1]
        membership.append({'physical_input':x,'u':u,'v':v,'containing_space_indices':containing})
    data={'scope':'Exact binary rank4 geometry only; no tensor rank bound',
          'actual_capacity_dependency_sha256':CAP_SHA,'parametrization':'uv^T+(v dot u)I3',
          'parametrized_rank4_points':table,'fixed_u_v_three_spaces':spaces,'all_pair_intersections':intersections,
          'nonzero_intersection_graph_edges':edges,'point_space_membership':membership,
          'FLAG_points':sorted(flags),'SEM_points':sorted(sem),'formal_pending':True,'global_rank_claim':False}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'parametrization_points':49,'nilpotent_FLAG_points':21,'idempotent_SEM_points':28,
            'fixed_parameter_three_spaces':14,'matched_complete_actual_capacity_spaces':14,
            'space_pairs_checked':91,'intersection_dimension_histogram':dict(hist),'intersection_graph':'K7,7',
            'three_spaces_containing_each_rank4_point':2,'actual_nonzero_contractions_checked':255,
            'solver_calls':0,'formal_pending':True,'global_rank_claim':False,'seconds':round(time.monotonic()-started,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
