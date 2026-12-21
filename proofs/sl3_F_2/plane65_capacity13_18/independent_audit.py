"""Independent actual-matrix and exhaustive binary support audit."""
from itertools import product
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
    assert data["term_limit"] == 18
    assert data["live_lower_bound"] == 13 and data["point_weight_lower_bound"] == 8
    precursor = (HERE / data["source"]).resolve()
    assert hashlib.sha256(precursor.read_bytes()).hexdigest() == data["source_sha256"]
    radical = {x: frozenset(v for v in range(1, 256)
                           if all(not C.dot(row, v) for row in C.ROWS[x]))
               for x in range(1, 256)}
    planes = {radical[x] for x in range(1, 256) if C.RANK[x] == 6 and
              all(C.RANK[y] == 6 and radical[y] == radical[x] for y in radical[x])}
    assert len(planes) == 8
    assert sorted(map(sorted, planes)) == data["planes"]
    points = set().union(*planes)
    assert len(points) == 24 and sorted(points) == data["directions"]
    irreducible = {x for x in range(1, 256) if
                   C.characteristic_middle(C.physical(x)) == C.determinant(C.physical(x)) == 1}
    assert points == irreducible and min(points) == data["floor_chain_class"] == 27
    for x in points:
        X = C.physical(x)
        power = 273
        for i in range(1, 8):
            power = C.multiply(power, X)
            assert (power == 273) == (i == 7)
    shared = {(a, b): x for a, b, x in data["shared_support_witnesses"]}
    assert set(shared) == set(product(range(1, 4), repeat=2))
    for (a, b), x in shared.items():
        assert x in (1, 2, 3) and C.dot(a, x) == C.dot(b, x) == 1
    valid_states = 0
    for sets in product(range(8), repeat=3):
        # The bitset for each A color records ALL nonzero B colors seen
        # among its slots, allowing repeated factors and zero restrictions.
        if any((sets[a - 1] | sets[b - 1]).bit_count() > 1
               for a in range(1, 4) for b in range(a + 1, 4)):
            continue
        assert (sets[0] | sets[1] | sets[2]).bit_count() <= 1
        valid_states += 1
    assert valid_states == 22
    live_units = {(u["mode"], tuple(u["plane"]), u["bound"])
                  for u in data["proposed_live_units"]}
    point_units = {(u["mode"], u["direction"], u["bound"])
                   for u in data["proposed_weight_units"]}
    assert live_units == {(m, tuple(sorted(R)), 13) for R in planes for m in range(3)}
    assert point_units == {(m, x, 8) for x in points for m in range(3)}
    assert len(data["proposed_live_units"]) == 24 and len(data["proposed_weight_units"]) == 72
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
        live = [sum(any(C.dot(t[m], x) for x in R) for t in terms)
                for R in planes for m in range(3)]
        weights = [sum(C.dot(t[m], x) for t in terms) for x in points for m in range(3)]
        assert min(live) >= 13 and min(weights) >= 8
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True,
                         "larger_length19_control_only": True,
                         "minimum_plane_live": min(live), "minimum_point_weight": min(weights)})
    report = {"status": "INDEPENDENT_PLANE65_LIVE13_WEIGHT8_AUDIT_PASSED",
              "data_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "frozen_precursor_hash_checked": True, "actual_planes": len(planes),
              "complete_order7_class_points": len(points),
              "actual_order7_matrix_checks": len(points),
              "binary_shared_support_witnesses": len(shared),
              "all_nonzero_color_subset_states_checked": 512,
              "compatible_rank1_states": valid_states,
              "opposite_families_not_assumed_live_exactly12": True,
              "proposed_live_units_exact": len(live_units),
              "proposed_point_units_exact": len(point_units),
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
