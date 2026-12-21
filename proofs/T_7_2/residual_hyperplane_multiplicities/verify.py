#!/usr/bin/env python3
"""Read-only actual-field checks; the lower-thirteen theorem is a Lean premise."""

import hashlib
import json
from pathlib import Path


def multiply(a, b, n=6):
    out = 0
    for i in range(n):
        if (a >> i) & 1:
            out ^= b << i
    return out & ((1 << n) - 1)


def dot(a, b):
    return (a & b).bit_count() & 1


def pullback(h, unit):
    return sum(dot(h, multiply(unit, 1 << i)) << i for i in range(6))


def reverse6(word):
    return sum(((word >> i) & 1) << (5 - i) for i in range(6))


def output_predicate(q, word):
    w = [(word >> i) & 1 for i in range(6)]
    if q == 8:
        return any(w[i] for i in [0, 1, 2, 4, 5])
    if q == 24:
        return any(w[i] for i in [0, 1, 2, 5]) or bool(w[3] ^ w[4])
    if q == 40:
        return any(w[i] for i in [0, 1, 2, 4]) or bool(w[3] ^ w[5])
    if q == 56:
        return any(w[i] for i in [0, 1, 2]) or bool(w[3] ^ w[4]) or bool(w[3] ^ w[5])
    raise AssertionError(q)


def main():
    unit_rows = [(4, 1, 1), (5, 5, 21), (6, 7, 27), (7, 3, 63)]
    inactive_checks = 0
    for h, unit, inverse in unit_rows:
        assert multiply(unit, inverse) == multiply(inverse, unit) == 1
        assert pullback(h, unit) == 4
        images = [pullback(word, unit) for word in range(64)]
        assert len(set(images)) == 64
        for word, image in enumerate(images):
            active = any((image >> i) & 1 for i in [0, 1, 3, 4, 5])
            assert active == (word not in [0, h])
            inactive_checks += 1
        assert reverse6(h) in [8, 24, 40, 56]
        for word in range(1, 64):
            shifted_bad = (word >> 1) in [0, h]
            assert shifted_bad == (word in [1, 2 * h, 2 * h + 1])
    tensor_flip_checks = 0
    for i in range(6):
        for j in range(6):
            for k in range(6):
                assert ((5 - k) + j == (5 - i)) == (i + j == k)
                tensor_flip_checks += 1
    output_checks = 0
    for q in [8, 24, 40, 56]:
        for word in range(128):
            assert output_predicate(q, word) == ((word & 63) not in [0, q])
            assert ((word & 63) in [0, q]) == (word in [0, q, 64, 64 + q])
            output_checks += 1
    base = Path(__file__).resolve().parent
    hashes = {
        name: hashlib.sha256((base / name).read_bytes()).hexdigest()
        for name in ["proof.md", "verify.py"]
    }
    print(json.dumps({
        "status": "ACTUAL_FINITE_IDENTITIES_PASS",
        "scope": "Actual F2 unit pullbacks, inactive groups, coefficient flip and output parity predicates only.",
        "lower_bound_scope": "No native rank lower bound is claimed; closed T6 support is supplied by the linked Lean theorem.",
        "unit_rows": unit_rows,
        "inactive_checks": inactive_checks,
        "shifted_nonzero_word_checks": 4 * 63,
        "tensor_flip_checks": tensor_flip_checks,
        "output_word_checks": output_checks,
        "sha256": hashes,
    }, indent=2))


if __name__ == "__main__":
    main()
