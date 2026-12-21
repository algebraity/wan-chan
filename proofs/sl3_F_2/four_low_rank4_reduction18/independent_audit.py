"""Read-only quad-cover, polar, diagonal and affine certificate replay.

No analytic generator or Gaussian elimination is imported. Tensor arithmetic
uses independent512-entry arrays; every required inference has a static row
certificate or a directly checked free-coordinate parameterization.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
DATA_SHA='b811d1ddd2b2398076855ee4125f0f591423c171b51c49ce24e8dfa0a216a306'
COVER_SHA='9bcdf842252b516f5fb62f9a38e251587f9b3a9004da2b816c250b7b16c49c39'
SOURCE_SHA='e1da24656cd7a26fe38f78cddd9c5f6b18cc71bbe75912a75df7ac6ccae278be'
core=HERE.parent/'code19_tight_domain_obstruction18/independent_audit.py'
spec=importlib.util.spec_from_file_location('IndependentTensorArrays',core)
C=importlib.util.module_from_spec(spec);spec.loader.exec_module(C)


def xor(values):
    v=0
    for x in values:v^=x
    return v


def apply(images,x):return xor(v for i,v in enumerate(images) if x>>i&1)


def row_replay(rows,rhs,cert):
    ids=cert['source_row_indices']
    assert all(0<=i<len(rows) for i in ids) and len(ids)==len(set(ids))
    assert xor(rows[i] for i in ids)==cert['coefficient_mask']
    assert xor(rhs[i] for i in ids)==cert['rhs']


def contraction(T,x):
    return [sum((sum(T[64*i+8*j+k]*(x>>i&1) for i in range(8))%2)<<k
                for k in range(8)) for j in range(8)]


def main():
    start=time.monotonic()
    assert C.sha(HERE/'data.json')==DATA_SHA
    assert C.sha(HERE/'quad_cover.json')==COVER_SHA
    assert C.sha(HERE/'verify.py')==SOURCE_SHA
    data=json.loads((HERE/'data.json').read_text())
    code_path=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    assert C.sha(code_path)==data['canonical_source_sha256']
    assert data['quad_cover_sha256']==COVER_SHA
    codes=json.loads(code_path.read_text())['canonical_codes']
    assert codes==data['canonical_codes']
    covers=json.loads((HERE/'quad_cover.json').read_text())['code_quad_covers']
    counts=Counter();case_keys=set()
    for ci,cover in enumerate(covers):
        assert cover['code_index']==ci
        code=codes[ci];q=code['factor_columns'];rows=code['generator_rows']
        low={x for x in range(1,256) if sum(C.dot(a,x) for a in q)==6}
        all_quads=set(combinations(sorted(low),4))
        witnesses=cover['quad_maps']
        assert len(witnesses)==len(all_quads)==(3876 if ci==0 else 4845)
        assert {tuple(w['source_quad']) for w in witnesses}==all_quads
        reps={tuple(p) for p in cover['representatives']}
        assert len(reps)==(78 if ci==0 else 35)
        words=[apply(rows,x) for x in range(256)]
        for w in witnesses:
            H=w['input_linear_images'];pi=w['coordinate_permutation']
            assert len(H)==8 and C.rank(H)==8 and sorted(pi)==list(range(18))
            target=tuple(sorted(apply(H,x) for x in w['source_quad']))
            assert target==tuple(w['representative_quad']) in reps
            for x in range(256):
                permuted=sum((words[x]>>j&1)<<pi[j] for j in range(18))
                assert permuted==words[apply(H,x)]
                counts['codeword_transport_identities']+=1
            counts['quad_transport_witnesses']+=1
        case_keys|={(ci,p) for p in reps}
    assert len(case_keys)==113
    unhandled_keys={(r['code_index'],tuple(r['exceptional_quad'])) for r in data['unhandled_cases']}
    assert unhandled_keys=={(1,(1,3,29,225)),(1,(4,6,24,26))}
    handled_keys={(r['code_index'],tuple(r['exceptional_quad'])) for r in data['cases']}
    assert handled_keys==case_keys-unhandled_keys
    assert len(data['unhandled_cases'])==2
    for case in data['unhandled_cases']:
        ci=case['code_index'];q=codes[ci]['factor_columns'];E=set(case['exceptional_quad'])
        low={y for y in range(1,256) if sum(C.dot(a,y) for a in q)==6};p=xor(q)
        assert len(case['slot_domains'])==18
        inactive=[]
        for t,rec in enumerate(case['slot_domains']):
            active=sorted(y for y in low-E if C.dot(q[t],y))
            assert rec['slot']==t and active==rec['retained_active_inputs']
            assert C.span(rec['support_span_basis'])==C.span(active)
            D={b for b in range(256) if all(not C.dot(b,y) for y in active)}
            assert D==set(rec['domain_elements']) and p in D
            assert C.span([p]+rec['quotient_basis'])==D
            assert C.rank([p]+rec['quotient_basis'])==len(rec['quotient_basis'])+1
            if not active:inactive.append(t)
            counts['unhandled_slot_domains']+=1
        assert inactive==([2,5] if E=={1,3,29,225} else [])
    assert len(data['cases'])==111
    status=Counter();case_reports=[]
    for case in data['cases']:
        ci=case['code_index'];q=codes[ci]['factor_columns'];E=set(case['exceptional_quad'])
        low={y for y in range(1,256) if sum(C.dot(a,y) for a in q)==6}
        p=xor(q);assert p==case['parity_covector']
        W={y for y in range(256) if not C.dot(p,y)};wb=case['parity_kernel_basis']
        assert C.rank(wb)==7 and C.span(wb)==W
        variables=[];polar_variables=[];polar_columns=[]
        for t,rec in enumerate(case['slot_domains']):
            active=sorted(y for y in low-E if C.dot(q[t],y))
            assert active and rec['slot']==t and active==rec['retained_active_inputs']
            H=C.span(active);assert C.span(rec['support_span_basis'])==H
            D={b for b in range(256) if all(not C.dot(b,y) for y in active)}
            assert D==set(rec['domain_elements']) and p in D
            reps=rec['quotient_basis']
            assert C.rank([p]+reps)==len(reps)+1 and C.span([p]+reps)==D
            variables.extend({'slot':t,'representative':r} for r in reps)
            for j,k in combinations(range(len(reps)),2):
                a,b=reps[j],reps[k]
                omega=[C.dot(a,z)*C.dot(b,w)^C.dot(b,z)*C.dot(a,w)
                       for z,w in product(wb,repeat=2)]
                col=sum(C.dot(q[t],1<<i)*bit<<(49*i+j0)
                        for i in range(8) for j0,bit in enumerate(omega))
                polar_columns.append(col)
                polar_variables.append({'slot':t,'basis_indices':[j,k]})
        assert polar_variables==case['polar_variables']
        polar_rows=[sum((c>>i&1)<<j for j,c in enumerate(polar_columns)) for i in range(392)]
        assert polar_rows==case['polar_source_rows']
        assert len(case['polar_injectivity_certificates'])==len(polar_columns)
        for j,cert in enumerate(case['polar_injectivity_certificates']):
            row_replay(polar_rows,[0]*392,cert)
            assert cert['coefficient_mask']==1<<j and cert['rhs']==0
            counts['polar_unit_certificates']+=1
        assert variables==case['diagonal_variables']
        columns=[sum(C.dot(q[v['slot']],1<<i)*C.dot(v['representative'],w)<<(7*i+j)
                     for i in range(8) for j,w in enumerate(wb)) for v in variables]
        rows=[sum((c>>i&1)<<j for j,c in enumerate(columns)) for i in range(56)]
        assert rows==case['diagonal_source_rows']
        certs=case['diagonal_rref_certificates'];pivots=[]
        for cert in certs:
            row_replay(rows,[0]*56,cert)
            assert cert['coefficient_mask']>0
            pivots.append(cert['coefficient_mask'].bit_length()-1)
            counts['diagonal_row_certificates']+=1
        assert len(set(pivots))==len(pivots)
        assert all(not(c['coefficient_mask']>>j&1) for c,k in zip(certs,pivots) for j in pivots if j!=k)
        free=sorted(set(range(len(variables)))-set(pivots))
        assert free==case['diagonal_free_indices'] and len(free) in range(1,7)
        K=case['diagonal_kernel_basis'];assert len(K)==len(free)
        kernel=C.span(K);assert len(kernel)==1<<len(free)
        assert len({sum((m>>i&1)<<j for j,i in enumerate(free)) for m in kernel})==len(kernel)
        assert all(not C.dot(row,m) for row in rows for m in kernel)
        assert {r['diagonal_coefficient_mask'] for r in case['patterns']}==kernel-{0}
        assert len(case['patterns'])==len(kernel)-1
        for pattern in case['patterns']:
            mask=pattern['diagonal_coefficient_mask']
            V=[xor(v['representative'] for j,v in enumerate(variables) if v['slot']==t and mask>>j&1)
               for t in range(18)]
            assert V==pattern['quotient_products']
            base=[0]*512;generators=[];descriptions=[]
            for t,v in enumerate(V):
                D=set(case['slot_domains'][t]['domain_elements'])
                assert v in D and v!=p
                if v:
                    base=C.xor_arrays(base,C.outer(q[t],v,v^p))
                    generators.append(C.xor_arrays(C.outer(q[t],p,v),C.outer(q[t],v,p)))
                    descriptions.append({'type':'switch','slot':t,'v':v})
                else:
                    for r in case['slot_domains'][t]['quotient_basis']:
                        generators.extend([C.outer(q[t],p,r),C.outer(q[t],r,p)])
                        descriptions.extend([{'type':'zero_left','slot':t,'v':r},
                                             {'type':'zero_right','slot':t,'v':r}])
                    generators.append(C.outer(q[t],p,p));descriptions.append({'type':'zero_pp','slot':t})
                    # Explicit span coverage for every actual zero-product
                    # independent pair p,d or d,p in this relaxed slot.
                    assert C.span([p]+case['slot_domains'][t]['quotient_basis'])==D
                    counts['relaxed_zero_product_slots']+=1
            assert descriptions==pattern['affine_generator_descriptions']
            rhs,labels=C.equations(base)
            assert labels==data['necessary_equation_labels']
            gb=[C.equations(g)[0] for g in generators]
            arows=[sum(bits[j]<<i for i,bits in enumerate(gb)) for j in range(1088)]
            assert rhs==pattern['necessary_source_rhs'] and arows==pattern['necessary_source_rows']
            if pattern['status']=='INCONSISTENT':
                cert=pattern['contradiction_certificate'];row_replay(arows,rhs,cert)
                assert cert['coefficient_mask']==0 and cert['rhs']==1
                counts['affine_inconsistency_certificates']+=1
            else:
                assert pattern['status']=='RANK_AT_MOST_TWO'
                x=pattern['contraction_input'];assert x==31 and x!=0
                base_rows=contraction(base,x);grows=[contraction(g,x) for g in generators]
                entries=pattern['contraction_entry_certificates'];assert len(entries)==64
                assert {(r['row'],r['column']) for r in entries}==set(product(range(8),repeat=2))
                fixed=[0]*8
                for cert in entries:
                    i,j=cert['row'],cert['column']
                    target=sum((rr[i]>>j&1)<<t for t,rr in enumerate(grows))
                    row_replay(arows,rhs,cert)
                    assert target==cert['coefficient_mask']
                    value=(base_rows[i]>>j&1)^cert['rhs']
                    assert value==cert['fixed_tensor_entry'];fixed[i]|=value<<j
                    counts['fixed_contraction_entry_certificates']+=1
                assert fixed==pattern['contraction_rows']
                rb=pattern['contraction_row_basis'];assert len(rb)<=2
                assert set(fixed)<=C.span(rb) and C.rank(fixed)<=2
                counts['rank_at_most_two_patterns']+=1
            status[pattern['status']]+=1;counts['nonzero_diagonal_patterns']+=1
        case_reports.append({'code_index':ci,'exceptional_quad':sorted(E),
                             'polar_coefficients':len(polar_columns),'diagonal_coefficients':len(variables),
                             'diagonal_kernel_dimension':len(free),'nonzero_patterns':len(kernel)-1})
    assert status==Counter({'INCONSISTENT':553,'RANK_AT_MOST_TWO':282})
    assert counts['nonzero_diagonal_patterns']==835 and counts['fixed_contraction_entry_certificates']==18048
    report={'status':'PASS','source_data_sha256':DATA_SHA,'quad_cover_sha256':COVER_SHA,
            'frozen_generator_sha256':SOURCE_SHA,'independent_verifier_sha256':C.sha(Path(__file__)),
            'checks':dict(counts),'cases':case_reports,'pattern_statuses':dict(status),
            'scope':'code19 requires>=5 rank4 low6; code20 exactly4 reduces to two quad orbits',
            'zero_product_slots_relaxed':True,'external_gaussian_completeness_assumed':False,
            'global_rank18_excluded':False,'formal_composition_pending':True,'solver_calls':0,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
