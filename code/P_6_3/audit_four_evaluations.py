#!/usr/bin/env python3
"""Exact variable/literal bridge for the verified four-evaluation packet."""
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from four_evaluations import four_evaluation_packet


def audit():
    for starting in (34554, 34654):
        actual = four_evaluation_packet(starting)
        clauses = []
        gates = []
        cursor = starting + 1

        def input_trit(family, s, i):
            first = family * 252 + 18 * s + 3 * i + 1
            return [first, first + 1, first + 2]

        def output_trit(s, k):
            first = 505 + 33 * s + 3 * k
            return [first, first + 1, first + 2]

        def add(left, right):
            nonlocal cursor
            result = [cursor, cursor + 1, cursor + 2]
            cursor += 3
            clauses.extend([result[:], [-result[0], -result[1]],
                            [-result[0], -result[2]], [-result[1], -result[2]]])
            for a in range(3):
                for b in range(3):
                    clauses.append([-left[a], -right[b], result[(a + b) % 3]])
            gates.append((left, right, result))
            return result

        selected = ((1, 0, 0, 0, 0, 0), (0, 0, 0, 0, 0, 1),
                    (1, 1, 1, 1, 1, 1), (2, 1, 2, 1, 2, 1))
        for s in range(4):
            for family in range(2):
                for i in range(6):
                    clauses.append([input_trit(family, s, i)[selected[s][i]]])
        for s in range(14):
            clauses.append([output_trit(s, 0)[1 if s == 0 else 0]])
            clauses.append([output_trit(s, 10)[1 if s == 1 else 0]])
            even = output_trit(s, 2)
            for coordinate in (4, 6, 8):
                even = add(even, output_trit(s, coordinate))
            clauses.append([even[2 if s < 4 else 0]])
            odd = output_trit(s, 1)
            for coordinate in (3, 5, 7, 9):
                odd = add(odd, output_trit(s, coordinate))
            clauses.append([odd[2 if s == 2 else 1 if s == 3 else 0]])
        for family in range(2):
            for s in range(14):
                clauses.append([-input_trit(family, s, i)[0] for i in range(6)])
        assert actual["clauses"] == clauses
        assert actual["variables"] == cursor - 1 == starting + 294
        assert len(clauses) == 1406
        assert len(gates) == 98
        assert actual["lean_verified"] is False
        assert [v for _, _, output in gates for v in output] == list(range(starting + 1, starting + 295))
        assert all(max(left + right) < min(output) for left, right, output in gates)
        assert all(1 <= abs(lit) <= actual["variables"] for clause in clauses for lit in clause)
    root = Path(__file__).resolve().parents[2]
    sources = ["code/P_6_3/four_evaluations.py", "code/P_6_3/audit_four_evaluations.py",
               *[f"lean/P_6_3/four_evaluation_product_normalization/{name}.lean"
                 for name in ("Exchange", "Prefix", "Shape", "Middle", "Packet", "Sorting", "Complete")]]
    return {"status": "PASS", "packet": "four_evaluation_product_shape",
            "clauses": 1406, "fresh_variables": 294, "add_gates": 98,
            "selected_input_units": 48, "output_endpoint_units": 28,
            "middle_sum_units": 28, "nonzero_input_clauses": 28,
            "all_ordered_clause_literals_match": True,
            "fresh_disjoint_auxiliaries_in_topological_order": True,
            "sorting_included": False,
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
