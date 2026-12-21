"""Independent exact actual-matrix audit for the primary near-tight proof."""
from pathlib import Path
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "actual_packed_core", HERE.parent / "cross_mode_directions18/independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def main():
    source = HERE / "data.json"
    data = json.loads(source.read_text())
    assert data["term_limit"] == 19 and data["clauses"] == 24
    radical = {x: frozenset(v for v in range(1, 256)
                           if all(not C.dot(row, v) for row in C.ROWS[x]))
               for x in range(1, 256)}
    planes = {radical[x] for x in range(1, 256) if C.RANK[x] == 6 and
              all(C.RANK[y] == 6 and radical[y] == radical[x] for y in radical[x])}
    assert len(planes) == 8
    assert {frozenset(row["plane"]) for row in data["planes"]} == planes
    for row in data["planes"]:
        R = row["plane"]
        x, y = row["basis"]
        assert set(R) == {x, y, x ^ y} and x != y and x and y
        assert row["kernel_rows"] == [C.ROWS[z] for z in R]
        for a in range(256):
            assert sum(C.dot(a, z) for z in R) == \
                2 * bool(C.dot(a, x) or C.dot(a, y))
    profiles = [(a, b, c) for a in range(6, 21) for b in range(6, 21)
                for c in range(6, 21) if a + b + c in (18, 20)]
    assert {tuple(sorted(p)) for p in profiles} == {(6, 6, 6), (6, 6, 8), (6, 7, 7)}
    assert 19 - 9 < (7 + 7 + 7 + 1) // 2
    assert 19 - 10 < (7 + 6 + 6 + 1) // 2
    gram_rows = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
                 for a in C.BASIS]
    pack = lambda bits: sum(int(bit) << i for i, bit in enumerate(bits))
    gram = lambda a: sum(C.dot(row, a) << i for i, row in enumerate(gram_rows))
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    controls = []
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert len(terms) == 19
        assert all(sum((a >> i & 1) * (b >> j & 1) * (c >> k & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        assert all(sum(any(C.dot(t[m], x) for x in R) for t in terms) >= 11
                   for R in planes for m in range(3))
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True, "all_three_modes_checked": True})
    report = {"status": "INDEPENDENT_PLANE65_LIVE11_AUDIT_PASSED",
              "data_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "complete_actual_planes": len(planes), "actual_point_kernel_rows": 24,
              "binary_plane_identity_checks": 8 * 256,
              "all_live9_and10_profiles_checked": len(profiles),
              "pencil_lower_bound_or_witness_id_not_needed": True,
              "auxiliary_pencil_witness_ids_not_replayed": True,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
