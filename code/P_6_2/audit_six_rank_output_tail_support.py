#!/usr/bin/env python3
"""Audit actual coefficient3/5/7 flags and every positive eight-subset."""
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from six_rank_output_tail_support import six_rank_output_tail_support_packet
ROOT = Path(__file__).resolve().parents[2]


def audit():
    card_checks, parity_checks = 0, 0
    subsets = list(combinations(range(13),8))
    masks = [sum(1<<s for s in c) for c in subsets]
    for word in range(1<<13):
        zeros = ((1<<13)-1)^word
        satisfied = all((zeros&m)!=m for m in masks)
        assert satisfied == (word.bit_count()>=6)
        card_checks += 1
    for start in (14526,16000):
        actual = six_rank_output_tail_support_packet(start)
        clauses, flags, cursor = [], [], start+1
        for s in range(3,16):
            x,y,z = (193+11*s+k for k in (3,5,7))
            a,b = cursor,cursor+1;cursor += 2
            clauses.extend([[x,y,-a],[x,-y,a],[-x,y,a],[-x,-y,-a],
                            [a,z,-b],[a,-z,b],[-a,z,b],[-a,-z,-b]])
            flags.append(b)
            for word in range(1<<11):
                av = bool(word>>3&1) != bool(word>>5&1)
                bv = av != bool(word>>7&1)
                values = {x:bool(word>>3&1),y:bool(word>>5&1),z:bool(word>>7&1),a:av,b:bv}
                assert all(any(values[abs(v)]==(v>0) for v in c) for c in clauses[-8:])
                assert bv == bool((word&168).bit_count()%2)
                parity_checks += 1
        assert len(clauses)==104
        clauses.extend([[flags[s] for s in c] for c in subsets])
        assert actual['clauses']==clauses and len(clauses)==1391
        assert actual['variables']==cursor-1==start+26 and actual['lean_verified'] is False
        assert sum(map(len,clauses))==10608
    paths = ['code/P_6_2/constraints.py','code/P_6_2/six_rank_output_tail_support.py',
             'code/P_6_2/audit_six_rank_output_tail_support.py']
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'clauses':1391,
        'fresh_variables':26,'output_covector_mask':168,'quotient_word':84,
        'tail_minimum':6,'xor_clauses':104,'positive_cardinality_clauses':1287,
        'literals':10608,'all_ordered_literals_match':True,
        'parity_evaluations_checked':parity_checks,
        'subset_equivalence_assignments_checked':card_checks,
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Exact flags and clauses only; actual eight Hankel inverses, tail support and joint extension require Lean approval'}


if __name__ == '__main__': print(json.dumps(audit(),indent=2))
