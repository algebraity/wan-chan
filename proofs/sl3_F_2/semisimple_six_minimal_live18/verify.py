"""Complete small canonical radical/support cover; no solver."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def span(B):
    S={0}
    for b in B:S|={x^b for x in list(S)}
    return S


def basis(S):
    B=[];U={0}
    for x in sorted(S):
        if x not in U:B.append(x);U=span(B)
    assert U==set(S);return B


def dot(a,b):return (a&b).bit_count()%2


def ann(B):return {x for x in range(256) if all(not dot(a,x) for a in B)}


def main():
    start=time.monotonic()
    code_path=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    cover_path=HERE.parent/'no_flag_min6_branch18/data.json'
    pair_path=HERE.parent/'radical_live_pairs19/data.json'
    codes=json.loads(code_path.read_text())['canonical_codes']
    anchors=json.loads(cover_path.read_text())['odd_branch_cases']
    pairs=[[p,q] for p,q in product(range(3),repeat=2) if 0<p+q<=2]
    assert pairs==[[0,1],[0,2],[1,0],[1,1],[2,0]]
    records=[]
    for case in anchors:
        ci=case['code_index'];s=case['code_input'];Q=codes[ci]['factor_columns']
        I=[t for t,q in enumerate(Q) if dot(q,s)];assert len(I)==6
        AI=[Q[t] for t in I];rank=len(basis(span(AI)))
        assert rank==(5 if (ci,s)==(1,1) else 6)
        K=ann(AI);kb=basis(K);assert s not in K
        if len(K)==8:spaces={tuple(sorted(span(kb+[s])))}
        else:spaces={tuple(sorted(span(kb+[s,v]))) for v in range(256)
                     if len(span(kb+[s,v]))==16}
        assert len(spaces)==(1 if rank==5 else 31)
        rows=[]
        for U in sorted(spaces):
            assert len(U)==16 and s in U and K<=set(U)
            assert ann(U)<=span(AI)
            live=sum(any(dot(q,y) for y in U) for q in Q)
            rows.append({'radical_basis':basis(U),'radical_points':list(U),'selected_live':live})
        C5=[]
        for omit in I:
            J=[t for t in I if t!=omit];A5=[Q[t] for t in J]
            if len(span(A5))!=32:continue
            differences=[q^A5[0] for q in A5[1:]]
            assert len(span(differences))==16
            U=ann(differences)
            assert len(U)==16 and tuple(sorted(U)) in spaces
            assert all(dot(q,s) for q in A5)
            assert len({tuple(dot(q,w) for w in basis(U)) for q in A5})==1
            live=sum(any(dot(q,y) for y in U) for q in Q)
            C5.append({'omitted_slot':omit,'C_active_support':J,'radical_basis':basis(U),
                       'radical_points':sorted(U),'selected_live':live})
        assert len(C5)==(4 if rank==5 else 6)
        assert len({tuple(r['radical_points']) for r in C5})==(1 if rank==5 else 6)
        if (ci,s)==(0,6):
            assert min(r['selected_live'] for r in rows)==16
            assert Counter(r['selected_live'] for r in C5)==Counter({17:4,18:2})
        else:assert all(r['selected_live']==18 for r in rows)
        records.append({'anchor':case,'active_slots':I,'full_active_selected_rank':rank,
                        'common_active_kernel_basis':kb,'minimal_B12_radical_candidates':rows,
                        'confined_C5_support_candidates':C5,
                        'selected_live_histogram':dict(Counter(r['selected_live'] for r in rows)),
                        'C5_selected_live_histogram':dict(Counter(r['selected_live'] for r in C5))})
    deps=[code_path,cover_path,pair_path,HERE.parent/'minimal_restriction_live18/data.json']
    data={'generic_scope':'sem rank4, selected pointweight6, ordinary18 and restrictionfloor12',
          'active_restriction_rank_pairs':pairs,
          'full_active_rank_pairs':[[4+p,4+q] for p,q in pairs],
          'minimal_live_equivalence':'B_active_restriction_rank0 iff B_global_radical_live12',
          'minimal_live_confined_opposite_point_weights':[5,6],
          'binary_code_scope':'no-flag/min6 oddcode19/20, foursem64anchors',
          'binary_cases':records,'code_claim_over_algebraic_closure':False,
          'new_global_bound':False,'independent_and_formal_review_pending':True,
          'dependency_sha256':{str(p.relative_to(ROOT)):sha(p) for p in deps}}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','four_anchors':4,
            'radical_candidate_counts':[len(r['minimal_B12_radical_candidates']) for r in records],
            'C5_support_counts':[len(r['confined_C5_support_candidates']) for r in records],
            'selected_minimal_branch_live_lower':16,'solver_calls':0,'global18_excluded':False,
            'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
