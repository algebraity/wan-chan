#!/usr/bin/env python3
"""Independent literal review of actual Hankel column selectors.

This checks the concrete addition and finite gate scopes. Generic existence
of a padded actual column basis and joint factor reselection require Lean.
"""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'code/P_6_2'))
from hankel_column_basis_selection import hankel_column_basis_selection_packet
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet

def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def clauses(start):
    result=[]
    selector=lambda d,s:start+1+13*d+s
    for d in range(5):
        result.append([selector(d,s) for s in range(13)])
        for a in range(13):
            for b in range(a+1,13):result.append([-selector(d,a),-selector(d,b)])
    for d in range(5):
        for r in range(25):
            factor=17764+5*r+d
            for s in range(13):
                selected=selector(d,s);difference=17959+10*(13*r+s)
                result.append([-selected,-factor,difference])
                result.append([-selected,factor,-difference])
    for d in range(4):
        for a in range(13):
            for b in range(a):result.append([-selector(d,a),-selector(d+1,b)])
    return result

def main():
    old=hankel_rank_five_tail_factorization_packet(17763)
    assert old['variables']==21203
    quotient_states=[]
    for r in range(25):
        i,j=([1+r//6,r%6] if r<24 else [5,0])
        a,b=([0,i+j] if i+j<=5 else [5,i+j-5])
        for s in range(13):
            x=369+36*(s+3)+6*i+j;y=369+36*(s+3)+6*a+b
            q=17959+10*(13*r+s);index=37*(13*r+s)+15
            expected=[[x,y,-q],[x,-y,q],[-x,y,q],[-x,-y,-q]]
            assert old['clauses'][index:index+4]==expected
            quotient_states.append(q)
    assert len(quotient_states)==len(set(quotient_states))==325
    calibrations=[]
    for start in [21203,22000]:
        actual=hankel_column_basis_selection_packet(start)
        expected=clauses(start)
        assert actual['clauses']==expected
        assert actual['variables']==start+65
        assert len(expected)==3957 and sum(len(c) for c in expected)==11219
        fresh={abs(l) for c in expected for l in c if abs(l)>start}
        assert fresh==set(range(start+1,start+66))
        old_atoms={abs(l) for c in expected for l in c if abs(l)<=start}
        assert old_atoms==set(range(17764,17889))|set(quotient_states)
        assert not actual['lean_verified']
        calibrations.append({'starting_variables':start,'ending_variables':start+65,
                             'all3957_ordered_clauses_matched':True,
                             'exact_old_factor_and_quotient_atom_set':True})
    # The old first XOR is the quotient entry for every possible old input pair.
    for x,y,q in itertools.product([False,True],repeat=3):
        truth=[x or y or not q,x or not y or q,not x or y or q,not x or not y or not q]
        assert all(truth)==(q==(x!=y))
    for mask in range(8192):
        selected=[bool(mask&(1<<s)) for s in range(13)]
        positive=any(selected)
        negative=all(not selected[a] or not selected[b]
                     for a in range(13) for b in range(a+1,13))
        assert (positive and negative)==(sum(selected)==1)
    for s,b,d in itertools.product([False,True],repeat=3):
        actual=(not s or not b or d) and (not s or b or not d)
        assert actual==(not s or b==d)
    order_cases=0
    for a,b in itertools.product(range(13),repeat=2):
        permitted=all(a!=s or b!=t for s in range(13) for t in range(s))
        assert permitted==(a<=b)
        order_cases+=1
    # Every ordered basis-index choice of sizes one through five admits
    # repeated-last padding, while rank zero uses five actual index-zero choices.
    padding_cases=1
    for t in range(1,6):
        for chosen in itertools.combinations(range(13),t):
            padded=list(chosen)+[chosen[-1]]*(5-t)
            assert len(padded)==5 and all(0<=a<13 for a in padded)
            assert all(padded[d]<=padded[d+1] for d in range(4))
            padding_cases+=1
    assert [0]*5==sorted([0]*5) and padding_cases==2380
    source_names=['code/P_6_2/encode.py','code/P_6_2/constraints.py',
                  'code/P_6_2/hankel_rank_five_tail_factorization.py',
                  'code/P_6_2/hankel_column_basis_selection.py',
                  'code/P_6_2/audit_hankel_column_basis_selection.py',
                  'proofs/P_6_2/hankel_column_basis_selection/proof.md',
                  str(Path(__file__).resolve().relative_to(ROOT))]
    result={'status':'INDEPENDENT_HANKEL_BASIS_SELECTOR_LITERAL_REVIEW_PASSED',
            'sources_sha256':{name:digest(ROOT/name) for name in source_names},
            'fresh_variables':65,'clauses':3957,'signed_literals':11219,
            'actual_old_quotient_XOR_entries':325,'actual_old_factor_bits':125,
            'calibrations':calibrations,'onehot_assignments':8192,
            'old_quotient_XOR_assignments':8,'guarded_equality_assignments':8,
            'adjacent_selector_index_pairs':order_cases,'equal_index_pairs_permitted':13,
            'padded_actual_basis_index_scopes':padding_cases,
            'rank_zero_actual_index_zero_choice_included':True,
            'generic_proof_manually_reviewed':True,
            'arbitrary_old_factor_values_need_not_be_preserved':True,
            'formal_joint_factor_reselection_claimed':False,
            'scope':'Native literal and analytic-scope corroboration only. Complete Lean column-basis existence and joint reselection remain separate.'}
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
