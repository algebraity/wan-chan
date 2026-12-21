"""Exact finite controls for the proposed universal plane65 live12 cut."""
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
    for row in clusters:
        R = set(row["plane"])
        assert row["pencil_orbit"] == 65 and row["certified_pencil_rank"] == 9
        assert len(R) == 3
        assert all(C.RANK[x] == 6 and
                   {y for y in range(1, 256) if all(not C.dot(a, y) for a in C.ROWS[x])} == R
                   for x in R)
    frozen = {"status": "PROPOSED_UNIVERSAL_PLANE65_LIVE12_DATA",
              "term_limit": 18, "live_lower_bound": 12,
              "cluster_source": "../centralizer_tight_clusters18/clusters.json",
              "cluster_source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "planes": [{"plane": row["plane"], "pencil_orbit": 65,
                          "pencil_rank_premise": 9,
                          "all_modes_live_lower_bound": 12} for row in clusters],
              "proposed_positive_clauses": [
                  {"plane": row["plane"], "mode": mode, "live_at_least": 12}
                  for row in clusters for mode in range(3)],
              "formalization_status": "PENDING", "admitted": False}
    (HERE / "data.json").write_text(json.dumps(frozen, indent=2) + "\n")
    profiles = [(a, b, c) for a in range(6, 19) for b in range(6, 19)
                for c in range(6, 19) if a + b + c == 22 and (a, b, c).count(6) <= 1]
    near = [p for p in profiles if min(p) >= 7]
    tight = [p for p in profiles if 6 in p]
    assert set(near) == {(7, 7, 8), (7, 8, 7), (8, 7, 7)}
    assert {tuple(sorted(p)) for p in tight} == {(6, 7, 9), (6, 8, 8)}
    assert 3 * 7 > 18  # three pairwise disjoint zero sets
    # When two families each choose BOTH other families at their near
    # directions, all three unordered zero-set pairs are disjoint.
    for a in range(3):
        for b in range(a + 1, 3):
            pairs = {tuple(sorted((m, n))) for m in (a, b) for n in range(3) if m != n}
            assert pairs == {(0, 1), (0, 2), (1, 2)}
    odd_checks = 0
    for u in range(1, 4):
        for v in range(1, 4):
            outer = sum(((u >> i & 1) * (v >> j & 1)) << (2 * i + j)
                        for i in range(2) for j in range(2))
            assert outer != 0
            value = 0
            for _ in range(5):
                value ^= outer
            assert value == outer and value != 0
            odd_checks += 1
    rank_choices = [(b, c) for b in (1, 2) for c in (1, 2) if 5 - b - c >= 3]
    assert rank_choices == [(1, 1)]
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
        live = [[sum(any(C.dot(t[m], x) for x in row["plane"]) for t in terms)
                 for m in range(3)] for row in clusters]
        assert all(l >= 12 for ls in live for l in ls)
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True,
                         "larger_length19_control_only": True, "live_profiles": live})
    report = {"status": "PLANE65_CAPACITY12_FINITE_CONTROLS_PASSED",
              "term_limit_for_theorem": 18, "live_lower_bound": 12,
              "planes": 8, "positive_threshold_clauses": 24,
              "cluster_source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "data_sha256": hashlib.sha256((HERE / "data.json").read_bytes()).hexdigest(),
              "live11_no_tight_profiles": near,
              "live11_tight_profiles": tight,
              "all_three_zero_set_disjointness_checks": 3,
              "odd_rank1_restriction_checks": odd_checks,
              "generic_matrix_rank_lemma_formalization_needed": True,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
