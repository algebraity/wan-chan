#!/usr/bin/env python3
"""Audit exact clauses/auxiliaries and actual evaluation-output shape."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from three_evaluations import three_evaluation_packet
ROOT=Path(__file__).resolve().parents[2]


def audit():
    report=None
    for start in (12824,13000):
        actual=three_evaluation_packet(start)
        expected=[];cursor=start+1
        first=lambda s,i:6*s+i+1
        second=lambda s,i:96+6*s+i+1
        output=lambda s,k:192+11*s+k+1
        for s,mask in enumerate((1,32,63)):
            for family in (first,second):
                for i in range(6):
                    expected.append([family(s,i) if mask>>i&1 else -family(s,i)])
        for s in range(16):
            expected.append([output(s,0) if s==0 else -output(s,0)])
            expected.append([output(s,10) if s==1 else -output(s,10)])
            a=output(s,1)
            for k in range(2,9):
                b,c=output(s,k),cursor;cursor+=1
                expected.extend([[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]])
                a=c
            b=output(s,9)
            expected.extend([[a,b],[-a,-b]] if s<3 else [[a,-b],[-a,b]])
        for family in (first,second):
            for s in range(16):expected.append([family(s,i) for i in range(6)])
        assert actual['clauses']==expected and len(expected)==580
        assert actual['variables']==cursor-1==start+112
        assert actual['input_variables']==start and actual['lean_verified'] is False
        assert set(abs(v) for c in expected for v in c if abs(v)>start)==set(range(start+1,start+113))
    # Exhaust all eleven-bit outputs for each actual slot. The generated
    # shape is precisely evaluation at0,leading degree10,and1 equal to the
    # three Kronecker prefix values; middle XOR alone would not suffice.
    checked=0
    for s in range(16):
        for mask in range(1<<11):
            shape=((mask&1)==int(s==0) and ((mask>>10)&1)==int(s==1)
                   and ((mask>>1)&511).bit_count()%2==int(s<3))
            evaluation=((mask&1)==int(s==0) and ((mask>>10)&1)==int(s==1)
                        and mask.bit_count()%2==int(s==2))
            assert shape==evaluation;checked+=1
    sources=['code/P_6_2/constraints.py','code/P_6_2/three_evaluations.py',
             'code/P_6_2/audit_three_evaluations.py']
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'clauses':580,
        'fresh_variables':112,'prefix_masks':[1,32,63],
        'all_ordered_literals_match':True,'output_evaluation_assignments_checked':checked,
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in sources},
        'scope':'Exact executable generator only; concrete formula existence and joint circuit extension require separate Lean approval'}


if __name__=='__main__':print(json.dumps(audit(),indent=2))
