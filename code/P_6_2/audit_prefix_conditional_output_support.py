#!/usr/bin/env python3
"""Bind the four new prefix XORs and all old guarded tail-cardinality flags."""
import hashlib
from itertools import combinations, product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from output_quotient_tail_support import output_quotient_tail_support_packet
from prefix_conditional_output_support import prefix_conditional_output_support_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    _, (_, _, output) = encode(6, 16)
    old = output_quotient_tail_support_packet(14552)
    atoms = []
    gate = 0
    for row in range(13):
        known = {}
        for mask in range(1, 256):
            low = mask & -mask
            if mask == low:
                known[mask] = output[row + 3][low.bit_length()]
            else:
                x, y, z = known[mask ^ low], output[row + 3][low.bit_length()], -old['clauses'][gate][2]
                assert old['clauses'][gate:gate + 4] == [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                known[mask] = z
                gate += 4
        atoms.append(known)
    assert gate == 12844
    for start in (21268, 23000):
        expected = []
        def xor(x, y, z):
            expected.extend([[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]])
        first = output[0]
        xor(first[5], first[6], start + 1)
        xor(first[4], first[7], start + 2)
        xor(start + 2, first[5], start + 3)
        xor(start + 2, first[6], start + 4)
        for mask, bound, flag in ((48, 5, start + 1), (88, 4, start + 3), (104, 4, start + 4)):
            for subset in combinations(range(13), 14 - bound):
                expected.append([flag, *(atoms[row][mask] for row in subset)])
        actual = prefix_conditional_output_support_packet(start)
        assert actual['clauses'] == expected and actual['variables'] == start + 4
        assert actual['lean_verified'] is False
    for b4, b5, b6, b7 in product((False, True), repeat=4):
        g48, shared = b5 != b6, b4 != b7
        g88, g104 = shared != b5, shared != b6
        assert (g48 != g88) == g104
    cardinal_cases = 0
    for bound in (4, 5):
        subsets = list(combinations(range(13), 14 - bound))
        for word in range(8192):
            active = word.bit_count()
            # A false guard leaves the exact existing subset encoding.
            satisfied = all(any(word >> row & 1 for row in subset) for subset in subsets)
            assert satisfied == (active >= bound)
            cardinal_cases += 1
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/output_quotient_tail_support.py', 'code/P_6_2/output_profile_parity_lines.py',
               'code/P_6_2/prefix_conditional_output_support.py',
               'code/P_6_2/audit_prefix_conditional_output_support.py']
    return {'status': 'PREFIX_CONDITIONAL_OUTPUT_SUPPORT_LITERAL_MAPPING_PASS',
            'fresh_variables': 4, 'clauses': 1303, 'literals': 13490,
            'guard_masks': [48, 88, 104], 'stronger_bounds_if_guard_false': [5, 4, 4],
            'old_dag_atoms_checked': 3315, 'prefix_primary_degrees': [4, 5, 6, 7],
            'prefix_truth_cases': 16, 'tail_cardinality_cases': cardinal_cases,
            'all_ordered_literals_match': True, 'ordered_allocations_checked': 2,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact unapproved literal mapping; actual contraction minors and complete joint Lean necessity remain required'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
