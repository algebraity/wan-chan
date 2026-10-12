#!/usr/bin/env python3
"""Exact standalone profile allocation; use only after its Lean projection."""
from itertools import combinations
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode=True
from output_profile import encode_profile
ROOT=Path(__file__).resolve().parents[2]


def audit():
    cnf,rows=encode_profile()
    assert rows==[[8*s+i+1 for i in range(8)] for s in range(13)]
    cert_path='proofs/P_6_2/output_quotient_tail_support/certificate.json'
    cert=json.loads((ROOT/cert_path).read_text())
    lower={r['coordinate_word']:r['lower'] for r in cert['all_nonzero_quotient_words']}
    assert list(lower)==list(range(1,256))
    expected,flags,cursor=[],[],105
    for s in range(13):
        row={}
        for mask in range(1,256):
            i=next(i for i in range(8) if mask>>i&1)
            b=8*s+i+1
            if mask==1<<i:row[mask]=b
            else:
                a,c=row[mask^(1<<i)],cursor;cursor+=1
                expected.extend([[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]])
                row[mask]=c
        flags.append(row)
    assert cursor==3316 and len(expected)==12844
    for mask in range(1,256):
        for subset in combinations(range(13),14-lower[mask]):
            expected.append([flags[s][mask] for s in subset])
    assert cnf.clauses==expected and len(expected)==144040 and cnf.variables==3315
    assert sum(map(len,expected))==1244529
    paths=['code/P_6_2/encode.py','code/P_6_2/output_profile.py',
        'code/P_6_2/output_quotient_tail_support.py','code/P_6_2/audit_output_profile.py',cert_path]
    return {'status':'PROFILE_LITERAL_MAPPING_PASS','coordinate_dimension':8,
        'column_count':13,'primary_variables':104,'evaluation_variables':3211,
        'variables':3315,'clauses':144040,'literals':1244529,
        'cnf_sha256':hashlib.sha256(cnf.dimacs().encode()).hexdigest(),
        'all_ordered_literals_match':True,
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Necessary output-code instance only; no converse tensor reconstruction or rank conclusion'}


if __name__=='__main__':print(json.dumps(audit(),indent=2))
