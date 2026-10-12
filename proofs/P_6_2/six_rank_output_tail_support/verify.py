#!/usr/bin/env python3
"""Verify only the eight saved actual full binary Hankel inverses."""

import hashlib
import json
from pathlib import Path


def multiply(rows, other):
    return [sum((sum(((rows[i] >> k) & 1) * ((other[k] >> j) & 1)
                         for k in range(6)) % 2) << j for j in range(6))
            for i in range(6)]


def main():
    path = Path(__file__).with_name("certificate.json")
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data["field"] == 2 and data["tensor_format"] == [6, 6, 11]
    assert data["coordinate_word"] == 84
    assert data["actual_output_representative"] == 168
    span = [0, 2047, 1024, 1023, 1, 2046, 1025, 1022]
    assert data["evaluation_span_words"] == span
    assert span == [a ^ (b << 10) ^ (c * 2047)
                    for a in range(2) for b in range(2) for c in range(2)]
    assert len(data["members"]) == 8
    for member, e in zip(data["members"], span):
        assert member["evaluation_span_word"] == e
        word = 168 ^ e
        assert member["actual_output_word"] == word
        assert member["minor_input_rows"] == list(range(6))
        assert member["minor_input_columns"] == list(range(6))
        matrix = [sum(((word >> (i + j)) & 1) << j for j in range(6))
                  for i in range(6)]
        assert matrix == member["minor_rows"]
        inverse = member["inverse_rows"]
        assert len(inverse) == 6 and all(0 <= x < 64 for x in inverse)
        identity = [1 << i for i in range(6)]
        assert multiply(matrix, inverse) == identity
        assert multiply(inverse, matrix) == identity
    print(json.dumps({"status": "PASSED_NATIVE_ACTUAL_INVERSES",
                      "certificate_sha256": hashlib.sha256(raw).hexdigest(),
                      "actual_full_matrices": 8, "two_order_inverse_entries": 576,
                      "scope": "Native corroboration, pending Lean verification."}, indent=2))


if __name__ == "__main__":
    main()
