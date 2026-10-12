#!/usr/bin/env python3
"""Audit both independent primary rows and all thirteen factor columns."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet
from tail_prefix_product_avoidance import tail_prefix_product_avoidance_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    comparisons = 0
    old = hankel_rank_five_tail_factorization_packet(17763)
    for start in (21203, 21268, 23000):
        actual = tail_prefix_product_avoidance_packet(start)
        expected = []
        for s in range(3, 16):
            for mask in (1, 32, 63):
                row = [1 + 6 * s + i for i in range(6)] + [97 + 6 * s + i for i in range(6)]
                clause = [(-v if mask >> (i % 6) & 1 else v) for i, v in enumerate(row)]
                expected.append(clause)
                if s == 3:
                    for a, b in product(range(64), repeat=2):
                        values = {v: bool((a if i < 6 else b) >> (i % 6) & 1)
                                  for i, v in enumerate(row)}
                        satisfied = any(values[abs(v)] == (v > 0) for v in clause)
                        assert satisfied == (a != mask or b != mask)
                        comparisons += 1
        for s in range(13):
            expected.append([17889 + 13 * d + s for d in range(5)])
            # Check each referenced coordinate against the old first-row AND gates.
            offset = 37 * s
            for d in range(5):
                assert old['clauses'][offset + 3 * d + 1][1] == expected[-1][d]
        assert actual['clauses'] == expected and actual['variables'] == start
        assert len(expected) == 52 and sum(map(len, expected)) == 533
        assert actual['lean_verified'] is False
    for word in range(32):
        assert any(bool(word >> d & 1) for d in range(5)) == (word != 0)
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/hankel_rank_five_tail_factorization.py',
               'code/P_6_2/tail_prefix_product_avoidance.py',
               'code/P_6_2/audit_tail_prefix_product_avoidance.py']
    return {'status': 'TAIL_PREFIX_AVOIDANCE_LITERAL_MAPPING_PASS', 'field': 2,
            'tensor': 'full_polynomial', 'dimension': 6, 'output_dimension': 11, 'rank': 16,
            'fresh_variables': 0, 'clauses': 52, 'literals': 533,
            'direct_primary_clauses': 39, 'nonzero_coordinate_clauses': 13,
            'tail_slots': list(range(3, 16)), 'excluded_pair_masks': [1, 32, 63],
            'all_ordered_literals_match': True, 'primary_pattern_cases_checked': comparisons,
            'coordinate_nonzero_cases_checked': 32,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact primary exclusions and old Z-coordinate clauses; joint normalization and classification require complete Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
