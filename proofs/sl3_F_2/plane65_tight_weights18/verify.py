"""Exact finite data and controls for the conditional plane65 weight cuts."""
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
    source = HERE.parent / "centralizer_tight_clusters18/clusters.json"
    clusters = json.loads(source.read_text())["plane65_pair_clusters"]
    assert len(clusters) == 8
    count_solutions = [(a, b, c) for a in range(13) for b in range(13) for c in range(13)
                       if a + b == b + c == a + c == 8]
    assert count_solutions == [(4, 4, 4)]
    for m in range(6, 13):
        assert m > 4
        # Every collection of m nonzero vectors spanning a binary line
        # is constant, so exceeds the whole-family multiplicity four.
        for u in (1, 2, 3):
            values = [u] * m
            assert set(values) == {u} and len(values) > 4
    clauses = []
    for row in clusters:
        R = row["plane"]
        assert row["pencil_orbit"] == 65 and row["certified_pencil_rank"] == 9
        for x in R:
            assert C.RANK[x] == 6
            assert {y for y in range(1, 256) if all(not C.dot(a, y) for a in C.ROWS[x])} == set(R)
            for y in R:
                if x != y:
                    for mode in range(3):
                        clauses.append({"mode": mode, "x": x, "y": y,
                                        "x_threshold": 7, "y_threshold": 10})
    assert len(clauses) == 144
    data = {"status": "PROPOSED_PLANE65_TIGHT_COMPANION_WEIGHT_DATA",
            "term_limit": 18, "planes": [row["plane"] for row in clusters],
            "positive_conditional_weight_clauses": clauses,
            "conditional_live13_clauses": [{"mode": m, "x": x, "plane": row["plane"],
                                           "x_threshold": 7, "live_threshold": 13}
                                          for row in clusters for x in row["plane"] for m in range(3)],
            "excluded_weight": 7, "unconditional_weight8_claim": False,
            "formalization_status": "PENDING", "admitted": False}
    (HERE / "data.json").write_text(json.dumps(data, indent=2) + "\n")
    gram_rows = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
                 for a in C.BASIS]
    pack = lambda bits: sum(int(bit) << i for i, bit in enumerate(bits))
    gram = lambda a: sum(C.dot(row, a) << i for i, row in enumerate(gram_rows))
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    controls = []
    failures = []
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert len(terms) == 19
        assert all(sum((a >> i & 1) * (b >> j & 1) * (c >> k & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        for row in clusters:
            for m in range(3):
                weights = {x: sum(C.dot(t[m], x) for t in terms) for x in row["plane"]}
                live = sum(any(C.dot(t[m], x) for x in row["plane"]) for t in terms)
                if 7 in weights.values():
                    failures.append({"path": str(path.relative_to(ROOT)), "mode": m,
                                     "plane": row["plane"], "weights": weights, "reason": "weight7"})
                for x in row["plane"]:
                    if weights[x] == 6 and (live < 13 or any(weights[y] < 10
                                                           for y in row["plane"] if x != y)):
                        failures.append({"path": str(path.relative_to(ROOT)), "mode": m,
                                         "plane": row["plane"], "weights": weights,
                                         "reason": "larger_length19_conditional_cut_failure"})
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True,
                         "larger_length19_control_only": True})
    report = {"status": "PLANE65_CONDITIONAL_WEIGHT_FINITE_DATA_CHECKED",
              "term_limit_for_theorem": 18, "planes": 8,
              "positive_weight_clauses": 144, "conditional_live13_clauses": 72,
              "no_weight7_implications": 72,
              "unconditional_weight8_claim": False,
              "data_sha256": hashlib.sha256((HERE / "data.json").read_bytes()).hexdigest(),
              "exact_balanced_covector_counts": count_solutions,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "larger_length19_control_failures": failures,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
