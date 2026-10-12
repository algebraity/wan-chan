#!/usr/bin/env python3
"""Check every literal and the finite subset-cardinality equivalence."""
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from monomial_input_tail_support import monomial_input_tail_support_packet
ROOT = Path(__file__).resolve().parents[2]


def audit():
    checked = 0
    subsets = {lower:list(combinations(range(13),14-lower)) for lower in (4,5)}
    # Check the positive subset clauses by recording their false-variable
    # masks. A violated clause is a subset of the zero positions.
    clause_masks = {lower:[sum(1<<i for i in c) for c in cs] for lower,cs in subsets.items()}
    for lower in (4,5):
        for word in range(1<<13):
            false_positions = ((1<<13)-1)^word
            satisfied = all((false_positions&m)!=m for m in clause_masks[lower])
            assert satisfied == (word.bit_count()>=lower)
            checked += 1
    for start in (13044,15000):
        actual = monomial_input_tail_support_packet(start)
        expected = []
        for offset in (0,96):
            for i in range(6):
                lower = 4 if i in (0,5) else 5
                for c in subsets[lower]:
                    expected.append([offset+6*(s+3)+i+1 for s in c])
        assert actual['clauses'] == expected and actual['variables'] == start
        assert actual['lean_verified'] is False and len(expected) == 6864
        assert sum(map(len,expected)) == 62920
    paths = ['code/P_6_2/constraints.py','code/P_6_2/monomial_input_tail_support.py',
             'code/P_6_2/audit_monomial_input_tail_support.py']
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'clauses':6864,
        'fresh_variables':0,'literals':62920,'tail_positions':list(range(3,16)),
        'tail_coordinate_bounds':[4,5,5,5,5,4],'input_families':2,
        'all_ordered_literals_match':True,'subset_equivalence_assignments_checked':checked,
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Exact executable clauses only; actual point contraction and joint extension require Lean approval'}


if __name__ == '__main__': print(json.dumps(audit(),indent=2))
