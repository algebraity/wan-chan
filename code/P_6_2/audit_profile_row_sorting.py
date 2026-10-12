#!/usr/bin/env python3
"""Exact 8-bit comparator literals and exhaustive unsigned comparison."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys
sys.dont_write_bytecode=True
from profile_row_sorting import profile_row_sorting_packet
ROOT=Path(__file__).resolve().parents[2]


def audit():
    count=0
    for start in (3315,4000):
        actual=profile_row_sorting_packet(start)
        expected=[];cursor=start+1
        for s in range(12):
            x,y=[8*s+i+1 for i in range(8)],[8*(s+1)+i+1 for i in range(8)]
            local_start=len(expected);gates=[]
            expected.append([-x[7],y[7]])
            def xor(a,b):
                nonlocal cursor
                c=cursor;cursor+=1
                expected.extend([[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]])
                gates.append((a,b,c,'xor'));return c
            def conjunction(a,b):
                nonlocal cursor
                c=cursor;cursor+=1
                expected.extend([[-c,a],[-c,b],[c,-a,-b]])
                gates.append((a,b,c,'and'));return c
            prefix=-xor(x[7],y[7])
            for j in range(6,-1,-1):
                expected.append([-prefix,-x[j],y[j]])
                if j:prefix=conjunction(prefix,-xor(x[j],y[j]))
            if s==0:
                for a,b in product(range(256),repeat=2):
                    values={v:bool(a>>i&1) for i,v in enumerate(x)}
                    values.update({v:bool(b>>i&1) for i,v in enumerate(y)})
                    def literal(v):return values[abs(v)]==(v>0)
                    for u,v,w,kind in gates:
                        values[w]=(literal(u)!=literal(v)) if kind=='xor' else (literal(u) and literal(v))
                    satisfied=all(any(literal(v) for v in c) for c in expected[local_start:])
                    assert satisfied==(a<=b);count+=1
        assert actual['clauses']==expected and len(expected)==648
        assert actual['variables']==cursor-1==start+156 and actual['lean_verified'] is False
        assert sum(map(len,expected))==1788
    paths=['code/P_6_2/encode.py','code/P_6_2/profile_row_sorting.py','code/P_6_2/audit_profile_row_sorting.py']
    return {'status':'PROFILE_SORTING_LITERAL_MAPPING_PASS','field':2,
        'dimension':8,'column_count':13,'tensor':'output_weight_profile',
        'fresh_variables':156,'clauses':648,'literals':1788,
        'all_ordered_literals_match':True,'exhaustive_comparisons_checked':count,
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Exact unsigned comparator allocation; row permutation and profile existence preservation require Lean approval'}


if __name__=='__main__':print(json.dumps(audit(),indent=2))
