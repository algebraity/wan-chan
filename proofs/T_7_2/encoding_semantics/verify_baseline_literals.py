#!/usr/bin/env python3
"""Independent closed-index reconstruction of the unrestricted T7 baseline."""
import argparse
import hashlib
from itertools import product
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
ROOT=next(p for p in Path(__file__).resolve().parents if (p/'PROCESS.md').is_file())
HERE=Path(__file__).resolve().parent
DIMACS=ROOT/'.work/agent1/T_7_2/baseline/T7_rank17.cnf'
EXPECTED_SHA='d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cnf',type=Path,default=DIMACS)
    args=parser.parse_args()
    assert sha(args.cnf)==EXPECTED_SHA
    text=args.cnf.read_text()
    lines=text.splitlines()
    assert lines[0]=='p cnf 12166 41258'
    actual=[]
    for line in lines[1:]:
        row=list(map(int,line.split()))
        assert row[-1]==0 and all(v!=0 for v in row[:-1])
        actual.append(row[:-1])
    expected=[]
    outputs=[]
    gate_counts={'and':0,'xor':0}
    def check_gate(x,y,z,operation):
        assert 1<=x<z and 1<=y<z and x!=y
        rows=([[-z,x],[-z,y],[z,-x,-y]] if operation=='and' else
              [[x,y,-z],[x,-y,z],[-x,y,z],[-x,-y,-z]])
        for a,b,c in product((False,True),repeat=3):
            assignment={x:a,y:b,z:c}
            accepted=all(any(assignment[abs(lit)]==(lit>0) for lit in row) for row in rows)
            assert accepted==(c==((a and b) if operation=='and' else (a!=b)))
        expected.extend(rows)
        outputs.append(z)
        gate_counts[operation]+=1
    for slot in range(17):
        for i in range(7):
            for j in range(7):
                check_gate(1+7*slot+i,120+7*slot+j,358+49*slot+7*i+j,'and')
    nonzero=0
    for i in range(7):
        for j in range(7):
            for k in range(7):
                equation=49*i+7*j+k
                start=1191+32*equation
                for slot in range(17):
                    check_gate(358+49*slot+7*i+j,239+7*slot+k,start+slot,'and')
                previous=start
                for slot in range(1,16):
                    state=start+16+slot
                    check_gate(previous,start+slot,state,'xor')
                    previous=state
                final=start+16
                target=i+j==k
                nonzero+=int(target)
                rows=([[previous,final],[-previous,-final]] if target else
                      [[previous,-final],[-previous,final]])
                for a,b in product((False,True),repeat=2):
                    assignment={previous:a,final:b}
                    accepted=all(any(assignment[abs(v)]==(v>0) for v in row) for row in rows)
                    assert accepted==((a!=b)==target)
                expected.extend(rows)
    assert outputs==list(range(358,12167))
    assert gate_counts=={'and':6664,'xor':5145}
    assert actual==expected and len(actual)==41258 and nonzero==28
    reproduced='p cnf 12166 41258\n'+''.join(' '.join(map(str,row))+' 0\n' for row in expected)
    assert reproduced==text
    for i in range(7):
        for j in range(7):
            assert sum(int(i+j==k)<<k for k in range(7))==((1<<(i+j))&127)
    paths=[ROOT/'code/T_7_2/encode.py',ROOT/'code/T_7_2/audit_encoding.py',
           ROOT/'code/C_6_2/encode.py',Path(__file__)]
    result={'status':'INDEPENDENT_T7_BASELINE_LITERAL_ALLOCATION_REVIEW_PASSED',
        'dimacs_sha256':EXPECTED_SHA,'dimension':[7,7,7],'rank_slots':17,
        'primary_variables':357,'variables':12166,'clauses':41258,
        'pair_and_gates':833,'triple_and_gates':5831,'xor_states':5145,
        'final_parity_clauses':686,'coefficient_equations':343,
        'nonzero_target_coefficients':28,'independent_input_factors':True,
        'zero_and_repeated_factors_permitted':True,'sorting_or_nonzero_clauses':False,
        'all_ordered_clauses_reconstructed_by_closed_index_formulas':True,
        'all_gate_and_final_parity_truth_cases_checked':True,
        'auxiliaries_exactly_unique_and_topologically_ordered':True,
        'source_sha256':{str(p.relative_to(ROOT)):sha(p) for p in paths},
        'scope':'Independent native executable binding only. Actual ordinary quotient completeness and zero padding require the separately accepted Lean core and root audit. No search result or rank conclusion.'}
    print(json.dumps(result,indent=2))

if __name__=='__main__':
    main()
