#!/usr/bin/env python3
"""Check saved actual F2 Hankel minors; never call a rank finder."""

import collections
import hashlib
import json
from pathlib import Path


def bit(word, coordinate):
    return (word >> coordinate) & 1


def multiply(rows, other, size):
    return [
        sum(((sum(bit(rows[i], k) * bit(other[k], j) for k in range(size)) % 2) << j)
            for j in range(size))
        for i in range(size)
    ]


def main():
    path = Path(__file__).with_name("certificate.json")
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data["field"] == 2 and data["tensor_format"] == [6, 6, 11]
    evaluation_span = [0, 2047, 1024, 1023, 1, 2046, 1025, 1022]
    assert data["evaluation_span_words"] == evaluation_span
    assert set(evaluation_span) == {
        (a * 1) ^ (b * 1024) ^ (c * 2047)
        for a in range(2) for b in range(2) for c in range(2)
    }
    records = data["all_nonzero_quotient_words"]
    assert [r["coordinate_word"] for r in records] == list(range(1, 256))
    classes = collections.Counter()
    inverse_entries = 0
    contractions = 0
    for record in records:
        coordinate = record["coordinate_word"]
        representative = record["representative_output_word"]
        assert representative == coordinate << 1
        assert all(bit(representative, k) == 0 for k in [0, 9, 10])
        lower = record["lower"]
        assert 1 <= lower <= 6
        classes[lower] += 1
        assert [m["evaluation_span_word"] for m in record["members"]] == evaluation_span
        for member in record["members"]:
            word = member["actual_output_word"]
            assert word == representative ^ member["evaluation_span_word"]
            assert 0 <= word < 2048
            rows = member["minor_input_rows"]
            columns = member["minor_input_columns"]
            assert len(rows) == len(columns) == lower
            assert len(set(rows)) == len(set(columns)) == lower
            assert all(0 <= k < 6 for k in rows + columns)
            matrix = [sum(bit(word, rows[i] + columns[j]) << j
                          for j in range(lower)) for i in range(lower)]
            assert matrix == member["minor_rows"]
            inverse = member["inverse_rows"]
            assert len(inverse) == lower
            assert all(0 <= v < 2 ** lower for v in inverse)
            identity = [1 << i for i in range(lower)]
            assert multiply(matrix, inverse, lower) == identity
            assert multiply(inverse, matrix, lower) == identity
            inverse_entries += 2 * lower ** 2
            contractions += 1
    assert dict(classes) == {2: 6, 3: 20, 4: 81, 5: 147, 6: 1}
    assert inverse_entries == data["checked_inverse_entries"]
    print(json.dumps({
        "status": "PASSED_NATIVE_SAVED_ACTUAL_MINOR_CHECKS",
        "certificate_sha256": hashlib.sha256(raw).hexdigest(),
        "quotient_words": len(records), "actual_contractions": contractions,
        "two_order_inverse_entries": inverse_entries,
        "lower_distribution": dict(classes),
        "scope": "Native corroboration of literal saved F2 minors; not a Lean proof or solver authorization."
    }, indent=2))


if __name__ == "__main__":
    main()
