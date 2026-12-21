"""Independent actual-matrix audit of rank6<=19 data and positive controls."""
from pathlib import Path
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "independent_packed_actual_tensor", HERE.parent / "cross_mode_directions18" / "independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def pack(bits):
    return sum(bit << i for i, bit in enumerate(bits))


GRAM = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
        for a in C.BASIS]


def gram(v):
    return sum(C.dot(row, v) << i for i, row in enumerate(GRAM))


def main():
    metadata = json.loads((HERE / "input.json").read_text())
    source = (HERE / metadata["witnesses_source"]).resolve()
    assert hashlib.sha256(source.read_bytes()).hexdigest() == metadata["source_sha256"]
    assert metadata["term_limit"] == 19 and metadata["directions"] == 206
    witnesses = json.loads(source.read_text())["witnesses"]
    assert len(witnesses) == 206
    assert {w["x"] for w in witnesses} == {x for x in C.RANK if C.RANK[x] == 6}
    for w in witnesses:
        x, y, z = w["x"], w["y"], w["z"]
        assert x and y and z and len({x, y, z}) == 3 and z == x ^ y
        assert C.RANK[x] == w["rank_x"] == 6
        assert C.RANK[y] == w["rank_y"] >= 4
        assert C.RANK[z] == w["rank_z"] >= 4
        radical = {v for v in range(256) if all(C.dot(row, v) == 0 for row in C.ROWS[x])}
        assert radical == {0, x, y, z}
        # Check the plane evaluation identity for every binary covector.
        assert all(C.dot(a, x) + C.dot(a, y) + C.dot(a, z) ==
                   2 * bool(C.dot(a, x) or C.dot(a, y)) for a in range(256))
        physical_y = C.physical(y)
        assert C.trace(C.multiply(C.multiply(physical_y, physical_y) ^
                                  C.multiply(physical_y, physical_y), physical_y)) == 0
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses").glob("walk_r19_job*.json"))
    controls = []
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert len(terms) == 19
        assert all(sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        for w in witnesses:
            x = w["x"]
            weights = [sum(C.dot(t[m], x) for t in terms) for m in range(3)]
            assert min(weights) >= 6
            assert all(weights[i] + weights[j] >= 13 for i in range(3) for j in range(i + 1, 3))
        controls.extend({"path": str(path.relative_to(ROOT)), "mode": mode,
                         "source_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "all512_actual_trace_coefficients_checked": True,
                         "all618_pair_inequalities_checked": True} for mode in range(3))
    output = {"status": "INDEPENDENT_RANK6_LENGTH19_PREMISES_VERIFIED",
              "source_sha256": metadata["source_sha256"], "directions": 206,
              "actual_matrix_reconstruction": True, "exhaustive_rank_and_radical_checks": True,
              "binary_plane_identity_checks": 206 * 256,
              "actual_y_diagonal_zero_checked": True, "known19_controls": controls,
              "proof_review": "C7 contradicts the binary radical-plane live count; C6 forces a sole slack term with all three y evaluations1, contradicting actual diagonal alternation. No prior global lower bound or nonzero/distinctness premise.",
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    path = HERE / "independent_audit.json"
    path.write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({"status": output["status"], "directions": 206,
                      "plane_identity_checks": output["binary_plane_identity_checks"],
                      "positive19_modes": len(controls)}, indent=2))


if __name__ == "__main__":
    main()
