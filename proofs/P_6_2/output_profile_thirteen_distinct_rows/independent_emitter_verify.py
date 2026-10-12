#!/usr/bin/env python3
"""Check old exact comparator flags and actual profile-primary consequences."""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from output_profile_thirteen_distinct_rows import (
    sorted_profile_thirteen_distinct_rows_packet, full_output_nonzero_rows_packet)
from profile_row_sorting import profile_row_sorting_packet


def main():
    old = profile_row_sorting_packet(3315)
    assert old['variables'] == 3471 and len(old['clauses']) == 648
    flags = []
    for row in range(12):
        flag = 3328 + 13 * row
        x, y = 1 + 8 * row, 1 + 8 * (row + 1)
        assert old['clauses'][54 * row + 53] == [-flag, -x, y]
        flags.append(flag)
    expected = [[1 + 8 * row + bit for bit in range(8)] for row in range(13)]
    for row, flag in enumerate(flags):
        expected += [[-flag, -(1 + 8 * row)], [-flag, 1 + 8 * (row + 1)]]
    assert len(expected) == 37 and sum(map(len, expected)) == 152
    for start in (3471, 4000):
        actual = sorted_profile_thirteen_distinct_rows_packet(start)
        assert actual['variables'] == start and actual['clauses'] == expected
        assert actual['lean_verified'] is False
    full_expected = [[193 + 11 * slot + bit for bit in range(1, 9)] for slot in range(3, 16)]
    for start in (17763, 21268):
        actual = full_output_nonzero_rows_packet(start)
        assert actual['variables'] == start and actual['clauses'] == full_expected
        assert actual['lean_verified'] is False
    assert len(full_expected) == 13 and sum(map(len, full_expected)) == 104
    for x, y in itertools.product(range(256), repeat=2):
        p = all(((x >> i) & 1) == ((y >> i) & 1) for i in range(1, 8))
        clauses = (not p or not (x & 1)) and (not p or bool(y & 1))
        assert (x <= y and clauses) == (x < y)
    for word in range(256):
        assert any((word >> i) & 1 for i in range(8)) == (word != 0)
    paths = ['code/P_6_2/encode.py', 'code/P_6_2/constraints.py',
             'code/P_6_2/output_profile.py', 'code/P_6_2/profile_row_sorting.py',
             'code/P_6_2/output_profile_thirteen_distinct_rows.py',
             'code/P_6_2/audit_output_profile_thirteen_distinct_rows.py',
             'proofs/P_6_2/output_profile_thirteen_distinct_rows/proof.md',
             str(Path(__file__).resolve().relative_to(ROOT))]
    result = {'status': 'INDEPENDENT_THIRTEEN_DISTINCT_PROFILE_LITERAL_REVIEW_PASSED',
              'sources_sha256': {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in paths},
              'old_exact_high_bit_equality_flags': flags,
              'sorted_profile': {'fresh_variables': 0, 'clauses': 37, 'signed_literals': 152},
              'full_profile_nonzero': {'fresh_variables': 0, 'clauses': 13, 'signed_literals': 104},
              'comparison_word_pairs_checked': 65536, 'nonzero_words_checked': 256,
              'full_bits_are_actual_output_degrees': list(range(1, 9)),
              'full_tensor_output_sorting_or_distinctness_encoding_claimed': False,
              'scope': 'Native existing-variable clause correspondence only. Full generic thirteen-distinct-profile and joint Lean verification remain required before certified use.'}
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
