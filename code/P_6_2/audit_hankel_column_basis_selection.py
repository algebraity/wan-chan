#!/usr/bin/env python3
"""Audit existing factor/difference atoms and exact column selection clauses."""
import hashlib
from itertools import combinations, product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from hankel_column_basis_selection import hankel_column_basis_selection_packet
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    old = hankel_rank_five_tail_factorization_packet(17763)
    assert old['variables'] == 21203
    # Every old entry emits five ANDs (15 clauses), then its difference XOR.
    for q, s in product(range(25), range(13)):
        i, j = (1 + q // 6, q % 6) if q < 24 else (5, 0)
        a, b = (0, i + j) if i + j <= 5 else (5, i + j - 5)
        x, y = 369 + 36 * (s + 3) + 6 * i + j, 369 + 36 * (s + 3) + 6 * a + b
        difference = 17959 + 10 * (13 * q + s)
        offset = 37 * (13 * q + s) + 15
        assert old['clauses'][offset:offset + 4] == [
            [x, y, -difference], [x, -y, difference],
            [-x, y, difference], [-x, -y, -difference]]
    for start in (21203, 22000):
        actual = hankel_column_basis_selection_packet(start)
        selectors = [[start + 1 + 13 * d + s for s in range(13)] for d in range(5)]
        expected = []
        for row in selectors:
            expected.append(row)
            expected.extend([[-a, -b] for a, b in combinations(row, 2)])
        for d, q, s in product(range(5), range(25), range(13)):
            select, factor, difference = selectors[d][s], 17764 + 5 * q + d, 17959 + 10 * (13 * q + s)
            expected.extend([[-select, -factor, difference], [-select, factor, -difference]])
        expected.extend([[-selectors[d][s], -selectors[d + 1][t]]
                         for d in range(4) for s in range(13) for t in range(s)])
        assert actual['clauses'] == expected and actual['variables'] == start + 65
        assert len(expected) == 3957 and sum(map(len, expected)) == 11219
        assert actual['lean_verified'] is False
    onehot_cases = 0
    for bits in product((False, True), repeat=13):
        satisfied = any(bits) and all(not (bits[i] and bits[j]) for i, j in combinations(range(13), 2))
        assert satisfied == (sum(bits) == 1)
        onehot_cases += 1
    for select, factor, difference in product((False, True), repeat=3):
        satisfied = (not select or not factor or difference) and (not select or factor or not difference)
        assert satisfied == (not select or factor == difference)
    order_cases = 0
    for a, b in product(range(13), repeat=2):
        satisfied = all(not (a == s and b == t) for s in range(13) for t in range(s))
        assert satisfied == (a <= b)
        order_cases += 1
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/hankel_rank_five_tail_factorization.py',
               'code/P_6_2/hankel_column_basis_selection.py',
               'code/P_6_2/audit_hankel_column_basis_selection.py']
    return {'status': 'HANKEL_COLUMN_SELECTION_LITERAL_MAPPING_PASS', 'field': 2,
            'tensor': 'full_polynomial', 'dimension': 6, 'output_dimension': 11, 'rank': 16,
            'fresh_variables': 65, 'clauses': 3957, 'literals': 11219,
            'old_factor_start': 17764, 'old_difference_start': 17959,
            'old_difference_stride': 10, 'old_difference_states_checked': 325,
            'all_ordered_literals_match': True, 'onehot_cases_checked': onehot_cases,
            'guarded_equality_cases_checked': 8, 'adjacent_index_order_cases_checked': order_cases,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact column-selection mapping only; joint existential factor reselection requires complete Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
