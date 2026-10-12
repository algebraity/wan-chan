#!/usr/bin/env python3
"""Match every actual ordered binary clause to the full-product circuit.

This is the executable allocation bridge. Mathematical circuit completeness
and full-polynomial semantics require the separately compiled Lean sources.
"""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode

ROOT = Path(__file__).resolve().parents[2]


def audit():
    cnf, factors, gates = encode(6, 16, retain_gates=True)
    first = [[6*s+i+1 for i in range(6)] for s in range(16)]
    second = [[96+6*s+j+1 for j in range(6)] for s in range(16)]
    output = [[192+11*s+k+1 for k in range(11)] for s in range(16)]
    assert factors == [first, second, output]
    assert cnf.primary_variables == 368
    expected, records, cursor = [], [], 369

    def append(a, b, operation):
        nonlocal cursor
        c = cursor
        cursor += 1
        records.append((a,b,c,operation))
        if operation == 'and':
            clauses = [[-c,a],[-c,b],[c,-a,-b]]
        else:
            clauses = [[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]]
        for x,y,z in product((False,True),repeat=3):
            assignment = {a:x,b:y,c:z}
            accepted = all(any(assignment[abs(v)] == (v>0) for v in clause)
                           for clause in clauses)
            assert accepted == (z == (x and y if operation=='and' else x != y))
        expected.extend(clauses)
        return c

    pairs = [[[append(first[s][i],second[s][j],'and') for j in range(6)]
              for i in range(6)] for s in range(16)]
    targets = []
    for i in range(6):
        for j in range(6):
            for k in range(11):
                terms = [append(pairs[s][i][j],output[s][k],'and')
                         for s in range(16)]
                previous = terms[0]
                for term in terms[1:15]:
                    previous = append(previous,term,'xor')
                last, target = terms[15], int(i+j == k)
                clauses = ([[previous,last],[-previous,-last]] if target else
                           [[previous,-last],[-previous,last]])
                for a,b in product((False,True),repeat=2):
                    assignment = {previous:a,last:b}
                    assert all(any(assignment[abs(v)] == (v>0) for v in clause)
                               for clause in clauses) == ((a != b) == bool(target))
                expected.extend(clauses)
                targets.append((i,j,k,target))
    assert records == gates and expected == cnf.clauses
    assert cnf.variables == cursor-1 == 12824
    assert len(cnf.clauses) == 43704
    assert len(gates) == 12456
    assert all(max(a,b)<c for a,b,c,_ in records)
    assert [c for _,_,c,_ in records] == list(range(369,12825))
    assert len(targets)==396 and sum(t for _,_,_,t in targets)==36
    assert all(0<abs(v)<=12824 for clause in expected for v in clause)
    sources = ['code/P_6_2/encode.py','code/P_6_2/audit_encoding.py']
    sources += ['lean/P_6_2/encoding_semantics/' + name + '.lean' for name in
                ['Polynomial','LinearForms','BooleanField','Gates','Parity',
                 'Circuit','ZeroPadding','Complete']]
    return {'status':'PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,
        'primary_variables':368,'variables':12824,'clauses':43704,
        'counts':{'pair_and':576,'term_and':6336,'xor_auxiliary':5544,
                  'final_parity_clauses':792,'coefficient_equations':396},
        'all_ordered_clauses_and_gates_match':True,
        'every_gate_truth_table_checked':True,
        'fresh_disjoint_auxiliaries_in_topological_order':True,
        'cnf_sha256':hashlib.sha256(cnf.dimacs().encode()).hexdigest(),
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest()
                          for p in sources},
        'scope':'Exact executable layout and truth tables; Lean circuit and actual-polynomial completeness are checked separately'}


if __name__ == '__main__':
    print(json.dumps(audit(),indent=2))
