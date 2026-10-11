#!/usr/bin/env python3
"""Independent primary-literal calibration; no support/rank proof claim."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
from adjacent_tail_distinctness import adjacent_tail_distinctness_packet


def digits(word):
    return tuple((word // 3 ** i) % 3 for i in range(6))


def normalized(word):
    row = digits(word)
    return bool(word) and next(d for d in reversed(row) if d) == 1


def audit():
    # Scan every possible six-trit word independently of the emitter's
    # construction by highest nonzero coordinate.
    words = [word for word in range(729) if normalized(word)]
    assert len(words) == len(set(words)) == 364
    root = Path(__file__).resolve().parents[2]
    table_source = "lean/P_6_3/sorted_factor_classification/Data.lean"
    table = (root / table_source).read_text()
    match = re.search(r"^def codesArray : Array Nat := #\[([^\]]*)\]$", table, re.M)
    assert match is not None
    assert json.loads("[" + match.group(1) + "]") == words
    assert "⟨(codes i / 3^j.val) % 3, Nat.mod_lt _ (by decide)⟩" in table
    expected = [[-(18 * s + 3 * i + d + 1)
                 for s in (4 + k, 5 + k) for i, d in enumerate(digits(word))]
                for word in words for k in range(9)]
    for starting in (35010, 35122):
        emitted = adjacent_tail_distinctness_packet(starting)
        assert emitted["clauses"] == expected
        assert emitted["variables"] == emitted["input_variables"] == starting
        assert emitted["lean_verified"] is False
        assert emitted["lean_artifacts"] == []
    assert len(expected) == 3276
    assert all(len(c) == len(set(c)) == 12 and all(lit < 0 for lit in c)
               for c in expected)

    # Evaluate the actual first six atoms of one representative clause per
    # word on all 729 actual one-hot rows. Distinct positions use the same
    # digits; the ordered literal comparison above checks all nine positions.
    # A bit marks exactly those clauses whose first six negative literals
    # are all false. It is empty for zero or nonnormalized rows.
    masks = []
    for row_word in range(729):
        row = digits(row_word)
        mask = 0
        for word_index in range(364):
            clause = expected[9 * word_index]
            atoms = [(abs(lit) - 1 - 18 * 4) for lit in clause[:6]]
            actual_match = all(row[atom // 3] == atom % 3 for atom in atoms)
            assert actual_match == (row_word == words[word_index])
            if actual_match:
                mask |= 1 << word_index
        assert mask.bit_count() == int(normalized(row_word))
        masks.append(mask)
    blocked = 0
    for left in range(729):
        for right in range(729):
            violates_clause = bool(masks[left] & masks[right])
            assert violates_clause == (left == right and normalized(left))
            blocked += int(violates_clause)
    assert blocked == 364

    sources = ("code/P_6_3/adjacent_tail_distinctness.py",
               "code/P_6_3/audit_adjacent_tail_distinctness.py", table_source)
    return {"status": "PASS", "packet": "adjacent_tail_distinctness",
            "clauses": 3276, "fresh_variables": 0, "literals": 39312,
            "all_ordered_clause_literals_match": True,
            "normalized_nonzero_words": 364,
            "actual_lean_digit_table_and_order_match": True,
            "actual_one_hot_rows_exhausted": 729,
            "actual_adjacent_row_pairs_exhausted": 531441,
            "each_clause_false_exactly_on_its_equal_normalized_row_pair": True,
            "zero_and_nonnormalized_rows_are_not_excluded_by_this_packet_alone": True,
            "generator_defaults_to_unapproved": True,
            "scope": "Exact numbering, finite row scope and emitted clause semantics; compact field support and joint model extension remain separate formal obligations",
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest()
                               for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
