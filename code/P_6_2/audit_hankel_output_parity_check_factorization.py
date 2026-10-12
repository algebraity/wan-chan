#!/usr/bin/env python3
"""Bind full output-kernel clauses to the existing coordinate/output bits."""
import hashlib
from itertools import combinations_with_replacement, product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from hankel_output_parity_check_factorization import hankel_output_parity_check_factorization_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    _, (_, _, output) = encode(6, 16)
    calibration = None
    for start in (21268, 23000):
        cursor = start + 1
        expected = []
        gates = []
        for coordinate in range(5):
            for bit in range(8):
                products = []
                local_start = len(expected)
                local_gates = []
                for row in range(13):
                    x, y, z = 17889 + 13 * coordinate + row, output[row + 3][bit + 1], cursor
                    cursor += 1
                    expected.extend([[-z, x], [-z, y], [z, -x, -y]])
                    local_gates.append(('and', x, y, z))
                    products.append(z)
                parity = products[0]
                for right in products[1:12]:
                    z = cursor
                    cursor += 1
                    expected.extend([[parity, right, -z], [parity, -right, z],
                                     [-parity, right, z], [-parity, -right, -z]])
                    local_gates.append(('xor', parity, right, z))
                    parity = z
                expected.extend([[-parity, products[12]], [parity, -products[12]]])
                if coordinate == bit == 0 and start == 21268:
                    calibration = (local_gates, expected[local_start:].copy())
        for coordinate in range(1, 5):
            for row in range(13):
                expected.append([-(21204 + 13 * (coordinate - 1) + row),
                                 -(21204 + 13 * coordinate + row)])
        actual = hankel_output_parity_check_factorization_packet(start)
        assert actual['clauses'] == expected and actual['variables'] == cursor - 1 == start + 960
        assert actual['lean_verified'] is False
    gates, local = calibration
    for word in range(8192):
        values = {17889 + row: bool(word >> row & 1) for row in range(13)}
        values.update({output[row + 3][1]: True for row in range(13)})
        for kind, x, y, z in gates:
            values[z] = (values[x] and values[y]) if kind == 'and' else (values[x] != values[y])
        satisfied = all(any(values[abs(lit)] == (lit > 0) for lit in clause) for clause in local)
        assert satisfied == (word.bit_count() % 2 == 0)
    for x, y, z in product((False, True), repeat=3):
        and_clauses = (not z or x) and (not z or y) and (z or not x or not y)
        assert and_clauses == (z == (x and y))
    strict_count = 0
    for indices in combinations_with_replacement(range(13), 5):
        guards = all(not (indices[d - 1] == row and indices[d] == row)
                     for d in range(1, 5) for row in range(13))
        strict = all(indices[d - 1] < indices[d] for d in range(1, 5))
        assert guards == strict
        strict_count += strict
    assert strict_count == 1287
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/hankel_output_parity_check_factorization.py',
               'code/P_6_2/audit_hankel_output_parity_check_factorization.py']
    return {'status': 'OUTPUT_PARITY_CHECK_FACTOR_LITERAL_MAPPING_PASS',
            'fresh_variables': 960, 'clauses': 3452, 'literals': 9184,
            'coordinate_rows': 5, 'output_coordinates': 8, 'old_tail_count': 13,
            'ordered_allocations_checked': 2, 'parity_word_cases': 8192,
            'local_and_truth_cases': 8, 'sorted_selection_cases': 6188,
            'strict_selection_cases': strict_count, 'all_ordered_literals_match': True,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact unapproved clauses only; joint field factor re-selection and complete Lean verification remain required'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
