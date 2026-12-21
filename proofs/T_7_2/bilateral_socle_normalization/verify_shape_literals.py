#!/usr/bin/env python3
"""Independent closed-index specification of the T7 first shape packet."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True


def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def factor(family, slot, bit): return 1+119*family+7*slot+bit
def xor_gate(x, y, z): return [[x,y,-z],[x,-y,z],[-x,y,z],[-x,-y,-z]]
def and_gate(x, y, z): return [[-z,x],[-z,y],[z,-x,-y]]


def comparator(slot):
    x = [factor(0,slot,i) for i in range(6)]
    y = [factor(0,slot+1,i) for i in range(6)]
    z = [12167+9*(slot-2)+i for i in range(9)]
    d5,d4,p3,d3,p2,d2,p1,d1,p0 = z
    clauses = [[-x[5],y[5]]]+xor_gate(x[5],y[5],d5)+[[d5,-x[4],y[4]]]
    for bit,difference,prev,prefix in [(4,d4,-d5,p3),(3,d3,p3,p2),(2,d2,p2,p1),(1,d1,p1,p0)]:
        clauses += xor_gate(x[bit],y[bit],difference)+and_gate(prev,-difference,prefix)
        clauses += [[-prefix,-x[bit-1],y[bit-1]]]
    assert len(clauses) == 38
    return x,y,z,clauses


def satisfied(clauses, values):
    return all(any(values[abs(lit)] == (lit > 0) for lit in clause) for clause in clauses)


def verify(path):
    packet = json.loads(path.read_text())
    assert packet['name'] == 'bilateral_socle_normalization'
    assert (packet['tensor'],packet['dimension'],packet['output_dimension'],packet['field'],packet['rank']) == ('truncated',7,7,2,17)
    assert packet['input_variables'] == 12166 and packet['variables'] == 12292
    expected = []
    for slot,triple in enumerate([(64,1,64),(1,64,64)]):
        for family,mask in enumerate(triple):
            for i in range(7):
                v = factor(family,slot,i)
                expected.append([v if (mask>>i)&1 else -v])
    for slot in range(2,17):
        for family in range(2): expected.append([-factor(family,slot,6)])
    for slot in range(2,17):
        for family in range(2): expected.append([factor(family,slot,i) for i in range(6)])
    for slot in range(2,16): expected.extend(comparator(slot)[3])
    assert packet['clauses'] == expected
    assert len(expected) == 634
    assert set(abs(l) for clause in expected for l in clause if abs(l) > 12166) == set(range(12167,12293))
    # Check every actual slot's literal map, even though the Boolean truth table is shared.
    comparison_cases = 0
    for slot in range(2,16):
        x,y,z,clauses = comparator(slot)
        for a in range(64):
            for b in range(64):
                ds = [bool(((a^b)>>i)&1) for i in [5,4,3,2,1]]
                ps = [not ds[0] and not ds[1]]
                for d in ds[2:]: ps.append(ps[-1] and not d)
                aux = [ds[0],ds[1],ps[0],ds[2],ps[1],ds[3],ps[2],ds[4],ps[3]]
                values = {v:bool((a>>i)&1) for i,v in enumerate(x)}
                values.update({v:bool((b>>i)&1) for i,v in enumerate(y)})
                values.update(dict(zip(z,aux)))
                assert len(values) == 21
                assert satisfied(clauses,values) == (a<=b)
                comparison_cases += 1
    # Exact signed gate relations are exhaustive; hence canonical auxiliaries are forced.
    gate_cases = 0
    for x in [False,True]:
        for y in [False,True]:
            for z in [False,True]:
                values = {1:x,2:y,3:z}
                assert satisfied(xor_gate(1,2,3),values) == (z == (x^y))
                assert satisfied(and_gate(1,2,3),values) == (z == (x and y))
                assert satisfied(and_gate(-1,-2,3),values) == (z == (not x and not y))
                gate_cases += 3
    word_cases = 0
    for slot in range(2,17):
        for family in range(2):
            v = [factor(family,slot,i) for i in range(7)]
            for m in range(128):
                values = {x:bool((m>>i)&1) for i,x in enumerate(v)}
                assert satisfied([[-v[6]],v[:6]],values) == (1<=m<64)
                word_cases += 1
    return {'status':'INDEPENDENT_ALL_SHAPE_LITERALS_PASSED','packet_sha256':sha(path),
            'baseline_variables':12166,'maximum_variable':12292,'fresh_auxiliaries':126,
            'primary_bits':357,'ordered_clauses':634,'literals':sum(map(len,expected)),
            'fixed_prefix_units':42,'tail_top_zero_units':30,'tail_low_nonzero_clauses':30,
            'adjacent_comparators':14,'comparison_pairs_per_comparator':4096,
            'all_literal_comparison_checks':comparison_cases,'exact_gate_truth_cases':gate_cases,
            'tail_word_clause_checks':word_cases,
            'old_auxiliary_literals_used':False,'output_nonzero_clauses':False,
            'scope':'Literal and Boolean extension binding only. Ordinary completeness comes from the separately accepted same-final-formula Lean theorem.'}


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('packet',type=Path)
    a = p.parse_args()
    print(json.dumps(verify(a.packet),indent=2))
