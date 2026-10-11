#!/usr/bin/env python3
"""Audit all ordered literals and state indices of the ten-tail comparator."""
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from tail_sorting import tail_sorting_packet


def audit():
    for starting in (34848, 35000):
        actual = tail_sorting_packet(starting)
        expected = []
        gates = []
        cursor = starting + 1

        def trit(s, i):
            low = 18 * s + 3 * i + 1
            return [low, low + 1, low + 2]

        def compare(a, b):
            if a < b:
                return 0
            if a == b:
                return 1
            return 2

        for s in range(4, 13):
            old = None
            for i in (5, 4, 3, 2, 1, 0):
                left, right = trit(s, i), trit(s + 1, i)
                result = [cursor, cursor + 1, cursor + 2]
                cursor += 3
                expected.extend([result[:], [-result[0], -result[1]],
                                 [-result[0], -result[2]], [-result[1], -result[2]]])
                if old is None:
                    for a in range(3):
                        for b in range(3):
                            expected.append([-left[a], -right[b], result[compare(a, b)]])
                    gates.append((left + right, result, 9))
                else:
                    for state in range(3):
                        for a in range(3):
                            for b in range(3):
                                next_state = compare(a, b) if state == 1 else state
                                expected.append([-old[state], -left[a], -right[b], result[next_state]])
                    gates.append((old + left + right, result, 27))
                old = result
            expected.append([-old[2]])
        assert actual["clauses"] == expected
        assert actual["variables"] == cursor - 1 == starting + 162
        assert len(expected) == 1521
        assert actual["lean_verified"] is False
        assert len(gates) == 54
        assert sum(arity == 9 for _, _, arity in gates) == 9
        assert sum(arity == 27 for _, _, arity in gates) == 45
        assert [v for _, output, _ in gates for v in output] == list(range(starting + 1, starting + 163))
        assert all(max(inputs) < min(output) for inputs, output, _ in gates)
        assert all(1 <= abs(lit) <= actual["variables"] for clause in expected for lit in clause)
    root = Path(__file__).resolve().parents[2]
    sources = ["code/P_6_3/tail_sorting.py", "code/P_6_3/audit_tail_sorting.py",
               *[f"lean/P_6_3/tail_sorting/{name}.lean" for name in ("Shape", "Gates", "Comparison", "Packet")]]
    return {"status": "PASS", "packet": "ten_tail_first_input_numeric_order",
            "clauses": 1521, "fresh_variables": 162, "state_trits": 54,
            "initial_gates": 9, "refinement_gates": 45, "negative_greater_units": 9,
            "primary_term_indices_compared": list(range(4, 14)),
            "coordinates_compared_in_order": [5, 4, 3, 2, 1, 0],
            "all_ordered_clause_literals_match": True,
            "fresh_disjoint_auxiliaries_in_topological_order": True,
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
