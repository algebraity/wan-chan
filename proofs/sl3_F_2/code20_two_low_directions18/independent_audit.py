"""Independent polarized domains, four coefficient patterns and switch replay."""
from pathlib import Path
from itertools import product
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXPECTED='6e5501763bf68c697b28a9f18e00ae7ebf13704948999b98aaf6965fdd69763d'
core=HERE.parent/'code19_tight_domain_obstruction18/independent_audit.py'
spec=importlib.util.spec_from_file_location('IndependentArrays',core)
C=importlib.util.module_from_spec(spec);spec.loader.exec_module(C)


def xor(values):
    v=0
    for x in values:v^=x
    return v


def main():
    start=time.monotonic()
    assert C.sha(HERE/'data.json')==EXPECTED
    d=json.loads((HERE/'data.json').read_text())
    code=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    points=HERE.parent/'triangle_free_code_point_cover18/data.json'
    oldp=HERE.parent/'code20_tight_domain_obstruction18/data.json'
    assert C.sha(code)==d['source_code_sha256'] and C.sha(points)==d['codepoint_cover_sha256']
    assert C.sha(oldp)==d['inherited_intrinsic_data_sha256']
    old=json.loads(oldp.read_text())
    q=json.loads(code.read_text())['canonical_codes'][1]['factor_columns']
    assert q==d['code_columns'];p=xor(q);assert p==d['parity_covector']==120
    low={y for y in range(1,256) if sum(C.dot(a,y) for a in q)==6}
    assert low==set(d['weight6_inputs']) and len(low)==20
    wb=d['parity_kernel_basis'];W={x for x in range(256) if not C.dot(p,x)}
    assert C.rank(wb)==7 and C.span(wb)==W
    domain_tests={}
    for u,slots in ((1,d['u1_slots']),(4,d['unchanged_u4_slots'])):
        tested=0
        for t,rec in enumerate(slots):
            active=sorted(y for y in low-{u} if C.dot(q[t],y))
            assert active and rec['slot']==t and rec['q']==q[t]
            assert active==rec['retained_active6_inputs']
            H=C.span(active);assert C.span(rec['support_span_basis'])==H
            D={b for b in range(256) if all(not C.dot(b,y) for y in active)}
            assert D==set(rec['domain_elements']) and p in D
            reps=rec['quotient_representatives']
            assert C.span([p]+reps)==D and len(reps)==len(D).bit_length()-2
            if u==4:assert D==set(old['slot_domains'][t]['domain_elements'])
            for b,c in product(D-{0},repeat=2):
                if b==c:continue
                zero=all(C.dot(b,z)*C.dot(c,w)==C.dot(b,w)*C.dot(c,z)
                         for z,w in product(wb,repeat=2))
                assert zero==(p in {b,c,b^c});tested+=1
        domain_tests[u]=tested
    slots=d['u1_slots'];quad=(0,1,3,4)
    assert [len(r['domain_elements']) for r in slots[:6]]==[8,8,32,8,8,32]
    assert all(len(r['domain_elements'])==4 for r in slots[6:])
    assert C.rank(q[:6])==5 and xor(q[t] for t in quad)==0
    wanted=[1<<2,1<<5,(1<<0)|(1<<4),(1<<1)|(1<<4),(1<<3)|(1<<4)]
    for rec,mask in zip(d['enlarged_q_isolators'],wanted):
        assert rec['exceptional_evaluation_mask']==mask
        assert sum(C.dot(q[t],rec['first_input'])<<t for t in range(6))==mask
    def wedge(a,b):
        return sum((C.dot(a,z)*C.dot(b,w)^C.dot(b,z)*C.dot(a,w))<<(7*i+j)
                   for i,z in enumerate(wb) for j,w in enumerate(wb))
    w0,w1=wedge(1,138),wedge(1,134)
    assert w0==d['polar_wedge_0'] and w1==d['polar_wedge_1']
    assert w0 and w1 and len(C.span([w0,w1]))==4
    assert C.span([p,1,138])==set(slots[0]['domain_elements'])
    assert C.span([p,1,134])==set(slots[1]['domain_elements'])

    variables=[{'slot':t,'quotient_index':j,'representative':r}
               for t,s in enumerate(slots) for j,r in enumerate(s['quotient_representatives'])]
    assert variables==d['diagonal_variables'] and len(variables)==28
    columns=[sum(C.dot(q[v['slot']],1<<i)*C.dot(v['representative'],w)<<(7*i+j)
                 for i in range(8) for j,w in enumerate(wb)) for v in variables]
    rows=[sum((g>>i&1)<<j for j,g in enumerate(columns)) for i in range(56)]
    assert rows==d['diagonal_source_rows']
    certs=d['diagonal_row_certificates'];assert len(certs)==26
    pivots=[]
    for cert in certs:
        mask=cert['coefficient_mask'];indices=cert['source_row_indices']
        assert xor(rows[i] for i in indices)==mask and cert['rhs']==0
        assert 0<mask<(1<<28);pivots.append(mask.bit_length()-1)
    assert len(set(pivots))==26
    assert all(not(c['coefficient_mask']>>j&1) for c,k in zip(certs,pivots) for j in pivots if j!=k)
    free=sorted(set(range(28))-set(pivots));assert free==d['diagonal_free_indices'] and len(free)==2
    kernels=d['diagonal_kernel_vectors'];assert len(kernels)==2
    masks=[0,kernels[0],kernels[1],kernels[0]^kernels[1]]
    assert len({sum((m>>i&1)<<j for j,i in enumerate(free)) for m in masks})==4
    patterns=[]
    for mask,rec in zip(masks,d['diagonal_patterns']):
        assert all(not C.dot(r,mask) for r in rows)
        V=[xor(v['representative'] for j,v in enumerate(variables) if v['slot']==t and mask>>j&1)
           for t in range(18)]
        assert mask==rec['coefficient_mask'] and V==rec['quotient_representatives']
        assert sum((v!=0)<<t for t,v in enumerate(V))==rec['nonzero_slot_mask']
        assert all(v in slots[t]['domain_elements'] for t,v in enumerate(V))
        patterns.append(V)
    assert patterns[0]==[0]*18
    assert patterns[1]==[int(t in quad) for t in range(18)]
    assert all(v not in (0,p) for V in patterns[2:] for v in V)
    assert patterns[3]==[v^int(t in quad) for t,v in enumerate(patterns[2])]
    # The common base of the partial pattern cancels as an explicit tensor.
    partial=C.xor_arrays(*[C.outer(q[t],1,1^p) for t in quad])
    assert partial==[0]*512

    contradiction_labels=[]
    for V,case in zip(patterns[2:],d['epsilon_cases']):
        assert V==case['quotient_representatives']
        base=[0]*512;switches=[]
        for qt,v in zip(q,V):
            base=C.xor_arrays(base,C.outer(qt,v,v^p))
            switches.append(C.xor_arrays(C.outer(qt,p,v),C.outer(qt,v,p)))
        rhs,labels=C.equations(base);bits=[C.equations(g)[0] for g in switches]
        erows=[sum(bits[t][j]<<t for t in range(18)) for j in range(len(rhs))]
        assert rhs==case['epsilon_source_rhs'] and erows==case['epsilon_source_rows']
        assert labels==case['epsilon_constraint_labels']
        if case['status']=='INCONSISTENT':
            cert=case['contradiction_certificate'];ids=cert['source_row_indices']
            assert xor(erows[i] for i in ids)==cert['coefficient_mask']==0
            assert xor(rhs[i] for i in ids)==cert['rhs']==1
            assert len(ids)==2
            assert erows[ids[0]]==erows[ids[1]]==3327
            contradiction_labels=[labels[i] for i in ids]
        else:
            assert case['status']=='RANK_TWO'
            eps=C.replay_certificates(erows,rhs,case['epsilon_row_certificates'])
            assert eps==case['epsilon_assignments']
            tensors=[]
            for mask in eps:
                assert all(C.dot(row,mask)==b for row,b in zip(erows,rhs))
                T=C.xor_arrays(base,*[switches[t] for t in range(18) if mask>>t&1])
                assert not any(C.equations(T)[0]);tensors.append(T)
            assert tensors[0]==tensors[1];T=tensors[0]
            encoded=[sum(T[64*i+8*j+k]<<(8*j+k) for j,k in product(range(8),repeat=2)) for i in range(8)]
            assert encoded==case['unique_tensor_rows']==old['unique_alternating_tensor_rows']
            x=case['rank2_input'];assert x==31
            rr=[sum((sum(T[64*i+8*j+k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8))
                for j in range(8)]
            assert rr==case['rank2_rows']==[0,0,0,0,0,192,160,96]
            assert C.rank(rr)==C.rank(case['rank2_row_basis'])==2
            assert set(rr)<=C.span(case['rank2_row_basis'])
    report={'status':'PASS','source_data_sha256':EXPECTED,'independent_verifier_sha256':C.sha(Path(__file__)),
            'retained_domain_pair_tests':domain_tests,'u4_domains_unchanged':True,
            'full_input_isolators':5,'polar_wedges_independent':True,
            'expanded_coefficients':28,'diagonal_static_row_certificates':26,'complete_kernel_patterns':4,
            'partial_pattern_common_base_cells':512,'consistent_switch_certificates':17,
            'inconsistent_switch_certificate_rows':2,'inconsistent_equation_labels':contradiction_labels,
            'rank_two_input':31,'scope':'code20 requires>=2 rank4 low6 inputs',
            'other_families_minimum6_assumed':False,'global_rank18_excluded':False,
            'formal_composition_pending':True,'solver_calls':0,'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
