"""Finite exact checks for the written generic radical-defect argument."""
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


def rank(rows):
    words = {0}
    for row in rows:
        words |= {w ^ row for w in words}
    return len(words).bit_length() - 1


def check_small_lemma():
    checked = 0
    # Every two-dimensional matrix pair, every line R, and width1..4.
    for m in range(1, 5):
        matrices = [(a, b) for a in range(1 << m) for b in range(1 << m)]
        for B in matrices:
            for D in matrices:
                M = [sum(C.dot(B[i], D[j]) << j for j in range(2))
                     for i in range(2)]
                for x in (1, 2, 3):
                    if any(C.dot(row, x) for row in M):
                        continue
                    if any(C.dot(sum((M[i] >> j & 1) << i for i in range(2)), x)
                           for j in range(2)):
                        continue
                    bR = B[0] if x == 1 else B[1] if x == 2 else B[0] ^ B[1]
                    cR = D[0] if x == 1 else D[1] if x == 2 else D[0] ^ D[1]
                    assert rank(M) + bool(bR) + bool(cR) <= m
                    checked += 1
    # A sharp example: duplicate radical-bearing columns cancel; two
    # independent radical-free columns remain, giving rank m-1-1=2.
    B = [3, 4, 8]
    M = [sum(C.dot(B[i], B[j]) << j for j in range(3)) for i in range(3)]
    assert M == [0, 2, 4] and rank(M) == 2
    assert rank([B[0]]) == 1
    return checked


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
    profiles = [(a, b, c) for a in range(6, 21) for b in range(6, 21)
                for c in range(6, 21) if a + b + c == 20 and (a, b, c).count(6) <= 1]
    assert profiles == [(6, 7, 7), (7, 6, 7), (7, 7, 6)]
    lemma_checks = check_small_lemma()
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
        assert all(l >= 11 for ls in live for l in ls)
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True, "live_profiles": live})
    report = {"status": "PLANE65_RADICAL_DEFECT_FINITE_CONTROLS_PASSED",
              "term_limit": 19, "live_lower_bound": 11,
              "planes": 8, "positive_threshold_clauses": 24,
              "cluster_source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "generic_radical_defect_small_binary_cases_checked": lemma_checks,
              "generic_matrix_lemma_requires_formalization": True,
              "sharp_rank2_control_checked": True, "live10_profiles_checked": profiles,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
