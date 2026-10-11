#!/usr/bin/env python3
"""Audit exact168 primary clauses of independent projective normalization."""
import hashlib
from itertools import product
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from constraints import projective_normalization_packet


def audit():
    for starting in (34554, 34654):
        packet = projective_normalization_packet(starting)
        expected = []
        for family_offset in (0, 252):
            for s in range(14):
                for i in range(6):
                    first = family_offset + 18 * s + 3 * i + 3
                    higher = [-(family_offset + 18 * s + 3 * j + 1)
                              for j in range(i + 1, 6)]
                    expected.append([-first, *higher])
        assert packet["clauses"] == expected
        assert len(expected) == 168
        assert packet["variables"] == packet["input_variables"] == starting
        assert packet["lean_verified"] is False
        assert all(1 <= abs(lit) <= 504 for clause in expected for lit in clause)
    count = 0
    for row in product(range(3), repeat=6):
        clauses_hold = all(row[i] != 2 or any(row[j] != 0 for j in range(i + 1, 6))
                           for i in range(6))
        highest = next((row[i] for i in reversed(range(6)) if row[i] != 0), 0)
        assert clauses_hold == (highest in (0, 1))
        scale = highest or 1
        normalized = tuple(scale * value % 3 for value in row)
        assert all(normalized[i] != 2 or any(normalized[j] != 0 for j in range(i + 1, 6))
                   for i in range(6))
        assert scale * scale % 3 == 1
        count += clauses_hold
    assert count == 365
    root = Path(__file__).resolve().parents[2]
    sources = ["code/P_6_3/constraints.py", "code/P_6_3/audit_projective_normalization.py",
               "lean/P_6_3/projective_factor_normalization/Core.lean",
               "lean/P_6_3/projective_factor_normalization/Packet.lean",
               "lean/P_6_3/encoding_semantics/emitter_audit.json"]
    return {"status": "PASS", "packet": "independent_projective_input_normalization",
            "clauses": 168, "fresh_variables": 0,
            "all_clause_literals_and_primary_numbering_match": True,
            "native_rows_checked": 729, "accepted_rows_including_zero": count,
            "scope": "Only168 independent input normalization clauses; no sorting or endpoint normalization",
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
