"""Independent exhaustive-rank and intended-choice-extension audit."""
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
    precursor = HERE.parent / "plane65_capacity13_18/data.json"
    assert data["source_sha256"] == hashlib.sha256(precursor.read_bytes()).hexdigest()
    previous = json.loads(precursor.read_text())
    assert data["term_limit"] == 18 and data["planes"] == previous["planes"]
    positions = {(p["mode"], p["direction"], tuple(p["kernel_choices"])) for p in data["positions"]}
    assert len(positions) == len(data["positions"]) == 72
    assert positions == {(m, x, tuple(R)) for R in data["planes"] for x in R for m in range(3)}
    assert data["rank_choices_at8"] == [[1, 1]]
    assert data["rank_choices_at9"] == [[1, 1], [1, 2], [2, 1]]
    for R in data["planes"]:
        for x in R:
            assert C.RANK[x] == 6
            assert {y for y in range(1, 256) if all(not C.dot(row, y) for row in C.ROWS[x])} == set(R)
    gram_rows = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
                 for a in C.BASIS]
    pack = lambda bits: sum(int(bit) << i for i, bit in enumerate(bits))
    gram = lambda a: sum(C.dot(row, a) << i for i, row in enumerate(gram_rows))
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    triggers = {8: 0, 9: 0}
    controls = []
    unique_relation_checks = 0
    clause_checks = 0
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert len(terms) == 19
        assert all(sum((a >> i & 1) * (b >> j & 1) * (c >> k & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        for R in data["planes"]:
            for x in R:
                for m in range(3):
                    active = [t for t in terms if C.dot(t[m], x)]
                    w = len(active)
                    assert w >= 8
                    other = [h for h in range(3) if h != m]
                    kernels = {h: [y for y in R if all(not C.dot(t[h], y) for t in active)]
                               for h in other}
                    if w in (8, 9):
                        restricted = {h: C.span_rank([C.dot(t[h], R[0]) |
                                                      (C.dot(t[h], R[1]) << 1) for t in active])
                                      for h in other}
                        assert min(restricted.values()) >= 1 and sum(restricted.values()) <= w - 6
                        if w == 8:
                            assert list(restricted.values()) == [1, 1]
                            for h in other:
                                assert len(kernels[h]) == 1
                                columns = [t[h] for t in active]
                                assert C.span_rank(columns) == 7
                                relations = []
                                for bits in range(256):
                                    value = 0
                                    for i, column in enumerate(columns):
                                        if bits >> i & 1:
                                            value ^= column
                                    if value == 0:
                                        relations.append(bits)
                                assert len(relations) == 2 and relations[0] == 0
                                opposite_h = next(k for k in other if k != h)
                                rows = {sum(C.dot(t[opposite_h], y) << i for i, t in enumerate(active))
                                        for y in R}
                                assert rows == set(relations)
                                unique_relation_checks += 1
                        else:
                            assert any(len(kernels[h]) == 1 for h in other)
                        triggers[w] += 1
                    # Intended T9/T10 values and explicit one-hot choices.
                    for h in other:
                        chosen = kernels[h][0] if w == 8 else R[0]
                        for y in R:
                            for t in terms:
                                assert w >= 9 or y != chosen or not C.dot(t[m], x) or not C.dot(t[h], y)
                                clause_checks += 1
                    selected = next(((h, kernels[h][0]) for h in other if kernels[h]),
                                    (other[0], R[0]))
                    for h in other:
                        for y in R:
                            for t in terms:
                                assert w >= 10 or (h, y) != selected or not C.dot(t[m], x) or not C.dot(t[h], y)
                                clause_checks += 1
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True,
                         "larger_length19_control_only": True})
    assert triggers == {8: 31, 9: 202}
    report = {"status": "INDEPENDENT_REGULAR_TWO_SLACK_AUDIT_PASSED",
              "data_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "frozen_precursor_hash_checked": True, "positions": 72,
              "weight8_triggers": triggers[8], "weight9_triggers": triggers[9],
              "full_rank7_and_unique_relation_checks": unique_relation_checks,
              "intended_guard_choice_clauses_checked": clause_checks,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
