#!/usr/bin/env python3
"""Read-only actual tensor, kernel and global-reconstruction table checks."""
import hashlib
import json
from pathlib import Path


def poly(a, b):
    out = 0
    for i in range(6):
        if (a >> i) & 1:
            out ^= b << i
    return out & 127


def dot(a, b):
    return (a & b).bit_count() % 2


def main():
    root = Path(__file__).resolve().parent
    cert = json.loads((root / "certificate.json").read_text())
    assert cert["format"] == "T72_RESIDUAL_CONSTANT_SLICE_CASES_V1"
    assert len(cert["cases"]) == 64
    entries = kernels = pairs = 0
    for z, record in enumerate(cert["cases"]):
        c = 1 + 2 * z
        assert record["parameter"] == z and record["constant_output_word"] == c
        projection = [(1 << (k + 1)) | ((z >> k) & 1) for k in range(6)]
        assert record["projection_rows"] == projection
        assert len(record["output_slice_rows"]) == 6
        for k, rows in enumerate(record["output_slice_rows"]):
            assert len(rows) == 6
            for i, row in enumerate(rows):
                assert 0 <= row < 64
                for j in range(6):
                    actual = int(i + j == k + 1) ^ (((z >> k) & 1) * int(i == j == 0))
                    assert ((row >> j) & 1) == actual
                    entries += 1
        actual_kernel = []
        for word in range(128):
            projected = sum(dot(row, word) << k for k, row in enumerate(projection))
            assert projected == (word >> 1) ^ (z if word & 1 else 0)
            if not projected:
                actual_kernel.append(word)
            kernels += 1
        assert actual_kernel == [0, c]
        for d in range(64):
            assert sum(dot(row, d << 1) << k for k, row in enumerate(projection)) == d
        for a in range(64):
            for b in range(64):
                tensor_value = 0
                for k, rows in enumerate(record["output_slice_rows"]):
                    value = 0
                    for i in range(6):
                        if (a >> i) & 1:
                            value ^= dot(rows[i], b)
                    tensor_value |= value << k
                original = poly(a, b)
                assert tensor_value == (original >> 1) ^ (z if (a & b & 1) else 0)
                lifted = (tensor_value << 1) ^ (c if (a & b & 1) else 0)
                assert lifted == original
                pairs += 1
    result = {
        "status": "ACTUAL_SIXTY_FOUR_TENSOR_TABLE_NATIVE_CHECK_PASSED",
        "scope": "All 64 natural parameter addresses, actual 6x6x6 coefficients, seven-to-six projection words, exact one-dimensional kernels, and residual reconstruction on all six-bit input pairs.",
        "actual_tensor_coefficients": entries,
        "projection_words_checked": kernels,
        "actual_input_pairs_checked": pairs,
        "global_rank_17_or_18_claim": False,
        "generic_lean_verification_claim": False,
        "bindings": [{"file": name,
                      "sha256": hashlib.sha256((root / name).read_bytes()).hexdigest()}
                     for name in ["proof.md", "certificate.json", "verify.py"]],
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()

