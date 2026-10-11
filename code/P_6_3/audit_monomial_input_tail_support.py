#!/usr/bin/env python3
"""Check every actual nine-distinct-position primary contraction clause."""
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from monomial_input_tail_support import monomial_input_tail_support_packet


def audit():
    for starting in (35010, 35200):
        actual = monomial_input_tail_support_packet(starting)
        expected = []
        for offset in (0, 252):
            for coordinate in range(6):
                fixed = (1,) if coordinate == 0 else (0,) if coordinate == 5 else (0, 1)
                suffixes = sorted(tuple(i + 4 for i in range(10) if mask & (1 << i))
                                  for mask in range(1024) if mask.bit_count() == 9 - len(fixed))
                for suffix in suffixes:
                    slots = fixed + suffix
                    assert len(slots) == len(set(slots)) == 9
                    assert all(0 <= s < 14 for s in slots)
                    clause = [-(offset + 18 * s + 3 * coordinate + 1) for s in slots]
                    assert all(lit < 0 for lit in clause)
                    assert all((abs(lit) - offset - 1) % 3 == 0 for lit in clause)
                    expected.append(clause)
        assert actual["clauses"] == expected
        assert len(expected) == 1140
        assert actual["variables"] == actual["input_variables"] == starting
        assert actual["lean_verified"] is False
    root = Path(__file__).resolve().parents[2]
    sources = ["code/P_6_3/monomial_input_tail_support.py", "code/P_6_3/audit_monomial_input_tail_support.py",
               "lean/P_6_3/compact_support_averaging_lower_bound/Support.lean",
               "lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean",
               "lean/P_6_3/monomial_input_tail_support/Packet.lean",
               "lean/P_6_3/monomial_input_tail_support/Complete.lean"]
    return {"status": "PASS", "packet": "monomial_input_tail_support", "clauses": 1140,
            "fresh_variables": 0, "all_ordered_clause_literals_match": True,
            "every_clause_has_nine_distinct_actual_positions": True,
            "every_literal_is_negative_zero_indicator_in_same_family_coordinate": True,
            "selected_zero_positions_remain_in_actual_clauses": True,
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
