"""All1176 binary rank4 Segre sums and126 plane certificates."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
DEP=HERE.parent/'rank4_segre_geometry_F2/data.json'
DEP_SHA='06e115048651a9b04c188fa794b702d9b8a1d7d7432caf20064f2b9e6885f53b'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def main():
    started=time.monotonic();assert sha(DEP)==DEP_SHA;d=json.loads(DEP.read_text())
    r=d['parametrized_rank4_points'];points={v['physical_input']:v for v in r}
    assert len(r)==len(points)==49
    spaces=d['fixed_u_v_three_spaces'];assert len(spaces)==14
    pairs=[];planes=set();hist=Counter()
    for a,b in combinations(r,2):
        u,v,w,z=a['u'],a['v'],b['u'],b['v'];x=a['physical_input']^b['physical_input']
        common=u==w or v==z
        orth=dot(u,v)==dot(w,z)==1 and dot(v,w)==dot(z,u)==0
        assert (x in points)==(common or orth) and not(common and orth)
        if x not in points:continue
        kind='RULING' if common else 'BIORTHOGONAL_SEM'
        if orth:assert a['type']==b['type']==points[x]['type']=='SEM'
        plane=tuple(sorted((a['physical_input'],b['physical_input'],x)));assert len(set(plane))==3
        planes.add(plane);hist[kind]+=1
        pairs.append({'first_point':a['physical_input'],'second_point':b['physical_input'],'sum_point':x,'kind':kind})
    assert hist==Counter({'RULING':294,'BIORTHOGONAL_SEM':84}) and len(planes)==126
    records=[];types=Counter();ruling_counts=Counter()
    for plane in sorted(planes):
        sem=sum(points[x]['type']=='SEM' for x in plane)
        containing=[i for i,s in enumerate(spaces) if set(plane)<=set(s['nonzero_points'])]
        assert len(containing)==(0 if sem==3 else 1)
        if containing:ruling_counts[containing[0]]+=1
        else:
            # Sum of their three rank-one matrix representatives is I3.
            for i in range(3):
                for j in range(3):
                    value=sum((points[x]['u']>>i&1)*(points[x]['v']>>j&1) for x in plane)&1
                    assert value==int(i==j)
        types[sem]+=1;records.append({'nonzero_points':list(plane),'SEM_count':sem,'containing_ruling_space_indices':containing})
    assert types==Counter({0:14,2:84,3:28}) and ruling_counts==Counter({i:7 for i in range(14)})
    data={'scope':'binary rank4 Segre pair/plane geometry only','segre_dependency_sha256':DEP_SHA,
          'all_rank4_sum_pairs':pairs,'all_rank4_two_spaces':records,'pair_type_histogram':dict(hist),
          'plane_SEM_count_histogram':dict(types),'formal_pending':True,'global_rank_claim':False}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'all_pairs_checked':1176,'rank4_sum_pairs':378,'all_rank4_planes':126,'ruling_planes':98,'biorthogonal_SEM_planes':28,
            'pair_type_histogram':dict(hist),'plane_SEM_count_histogram':dict(types),'solver_calls':0,'formal_pending':True,
            'global_rank_claim':False,'seconds':round(time.monotonic()-started,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
