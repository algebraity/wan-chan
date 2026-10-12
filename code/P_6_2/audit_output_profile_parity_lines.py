#!/usr/bin/env python3
"""Bind all 748 lines to actual existing DAG and primary atom allocations."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from output_profile import encode_profile
from output_quotient_tail_support import output_quotient_tail_support_packet
from output_profile_parity_lines import full_output_parity_lines_packet, profile_parity_lines_packet

ROOT = Path(__file__).resolve().parents[2]


def allocations(rows, clauses):
    atoms = []
    gate = 0
    for row in rows:
        current = {}
        for mask in range(1, 256):
            low = mask & -mask
            bit = low.bit_length() - 1
            if mask == low:
                current[mask] = row[bit]
            else:
                x, y = current[mask ^ low], row[bit]
                z = -clauses[gate][2]
                assert clauses[gate:gate + 4] == [[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]]
                current[mask] = z
                gate += 4
        atoms.append(current)
    assert gate == 12844
    return atoms


def audit():
    anchors = {1, 73, 146, 170, 219, 255}
    lines = [triple for triple in ((a, b, a ^ b) for a in range(1, 256) for b in range(a + 1, 256))
             if triple[1] < triple[2] and anchors.intersection(triple)]
    assert len(lines) == 748 and lines == sorted(set(lines))
    profile, profile_rows = encode_profile()
    profile_atoms = allocations(profile_rows, profile.clauses)
    _, factors = encode(6, 16)
    old_full = output_quotient_tail_support_packet(14552)
    full_atoms = allocations([factors[2][s][1:9] for s in range(3, 16)], old_full['clauses'])
    for actual, old_atoms, start in [
            (profile_parity_lines_packet(3471), profile_atoms, 3471),
            (profile_parity_lines_packet(4000), profile_atoms, 4000),
            (full_output_parity_lines_packet(21203), full_atoms, 21203),
            (full_output_parity_lines_packet(22000), full_atoms, 22000)]:
        expected = []
        for a, b, c in lines:
            for row in range(13):
                x, y, z = (old_atoms[row][mask] for mask in (a, b, c))
                expected.extend([[x, y, -z], [x, -y, z], [-x, y, z], [-x, -y, -z]])
        assert actual['clauses'] == expected and actual['variables'] == start
        assert len(expected) == 38896 and sum(map(len, expected)) == 116688
        assert actual['lean_verified'] is False
    evaluations = 0
    for a, b, c in lines:
        assert a ^ b == c and 0 < a < b < c < 256
        for word in range(256):
            x, y, z = (bool((word & mask).bit_count() % 2) for mask in (a, b, c))
            assert (x != y) == z
            assert (x or y or not z) and (x or not y or z) and (not x or y or z) and (not x or not y or not z)
            evaluations += 1
    for x, y, z in product((False, True), repeat=3):
        clauses = (x or y or not z) and (x or not y or z) and (not x or y or z) and (not x or not y or not z)
        assert clauses == ((x != y) == z)
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/output_profile.py', 'code/P_6_2/output_quotient_tail_support.py',
               'code/P_6_2/output_profile_parity_lines.py', 'code/P_6_2/audit_output_profile_parity_lines.py']
    return {'status': 'OUTPUT_PARITY_LINES_LITERAL_MAPPING_PASS', 'field': 2,
            'profile_dimension': 8, 'column_count': 13, 'anchors': sorted(anchors),
            'lines': [list(line) for line in lines], 'line_count': 748,
            'fresh_variables': 0, 'clauses': 38896, 'literals': 116688,
            'old_dag_atoms_checked_per_target': 3315, 'all_ordered_literals_match': True,
            'row_word_line_cases_checked': evaluations, 'xor_truth_cases_checked': 8,
            'full_and_standalone_allocations_checked': True,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact existing-atom redundant parity mapping; field/DAG necessity and retained assignment require Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
