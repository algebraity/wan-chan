"""Smaller Cartan-extension leaf and ruling incidence classification replay."""
from pathlib import Path
from itertools import product
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
POINTS=HERE.parent/'rank4_segre_geometry_F2/data.json'
PLANES=HERE.parent/'rank4_segre_planes_F2/data.json'
POINT_SHA='06e115048651a9b04c188fa794b702d9b8a1d7d7432caf20064f2b9e6885f53b'
PLANE_SHA='cd7cfee975d4c3a20b0ce26b094c782b203a914265a04712e4c0d91135dcc4c4'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    started=time.monotonic();assert sha(POINTS)==POINT_SHA and sha(PLANES)==PLANE_SHA
    a=json.loads(POINTS.read_text());b=json.loads(PLANES.read_text())
    points={v['physical_input']:v for v in a['parametrized_rank4_points']};r4=set(points)
    families=a['fixed_u_v_three_spaces'];lines=b['all_rank4_two_spaces']
    assert len(points)==49 and len(families)==14 and len(lines)==126
    lookup={tuple(v['nonzero_points']):v for v in lines}
    cartan=[v for v in lines if not v['containing_ruling_space_indices']]
    ruling=[v for v in lines if v['containing_ruling_space_indices']]
    assert len(cartan)==28 and len(ruling)==98
    counterwitnesses=[]
    for index,plane in enumerate(cartan):
        p=set(plane['nonzero_points']);assert len(p)==3 and plane['SEM_count']==3
        for x in sorted(r4-p):
            y=next(y for y in sorted(p) if x^y not in r4)
            z=x^y;assert z and z not in r4
            counterwitnesses.append({'Cartan_plane_index':index,'plane_nonzero_points':sorted(p),'additional_rank4_input':x,
                                     'plane_point_used':y,'nonrank4_sum_input':z})
    assert len(counterwitnesses)==1288
    implication_checks=0;actual_extensions=0
    for plane in ruling:
        p=set(plane['nonzero_points']);indices=plane['containing_ruling_space_indices'];assert len(indices)==1
        family=families[indices[0]];r=set(family['nonzero_points'])
        assert p<=r
        for x in r4-p:
            joining=[]
            for y in p:
                if x^y in r4:joining.append(lookup[tuple(sorted((x,y,x^y)))])
            if len(joining)==3 and all(v['containing_ruling_space_indices'] for v in joining):
                assert x in r;actual_extensions+=1
            implication_checks+=1
    assert implication_checks==4508 and actual_extensions==392
    data={'scope':'binary all-rank4 three-spaces exactly the14Segre rulings; no ordinary tensor bound',
          'rank4_point_table_sha256':POINT_SHA,'rank4_plane_table_sha256':PLANE_SHA,
          'all_cartan_extension_counterwitnesses':counterwitnesses,'old_fourteen_space_completeness_not_used':True,
          'all_ruling_plane_incidence_checks':implication_checks,'positive_ruling_plane_extensions':actual_extensions,
          'formal_pending':True,'global_rank_claim':False}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'complete_Cartan_planes':28,'Cartan_extension_counterwitnesses':1288,'ruling_planes':98,
            'ruling_incidence_checks':implication_checks,'positive_ruling_extensions':actual_extensions,
            'old_basis_triple_capacity_conclusion_assumed':False,'formal_pending':True,'solver_calls':0,
            'global_rank_claim':False,'seconds':round(time.monotonic()-started,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
