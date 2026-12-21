"""Read-only five-cover and sparse static certificate replay.

No analytic generator, nullspace routine, or solver is imported. Necessary
equations use independent512-entry tensors; cached bit transposition only
speeds up repeated exact row reconstruction.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
from functools import lru_cache
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='12dac784e9d805fdb21fc64bdb577ec4987ee988b9a5868587d498d90cc963c4'
COVER_SHA='a00cbb263e15a4c6c0092792b767dd72e508ebedbc236730da3a38b68cbb5d27'
SOURCE_SHA='ebe574ca2943622c8d40fdae0f91a45c7cbcc6eb839a69fd7bd92526afe44b38'
spec=importlib.util.spec_from_file_location('IndependentTensorArrays',HERE.parent/'code19_tight_domain_obstruction18/independent_audit.py')
C=importlib.util.module_from_spec(spec);spec.loader.exec_module(C)

def xor(xs):
    a=0
    for x in xs:a^=x
    return a
def app(images,x):return xor(v for i,v in enumerate(images) if x>>i&1)
def replay(rows,rhs,cert):
    ids=cert['source_row_indices']
    assert len(ids)==len(set(ids)) and all(0<=i<len(rows) for i in ids)
    assert xor(rows[i] for i in ids)==cert['coefficient_mask']
    assert xor(rhs[i] for i in ids)==cert['rhs']
@lru_cache(None)
def elementary(q,b,c):
    a=C.outer(q,b,c);bits=C.equations(a)[0]
    return sum(v<<i for i,v in enumerate(a)),sum(v<<i for i,v in enumerate(bits))
def source_rows(columns,n=1088):
    rows=[0]*n
    for j,col in enumerate(columns):
        while col:
            bit=col&-col;rows[bit.bit_length()-1]|=1<<j;col^=bit
    return rows
@lru_cache(None)
def contraction(t,x):
    matrix=xor((t>>(64*i))&((1<<64)-1) for i in range(8) if x>>i&1)
    return tuple((matrix>>(8*j))&255 for j in range(8))
def check_radical(rows,rhs,generators,base,record):
    x=record['contraction_input'];k=record['forced_radical_basis']
    assert 0<x<256 and len(k)==C.rank(k)==5
    certs=record['contraction_zero_certificates']
    assert len(certs)==40 and {(r['middle_input_basis_index'],r['radical_vector']) for r in certs}==set(product(range(8),k))
    bm=contraction(base,x);gm=[contraction(g,x) for g in generators]
    for cert in certs:
        i=cert['middle_input_basis_index'];w=cert['radical_vector']
        target=sum(C.dot(m[i],w)<<j for j,m in enumerate(gm))
        replay(rows,rhs,cert)
        assert target==cert['coefficient_mask'] and C.dot(bm[i],w)==cert['rhs']
    return 40

def main():
    started=time.monotonic()
    assert C.sha(HERE/'data.json')==DATA_SHA and C.sha(HERE/'five_cover.json')==COVER_SHA
    assert C.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text())
    path=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    assert C.sha(path)==d['canonical_source_sha256'] and d['five_cover_sha256']==COVER_SHA
    codes=json.loads(path.read_text())['canonical_codes'];assert codes==d['canonical_codes']
    labels=C.equations([0]*512)[1];assert labels==d['necessary_equation_labels']
    cover=json.loads((HERE/'five_cover.json').read_text())['code_five_covers']
    assert len(cover)==len(codes)==2
    counts=Counter();keys=set();low=[]
    for ci,cc in enumerate(cover):
        assert cc['code_index']==ci
        q=codes[ci]['factor_columns'];r=codes[ci]['generator_rows']
        assert len(q)==18 and len(r)==8
        words=[sum(C.dot(a,x)<<j for j,a in enumerate(q)) for x in range(256)]
        assert all(app(r,x)==words[x] for x in range(256))
        y={x for x in range(1,256) if words[x].bit_count()==6};low.append(y)
        assert len(y)==(19 if ci==0 else 20)
        sets=set(combinations(sorted(y),5));maps=cc['five_maps']
        assert len(maps)==len(sets)==(11628 if ci==0 else 15504)
        assert {tuple(m['source_five']) for m in maps}==sets
        reps={tuple(e) for e in cc['representatives']}
        assert len(reps)==len(cc['representatives'])==(200 if ci==0 else 68)
        assert reps<=sets
        for m in maps:
            h=m['input_linear_images'];pi=m['coordinate_permutation']
            assert len(h)==8 and C.rank(h)==8 and sorted(pi)==list(range(18))
            assert tuple(sorted(app(h,x) for x in m['source_five']))==tuple(m['representative_five']) in reps
            # Both sides are linear binary maps; eight identities certify all
            #256 words without relying on any code-automorphism catalogue.
            for x in (1<<i for i in range(8)):
                assert sum((words[x]>>j&1)<<pi[j] for j in range(18))==words[app(h,x)]
                counts['basis_word_transport_identities']+=1
            counts['five_transport_maps']+=1
        keys|={(ci,e) for e in reps}
    assert len(keys)==268 and len(d['cases'])==268
    assert {(v['code_index'],tuple(v['exceptional_five'])) for v in d['cases']}==keys
    statuses=Counter();case_reports=[]
    for cn,case in enumerate(d['cases']):
        ci=case['code_index'];q=codes[ci]['factor_columns'];e=set(case['exceptional_five']);p=xor(q)
        assert p==case['parity_covector'] and p in (62,120)
        wb=case['parity_kernel_basis'];assert C.rank(wb)==len(wb)==7
        assert C.span(wb)=={x for x in range(256) if not C.dot(p,x)}
        assert len(case['slot_domains'])==18
        variables=[];pv=[];pc=[]
        for t,record in enumerate(case['slot_domains']):
            active=sorted(x for x in low[ci]-e if C.dot(q[t],x))
            assert record['slot']==t and active==record['retained_active_inputs']
            assert C.span(active)==C.span(record['support_span_basis'])
            domain={b for b in range(256) if all(not C.dot(b,x) for x in active)}
            assert domain==set(record['domain_elements']) and p in domain
            db=record['domain_basis'];rr=record['quotient_basis']
            assert C.rank(db)==len(db) and C.span(db)==domain
            assert C.rank([p]+rr)==len(rr)+1 and C.span([p]+rr)==domain
            variables.extend({'slot':t,'representative':v} for v in rr)
            for i,j in combinations(range(len(rr)),2):
                b,c=rr[i],rr[j]
                omega=[C.dot(b,w)*C.dot(c,z)^C.dot(c,w)*C.dot(b,z) for w,z in product(wb,repeat=2)]
                pc.append(sum(C.dot(q[t],1<<h)*bit<<(49*h+k) for h in range(8) for k,bit in enumerate(omega)))
                pv.append({'slot':t,'basis_indices':[i,j]})
            counts['slot_domains_rebuilt']+=1
        if case['method']=='DOMAIN_MATRIX_RADICAL':
            assert C.rank(pc)<len(pc)
            descriptions=[{'slot':t,'b':b,'c':c} for t,s in enumerate(case['slot_domains']) for b,c in product(s['domain_basis'],repeat=2)]
            assert descriptions==case['domain_matrix_generator_descriptions']
            tcols=[elementary(q[v['slot']],v['b'],v['c']) for v in descriptions]
            rows=source_rows([v[1] for v in tcols])
            counts['radical_entry_certificates']+=check_radical(rows,[0]*1088,[v[0] for v in tcols],0,case)
            statuses['DOMAIN_MATRIX_RADICAL']+=1
            case_reports.append({'code_index':ci,'exceptional_five':sorted(e),'method':case['method'],'contraction_input':case['contraction_input']})
        else:
            assert case['method']=='POLAR_DIAGONAL_AFFINE'
            assert all(s['retained_active_inputs'] for s in case['slot_domains'])
            pr=source_rows(pc,392)
            assert pr==case['polar_source_rows'] and pv==case['polar_variables']
            assert len(case['polar_injectivity_certificates'])==len(pc)
            for j,cert in enumerate(case['polar_injectivity_certificates']):
                replay(pr,[0]*392,cert);assert cert['coefficient_mask']==1<<j and cert['rhs']==0
                counts['polar_unit_certificates']+=1
            assert variables==case['diagonal_variables']
            dc=[sum(C.dot(q[v['slot']],1<<i)*C.dot(v['representative'],w)<<(7*i+j) for i in range(8) for j,w in enumerate(wb)) for v in variables]
            dr=source_rows(dc,56);assert dr==case['diagonal_source_rows']
            pivots=[];drc=case['diagonal_rref_certificates']
            for cert in drc:
                replay(dr,[0]*56,cert);assert cert['coefficient_mask']>0 and cert['rhs']==0
                pivots.append(cert['coefficient_mask'].bit_length()-1);counts['diagonal_row_certificates']+=1
            assert len(set(pivots))==len(pivots)
            assert all(not(cert['coefficient_mask']>>j&1) for cert,pivot in zip(drc,pivots) for j in pivots if j!=pivot)
            free=sorted(set(range(len(variables)))-set(pivots));assert free==case['diagonal_free_indices']
            kb=case['diagonal_kernel_basis'];assert len(kb)==len(free)
            kernel=C.span(kb);assert len(kernel)==1<<len(free)
            assert {sum((m>>i&1)<<j for j,i in enumerate(free)) for m in kernel}==set(range(1<<len(free)))
            assert all(not C.dot(row,m) for row in dr for m in kernel)
            pats=case['patterns'];assert len(pats)==len(kernel)-1 and {v['diagonal_coefficient_mask'] for v in pats}==kernel-{0}
            for pattern in pats:
                mask=pattern['diagonal_coefficient_mask']
                vv=[xor(v['representative'] for j,v in enumerate(variables) if v['slot']==t and mask>>j&1) for t in range(18)]
                assert vv==pattern['quotient_products']
                base=0;base_equations=0;tg=[];eg=[]
                for t,v in enumerate(vv):
                    assert v in case['slot_domains'][t]['domain_elements'] and v!=p
                    if v:
                        b,eq=elementary(q[t],v,v^p);base^=b;base_equations^=eq
                        b,eq=elementary(q[t],p,v);c,er=elementary(q[t],v,p)
                        tg.append(b^c);eg.append(eq^er)
                    else:
                        for a in case['slot_domains'][t]['quotient_basis']:
                            for b,c in [(p,a),(a,p)]:
                                m,eq=elementary(q[t],b,c);tg.append(m);eg.append(eq)
                        m,eq=elementary(q[t],p,p);tg.append(m);eg.append(eq)
                        counts['relaxed_zero_product_slots']+=1
                rows=source_rows(eg);rhs=[base_equations>>i&1 for i in range(1088)]
                if pattern['status']=='INCONSISTENT':
                    cert=pattern['contradiction_certificate'];replay(rows,rhs,cert)
                    assert cert['coefficient_mask']==0 and cert['rhs']==1
                    statuses['INCONSISTENT']+=1
                else:
                    assert pattern['status']=='CONTRACTION_RADICAL_DIMENSION_FIVE' and pattern['contraction_input']==31
                    counts['radical_entry_certificates']+=check_radical(rows,rhs,tg,base,pattern)
                    statuses['CONTRACTION_RADICAL_DIMENSION_FIVE']+=1
                counts['nonzero_diagonal_patterns']+=1
            statuses['POLAR_DIAGONAL_AFFINE']+=1
            case_reports.append({'code_index':ci,'exceptional_five':sorted(e),'method':case['method'],'diagonal_kernel_dimension':len(free),'patterns':len(pats)})
        if cn%40==0:print(json.dumps({'case':cn,'seconds':round(time.monotonic()-started,3),'patterns':counts['nonzero_diagonal_patterns']}),flush=True)
    assert statuses==Counter({'DOMAIN_MATRIX_RADICAL':6,'POLAR_DIAGONAL_AFFINE':262,'INCONSISTENT':4674,'CONTRACTION_RADICAL_DIMENSION_FIVE':960})
    assert counts['five_transport_maps']==27132 and counts['basis_word_transport_identities']==217056
    assert counts['nonzero_diagonal_patterns']==5634 and counts['radical_entry_certificates']==38640
    report={'status':'PASS','source_data_sha256':DATA_SHA,'five_cover_sha256':COVER_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'independent_verifier_sha256':C.sha(Path(__file__)),'checks':dict(counts),'case_statuses':dict(statuses),'cases':case_reports,
            'scope':'both explicit selected odd code classes require>=6rank4 low6 inputs; conditional only',
            'no_exceptional_type_or_opposite_code_premise':True,'zero_product_slots_relaxed':True,
            'external_gaussian_completeness_assumed':False,'diagonal_kernel_free_coordinate_bijection_checked':True,
            'homogeneous_free_factors_allowed':True,'global_rank18_excluded':False,'formal_composition_pending':True,'solver_calls':0,
            'seconds':round(time.monotonic()-started,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='cases'},indent=2))

if __name__=='__main__':main()
