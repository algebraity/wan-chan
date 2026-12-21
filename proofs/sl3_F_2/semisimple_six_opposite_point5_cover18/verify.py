"""Small exact opposite-weight-five support cover; no solver or source mutation."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
BASE=HERE.parent/'semisimple_six_minimal_live18/data.json'
CODES=HERE.parent/'triangle_free_min6_equivalence18/data.json'
BASE_SHA='8bf99d20b9ca5def1bd485c98751639ce4fec4efb868c1096d65e6ec86742e1f'
CODE_SHA='fa0327009a98e6e26ab543cf4bc5af04c4475cd4727682578ec63c667f0b8fb3'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2


def span(B):
    U={0}
    for b in B:U|={x^b for x in list(U)}
    return U


def rank(B):return (len(span(B))).bit_length()-1


def main():
    start=time.monotonic()
    assert sha(BASE)==BASE_SHA and sha(CODES)==CODE_SHA
    base=json.loads(BASE.read_text());codes=json.loads(CODES.read_text())['canonical_codes']
    cases=[];counts=Counter()
    for case in base['binary_cases']:
        anchor=case['anchor'];ci=anchor['code_index'];s=anchor['code_input']
        Q=codes[ci]['factor_columns'];I=set(case['active_slots']);O=sorted(set(range(18))-I)
        assert I=={t for t,q in enumerate(Q) if dot(q,s)} and len(I)==6
        C5={tuple(c['radical_points']) for c in case['confined_C5_support_candidates']}
        records=[];live_hist=Counter();eligible=[]
        for rec in case['minimal_B12_radical_candidates']:
            U=rec['radical_points'];basis=rec['radical_basis']
            assert len(U)==16 and rank(basis)==4 and span(basis)==set(U) and s in U
            ev=[sum(dot(q,u)<<j for j,u in enumerate(basis)) for q in Q]
            zeros=[t for t in O if ev[t]==0]
            assert all(ev[t] for t in I)
            live=sum(bool(e) for e in ev)
            assert live==rec['selected_live'] and len(zeros)==18-live<=2
            supports=[]
            for H in combinations(O,5):
                restrictions={ev[t] for t in H}-{0}
                # Exact binary rank-one condition, plus the necessary full
                # rank five of this near-tight active selected matrix.
                if len(restrictions)==1 and rank([Q[t] for t in H])==5:
                    line=next(iter(restrictions))
                    supports.append({'active_slots':list(H),'restriction_line':line})
            # An independent grouping count checks the complete five-subset
            # traversal without assuming all five restrictions are nonzero.
            grouped=[]
            for line in sorted(set(ev[t] for t in O)-{0}):
                available=sorted(zeros+[t for t in O if ev[t]==line])
                grouped.extend(H for H in combinations(available,5)
                               if rank([Q[t] for t in H])==5)
            assert {tuple(h['active_slots']) for h in supports}==set(grouped)
            assert len(supports)==len(set(grouped))
            if supports:
                assert tuple(U) not in C5
                eligible.append({'radical_points':U,'radical_basis':basis,'supports':supports})
            records.append({'radical_points':U,'selected_live':live,
                            'selected_zero_slots':zeros,'B5_supports':supports})
            counts['radical_candidates']+=1
            counts['five_slot_subsets_checked']+=len(list(combinations(O,5)))
            counts['B5_supports']+=len(supports)
            live_hist[live]+=1
        assert len(eligible)=={(0,1):0,(0,6):8,(1,1):0,(1,4):6}[ci,s]
        total=sum(len(r['supports']) for r in eligible)
        assert total=={(0,1):0,(0,6):12,(1,1):0,(1,4):6}[ci,s]
        cases.append({'anchor':anchor,'radical_candidates':records,
                      'B5_eligible_radical_candidates':eligible,
                      'B5_candidate_count':len(eligible),'B5_support_count':total,
                      'B5_and_C5_joint_candidates':0,'selected_live_histogram':dict(live_hist),
                      'opposite_B_point_weight_lower':6 if not eligible else 5})
    data={'scope':'selected odd code, sem selected pointweight6, opposite B radical live12',
          'generic_B_point_weight_lower':5,'B_point5_forces_C_radical_live':13,
          'B_point5_forces_C_pointweight':6,'C_point5_forces_B_pointweight_lower':6,
          'cases':cases,'base_data_sha256':BASE_SHA,'code_data_sha256':CODE_SHA,
          'arbitrary_field_scope':'near-tight support and rank argument only',
          'finite_code_claim_over_algebraic_closure':False,'global_rank18_excluded':False,
          'formal_pending':True}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','checks':dict(counts),'eligible_U_counts':[0,8,0,6],
            'B5_support_counts':[0,12,0,6],'B5_and_C5_joint_candidates':0,
            'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'dependency_data_unchanged':sha(BASE)==BASE_SHA and sha(CODES)==CODE_SHA,
            'solver_calls':0,'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
