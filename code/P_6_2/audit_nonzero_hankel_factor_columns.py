#!/usr/bin/env python3
"""Derive every positive literal from the frozen old factor-gate clauses."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet
from nonzero_hankel_factor_columns import nonzero_hankel_factor_columns_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    old = hankel_rank_five_tail_factorization_packet(17763)
    original = old['clauses']
    quotient = [[-original[37 * (13 * row + tail) + 15][2]
                 for row in range(25)] for tail in range(13)]
    left = [[original[37 * 13 * row + 3 * factor][1]
             for row in range(25)] for factor in range(5)]
    assert len({v for column in quotient for v in column}) == 325
    assert len({v for column in left for v in column}) == 125
    for row in range(25):
        for tail in range(13):
            for factor in range(5):
                assert original[37 * (13 * row + tail) + 3 * factor][1] == left[factor][row]
    for start in (21268, 23000):
        actual = nonzero_hankel_factor_columns_packet(start)
        assert actual['clauses'] == quotient + left and actual['variables'] == start
        assert actual['lean_verified'] is False
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/hankel_rank_five_tail_factorization.py',
               'code/P_6_2/nonzero_hankel_factor_columns.py',
               'code/P_6_2/audit_nonzero_hankel_factor_columns.py']
    return {'status': 'NONZERO_HANKEL_COLUMNS_LITERAL_MAPPING_PASS',
            'fresh_variables': 0, 'clauses': 18, 'literals': 450,
            'quotient_columns': 13, 'factor_columns': 5, 'column_height': 25,
            'old_quotient_atoms_bound': 325, 'old_factor_atoms_bound': 125,
            'old_factor_gate_scopes_checked': 1625, 'ordered_allocations_checked': 2,
            'all_ordered_literals_match': True,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact old-state literal mapping; necessity and joint extension require complete Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
