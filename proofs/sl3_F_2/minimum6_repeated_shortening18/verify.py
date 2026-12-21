"""Complete small residual/lift cover and actual nonflag-plane capacities."""
from collections import Counter
from fractions import Fraction
import hashlib
import importlib.util
import itertools
import json
from math import comb
from pathlib import Path
import subprocess
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
WORK=ROOT/'.work/literature_recovery/minimum6_repeated_shortening18'


def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    result=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


A=module('independent_trace',HERE.parent/'orbit14_two_tight_rank_obstruction/independent_audit.py')
G=module('independent_actual_maps',HERE.parent/'regular_plane_extension13_query/independent_audit.py')


def basis(values,width):
    out=[]
    for x in values:
        if A.rank([*out,x],width)>len(out):
            out.append(x)
    return out


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def physical_matrix(x):
    m=[0]*9
    for i,(r,c) in enumerate([(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]):
        m[3*r+c]=(x>>i)&1
    m[0]=(x>>6)&1;m[8]=(x>>7)&1;m[4]=m[0]^m[8]
    return m


def main():
    started=time.time();WORK.mkdir(parents=True,exist_ok=True)
    reps=[[1,2,3,4,5],[1,2,3,4,8],[1,2,4,7,8],[1,2,4,8,15]]
    transport={}
    linear_maps=0
    for images in itertools.product(range(1,16),repeat=4):
        if A.rank(images,4)!=4:
            continue
        linear_maps+=1
        for typ,rep in enumerate(reps):
            target=tuple(sorted(A.combine(images,x) for x in rep))
            transport.setdefault(target,dict(type=typ,linear_images=list(images)))
    assert linear_maps==20160
    assert set(transport)==set(itertools.combinations(range(1,16),5)) and len(transport)==3003
    orbit_counts=Counter(q['type'] for q in transport.values())
    assert orbit_counts=={0:315,1:1680,2:840,3:168}
    residual=[]
    for typ,missing in enumerate(reps):
        cols=[x for x in range(1,16) if x not in missing]
        words={w for w in range(1024) if A.combine(cols,w)==0}
        assert len(words)==64 and min(w.bit_count() for w in words if w)==3
        triples=sorted(w for w in words if w.bit_count()==3)
        tri_basis=basis(triples,10)
        assert len(tri_basis)==6 and A.span(tri_basis)==words
        assert all(w.bit_count()==3 for w in tri_basis)
        residual.append(dict(type=typ,missing=missing,parity_check_columns=cols,
                             triangle_words=triples,triangle_basis=tri_basis,
                             word_weight_histogram=dict(Counter(w.bit_count() for w in words))))
    assert [len(q['triangle_words']) for q in residual]==[8,9,10,10]
    # Exact even-code polynomial for length16; no optimizer is imported.
    values=[]
    for i in range(17):
        s=16-2*i;k1=s;k2=Fraction(s*s-16,2);k3=Fraction(s*(s*s-46),6)
        p=Fraction(1,2)+Fraction(13,64)*k1+Fraction(1,16)*k2+Fraction(1,64)*k3
        assert p==-Fraction((i-8)*(i-10)*(i-12),48)
        values.append(p)
    assert values[0]==20 and values[6]==1 and all(values[i]<=0 for i in range(8,17,2))
    assert 128*Fraction(1,2)-20==44
    assert 128*sum(comb(16,j) for j in range(4))>2**16

    input_path=WORK/'input.txt';output_path=WORK/'cover.txt';binary=WORK/'audit'
    input_path.write_text(''.join(' '.join(map(str,[q['type'],*q['triangle_basis']]))+'\n' for q in residual))
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'audit.cpp'),'-o',str(binary)],check=True)
    result=subprocess.run([str(binary),str(input_path),str(output_path)],capture_output=True,text=True,check=True)
    reports=[list(map(int,line.split())) for line in result.stdout.splitlines()]
    assert len(reports)==4 and all(r[1]==comb(62,4)==557845 for r in reports)
    covers=[];signatures=Counter()
    for line in output_path.read_text().splitlines():
        typ,a,b,c,d,e,n6,t6=map(int,line.split());forms=[a,b,c,d,e]
        assert forms==sorted(set(forms)) and 0<a<e<=63 and a^b^c^d^e==63
        rows=[63]+[sum(((f>>i)&1)<<j for j,f in enumerate(forms))|(g<<6)
                   for i,g in enumerate(residual[typ]['triangle_basis'])]
        words=A.span(rows)
        assert len(words)==128 and min(w.bit_count() for w in words if w)==6
        assert all(w.bit_count()%2==0 for w in words)
        cols=[sum(((row>>j)&1)<<i for i,row in enumerate(rows)) for j in range(16)]
        assert all(cols) and len(set(cols))==16
        low={w for w in words if w.bit_count()==6}
        pair_count=sum(a^b in low for a,b in itertools.combinations(low,2))
        assert pair_count%3==0 and len(low)==n6 and pair_count//3==t6
        assert n6>=44 and t6>=128
        covers.append(dict(residual_type=typ,ordered_forms=forms,generator_rows=rows,
                           weight6_words=n6,six_triple_planes=t6))
        signatures[(n6,t6)]+=1
    assert covers and all(r[3]==0 or (r[4]>=44 and r[5]>=128) for r in reports)
    assert set(signatures)=={(44,128),(45,136),(48,160)}

    # Actual necessary six-triple planes avoiding flag directions.
    pencil_path=HERE.parent/'pencil_capacity18/data.json'
    pencils=json.loads(pencil_path.read_text())
    expected_planes={tuple(sorted((x,y,x^y))) for x in range(1,256) for y in range(x+1,256)}
    assert len(expected_planes)==len(pencils['pencils'])==10795
    assert {tuple(q['points']) for q in pencils['pencils']}==expected_planes
    assert all(pencils['direction_floors'][x]==A.rank(A.contraction(x)) for x in range(1,256))
    flags={x for x in range(1,256) if A.rank(A.contraction(x))==4
           and A.matrix_product(physical_matrix(x),physical_matrix(x))==[0]*9}
    assert len(flags)==21
    maps=G.actual_automorphisms()
    special={G.action(g,x) for g in maps for x in (27,230,253)}
    assert len(special)==24
    eligible=[q['points'] for q in pencils['pencils'] if q['rank']<=9
              and all(x not in flags and x not in special for x in q['points'])]
    assert len(eligible)==266
    hyperplanes=[]
    for p in range(1,256):
        allowed=[points for points in eligible if all(not A.dot(p,x) for x in points)]
        hyperplanes.append(dict(repeated_covector=p,eligible_nonflag_planes=len(allowed),
                                flag_low6_count_lower=(128-len(allowed)+9)//10))
    histogram=Counter(q['eligible_nonflag_planes'] for q in hyperplanes)
    assert histogram=={28:28,52:56,64:84,70:24,82:42,122:21}
    assert max(histogram)==122<128
    data=dict(scope='Conditional minimum6 repeated factor forces a flag weight6 input; Lean pending',
              missing_representatives=reps,missing_set_transports=[dict(missing=list(k),**v) for k,v in sorted(transport.items())],
              missing_orbit_counts=dict(orbit_counts),residual_codes=residual,
              complete_normalized16_code_cover=covers,enumeration_reports=reports,
              weight6_and_triangle_signatures=[dict(A6=k[0],six_triples=k[1],cases=v) for k,v in sorted(signatures.items())],
              polynomial16_values=[str(p) for p in values],minimum16_weight6=44,
              minimum16_six_triple_planes=128,maximum_planes_through_weight6_input=10,
              eligible_nonflag_physical_planes=eligible,hyperplane_capacities=hyperplanes,
              nonflag_hyperplane_capacity_histogram=dict(histogram),maximum_nonflag_capacity=122,
              source_sha256={str(p.relative_to(ROOT)):sha(p) for p in [pencil_path,HERE/'audit.cpp',
                              HERE.parent/'orbit14_two_tight_rank_obstruction/independent_audit.py',
                              HERE.parent/'regular_plane_extension13_query/independent_audit.py',
                              HERE.parent/'plane65_capacity13_18/data.json',ROOT/'code/verification/sl3.py']},
              inherited_premises=['injective_full_support_minimum6_factor_code','actual_pencil_rank_lower_bounds','plane65_point_weight8'])
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    out=dict(status='PASS',residual_types=4,missing_set_witnesses=3003,
             triangle_spans_dimension=6,four_form_prefixes_per_type=557845,
             normalized16_codes=len(covers),weight6_and_triangle_signatures=data['weight6_and_triangle_signatures'],
             every16_code_even=True,minimum_shortened_weight6=44,minimum_shortened_triangles=128,
             nonflag_hyperplane_capacity_histogram=dict(histogram),maximum_nonflag_hyperplane_capacity=122,
             repeated_family_flag6_forced=True,data_sha256=sha(HERE/'data.json'),verifier_sha256=sha(Path(__file__)),
             seconds=time.time()-started,formalization_pending=True,no_global_rank_claim=True)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
