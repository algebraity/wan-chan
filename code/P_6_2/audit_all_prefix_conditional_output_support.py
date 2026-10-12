#!/usr/bin/env python3
"""Independently audit every ordered conditional-support literal."""
from itertools import combinations
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from output_quotient_tail_support import output_quotient_tail_support_packet
from all_prefix_conditional_output_support import all_prefix_conditional_output_support_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    _, (_, _, output) = encode(6, 16)
    old = output_quotient_tail_support_packet(14552)
    tail_atoms, old_gate = [], 0
    for row in range(13):
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            if mask == low:
                known[mask] = output[row + 3][low.bit_length()]
            else:
                x, y = known[mask ^ low], output[row + 3][low.bit_length()]
                z = -old['clauses'][old_gate][2]
                assert old['clauses'][old_gate:old_gate + 4] == [
                    [x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                known[mask], old_gate = z, old_gate + 4
        tail_atoms.append(known)
    assert old_gate == 12844
    certificate = json.loads((ROOT / 'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json').read_text())
    records = certificate['conditional_bounds']
    keys = [(r['prefix_slot'], r['prefix_evaluation'], r['coordinate_word']) for r in records]
    assert len(records) == 342 and keys == sorted(set(keys))
    for start in (22232, 24000):
        expected, flags, next_variable = [], [], start
        for prefix in range(3):
            known = {}
            for mask in range(1, 256):
                low = mask & -mask
                if mask == low:
                    known[mask] = output[prefix][low.bit_length()]
                else:
                    x, y = known[mask ^ low], output[prefix][low.bit_length()]
                    next_variable += 1
                    z = next_variable
                    expected.extend([[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]])
                    known[mask] = z
            flags.append(known)
        for record in records:
            p, c, q, r = (record[k] for k in
                          ('prefix_slot', 'prefix_evaluation', 'coordinate_word', 'conditional_lower'))
            assert p in range(3) and c in range(2) and q in range(1, 256) and r in range(3, 7)
            guard = flags[p][q] if c == 0 else -flags[p][q]
            for subset in combinations(range(13), 14 - r):
                expected.append([guard] + [tail_atoms[row][q] for row in subset])
        actual = all_prefix_conditional_output_support_packet(start)
        assert actual['clauses'] == expected
        assert actual['variables'] == next_variable == start + 741
        assert actual['lean_verified'] is False
    # Exhaust all prefix words; each DAG state is the exact actual dot product.
    prefix_cases = 0
    for word in range(256):
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            known[mask] = (bool(word & low) if mask == low else
                           known[mask ^ low] != bool(word & low))
            assert known[mask] == bool((word & mask).bit_count() % 2)
            prefix_cases += 1
    cardinal_cases = 0
    for lower in range(3, 7):
        subsets = [sum(1 << i for i in subset)
                   for subset in combinations(range(13), 14 - lower)]
        for word in range(8192):
            satisfied = all(word & subset for subset in subsets)
            assert satisfied == (word.bit_count() >= lower)
            for value in range(2):
                for condition in range(2):
                    disabled = value != condition
                    assert (disabled or satisfied) == (value != condition or word.bit_count() >= lower)
            cardinal_cases += 1
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/output_quotient_tail_support.py', 'code/P_6_2/output_profile_parity_lines.py',
               'code/P_6_2/all_prefix_conditional_output_support.py',
               'code/P_6_2/audit_all_prefix_conditional_output_support.py',
               'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json']
    return {'status': 'ALL_PREFIX_CONDITIONAL_SUPPORT_LITERAL_MAPPING_PASS',
            'fresh_variables': 741, 'clauses': 247377, 'literals': 2397447,
            'conditional_bounds': 342, 'old_dag_atoms_checked': 3315,
            'prefix_dot_product_cases': prefix_cases, 'tail_cardinality_cases': cardinal_cases,
            'all_ordered_literals_match': True, 'ordered_allocations_checked': 2,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact unapproved literal mapping; actual minors and full joint Lean necessity are required separately'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
