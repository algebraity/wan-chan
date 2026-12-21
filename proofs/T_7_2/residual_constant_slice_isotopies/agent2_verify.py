#!/usr/bin/env python3
"""Independent read-only actual tensor audit of the 64-to-ten maps."""
import hashlib
import json
from pathlib import Path


def act(columns, a):
    out = 0
    for j in range(6):
        if (a >> j) & 1:
            out ^= columns[j]
    return out


def tensor(z, a, b):
    out = 0
    for i in range(6):
        for j in range(6):
            if ((a >> i) & 1) and ((b >> j) & 1) and 1 <= i + j <= 6:
                out ^= 1 << (i + j - 1)
    if (a & 1) and (b & 1):
        out ^= z
    return out


def transpose_act(columns, a):
    return sum(((a & columns[j]).bit_count() & 1) << j for j in range(6))


def main():
    here = Path(__file__).resolve().parent
    certpath = here / "certificate.json"
    cert = json.loads(certpath.read_text())
    representatives = [0, 1, 3, 4, 6, 8, 12, 16, 24, 30]
    assert cert["representatives"] == representatives
    assert len(cert["maps"]) == 64
    sources = []
    coefficient_checks = inverse_checks = pair_checks = 0
    for z, row in enumerate(cert["maps"]):
        assert row["parameter"] == z
        assert row["representative"] in representatives
        sources.append(z)
        for field in ["first_columns", "first_inverse_columns", "third_columns", "third_inverse_columns"]:
            assert len(row[field]) == 6 and all(0 <= a < 64 for a in row[field])
        for forward, backward in [
            (row["first_columns"], row["first_inverse_columns"]),
            (row["third_columns"], row["third_inverse_columns"])
        ]:
            for a in range(64):
                assert act(forward, act(backward, a)) == a
                assert act(backward, act(forward, a)) == a
                inverse_checks += 2
        target = row["representative"]
        A, C = row["first_columns"], row["third_columns"]
        for i in range(6):
            for j in range(6):
                got = transpose_act(C, tensor(target, A[i], A[j]))
                want = tensor(z, 1 << i, 1 << j)
                for k in range(6):
                    assert ((got >> k) & 1) == ((want >> k) & 1)
                    coefficient_checks += 1
        for a in range(64):
            for b in range(64):
                assert tensor(z, a, b) == transpose_act(C, tensor(target, act(A, a), act(A, b)))
                pair_checks += 1
    grouped = [z for group in cert["groups"] for z in group["parameters"]]
    assert sorted(grouped) == sources == list(range(64))
    for group in cert["groups"]:
        assert group["representative"] in representatives
        for z in group["parameters"]:
            assert cert["maps"][z]["representative"] == group["representative"]
    result = {
        "status": "INDEPENDENT_ACTUAL_TENSOR_MAP_CHECKS_PASSED",
        "proof_sha256": hashlib.sha256((here / "proof.md").read_bytes()).hexdigest(),
        "certificate_sha256": hashlib.sha256(certpath.read_bytes()).hexdigest(),
        "verifier_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "actual_direct_cases": 64,
        "representatives": representatives,
        "both_order_inverse_word_equalities": inverse_checks,
        "actual_direct_coefficient_identities": coefficient_checks,
        "actual_full_input_pair_identities": pair_checks,
        "group_cover_exactly_once": True,
        "ordinary_term_count_preservation_math_review": True,
        "lean_verification_claim": False,
        "rank_lower_or_upper_improvement_claim": False
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()

