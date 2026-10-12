#!/usr/bin/env python3
"""Exhaustive output flags, exact bound/cardinality scope and ordered IDs."""
from collections import Counter
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from output_quotient_tail_support import output_quotient_tail_support_packet
ROOT = Path(__file__).resolve().parents[2]
CERTIFICATE = 'proofs/P_6_2/output_quotient_tail_support/certificate.json'


def audit():
    data = json.loads((ROOT/CERTIFICATE).read_text())
    lower = {r['coordinate_word']:r['lower'] for r in data['all_nonzero_quotient_words']}
    assert list(lower)==list(range(1,256))
    assert Counter(lower.values()) == {2:6,3:20,4:81,5:147,6:1}
    subsets = {bound:list(combinations(range(13),14-bound)) for bound in range(2,7)}
    subset_masks = {bound:[sum(1<<s for s in c) for c in cs] for bound,cs in subsets.items()}
    count_checks, parity_checks = 0, 0
    for bound in range(2,7):
        for word in range(1<<13):
            zeros = ((1<<13)-1)^word
            satisfied = all((zeros&m)!=m for m in subset_masks[bound])
            assert satisfied == (word.bit_count()>=bound)
            count_checks += 1
    for start in (14552,18000):
        actual = output_quotient_tail_support_packet(start)
        clauses, rows, cursor = [], [], start+1
        for s in range(3,16):
            flags, gates = {}, []
            for mask in range(1,256):
                selected = [i for i in range(8) if mask>>i&1]
                i = selected[0]
                primary = 193+11*s+i+1
                if len(selected)==1:
                    flags[mask] = primary
                else:
                    a,b,c = flags[mask^(1<<i)],primary,cursor;cursor+=1
                    clauses.extend([[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]])
                    gates.append((a,b,c));flags[mask]=c
            for word in range(256):
                values = {193+11*s+i+1:bool(word>>i&1) for i in range(8)}
                for a,b,c in gates:values[c]=values[a]!=values[b]
                for mask in range(1,256):
                    assert values[flags[mask]]==bool((word&mask).bit_count()%2)
                    parity_checks += 1
            rows.append(flags)
        assert cursor-1==start+3211 and len(clauses)==12844
        for mask in range(1,256):
            for subset in subsets[lower[mask]]:
                clauses.append([rows[s][mask] for s in subset])
        assert actual['clauses']==clauses and len(clauses)==144040
        assert actual['variables']==start+3211 and actual['lean_verified'] is False
        assert sum(map(len,clauses))==1244529
    paths = ['code/P_6_2/constraints.py','code/P_6_2/output_quotient_tail_support.py',
             'code/P_6_2/audit_output_quotient_tail_support.py',CERTIFICATE]
    return {'status':'LITERAL_MAPPING_PASS','field':2,'tensor':'full_polynomial',
        'dimension':6,'output_dimension':11,'rank':16,'fresh_variables':3211,
        'clauses':144040,'xor_clauses':12844,'positive_cardinality_clauses':131196,
        'literals':1244529,'all_ordered_literals_match':True,
        'tail_parity_evaluations_checked':parity_checks,
        'subset_equivalence_assignments_checked':count_checks,
        'bound_profile':dict(sorted(Counter(lower.values()).items())),
        'sources_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in paths},
        'scope':'Exact ordered literals and saved bounds only; actual2040minor inverses, support and joint existence require Lean approval'}


if __name__ == '__main__': print(json.dumps(audit(),indent=2))
