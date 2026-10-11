#!/usr/bin/env python3
"""Verify the explicit ordinary T_6(2) rank-14 formula independently."""
import json
from pathlib import Path


def truncated_product(a, b):
    out = 0
    for i in range(6):
        for j in range(6 - i):
            if ((a >> i) & 1) and ((b >> j) & 1):
                out ^= 1 << (i + j)
    return out


def evaluate(terms, a, b):
    out = 0
    for term in terms:
        if ((term["alpha"] & a).bit_count() % 2
                and (term["beta"] & b).bit_count() % 2):
            out ^= term["gamma"]
    return out


def main():
    witness = json.loads(Path(__file__).with_name("witness.json").read_text())
    terms = witness["terms"]
    assert len(terms) == 14
    for term in terms:
        assert set(term) == {"alpha", "beta", "gamma"}
        assert all(type(value) is int and 1 <= value < 64 for value in term.values())
    for i in range(6):
        for j in range(6):
            got = evaluate(terms, 1 << i, 1 << j)
            expected = 1 << (i + j) if i + j < 6 else 0
            assert got == expected, ("basis mismatch", i, j, got, expected)
    for a in range(64):
        for b in range(64):
            got = evaluate(terms, a, b)
            expected = truncated_product(a, b)
            assert got == expected, ("product mismatch", a, b, got, expected)
    print("Verified 216 tensor coefficients and all 4096 ordered products.")


if __name__ == "__main__":
    main()
