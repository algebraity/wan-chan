#!/usr/bin/env python3
"""Exhaustive field parity/cardinality checks and exact ordered literals."""
from collections import Counter
import hashlib
from itertools import combinations
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
from nonzero_input_tail_support import nonzero_input_tail_support_packet
ROOT = Path(__file__).resolve().parents[2]


def audit():
    # Bind the abstract state indices to the exact frozen Lean mask arrays.
    masks_source = ROOT/'lean/P_6_2/all_nonzero_input_tail_support/Masks.lean'
    lean_text = masks_source.read_text()
    def array(name):
        match = re.search(r'def '+name+r'\b[^\n]*:= !\[([^\]]*)\]',lean_text)
        assert match is not None, name
        return [int(x) for x in match.group(1).split(',')]
    nonsingletons = [m for m in range(1,64) if m.bit_count()>1]
    assert array('lowIndex') == [(m&-m).bit_length()-1 for m in range(1,64)]
    assert array('previous') == [0 if m.bit_count()==1 else (m^(m&-m))-1 for m in range(1,64)]
    assert array('nonsingleton') == [m-1 for m in nonsingletons]
    assert array('auxiliaryIndex') == [0 if m.bit_count()==1 else nonsingletons.index(m) for m in range(1,64)]
    subsets = {lower:list(combinations(range(13),14-lower)) for lower in range(3,7)}
    subset_masks = {lower:[sum(1<<s for s in c) for c in cs] for lower,cs in subsets.items()}
    count_checks = 0
    for lower in range(3,7):
        for word in range(1<<13):
            zeros = ((1<<13)-1)^word
            satisfied = all((zeros&c)!=c for c in subset_masks[lower])
            assert satisfied == (word.bit_count()>=lower)
            count_checks += 1
    evaluations_checked = 0
    for start in (13044,16000):
        actual = nonzero_input_tail_support_packet(start)
        expected, evaluated_families = [], []
        cursor = start+1
        for offset in (0,96):
            family = []
            for s in range(3,16):
                evaluations, gates = {}, []
                for mask in range(1,64):
                    selected = [i for i in range(6) if mask>>i&1]
                    i = selected[0]
                    primary = offset+6*s+i+1
                    if len(selected)==1:
                        evaluations[mask] = primary
                    else:
                        a,b,c = evaluations[mask^(1<<i)],primary,cursor
                        cursor += 1
                        expected.extend([[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]])
                        gates.append((a,b,c))
                        evaluations[mask] = c
                for word in range(64):
                    values = {offset+6*s+i+1:bool(word>>i&1) for i in range(6)}
                    for a,b,c in gates:
                        values[c] = values[a] != values[b]
                    for mask in range(1,64):
                        assert values[evaluations[mask]] == bool((word&mask).bit_count()%2)
                        evaluations_checked += 1
                family.append(evaluations)
            evaluated_families.append(family)
        assert cursor-1 == start+1482 and len(expected)==5928
        activities = Counter()
        for mask in range(1,64):
            # Actual dots with selected words(1,32,63).
            contribution = sum((mask&prefix).bit_count()%2 for prefix in (1,32,63))
            activities[contribution] += 1
        assert dict(activities) == {0:7,1:24,2:24,3:8}
        for family in evaluated_families:
            for mask in range(1,64):
                contribution = sum((mask&prefix).bit_count()%2 for prefix in (1,32,63))
                for subset in subsets[6-contribution]:
                    expected.append([family[s][mask] for s in subset])
        assert actual['clauses'] == expected and len(expected)==73242
        assert actual['variables'] == start+1482 and actual['lean_verified'] is False
    paths = ['code/P_6_2/constraints.py','code/P_6_2/nonzero_input_tail_support.py',
        'code/P_6_2/audit_nonzero_input_tail_support.py',
        'lean/P_6_2/all_nonzero_input_tail_support/Masks.lean']
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'fresh_variables':1482,
        'clauses':73242,'xor_clauses':5928,'cardinality_clauses':67314,
        'all_ordered_literals_match':True,'tail_parity_evaluations_checked':evaluations_checked,
        'lean_mask_arrays_match_executable_indices':True,
        'nonsingleton_masks_in_allocation_order':nonsingletons,
        'subset_equivalence_assignments_checked':count_checks,
        'prefix_activity_distribution':dict(sorted(activities.items())),
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Exact numerical emitter and finite Boolean meanings only; actual point support and full joint extension require Lean approval'}


if __name__ == '__main__': print(json.dumps(audit(),indent=2))
