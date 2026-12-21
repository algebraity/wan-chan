"""Read-only two-case radical certificates and complete91 pair intersections."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='cf2804c57e68c849ffed20f457a847120d3b36e6984fd7af5df19a3e7f936332'
SOURCE_SHA='b7047bf20197e553c2cdf4ff4bc6cdb543c2a8af8cd0560cd0a087558d654321'
CAP_SHA='7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204'
spec=importlib.util.spec_from_file_location('IndependentSparseRows',HERE.parent/'five_low_rank4_obstruction18/independent_audit.py')
F=importlib.util.module_from_spec(spec);spec.loader.exec_module(F);C=F.C
def main():
    started=time.monotonic()
    assert C.sha(HERE/'data.json')==DATA_SHA and C.sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text());cp=HERE.parent/'code20_six_exception_three_spaces18/data.json'
    assert C.sha(cp)==CAP_SHA==d['actual_fourteen_space_capacity_sha256']
    cap=json.loads(cp.read_text());assert d['canonical_code']==cap['canonical_code']
    assert d['actual_rank4_three_spaces']==cap['all_actual_rank4_three_spaces']
    q=d['canonical_code']['factor_columns'];low={x for x in range(1,256) if sum(C.dot(v,x) for v in q)==6}
    assert len(low)==20 and C.equations([0]*512)[1]==d['necessary_equation_labels']
    assert len(d['cases'])==2 and {tuple(v['exceptional_six']) for v in d['cases']}=={(1,3,4,6,24,26),(1,3,44,50,206,208)}
    certificates=0;reports=[]
    for case in d['cases']:
        e=set(case['exceptional_six']);assert len(e)==6 and e<=low
        assert len(case['slot_domains'])==18
        desc=[]
        for t,s in enumerate(case['slot_domains']):
            active=sorted(x for x in low-e if C.dot(q[t],x))
            assert s['slot']==t and s['retained_active_inputs']==active
            assert C.span(s['support_span_basis'])==C.span(active)
            dom={c for c in range(256) if all(not C.dot(c,x) for x in active)}
            assert set(s['domain_elements'])==C.span(s['domain_basis'])==dom
            assert C.rank(s['domain_basis'])==len(s['domain_basis'])
            desc.extend({'slot':t,'b':b,'c':c} for b,c in product(s['domain_basis'],repeat=2))
        assert desc==case['domain_matrix_generator_descriptions'] and len(desc)==(252 if 6 in e else 244)
        cols=[F.elementary(q[v['slot']],v['b'],v['c']) for v in desc]
        rows=F.source_rows([v[1] for v in cols]);rhs=[0]*1088
        spaces=case['source_rank4_three_spaces'];assert len(spaces)==2 and spaces[0]!=spaces[1]
        for u in spaces:assert len(u)==len(set(u))==7 and 0 not in u and C.rank(u)==3 and C.span(u)==set(u)|{0}
        intersection=set(spaces[0])&set(spaces[1])
        assert sorted(intersection)==case['source_intersection_nonzero_points']
        assert len(intersection)==3 and C.rank(intersection)==case['source_intersection_dimension']==2
        extra=case['additional_rank4_certificates'];needed=(set(spaces[0])|set(spaces[1]))-e
        assert len(extra)==len(needed)==7 and {v['input'] for v in extra}==needed
        for rec in extra:
            x=rec['input'];kb=rec['forced_radical_basis'];cc=rec['contraction_zero_certificates']
            assert 0<x<256 and len(kb)==C.rank(kb)==3 and rec['contraction_rank_upper_bound']==5
            assert len(cc)==24 and {(v['middle_input_basis_index'],v['radical_vector']) for v in cc}==set(product(range(8),kb))
            matrices=[F.contraction(v[0],x) for v in cols]
            for cert in cc:
                i=cert['middle_input_basis_index'];w=cert['radical_vector']
                target=sum(C.dot(m[i],w)<<j for j,m in enumerate(matrices))
                F.replay(rows,rhs,cert);assert target==cert['coefficient_mask'] and cert['rhs']==0
                certificates+=1
        reports.append({'exceptional_six':sorted(e),'domain_generators':len(desc),'additional_rank4_inputs':7,'source_space_intersection_dimension':2})
    actual=d['actual_rank4_three_spaces'];assert len(actual)==len({tuple(v) for v in actual})==14
    pairs=d['all91_actual_pair_intersection_records']
    assert len(pairs)==91 and {(v['first_actual_space_index'],v['second_actual_space_index']) for v in pairs}==set(combinations(range(14),2))
    hist=Counter()
    for rec in pairs:
        i,j=rec['first_actual_space_index'],rec['second_actual_space_index']
        intersection=set(actual[i])&set(actual[j]);assert len(intersection) in (0,1)
        assert sorted(intersection)==rec['intersection_nonzero_points']
        dimension=C.rank(intersection);assert dimension==rec['intersection_dimension'];hist[dimension]+=1
    assert hist==Counter({1:49,0:42}) and certificates==336
    report={'status':'PASS','source_data_sha256':DATA_SHA,'frozen_generator_sha256':SOURCE_SHA,
            'capacity_data_sha256':CAP_SHA,'independent_verifier_sha256':C.sha(Path(__file__)),'cases':reports,
            'all_domains_rebuilt':36,'static_radical_entry_certificates':certificates,'actual_space_pairs_checked':91,
            'actual_intersection_dimension_histogram':dict(hist),'exceptional_six_all_rank4_required':True,
            'zero_dependent_free_opposite_pairs_allowed':True,'actual_capacity_completeness_inherited_from_independent_review':True,
            'no_sem_type_or_opposite_minimum_distance_premise':True,'global_rank18_excluded':False,'formal_pending':True,
            'solver_calls':0,'seconds':round(time.monotonic()-started,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
