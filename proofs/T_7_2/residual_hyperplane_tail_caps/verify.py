#!/usr/bin/env python3
"""Read-only exact certificate-address, field and clause-scope checks."""

import hashlib
import json
import math
from pathlib import Path


def linear(columns, word):
    out = 0
    for i, column in enumerate(columns):
        if (word >> i) & 1:
            out ^= column
    return out


def multiply(a, b):
    out = 0
    for i in range(7):
        if (a >> i) & 1:
            out ^= b << i
    return out & 127


def main():
    base = Path(__file__).resolve().parent
    original_path = base.parent / "rank_16_lower_bound/certificate.json"
    coordinates_path = base.parent / "rank_16_lower_bound/edge_coordinates.json"
    original = json.loads(original_path.read_text())
    coordinate_rows = json.loads(coordinates_path.read_text())["parents"][199]["edges"]
    table = json.loads((base / "caps_table.json").read_text())
    assert table["format"] == "T72_RESIDUAL_HYPERPLANE_TAIL_CAPS_V1"
    assert hashlib.sha256(original_path.read_bytes()).hexdigest() == table["source_certificate_sha256"] == \
        "33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c"
    assert hashlib.sha256(coordinates_path.read_bytes()).hexdigest() == table["source_edge_coordinates_sha256"] == \
        "62a2aa062bf6b81850e717df524e514df027ce0b0e918c8fc6c1a3faf10a90cb"
    assert table["formula_length"] == 17 and table["tail_positions"] == list(range(2, 17))
    assert table["prefix_first_masks"] == [64, 1] and table["prefix_second_masks"] == [1, 64]
    rows = table["rows"]
    assert [r["covector"] for r in rows] == [2, 3] + list(range(8, 64))
    assert len(rows) == 58
    root = original["nodes"][199]
    assert root["index"] == 199 and root["basis"] == [1, 2, 4, 8, 16, 32, 64]
    tensor_vectors = coordinate_checks = annihilator_checks = word_checks = 0
    for row in rows:
        q = row["covector"]
        assert row["parent"] == 199 and row["position"] == q - 1
        edge = root["children"][q - 1]
        assert edge["covector"] == q and row["child"] == edge["node"] and row["map"] == edge["map"]
        child = original["nodes"][row["child"]]
        expected_child = 197 if q < 8 else 191 if q < 16 else 182 if q < 32 else 163
        assert row["child"] == expected_child and child["dimension"] == 6
        assert row["support_lower"] == child["bound"] == (14 if q < 8 else 15)
        assert row["tail_cap"] == 17 - row["support_lower"] == (3 if q < 8 else 2)
        assert all(q != p for p in table["prefix_first_masks"] + table["prefix_second_masks"])
        matrix = original["maps"][row["map"]]
        for i in range(7):
            for j in range(7):
                assert linear(matrix["H"], multiply(matrix["P"][i], matrix["Q"][j])) == multiply(1 << i, 1 << j)
                tensor_vectors += 1
        witness = coordinate_rows[q - 1]
        assert witness["position"] == q - 1 and witness["covector"] == q
        assert witness["child"] == row["child"] and witness["map"] == row["map"]
        assert row["coordinate_entries"] == len(witness["coordinates"]) == 6
        for z, c in zip(witness["coordinates"], child["basis"]):
            assert 0 <= z < 128 and (q & z).bit_count() % 2 == 0
            assert linear(matrix["P"], c) == linear(root["basis"], z)
            coordinate_checks += 1
        kernel = [a for a in range(128) if (q & a).bit_count() % 2 == 0]
        for u in range(128):
            inactive = all((u & a).bit_count() % 2 == 0 for a in kernel)
            assert inactive == (u in [0, q])
            annihilator_checks += 1
        for word in range(1, 64):
            different = any(bool((word >> i) & 1) != bool((q >> i) & 1) for i in range(6))
            assert different == (word != q)
            word_checks += 1
    interval_checks = 0
    for cap in [2, 3]:
        intervals = [[]] + [list(range(first, last + 1))
                           for first in range(15) for last in range(first, 15)]
        for positions in intervals:
            position_set = set(positions)
            all_windows = all(not all(s in position_set for s in range(start, start + cap + 1))
                              for start in range(15 - cap))
            assert all_windows == (len(positions) <= cap)
            interval_checks += 1
    high_first = 56 * 13
    high_second = 56 * math.comb(15, 3)
    low_first = 2 * 12
    low_second = 2 * math.comb(15, 4)
    counts = {
        "high_mask_clauses": high_first + high_second,
        "high_mask_literals": (high_first + high_second) * 18,
        "low_mask_clauses": low_first + low_second,
        "low_mask_literals": (low_first + low_second) * 24,
        "total_clauses": high_first + high_second + low_first + low_second,
        "total_literals": (high_first + high_second) * 18 + (low_first + low_second) * 24,
        "new_variables": 0,
    }
    assert counts == {"high_mask_clauses": 26208, "high_mask_literals": 471744,
                      "low_mask_clauses": 2754, "low_mask_literals": 66096,
                      "total_clauses": 28962, "total_literals": 537840, "new_variables": 0}
    hashes = {name: hashlib.sha256((base / name).read_bytes()).hexdigest()
              for name in ["proof.md", "caps_table.json", "verify.py"]}
    print(json.dumps({
        "status": "ACTUAL_TAIL_CAP_TABLE_IDENTITIES_PASS",
        "scope": "Exact original root/child/isotopy/coordinate addresses, actual field equations, annihilators, word predicates and sorted-interval clause counts.",
        "logical_boundary": "Universal child support and joint ordinary-model extension need the referenced formal proof; no search append or rank result is authorized by this native check.",
        "table_rows": len(rows), "high_masks": 56, "low_masks": 2,
        "tensor_vector_checks": tensor_vectors, "tensor_scalar_entries": 7 * tensor_vectors,
        "coordinate_vector_checks": coordinate_checks, "coordinate_scalar_entries": 7 * coordinate_checks,
        "annihilator_checks": annihilator_checks, "different_word_checks": word_checks,
        "sorted_interval_checks": interval_checks, "clause_counts": counts,
        "sha256": hashes,
    }, indent=2))


if __name__ == "__main__":
    main()
