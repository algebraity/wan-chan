#!/usr/bin/env python3
"""Bind every old selector/coordinate literal and all ordered index patterns."""
import hashlib
from itertools import combinations_with_replacement, product
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from hankel_column_basis_selection import hankel_column_basis_selection_packet
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet
from hankel_selected_column_coordinates import hankel_selected_column_coordinates_packet

ROOT = Path(__file__).resolve().parents[2]


def audit():
    old_selectors = hankel_column_basis_selection_packet(21203)
    old_factor = hankel_rank_five_tail_factorization_packet(17763)
    selections = [[21204 + 13 * d + s for s in range(13)] for d in range(5)]
    coordinates = [[17889 + 13 * j + s for s in range(13)] for j in range(5)]
    for d in range(5):
        assert old_selectors['clauses'][79 * d] == selections[d]
        for s in range(13):
            assert old_factor['clauses'][37 * s + 3 * d + 1][1] == coordinates[d][s]
    expected = []
    for s, j in product(range(13), range(5)):
        expected.append([-selections[0][s], coordinates[j][s] if j == 0 else -coordinates[j][s]])
    for d, s, j in product(range(1, 5), range(13), range(5)):
        expected.append([-selections[d][s], selections[d - 1][s],
                         coordinates[j][s] if j == d else -coordinates[j][s]])
    for d, s, t in product(range(1, 5), range(13), range(13)):
        expected.append([-selections[d - 1][s], -selections[d][s], -coordinates[d][t]])
    for start in (21268, 23000):
        actual = hankel_selected_column_coordinates_packet(start)
        assert actual['clauses'] == expected and actual['variables'] == start
        assert len(expected) == 1001 and sum(map(len, expected)) == 2938
        assert actual['lean_verified'] is False
    patterns = 0
    for indices in combinations_with_replacement(range(13), 5):
        first = {s: indices.index(s) for s in set(indices)}
        values = {selections[d][s]: indices[d] == s for d, s in product(range(5), range(13))}
        values.update({coordinates[j][s]: s in first and j == first[s]
                       for j, s in product(range(5), range(13))})
        assert all(any(values[abs(v)] == (v > 0) for v in clause) for clause in expected)
        for d in range(1, 5):
            if indices[d] == indices[d - 1]:
                assert not any(values[coordinates[d][s]] for s in range(13))
        patterns += 1
    for previous, selected, bit in product((False, True), repeat=3):
        assert (not selected or previous or bit) == (not (selected and not previous) or bit)
        assert (not previous or not selected or not bit) == (not (previous and selected) or not bit)
    sources = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
               'code/P_6_2/hankel_rank_five_tail_factorization.py',
               'code/P_6_2/hankel_column_basis_selection.py',
               'code/P_6_2/hankel_selected_column_coordinates.py',
               'code/P_6_2/audit_hankel_selected_column_coordinates.py']
    return {'status': 'HANKEL_SELECTED_COORDINATES_LITERAL_MAPPING_PASS', 'field': 2,
            'tensor': 'full_polynomial', 'dimension': 6, 'output_dimension': 11, 'rank': 16,
            'fresh_variables': 0, 'clauses': 1001, 'literals': 2938,
            'first_selected_clauses': 65, 'later_first_selected_clauses': 260,
            'duplicate_row_zero_clauses': 676, 'old_selectors_checked': 65,
            'old_coordinate_bits_checked': 65, 'all_ordered_literals_match': True,
            'nondecreasing_index_patterns_checked': patterns, 'guard_truth_cases_checked': 8,
            'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources},
            'scope': 'Exact existing-selector and coordinate mapping; B-fixed coordinate reselection requires complete Lean approval'}


if __name__ == '__main__':
    print(json.dumps(audit(), indent=2))
