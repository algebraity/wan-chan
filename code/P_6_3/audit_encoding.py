#!/usr/bin/env python3
"""Check every emitted baseline variable, gate, literal and coefficient unit.

This executable bridge compares the Python emitter with the abstract circuit
proved in lean/P_6_3/encoding_semantics/Circuit.lean. It performs no SAT search.
"""
import hashlib
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from encode import encode


def domain(trit):
    return [list(trit), [-trit[0], -trit[1]], [-trit[0], -trit[2]],
            [-trit[1], -trit[2]]]


def audit():
    cnf, factors, gates = encode(6, 14, retain_gates=True)
    expected_factors = []
    cursor = 1
    for width in (6, 6, 11):
        family = []
        for s in range(14):
            row = []
            for coordinate in range(width):
                row.append(list(range(cursor, cursor + 3)))
                cursor += 3
            family.append(row)
        expected_factors.append(family)
    assert factors == expected_factors
    assert cnf.primary_variables == cursor - 1 == 966
    first, second, output = expected_factors
    expected_clauses = [clause for family in expected_factors
                        for row in family for trit in row for clause in domain(trit)]
    expected_gates = []
    counts = {"pair_multiply": 0, "triple_multiply": 0, "add": 0, "unit": 0}

    def append_gate(left, right, op, kind):
        nonlocal cursor
        out = list(range(cursor, cursor + 3))
        cursor += 3
        expected_gates.append((left, right, out, op))
        expected_clauses.extend(domain(out))
        for a in range(3):
            for b in range(3):
                c = (a * b if op == "multiply" else a + b) % 3
                expected_clauses.append([-left[a], -right[b], out[c]])
        counts[kind] += 1
        return out

    pairs = [[[append_gate(first[s][i], second[s][j], "multiply", "pair_multiply")
               for j in range(6)] for i in range(6)] for s in range(14)]
    for i in range(6):
        for j in range(6):
            for k in range(11):
                terms = [append_gate(pairs[s][i][j], output[s][k], "multiply", "triple_multiply")
                         for s in range(14)]
                accumulator = terms[0]
                for s in range(1, 14):
                    accumulator = append_gate(accumulator, terms[s], "add", "add")
                expected_clauses.append([accumulator[1 if i + j == k else 0]])
                counts["unit"] += 1
    assert gates == expected_gates
    assert cnf.clauses == expected_clauses
    assert cnf.variables == cursor - 1 == 34554
    assert len(cnf.clauses) == 147232
    assert counts == {"pair_multiply": 504, "triple_multiply": 5544,
                      "add": 5148, "unit": 396}
    outputs = [v for _, _, trit, _ in gates for v in trit]
    assert outputs == list(range(967, 34555))
    for left, right, trit, operation in gates:
        assert max(left + right) < min(trit)
    assert all(1 <= abs(lit) <= cnf.variables for clause in cnf.clauses for lit in clause)
    root = Path(__file__).resolve().parents[2]
    sources = ["code/P_6_3/encode.py", "code/P_6_3/audit_encoding.py",
               "lean/P_6_3/encoding_semantics/Polynomial.lean",
               "lean/P_6_3/encoding_semantics/LinearForms.lean",
               "lean/P_6_3/encoding_semantics/Gates.lean",
               "lean/P_6_3/encoding_semantics/SumChain.lean",
               "lean/P_6_3/encoding_semantics/Circuit.lean"]
    return {"status": "PASS", "dimension": 6, "rank": 14, "field": 3,
            "tensor": "full_polynomial", "variables": cnf.variables,
            "primary_variables": cnf.primary_variables, "clauses": len(cnf.clauses),
            "gates": len(gates), "counts": counts,
            "all_clauses_and_ordered_gate_records_match": True,
            "fresh_disjoint_auxiliaries_in_topological_order": True,
            "sources_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
