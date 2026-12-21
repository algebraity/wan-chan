"""Independent actual three-element histogram/domain transport audit."""
from collections import Counter
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
spec=importlib.util.spec_from_file_location('symmetry_actual_helpers',HERE.parent/'regular_plane_extension13_query/independent_audit.py')
A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
C=A.C


def main():
    path=HERE/'data.json';d=json.loads(path.read_text())
    parent_path=HERE.parent/'regular_extension14_fixed_query/input.json'
    parent=json.loads(parent_path.read_text())
    assert hashlib.sha256(parent_path.read_bytes()).hexdigest()==d['parent_input_sha256']
    assert parent['encoder_sha256']==d['parent_encoder_sha256']
    aut_path=ROOT/'lean/Sl3RankComp/AutData.lean'
    assert hashlib.sha256(aut_path.read_bytes()).hexdigest()==d['aut_data_sha256']
    literal=next(line.split(':=',1)[1].strip() for line in aut_path.read_text().splitlines() if line.startswith('def autImgs '))
    maps=json.loads(literal)
    R=A.span([27,230]);U=A.span([27,230,5]);ubasis=[27,230,5]
    coords={A.action(ubasis,i):i for i in range(8)}
    group={i:g for i,g in enumerate(maps) if {A.action(g,v) for v in R}==R and {A.action(g,v) for v in U}==U}
    assert list(group)==[0,92,322]
    assert all(tuple(A.action(g,v) for v in h) in {tuple(m) for m in group.values()} for g in group.values() for h in group.values())
    basis=parent['cases'][0]['physical_basis']
    adapted={p:sum(C.dot(p,v)<<i for i,v in enumerate(basis)) for p in range(256)}
    unadapted={v:p for p,v in adapted.items()}
    histograms=[]
    for case in parent['cases']:
        full=[c+4*a for c,a in zip(case['fixed_R_colors'],case['fixed_extension_bits'])]
        histograms.append(tuple(full.count(c) for c in range(8)))
    assert len(set(histograms))==18
    lookup={h:i for i,h in enumerate(histograms)}
    actions={};coordinates={};restricted_cells=0
    def pullback(g,p):return sum(C.dot(p,v)<<i for i,v in enumerate(g))
    for gi,g in group.items():
        physical=[C.physical(v) for v in g]
        assert all(C.trace(C.multiply(C.multiply(physical[i],physical[j]) ^ C.multiply(physical[j],physical[i]),physical[k]))==C.TAU[i][j][k]
                   for i,j,k in product(range(8),repeat=3))
        columns=[coords[A.action(g,v)] for v in ubasis]
        coordinates[gi]=columns
        permutation=[sum(C.dot(f,c)<<i for i,c in enumerate(columns)) for f in range(8)]
        assert sorted(permutation)==list(range(8))
        moved=[]
        for hist in histograms:
            new=[0]*8
            for f,c in enumerate(hist):new[permutation[f]]=c
            moved.append(lookup[tuple(new)])
        assert sorted(moved)==list(range(18))
        actions[gi]=moved
        for a,v in enumerate(ubasis):
            aa=C.physical(A.action(g,v))
            for j in range(8):
                bb=C.physical(A.action(g,basis[j]));br=C.multiply(aa,bb)^C.multiply(bb,aa)
                for k in range(8):
                    cc=C.physical(A.action(g,basis[k]))
                    assert C.trace(C.multiply(br,cc))==parent['actual_three_slice_targets'][a][j][k]
                    restricted_cells+=1
    assert len(d['group'])==3
    for item in d['group']:
        gi=item['index']
        assert item['images']==group[gi]
        assert item['U_coordinate_images']==coordinates[gi]
        assert item['histogram_action']==actions[gi]
    orbits=sorted({tuple(sorted(action[i] for action in actions.values())) for i in range(18)})
    assert orbits==[(0,8,14),(1,10,17),(2,11,15),(3,9,16),(4,7,13),(5,6,12)]
    assert d['histogram_orbits']==[list(o) for o in orbits]
    assert d['representative_cases']==list(range(6))
    outside=parent['outside_directions']
    radicals={x:{v for v in range(256) if all(C.dot(r,v)==0 for r in C.ROWS[x])} for x in outside}
    for g in group.values():
        for x,K in radicals.items():
            assert {A.action(g,z) for z in K}==radicals[A.action(g,x)]
    cover=d['case_cover'];assert len(cover)==18 and {w['source_case'] for w in cover}==set(range(18))
    domain_count=0;recorded=[]
    for w in cover:
        source,target,gi=w['source_case'],w['representative_case'],w['pullback_aut_index']
        assert gi in group and actions[gi][source]==target and target==min(next(o for o in orbits if source in o))
        g=group[gi];src=parent['cases'][source];dst=parent['cases'][target]
        cols=coordinates[gi]
        original=[c+4*a for c,a in zip(src['fixed_R_colors'],src['fixed_extension_bits'])]
        moved=[sum(C.dot(f,c)<<i for i,c in enumerate(cols)) for f in original]
        wanted=[c+4*a for c,a in zip(dst['fixed_R_colors'],dst['fixed_extension_bits'])]
        positions={}
        for t,f in enumerate(moved):positions.setdefault(f,[]).append(t)
        perm=[positions[f].pop(0) for f in wanted]
        assert sorted(perm)==list(range(18))
        for new,old in enumerate(perm):
            source_domain=A.span(src['adapted_factor_domain_bases'][old])
            transported={adapted[pullback(g,unadapted[p])] for p in source_domain}
            assert transported==A.span(dst['adapted_factor_domain_bases'][new])
            domain_count+=1
        for f in set(wanted):
            spans={A.span(dst['adapted_factor_domain_bases'][t]) for t,v in enumerate(wanted) if v==f}
            assert len(spans)==1
        recorded.append(dict(w,first_U_slot_permutation_new_from_source=perm,
                             physical_extra_vector_image=A.action(g,5)))
    report={'status':'INDEPENDENT_ACTUAL_18_TO_6_HISTOGRAM_TRANSPORT_PASSED',
            'data_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'group_aut_indices':list(group),
            'actual_full_tensor_coefficients_checked':3*512,'actual_restriction_coefficients_checked':restricted_cells,
            'joint_histogram_orbits':[list(o) for o in orbits],'explicit_case_cover_witnesses':len(cover),
            'transported_slot_domain_spans_checked':domain_count,'actual_radical_transports_checked':12,
            'witnesses_with_term_permutations':recorded,'solver_jobs_started':0,
            'coverage_Lean_verified':False,'new_rank_claim':None}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='witnesses_with_term_permutations'},indent=2))


if __name__=='__main__':main()
