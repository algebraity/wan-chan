#!/usr/bin/env python3
"""Independent ordered-literal and exhaustive comparator audit."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from tail_sorting import tail_sorting_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    comparisons = 0
    for start in (12936, 14000):
        actual = tail_sorting_packet(start)
        clauses, gates, cursor = [], [], start + 1
        for s in range(3, 15):
            x = [6*s+i+1 for i in range(6)]
            y = [6*(s+1)+i+1 for i in range(6)]
            local_start = len(clauses)
            clauses.append([-x[5], y[5]])

            def xor(a, b):
                nonlocal cursor
                c = cursor; cursor += 1
                clauses.extend([[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]])
                gates.append((a,b,c,'xor'))
                return c

            def conjunction(a, b):
                nonlocal cursor
                c = cursor; cursor += 1
                clauses.extend([[-c,a],[-c,b],[c,-a,-b]])
                gates.append((a,b,c,'and'))
                return c

            local_gate_start = len(gates)
            prefix = -xor(x[5], y[5])
            for j in range(4,-1,-1):
                clauses.append([-prefix,-x[j],y[j]])
                if j:
                    equal = -xor(x[j],y[j])
                    prefix = conjunction(prefix,equal)
            local = clauses[local_start:]
            for a,b in product(range(64), repeat=2):
                values = {v: bool(a>>i&1) for i,v in enumerate(x)}
                values.update({v: bool(b>>i&1) for i,v in enumerate(y)})
                def literal(v): return values[abs(v)] == (v>0)
                for u,v,w,kind in gates[local_gate_start:]:
                    values[w] = (literal(u) != literal(v)) if kind=='xor' else (literal(u) and literal(v))
                satisfied = all(any(literal(v) for v in c) for c in local)
                assert satisfied == (a<=b), (s,a,b)
                comparisons += 1
        assert actual['clauses'] == clauses
        assert actual['variables'] == cursor-1 == start+108
        assert len(clauses) == 456 and actual['lean_verified'] is False
        assert [g[2] for g in gates] == list(range(start+1,start+109))
    paths = ['code/P_6_2/constraints.py','code/P_6_2/tail_sorting.py',
             'code/P_6_2/audit_tail_sorting.py']
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'clauses':456,
        'fresh_variables':108,'tail_positions':list(range(3,16)),
        'auxiliary_allocation_per_comparator':['d5','d4','p3','d3','p2','d2','p1','d1','p0'],
        'all_ordered_literals_match':True,'exhaustive_comparisons_checked':comparisons,
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Executable comparator semantics only; existence and joint auxiliary extension require separate Lean approval'}


if __name__ == '__main__': print(json.dumps(audit(),indent=2))
