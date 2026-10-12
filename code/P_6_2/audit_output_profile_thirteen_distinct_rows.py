#!/usr/bin/env python3
"""Check unchanged old comparator/primary IDs and the proposed strict guards."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from encode import encode
from output_profile import encode_profile
from profile_row_sorting import profile_row_sorting_packet
from output_profile_thirteen_distinct_rows import (
    sorted_profile_thirteen_distinct_rows_packet, full_output_nonzero_rows_packet)

ROOT = Path(__file__).resolve().parents[2]


def audit():
    baseline, rows = encode_profile()
    old = profile_row_sorting_packet(baseline.variables)
    high_equal = []
    for row in range(12):
        last = old['clauses'][54 * row + 53]
        assert last[1:] == [-rows[row][0], rows[row + 1][0]]
        high_equal.append(-last[0])
    expected = [row.copy() for row in rows]
    for row in range(12):
        expected.extend([[-high_equal[row], -rows[row][0]],
                         [-high_equal[row], rows[row + 1][0]]])
    for start in (3471, 4000):
        actual = sorted_profile_thirteen_distinct_rows_packet(start)
        assert actual['variables'] == start and actual['clauses'] == expected
        assert actual['lean_verified'] is False
    for x, y in product(range(256), repeat=2):
        high = (x >> 1) == (y >> 1)
        guards = (not high or not (x & 1)) and (not high or bool(y & 1))
        assert ((x <= y) and guards) == (x < y)
    for word in range(256):
        assert any(bool(word >> bit & 1) for bit in range(8)) == (word != 0)
    _, (_, _, output) = encode(6, 16)
    full = [output[s][1:9] for s in range(3, 16)]
    for start in (17763, 21268):
        actual = full_output_nonzero_rows_packet(start)
        assert actual['variables'] == start and actual['clauses'] == full
        assert actual['lean_verified'] is False
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/profile_row_sorting.py', 'code/P_6_2/output_profile.py',
               'code/P_6_2/output_profile_thirteen_distinct_rows.py',
               'code/P_6_2/audit_output_profile_thirteen_distinct_rows.py']
    return {'status': 'THIRTEEN_PROFILE_ROWS_LITERAL_MAPPING_PASS',
            'profile_fresh_variables': 0, 'profile_clauses': 37, 'profile_literals': 152,
            'full_fresh_variables': 0, 'full_clauses': 13, 'full_literals': 104,
            'old_high_equal_flags': high_equal, 'exhaustive_comparison_cases': 65536,
            'nonzero_word_cases': 256, 'all_ordered_literals_match': True,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Unapproved numeric consequences only; generic coding theorem and joint Lean extension remain required'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
