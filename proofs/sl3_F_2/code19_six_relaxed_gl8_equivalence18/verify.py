"""Direct3x3 replay of six positive GL8 equivalence certificates.

This does not discover or verify ordinary rank-one slot decompositions.
No analytic generator, classification theorem, or solver is imported.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
INPUT_SHA='b2657b034dbeaba92ad46db1fbda841fc219b1231751fd1e8253c89438120458'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def xor(xs):
    x=0
    for v in xs:x^=v
    return x
def app(images,x):return xor(v for i,v in enumerate(images) if x>>i&1)
def rank(vs):
    b={}
    for x in vs:
        while x:
            i=x.bit_length()-1
            if i not in b:b[i]=x;break
            x^=b[i]
    return len(b)
def matrix(x):
    b=[x>>i&1 for i in range(8)]
    return [[b[6],b[0],b[1]],[b[2],b[6]^b[7],b[3]],[b[4],b[5],b[7]]]
def mul(a,b):return [[sum(a[i][k]*b[k][j] for k in range(3))&1 for j in range(3)] for i in range(3)]
def tau(a,b,c):
    ab=mul(a,b);ba=mul(b,a);br=[[ab[i][j]^ba[i][j] for j in range(3)] for i in range(3)]
    p=mul(br,c);return sum(p[i][i] for i in range(3))&1
def main():
    started=time.monotonic();assert sha(HERE/'input.json')==INPUT_SHA
    d=json.loads((HERE/'input.json').read_text());q=d['canonical_selected_code19_columns'];e=d['source_exceptional_inputs']
    assert len(q)==18 and rank(q)==8 and e==[6,11,35,36,98,113]
    lows={x for x in range(1,256) if sum(dot(c,x) for c in q)==6};assert len(lows)==19 and set(e)<=lows
    basis=[matrix(1<<i) for i in range(8)]
    actual=[[[tau(a,b,c) for c in basis] for b in basis] for a in basis]
    actual_ranks={};actual_flags=set();actual_sem=set()
    for x in range(1,256):
        rr=[sum((sum((x>>i&1)*actual[i][j][k] for i in range(8))&1)<<k for k in range(8)) for j in range(8)]
        actual_ranks[x]=rank(rr)
        if actual_ranks[x]==4:
            a=matrix(x);a2=mul(a,a)
            if a2==matrix(0):actual_flags.add(x)
            else:assert a2==a;actual_sem.add(x)
    assert Counter(actual_ranks.values())==Counter({4:49,6:206}) and len(actual_flags)==21 and len(actual_sem)==28
    expected=[3585327,3650877,3650863,3460074,2455265,2584935]
    maps=d['explicit_tensor_maps'];assert len(maps)==6 and [v['parameter_mask'] for v in maps]==expected
    reports=[];cellchecks=0;wordchecks=0;all_input_inverse_checks=0
    for rec in maps:
        t=rec['source_tensor_integer'];g=rec['source_to_actual_images'];inv=rec['actual_to_source_images']
        assert 0<t<(1<<512) and len(g)==rank(g)==len(inv)==rank(inv)==8
        for x in range(256):assert app(g,app(inv,x))==app(inv,app(g,x))==x;all_input_inverse_checks+=1
        transformed=[matrix(v) for v in g];entries=[]
        for i,j,k in product(range(8),repeat=3):
            direct=tau(transformed[i],transformed[j],transformed[k]);recorded=t>>(64*i+8*j+k)&1
            assert direct==recorded;entries.append(direct);cellchecks+=1
        assert sum(v<<i for i,v in enumerate(entries))==t
        assert all((t>>(64*i+8*j+k)&1)==(t>>(64*j+8*i+k)&1)==(t>>(64*i+8*k+j)&1) for i,j,k in product(range(8),repeat=3))
        assert all(not(t>>(64*i+8*i+k)&1) for i,k in product(range(8),repeat=2))
        physical_q=[sum(dot(c,inv[i])<<i for i in range(8)) for c in q]
        assert rank(physical_q)==8 and all(physical_q)
        for x,c,p in product(range(256),q,[None]):
            # One source covector at a time; order is preserved jointly.
            index=q.index(c);assert dot(c,x)==dot(physical_q[index],app(g,x));wordchecks+=1
        physical_e=[app(g,x) for x in e]
        assert all(actual_ranks[x]==4 for x in physical_e)
        assert {x for x in lows if actual_ranks[app(g,x)]==4}==set(e)
        flags=[x for x in physical_e if x in actual_flags];sem=[x for x in physical_e if x in actual_sem]
        assert len(flags)==(2 if rec['parameter_mask'] in expected[:4] else 4) and len(flags)+len(sem)==6
        reports.append({'parameter_mask':rec['parameter_mask'],'source_tensor_integer':t,
                        'source_to_actual_images':g,'actual_to_source_images':inv,
                        'coefficient_identity':'S(x,y,z)=tau(g(x),g(y),g(z))','input_map_rank':8,'tensor_coefficient_checks':512,
                        'canonical_first_factor_columns':q,'transported_physical_first_factor_columns':physical_q,
                        'source_exact_rank4_low_inputs':e,'physical_exact_rank4_low_inputs':physical_e,
                        'physical_FLAG_low_inputs':flags,'physical_SEM_low_inputs':sem,
                        'ordinary_rank_one_algorithm_claimed':False})
    assert cellchecks==3072 and wordchecks==27648 and all_input_inverse_checks==1536
    data={'scope':'six explicit symmetric alternating relaxed tensors areGL8equivalenttoactualtau',
          'input_sha256':INPUT_SHA,'actual_trace_tensor_coefficients':actual,'explicit_equivalence_certificates':reports,
          'rank_one_slot_lifting_verified':False,'global_rank_claim':False,'formal_pending':True}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'SIX_EXPLICIT_GL8_EQUIVALENCES_PASS','input_sha256':INPUT_SHA,'data_sha256':sha(HERE/'data.json'),
            'verifier_sha256':sha(Path(__file__)),'tensors':6,'direct3x3_trace_coefficient_checks':cellchecks,
            'full_inverse_input_checks':all_input_inverse_checks,'transported_first_factor_word_checks':wordchecks,
            'FLAG_low_counts':[len(v['physical_FLAG_low_inputs']) for v in reports],'genuine_actual_tensor_relaxation_controls':True,
            'ordinary_rank_one_algorithms_claimed':False,'no_external_classification_used':True,'formal_pending':True,'solver_calls':0,
            'global_rank_claim':False,'seconds':round(time.monotonic()-started,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
