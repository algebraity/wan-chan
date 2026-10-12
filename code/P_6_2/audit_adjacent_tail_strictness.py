#!/usr/bin/env python3
"""Audit exact reuse of epoch-two p0 and strict unsigned semantics."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from adjacent_tail_strictness import adjacent_tail_strictness_packet
ROOT = Path(__file__).resolve().parents[2]


def audit():
    comparisons = 0
    for start in (13044,14526):
        actual = adjacent_tail_strictness_packet(start)
        expected = []
        for q in range(12):
            p0 = 12945+9*q
            x0 = 6*(q+3)+1
            y0 = 6*(q+4)+1
            expected.extend([[-p0,-x0],[-p0,y0]])
            for a,b in product(range(64),repeat=2):
                high_equal = (a>>1)==(b>>1)
                strict_clauses = ((not high_equal or not bool(a&1)) and
                                  (not high_equal or bool(b&1)))
                assert ((a<=b) and strict_clauses) == (a<b)
                comparisons += 1
        assert actual['clauses'] == expected and actual['variables']==start
        assert len(expected)==24 and actual['lean_verified'] is False
        assert actual['required_sorting_auxiliary_interval']==[12937,13044]
    paths = ['code/P_6_2/constraints.py','code/P_6_2/adjacent_tail_strictness.py',
             'code/P_6_2/audit_adjacent_tail_strictness.py']
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'clauses':24,'fresh_variables':0,
        'all_ordered_literals_match':True,'exhaustive_comparisons_checked':comparisons,
        'required_sorting_auxiliary_interval':[12937,13044],
        'p0_numeric_formula':'12945+9*q for comparator q=0..11',
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Signed clauses, exact old-state IDs and finite strict-order semantics; unconditional tail distinctness and same-assignment extension require Lean approval'}


if __name__ == '__main__': print(json.dumps(audit(),indent=2))
