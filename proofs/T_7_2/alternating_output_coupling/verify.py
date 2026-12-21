#!/usr/bin/env python3
"""Read-only actual F2 witness checker; writes its receipt to stdout."""

import hashlib
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
QUERIES = [2, 8, 10, 32, 34, 40, 42]
RANKS = [2, 4, 4, 6, 6, 6, 6]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def actual_output(z):
    return sum(((z >> j) & 1) << i for j, i in enumerate([1, 3, 5]))


def main():
    path = HERE / "certificate.json"
    cert = json.loads(path.read_text())
    assert cert["schema"] == "T72_alternating_odd_output_coupling_v1"
    assert cert["field"] == "F2"
    assert cert["tensor_dimensions"] == [6, 6, 7]
    assert cert["query_order"] == QUERIES
    assert cert["rank_order"] == RANKS
    assert cert["rank_sum"] == sum(RANKS) == 34
    assert cert["odd_output_coordinates"] == [1, 3, 5]
    source = cert["source_minors"]
    assert source["path"] == "proofs/T_7_2/normalized_residual_support/certificate.json"
    source_path = REPO / source["path"]
    assert sha(source_path) == source["sha256"]
    original = json.loads(source_path.read_text())
    assert len(cert["records"]) == 7
    inverse_entries = 0
    matrix_entries = 0
    quadratic_entries = 0
    for record, q, n in zip(cert["records"], QUERIES, RANKS):
        assert record["mask"] == q and record["bound"] == n
        old = next(r for r in original["outputs"] if r["mask"] == q)
        for key in ["mask", "bound", "rows", "columns", "inverse_columns"]:
            assert record[key] == old[key]
        assert q.bit_length() == n and n in [2, 4, 6]
        assert all((q >> k) & 1 == 0 for k in [0, 2, 4, 6])
        matrix = [[((q >> (i + j)) & 1) if i + j < 7 else 0
                   for j in range(6)] for i in range(6)]
        rows = [sum(matrix[i][j] << j for j in range(6)) for i in range(6)]
        assert rows == record["matrix_rows"]
        assert all(matrix[i][j] == matrix[j][i]
                   for i in range(6) for j in range(6))
        diagonal = [matrix[i][i] for i in range(6)]
        assert diagonal == record["diagonal"] == [0] * 6
        assert all(matrix[i][j] == 0 for i in range(n, 6) for j in range(6))
        actual_quadratic = [sum(((a >> i) & 1) * dot(rows[i], a)
                                for i in range(6)) % 2 for a in range(64)]
        assert actual_quadratic == record["quadratic_values"] == [0] * 64
        quadratic_entries += 64
        matrix_entries += 36
        rr, cc, inv_cols = (record[k] for k in
                           ["rows", "columns", "inverse_columns"])
        assert len(rr) == len(cc) == len(inv_cols) == n
        assert len(set(rr)) == len(set(cc)) == n
        assert all(0 <= i < 6 for i in rr + cc)
        assert all(0 <= c < 1 << n for c in inv_cols)
        minor = [[matrix[i][j] for j in cc] for i in rr]
        inverse = [[(inv_cols[j] >> i) & 1 for j in range(n)]
                   for i in range(n)]
        for left, right in [(minor, inverse), (inverse, minor)]:
            for i in range(n):
                for j in range(n):
                    assert sum(left[i][k] * right[k][j]
                               for k in range(n)) % 2 == int(i == j)
                    inverse_entries += 1
    assert len(cert["patterns"]) == 8
    for z, record in enumerate(cert["patterns"]):
        c = actual_output(z)
        values = [dot(q, c) for q in QUERIES]
        assert record == {"odd_word": z, "actual_output_mask": c,
                          "values": values, "true_count": sum(values)}
        assert sum(values) == (4 if z else 0)
    actual_spans = []
    for mask in range(256):
        points = [z for z in range(8) if (mask >> z) & 1]
        if 0 not in points or any(a ^ b not in points
                                  for a in points for b in points):
            continue
        assert len(points) in [1, 2, 4, 8]
        dimension = len(points).bit_length() - 1
        triggers = [int(any(dot(q, actual_output(z)) for z in points))
                    for q in QUERIES]
        count = sum(triggers)
        assert count == 8 - (1 << (3 - dimension))
        actual_spans.append({"points": points, "dimension": dimension,
                             "trigger_values": triggers,
                             "trigger_count": count,
                             "union_lower": (34 + count + 3) // 4})
    assert cert["spans"] == actual_spans
    assert len(actual_spans) == 16
    assert cert["support_conclusions"] == {
        "unconditional_union": 9,
        "some_equal_input_odd_output_union": 10,
        "all_seven_equal_input_query_triggers_union": 11,
    }
    print(json.dumps({
        "status": "PASSED_ACTUAL_FINITE_WITNESSES",
        "scope": "Actual seven slices/minors/alternation and odd-coordinate counting identities; the universal rank-tight argument is in proof.md.",
        "sha256": {
            "proof": sha(HERE / "proof.md"),
            "certificate": sha(path),
            "verifier": sha(Path(__file__).resolve()),
            "original_residual_minors": sha(source_path),
        },
        "actual_matrices": 7,
        "actual_matrix_scalar_entries": matrix_entries,
        "two_order_inverse_scalar_entries": inverse_entries,
        "actual_zero_diagonal_entries": 42,
        "actual_zero_quadratic_evaluations": quadratic_entries,
        "odd_output_patterns": 8,
        "odd_pattern_query_evaluations": 56,
        "exhaustive_three_dimensional_subspaces": 16,
        "exact_rank_sum": 34,
        "pointwise_count_factor": 4,
        "tensor_rank_boundary_claim": False,
    }, indent=2))


if __name__ == "__main__":
    main()
