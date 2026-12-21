"""Independent two-case static radical and complete actual capacity replay."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204'
SOURCE_SHA='3d8f4e1ba50e86b716b949c4f349e2c804257a09d6c8b68cecb0846d99483d4c'
spec=importlib.util.spec_from_file_location('IndependentSparseRows',HERE.parent/'five_low_rank4_obstruction18/independent_audit.py')
F=importlib.util.module_from_spec(spec);spec.loader.exec_module(F);C=F.C
spec=importlib.util.spec_from_file_location('IndependentActual',HERE.parent/'code20_special_quad_hosts18/verify.py')
A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)

def main():
    start=time.monotonic()
    assert C.sha(HERE/'data.json')==DATA_SHA and C.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text())
    cp=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    assert C.sha(cp)==d['canonical_source_sha256']
    code=json.loads(cp.read_text())['canonical_codes'][1];assert code==d['canonical_code']
    q=code['factor_columns'];low={x for x in range(1,256) if sum(C.dot(v,x) for v in q)==6}
    assert len(low)==20
    assert len(d['cases'])==2 and {tuple(v['exceptional_six']) for v in d['cases']}=={(1,4,6,24,26,44),(1,4,44,50,206,208)}
    labels=C.equations([0]*512)[1];assert labels==d['necessary_equation_labels']
    certs=0;counts=[]
    for case in d['cases']:
        e=set(case['exceptional_six']);assert len(e)==6 and e<=low
        assert len(case['slot_domains'])==18
        descriptions=[]
        for t,rec in enumerate(case['slot_domains']):
            active=sorted(x for x in low-e if C.dot(q[t],x))
            assert active==rec['retained_active_inputs'] and rec['slot']==t
            assert C.span(active)==C.span(rec['support_span_basis'])
            dom={b for b in range(256) if all(not C.dot(b,x) for x in active)}
            assert dom==set(rec['domain_elements']) and C.span(rec['domain_basis'])==dom
            assert C.rank(rec['domain_basis'])==len(rec['domain_basis'])
            descriptions.extend({'slot':t,'b':b,'c':c} for b,c in product(rec['domain_basis'],repeat=2))
        assert descriptions==case['domain_matrix_generator_descriptions']
        assert len(descriptions)==(230 if 6 in e else 222)
        tg=[F.elementary(q[v['slot']],v['b'],v['c']) for v in descriptions]
        rows=F.source_rows([v[1] for v in tg]);rhs=[0]*1088
        points=set(case['necessary_rank4_points']);assert len(points)==20 and e<=points and 0 not in points
        extra=case['additional_rank4_certificates']
        assert len(extra)==14 and {v['input'] for v in extra}==points-e
        for rec in extra:
            x=rec['input'];kb=rec['forced_radical_basis'];cc=rec['contraction_zero_certificates']
            assert len(kb)==C.rank(kb)==3 and rec['contraction_rank_upper_bound']==5
            assert len(cc)==24 and {(v['middle_input_basis_index'],v['radical_vector']) for v in cc}==set(product(range(8),kb))
            gm=[F.contraction(v[0],x) for v in tg]
            for cert in cc:
                i=cert['middle_input_basis_index'];w=cert['radical_vector']
                target=sum(C.dot(m[i],w)<<j for j,m in enumerate(gm))
                F.replay(rows,rhs,cert);assert target==cert['coefficient_mask'] and cert['rhs']==0
                certs+=1
        spaces=case['sixteen_source_rank4_three_spaces']
        assert len(spaces)==len({tuple(u) for u in spaces})==16
        for u in spaces:
            assert len(u)==len(set(u))==7 and 0 not in u and set(u)<=points
            assert C.rank(u)==3 and C.span(u)==set(u)|{0}
        counts.append({'exceptional_six':sorted(e),'generators':len(descriptions),'certified_additional_rank4_points':14,'source_three_spaces':16})
    # Build the actual tensor from packed3x3 brackets, independently of the
    # analytic cross-mode helper and the stored tensor array.
    actual=[[[A.tau(A.matrix(1<<i),A.matrix(1<<j),A.matrix(1<<k)) for k in range(8)] for j in range(8)] for i in range(8)]
    assert actual==d['actual_tensor_coefficients']
    flat=sum(actual,[]);packed=sum(v<<n for n,v in enumerate(sum(flat,[])))
    ranks={x:C.rank(F.contraction(packed,x)) for x in range(1,256)}
    assert Counter(ranks.values())==Counter({4:49,6:206})
    r4={x for x in ranks if ranks[x]==4};r6={x for x in ranks if ranks[x]==6}
    assert r4==set(d['actual_rank4_inputs']) and r6==set(d['actual_rank6_inputs'])
    spaces=d['all_actual_rank4_three_spaces']
    assert len(spaces)==len({tuple(u) for u in spaces})==14
    for u in spaces:
        assert len(u)==7 and set(u)<=r4 and C.rank(u)==3 and C.span(u)==set(u)|{0}
    good=d['actual_independent_triple_positive_cover'];bad=d['actual_independent_triple_rank6_obstructions']
    assert len(good)==392 and len(bad)==17906
    seen=set();hist=Counter()
    for rec in good:
        triple=tuple(rec['basis']);assert len(triple)==3 and list(triple)==sorted(triple) and set(triple)<=r4
        assert C.rank(triple)==3 and triple not in seen;seen.add(triple)
        i=rec['actual_three_space_index'];assert 0<=i<14
        assert C.span(triple)==set(spaces[i])|{0};hist[i]+=1
    assert hist==Counter({i:28 for i in range(14)})
    for rec in bad:
        triple=tuple(rec['basis']);assert len(triple)==3 and list(triple)==sorted(triple) and set(triple)<=r4
        assert C.rank(triple)==3 and triple not in seen;seen.add(triple)
        x=rec['rank6_point_in_span'];assert x in C.span(triple) and ranks[x]==6
    independent={t for t in combinations(sorted(r4),3) if C.rank(t)==3}
    assert seen==independent and len(seen)==18298 and certs==672
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'independent_verifier_sha256':C.sha(Path(__file__)),'cases':counts,'static_radical_entry_certificates':certs,
            'actual_tensor_cells_rebuilt':512,'actual_nonzero_contractions_checked':255,'actual_rank4_three_space_capacity':14,
            'complete_independent_triples_checked':len(seen),'positive_basis_triples':len(good),'explicit_rank6_counterwitnesses':len(bad),
            'exceptional_six_all_rank4_required':True,'outside_tight_alone_needs_prior_floor6_composition':True,
            'no_polar_product_or_sem_type_premise':True,'global_rank18_excluded':False,'formal_pending':True,'solver_calls':0,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
