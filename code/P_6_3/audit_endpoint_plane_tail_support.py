#!/usr/bin/env python3
"""Audit the exact endpoint-plane literals; formal checking is separate."""
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from endpoint_plane_tail_support import endpoint_plane_tail_support_packet


def audit():
    for starting in (35010, 35200):
        actual = endpoint_plane_tail_support_packet(starting)
        expected = []
        for offset in (0, 252):
            for a in range(4, 14):
                for b in range(a + 1, 14):
                    for c in range(b + 1, 14):
                        for d in range(c + 1, 14):
                            expected.append([-(offset + 18 * s + 3 * i + 1)
                                             for s in (a, b, c, d) for i in (0, 5)])
        assert actual["clauses"] == expected and len(expected) == 420
        assert actual["variables"] == actual["input_variables"] == starting
        assert actual["lean_verified"] is False
        assert all(len(c) == len(set(c)) == 8 and all(lit < 0 for lit in c) for c in expected)
    # A mask records the positions zero at both endpoints. Evaluate the actual
    # first-input family: every zero-indicator literal is false precisely on
    # that mask. These clauses require at most three inactive tail positions.
    subsets = [sum(1 << s for s in {(abs(lit) - 1) // 18 - 4 for lit in c})
               for c in actual["clauses"][:210]]
    assert all(m.bit_count() == 4 for m in subsets)
    for mask in range(1024):
        assert all(mask & subset != subset for subset in subsets) == (mask.bit_count() <= 3)
    root = Path(__file__).resolve().parents[2]
    paths = ["code/P_6_3/endpoint_plane_tail_support.py",
             "code/P_6_3/audit_endpoint_plane_tail_support.py",
             "lean/P_6_3/compact_support_averaging_lower_bound/Support.lean",
             "lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean",
             "lean/P_6_3/endpoint_plane_tail_support/Packet.lean",
             "lean/P_6_3/endpoint_plane_tail_support/Complete.lean",
             "proofs/P_6_3/endpoint_plane_tail_support/proof.md"]
    return {"status": "PASS",
            "packet": "endpoint_plane_tail_support", "clauses": 420,
            "fresh_variables": 0, "literals": 3360,
            "all_ordered_clause_literals_match": True,
            "every_clause_has_four_distinct_actual_tail_positions": True,
            "tail_activity_masks_exhausted": 1024,
            "scope": "Exact emitter literals, numbering and subset cardinalities; formal soundness is recorded separately",
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in paths}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
