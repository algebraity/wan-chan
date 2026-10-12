#!/usr/bin/env python3
"""Audit old comparison states, exact equality gates and all index triples."""
import hashlib
from itertools import combinations, product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from output_profile_distinct_rows import output_profile_distinct_rows_packet
from profile_row_sorting import profile_row_sorting_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    comparisons = 0
    old = profile_row_sorting_packet(3315)
    for start in (3471, 4000):
        actual = output_profile_distinct_rows_packet(start)
        cursor = start + 1
        expected, equality = [], []
        for s in range(12):
            x, y = 8 * s + 1, 8 * (s + 1) + 1
            prefix = 3328 + 13 * s
            difference, equal = cursor, cursor + 1
            cursor += 2
            expected.extend([[x, y, -difference], [x, -y, difference],
                             [-x, y, difference], [-x, -y, -difference],
                             [-equal, prefix], [-equal, -difference], [equal, -prefix, difference]])
            equality.append(equal)
            # In each 54-clause old block, the final ordering clause uses p0.
            assert old['clauses'][54 * s + 53] == [-prefix, -x, y]
            assert old['clauses'][54 * s + 50:54 * s + 53] == [
                [-prefix, 3326 + 13 * s], [-prefix, -(3327 + 13 * s)],
                [prefix, -(3326 + 13 * s), 3327 + 13 * s]]
            if s == 0:
                for a, b in product(range(256), repeat=2):
                    values = {x: bool(a & 1), y: bool(b & 1), prefix: (a >> 1) == (b >> 1)}
                    values[difference] = values[x] != values[y]
                    values[equal] = values[prefix] and not values[difference]
                    assert values[equal] == (a == b)
                    assert all(any(values[abs(v)] == (v > 0) for v in c) for c in expected)
                    comparisons += 1
        cardinal = [[-v for v in subset] for subset in combinations(equality, 3)]
        expected.extend(cardinal)
        assert len(cardinal) == 220 and actual['clauses'] == expected
        assert actual['variables'] == cursor - 1 == start + 24
        assert len(expected) == 304 and sum(map(len, expected)) == 888
        assert actual['lean_verified'] is False
    cardinal_cases = 0
    for bits in product((False, True), repeat=12):
        values = dict(zip(equality, bits))
        satisfied = all(any(not values[-v] for v in clause) for clause in cardinal)
        assert satisfied == (sum(bits) <= 2)
        cardinal_cases += 1
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/profile_row_sorting.py',
               'code/P_6_2/output_profile_distinct_rows.py',
               'code/P_6_2/audit_output_profile_distinct_rows.py']
    return {'status': 'PROFILE_DISTINCTNESS_LITERAL_MAPPING_PASS', 'field': 2,
            'tensor': 'output_weight_profile', 'dimension': 8, 'column_count': 13,
            'fresh_variables': 24, 'clauses': 304, 'literals': 888,
            'old_high_equality_identifiers': [3328 + 13 * s for s in range(12)],
            'all_ordered_literals_match': True, 'equality_cases_checked': comparisons,
            'cardinality_cases_checked': cardinal_cases,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact equality and cardinality extension; distinctness necessity requires complete Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
