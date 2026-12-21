#!/usr/bin/env python3
"""Read-only actual F2 inverse/pair-feature checks; writes receipt to stdout."""

import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
EXPECTED = [(32, 0, 0, [5]), (34, 0, 1, [5, 9]),
            (40, 1, 0, [5, 7, 9]), (42, 1, 1, [5, 7])]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def xor_all(xs):
    value = 0
    for x in xs:
        value ^= x
    return value


def multiply(a, b):
    return [xor_all(b[k] for k in range(len(b)) if (row >> k) & 1)
            for row in a]


def apply(a, u):
    return sum(dot(row, u) << i for i, row in enumerate(a))


def coefficient(u, v, degree):
    return sum(((u >> i) & 1) * ((v >> j) & 1)
               for i in range(6) for j in range(6) if i + j == degree) % 2


def main():
    cp = HERE / "certificate.json"
    c = json.loads(cp.read_text())
    assert c["schema"] == "actual_rank_tight_inverse_pairing_support_v1"
    assert c["field"] == "F2" and c["tensor_dimensions"] == [6, 6, 7]
    assert c["query_order"] == [q for q, a, b, ks in EXPECTED]
    bindings = [
        ("source_minors", "proofs/T_7_2/normalized_residual_support/certificate.json"),
        ("source_named_lemma", "proofs/T_7_2/odd_output_rank_10/proof.md"),
    ]
    for key, expected_path in bindings:
        assert c[key]["path"] == expected_path
        assert sha(REPO / expected_path) == c[key]["sha256"]
    original = json.loads((REPO / c["source_minors"]["path"]).read_text())
    eye = [1 << i for i in range(6)]
    jmat = [1 << (5 - i) for i in range(6)]
    nmat = [1 << (i + 2) if i + 2 < 6 else 0 for i in range(6)]
    n2 = multiply(nmat, nmat)
    assert multiply(jmat, jmat) == eye
    assert multiply(nmat, n2) == [0] * 6
    features = [{"degree": k, "pair_coordinates": [
        [i, j] for i in range(6) for j in range(6) if i + j == k]}
        for k in [5, 7, 9]]
    assert c["features"] == features
    assert [len(r["pair_coordinates"]) for r in features] == [6, 4, 2]
    assert len({tuple(p) for f in features for p in f["pair_coordinates"]}) == 12
    assert len(c["records"]) == 4
    word_pairs = output_evaluations = equal_pairings = 0
    inverse_entries = retained_inverse_entries = 0
    for r, (q, a, b, ks) in zip(c["records"], EXPECTED):
        assert (r["query"], r["a"], r["b"]) == (q, a, b)
        assert r["product_coefficient_indices"] == ks
        actual = [sum((((q >> (i + j)) & 1) if i + j < 7 else 0) << j
                      for j in range(6)) for i in range(6)]
        assert actual == r["actual_matrix_rows"]
        poly = [eye[i] ^ (nmat[i] if a else 0) ^ (n2[i] if b else 0)
                for i in range(6)]
        inverse_poly = [eye[i] ^ (nmat[i] if a else 0)
                        ^ (n2[i] if a ^ b else 0) for i in range(6)]
        assert actual == multiply(poly, jmat)
        inv = multiply(jmat, inverse_poly)
        assert inv == r["inverse_rows"]
        assert all(0 <= row < 64 for row in actual + inv)
        for left, right in [(actual, inv), (inv, actual)]:
            product = multiply(left, right)
            for i in range(6):
                for j in range(6):
                    assert (product[i] >> j) & 1 == int(i == j)
                    inverse_entries += 1
        old = next(rec for rec in original["outputs"] if rec["mask"] == q)
        retained = {k: old[k] for k in
                    ["mask", "bound", "rows", "columns", "inverse_columns"]}
        assert r["retained_rank_minor"] == retained and retained["bound"] == 6
        rr, cc = retained["rows"], retained["columns"]
        assert len(rr) == len(cc) == len(set(rr)) == len(set(cc)) == 6
        assert all(0 <= x < 6 for x in rr + cc)
        invcols = retained["inverse_columns"]
        assert len(invcols) == 6 and all(0 <= x < 64 for x in invcols)
        minor = [sum(((actual[i] >> j) & 1) << t for t, j in enumerate(cc))
                 for i in rr]
        minor_inv = [sum(((invcols[j] >> i) & 1) << j for j in range(6))
                     for i in range(6)]
        assert multiply(minor, minor_inv) == multiply(minor_inv, minor) == eye
        retained_inverse_entries += 72
        selected = [k for k in range(7) if q >> k & 1]
        assert r["output_parity_coordinates"] == selected
        for out in range(128):
            assert dot(q, out) == sum((out >> k) & 1 for k in selected) % 2
            output_evaluations += 1
        for u in range(64):
            for v in range(64):
                pair = dot(v, apply(inv, u))
                feature = sum(coefficient(u, v, k) for k in ks) % 2
                assert pair == feature
                direct = sum(((u >> i) & 1) * ((v >> j) & 1)
                             for k in ks for i in range(6) for j in range(6)
                             if i + j == k) % 2
                assert pair == direct
                word_pairs += 1
            assert dot(u, apply(inv, u)) == 0
            equal_pairings += 1
    assert c["support_conclusions"] == {
        "unconditional": 6,
        "some_q_active_zero_inverse_pairing": 7,
    }
    print(json.dumps({
        "status": "PASSED_ACTUAL_INVERSES_AND_PAIR_FEATURE_IDENTITIES",
        "scope": "Actual field matrix/word identities. The all-natural-length support conclusion follows from the generic rank-tight proof in proof.md, not from finite search exhaustion.",
        "sha256": {
            "proof": sha(HERE / "proof.md"),
            "certificate": sha(cp),
            "verifier": sha(Path(__file__).resolve()),
            "source_minors": c["source_minors"]["sha256"],
            "source_named_lemma": c["source_named_lemma"]["sha256"],
        },
        "actual_inverse_matrices": 4,
        "actual_two_order_inverse_scalar_entries": inverse_entries,
        "retained_minor_two_order_inverse_scalar_entries": retained_inverse_entries,
        "covector_word_pair_expression_checks": word_pairs,
        "actual_output_word_parity_checks": output_evaluations,
        "equal_covector_zero_pairings": equal_pairings,
        "distinct_reusable_input_pair_coordinates": 12,
        "lean_certification_claim": False,
        "full_T7_rank_boundary_claim": False,
    }, indent=2))


if __name__ == "__main__":
    main()

