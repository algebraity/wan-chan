#!/usr/bin/env python3
"""Read-only direct verification of additive parent-kernel coordinates."""

import hashlib
import json
from pathlib import Path


def linear(columns, word):
    out = 0
    for i, column in enumerate(columns):
        if (word >> i) & 1:
            out ^= column
    return out


def main():
    base = Path(__file__).resolve().parent
    original_path = base / "certificate.json"
    original_sha = hashlib.sha256(original_path.read_bytes()).hexdigest()
    assert original_sha == "33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c"
    original = json.loads(original_path.read_text())
    supplement = json.loads((base / "edge_coordinates.json").read_text())
    assert supplement["format"] == "T72_ADDITIVE_EDGE_COORDINATES_V1"
    assert supplement["source_certificate_sha256"] == original_sha
    assert len(supplement["parents"]) == len(original["nodes"]) == 200
    edge_count = coordinate_count = 0
    for i, (parent, row) in enumerate(zip(original["nodes"], supplement["parents"])):
        assert parent["index"] == row["parent"] == i
        assert len(row["edges"]) == len(parent["children"])
        n = parent["dimension"]
        assert 2 <= n <= 7 and len(parent["basis"]) == n
        for pos, (edge, witness) in enumerate(zip(parent["children"], row["edges"])):
            assert witness["position"] == pos
            assert witness["covector"] == edge["covector"]
            assert witness["child"] == edge["node"]
            assert witness["map"] == edge["map"]
            assert 0 < edge["covector"] < (1 << n)
            assert 0 <= edge["node"] < i
            assert 0 <= edge["map"] < len(original["maps"])
            child = original["nodes"][edge["node"]]
            matrix = original["maps"][edge["map"]]["P"]
            coordinates = witness["coordinates"]
            assert len(coordinates) == len(child["basis"]) == child["dimension"]
            for z, column in zip(coordinates, child["basis"]):
                assert type(z) is int and 0 <= z < (1 << n)
                assert (edge["covector"] & z).bit_count() % 2 == 0
                assert linear(matrix, column) == linear(parent["basis"], z)
                coordinate_count += 1
            edge_count += 1
    assert edge_count == 2941 and coordinate_count == 10563
    hashes = {
        name: hashlib.sha256((base / name).read_bytes()).hexdigest()
        for name in ["certificate.json", "edge_coordinates.json",
                     "edge_containment.md", "verify_edge_coordinates.py"]
    }
    print(json.dumps({
        "status": "ADDITIVE_EDGE_COORDINATE_IDENTITIES_PASS",
        "scope": "Every original parent/local-edge address, coordinate length/bound, kernel-dot zero and actual P-column combination identity.",
        "logical_boundary": "Support transfer additionally requires the actual tensor-preserving isotopy and the universal containment theorem; no rank claim is inferred by this native check.",
        "parents": 200, "edges": edge_count, "coordinate_entries": coordinate_count,
        "kernel_dot_checks": coordinate_count,
        "actual_combination_vector_checks": coordinate_count,
        "actual_combination_scalar_entries": 7 * coordinate_count,
        "sha256": hashes,
    }, indent=2))


if __name__ == "__main__":
    main()
