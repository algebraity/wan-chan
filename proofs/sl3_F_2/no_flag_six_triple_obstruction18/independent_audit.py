"""Independent exact moments, incidence caps and full affine-cube replay."""
from pathlib import Path
from fractions import Fraction
from itertools import combinations, product
from math import comb, ceil
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXPECTED='999b56b41e1da6b018c3050feb334706705f03dfcae90c71410734da3b003cab'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def kraw(n,j,w):
    return sum((-1)**r*comb(w,r)*comb(n-w,j-r)
               for r in range(max(0,j-n+w),min(j,w)+1))


def dot(a,b):return (a&b).bit_count()%2


def span(vectors):
    out={0}
    for v in vectors:out|={x^v for x in list(out)}
    return out


def act(images,x):
    out=0
    for i,v in enumerate(images):
        if x>>i&1:out^=v
    return out


def main():
    start=time.monotonic()
    assert sha(HERE/'data.json')==EXPECTED
    d=json.loads((HERE/'data.json').read_text())
    source=HERE.parent/'residual_triangle_gap18/data.json'
    assert sha(source)==d['source_residual_gap_sha256']
    inherited=json.loads(source.read_text())
    sem=set(inherited['semisimple_points']);flags=set(inherited['flags'])
    eligible=[tuple(p) for p in inherited['eligible_no_flag_planes']]
    mixed={x for e in eligible if sum(y in sem for y in e)==2 for x in e if x not in sem}
    assert len(mixed)==126 and sorted(mixed)==d['excluded_regular_points_with_two_sem_neighbors']
    geom=HERE.parent/'selected_rank4_radical_live18/independent_audit.py'
    spec=importlib.util.spec_from_file_location('IndependentMatrices',geom)
    G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    identity=[[1,0,0],[0,1,0],[0,0,1]]
    order3={x for x in range(1,256) if G.multiply(G.multiply(G.matrix(x),G.matrix(x)),G.matrix(x))==identity}
    assert len(order3)==56 and sorted(order3)==d['order3_points']
    regular=set(map(int,inherited['eligible_vertex_degrees']))-sem
    assert regular-mixed==order3

    core=[tuple(p) for p in inherited['semisimple_cubic_core']]
    distance_six_pairs={tuple(sorted(p)) for e in core for p in combinations(e,2)}
    assert len(core)==28 and len(distance_six_pairs)==84
    classes={h:[r['covector'] for r in inherited['allowed_covectors']
                if r['flag_and_sem_count']==h] for h in (8,12,14)}
    for h,columns in classes.items():
        for q in columns:
            assert sum(dot(q,x) for x in sem)==sum(dot(q,x) for x in flags)==h
            e=sum(dot(q,a)*dot(q,b) for a,b in distance_six_pairs)
            assert e==3*h//2
    cap=[]
    for h in (8,12,14):
        possible=[]
        for m in range(129):
            q,r=divmod(5*m,17)
            balanced=17*q*q+r*(2*q+1)
            lower=max(0,ceil(Fraction(balanced-m*m-4*m,2)))
            assert balanced>=m*m+12*m-74 and lower>=4*m-37
            rec=d['coordinate_pair_bound'][m]
            assert rec=={'m':m,'balanced_square_sum':balanced,'pair_lower':lower}
            if lower<=3*h//2:possible.append(m)
        cap.append(max(possible))
    assert cap==d['column_class_caps']==[12,13,14]
    profile_caps=[sum(a*b for a,b in zip(profile,cap))
                  for profile in inherited['selected_column_class_profiles']]
    assert profile_caps==d['profile_total_incidence_caps']==[222,223,224]
    assert max(v//6 for v in profile_caps)==d['A6_upper']==37

    for w in range(19):
        P=Fraction(-(w-8)*(w-10)*(w-12),48)
        assert P==Fraction(7,32)+Fraction(kraw(18,1,w),8)+Fraction(kraw(18,2,w),32)+Fraction(kraw(18,3,w),64)
        assert P==20-Fraction(89*w,16)+Fraction(9*comb(w,2),8)-Fraction(comb(w,3),8)
    for rec in d['possible_even_enumerators']:
        t=rec['t'];E={int(w):n for w,n in rec['primal'].items()}
        assert t in (0,1)
        assert E=={0:1,6:36+t,8:117-4*t,10:36+6*t,12:66-4*t,14:t}
        assert sum(E.values())==256 and sum(w*n for w,n in E.items())==2304
        B=[Fraction(sum(n*kraw(18,j,w) for w,n in E.items()),256) for j in range(19)]
        assert all(b.denominator==1 and b>=0 for b in B)
        assert list(map(int,B))==rec['dual'] and B[1:4]==[0,0,0] and B[4]==t
    # Conditional moments are counted from independent evaluation products.
    product_counts={}
    for columns in ((1,),(1,2),(1,2,4),(1,2,4,8),(1,2,4,7)):
        product_counts[columns]=sum(all(dot(q,x) for q in columns) for x in range(256))
    assert list(product_counts.values())==[128,64,32,16,32]
    M=[128,128+17*64,17*64+comb(17,2)*32,
       comb(17,2)*32+comb(17,3)*16]
    assert M==d['conditional_moments']==[128,1216,5440,15232]
    for r in (0,1):
        value=20*M[0]-Fraction(89*M[1],16)+Fraction(9*M[2],8)-Fraction(M[3]+16*r,8)
        assert value==12-2*r
    # Check the scalar consequences used for the two remaining distributions.
    assert max(12-2*r+high for r,high in product((0,1),repeat=2))==13<14
    assert max(12-2+high for high in (0,1))==11<12
    assert 12+1>cap[0]
    assert 12-4==8>18-14
    assert sum(ceil(Fraction(6,1<<i)) for i in range(5))==13>12

    q0=d['canonical_class12_covector']
    assert q0==6 and q0 in classes[12]
    canonical={x for x in order3 if not dot(q0,x)}
    assert len(canonical)==24 and sorted(canonical)==d['canonical_order3_annihilator_points']
    four=0;independent=0;hits=0
    for a,b,c,e in combinations(sorted(canonical),4):
        four+=1
        directions=(a^b,a^c,a^e)
        affine_independent=G.rank(directions)==3
        assert affine_independent==bool(a^b^c^e)
        if not affine_independent:continue
        independent+=1
        cube={a^z for z in span(directions)}
        assert len(cube)==8
        if cube<=canonical:hits+=1
    assert four==d['four_subsets_checked']==10626
    assert independent==d['affinely_independent_four_subsets']==10550
    assert hits==d['affine_cube_hits']==0
    assert len(d['class12_covector_transports'])==42
    assert {r['covector'] for r in d['class12_covector_transports']}==set(classes[12])
    transport_evals=0
    for rec in d['class12_covector_transports']:
        images=rec['images'];q=rec['covector']
        assert len(images)==8 and G.rank(images)==8
        assert {act(images,x) for x in order3}==order3
        for x in range(256):
            assert dot(q,x)==dot(q0,act(images,x))
            transport_evals+=1
    report={'status':'PASS','source_data_sha256':EXPECTED,
            'independent_verifier_sha256':sha(Path(__file__)),
            'coordinate_scalar_cases':129,'coordinate_class_caps':cap,'A6_upper':37,
            'exact_even_distributions':2,'exact_krawtchouk_orders_per_distribution':19,
            'conditional_moments':M,'exceptional_quadruple_count':32,
            'excluded_regular_points':126,'remaining_order_three_points':56,
            'six_triple_planes':28,'distance_six_pairs':84,
            'canonical_annihilator_points':24,'all_four_subsets':four,
            'affinely_independent_four_subsets':independent,'affine_cube_hits':hits,
            'class12_transports':42,'covector_transport_evaluations':transport_evals,
            'scope':'minimum6 selected, noflag6, some six-triple excluded',
            'odd_semisimple_anchors_excluded':False,'global_rank18_excluded':False,
            'formal_composition_pending':True,'solver_calls':0,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
