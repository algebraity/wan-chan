"""Exact finite data and positive controls for the proposed live13 theorem."""
import hashlib
import importlib.util
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "packed_actual", HERE.parent / "cross_mode_directions18/independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
sys.path.insert(0, str(ROOT / "code/search/packets"))
from mode_class_normalization17 import covector_classes


def main():
    source = HERE.parent / "plane65_capacity12_18/data.json"
    data = json.loads(source.read_text())
    planes = [row["plane"] for row in data["planes"]]
    assert len(planes) == 8
    gram_rows = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
                 for a in C.BASIS]
    gram = lambda a: sum(C.dot(row, a) << i for i, row in enumerate(gram_rows))
    cls = covector_classes()
    directions = sorted(x for R in planes for x in R)
    assert len(set(directions)) == 24
    assert directions == [x for x in range(1, 256) if cls[gram(x)] == 27]
    for R in planes:
        assert len(R) == 3 and R[0] ^ R[1] ^ R[2] == 0
        for x in R:
            assert C.RANK[x] == 6
            assert {y for y in range(1, 256)
                    if all(not C.dot(a, y) for a in C.ROWS[x])} == set(R)
    shared_support = []
    for a in range(1, 4):
        for b in range(1, 4):
            xs = [x for x in range(1, 4) if C.dot(a, x) and C.dot(b, x)]
            assert xs
            shared_support.append([a, b, xs[0]])
    # An opposite rank-two restriction is witnessed by two different
    # nonzero binary columns; shared support puts both in one active slice.
    for a in range(1, 4):
        for b in range(1, 4):
            for u in range(1, 4):
                for v in range(1, 4):
                    if u != v:
                        assert any(C.dot(a, x) and C.dot(b, x)
                                   for x in range(1, 4))
    assert [(b, c) for b in (1, 2) for c in (1, 2) if 6 <= 8-b-c] == [(1, 1)]
    pack = lambda bits: sum(int(bit) << i for i, bit in enumerate(bits))
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    controls = []
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert len(terms) == 19
        assert all(sum((a >> i & 1)*(b >> j & 1)*(c >> k & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        lives = [[sum(any(C.dot(t[m], x) for x in R) for t in terms)
                  for m in range(3)] for R in planes]
        weights = [[sum(C.dot(t[m], x) for t in terms) for m in range(3)]
                   for x in directions]
        assert all(v >= 13 for row in lives for v in row)
        assert all(v >= 8 for row in weights for v in row)
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_coefficients_checked": True,
                         "larger_length19_control_only": True,
                         "minimum_live": min(v for row in lives for v in row),
                         "minimum_weight": min(v for row in weights for v in row)})
    frozen = {"status": "PROPOSED_UNIVERSAL_PLANE65_LIVE13_WEIGHT8_DATA",
              "term_limit": 18, "live_lower_bound": 13,
              "point_weight_lower_bound": 8, "planes": planes,
              "directions": directions, "floor_chain_class": 27,
              "source": "../plane65_capacity12_18/data.json",
              "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "shared_support_witnesses": shared_support,
              "proposed_live_units": [{"plane": R, "mode": m, "bound": 13}
                                      for R in planes for m in range(3)],
              "proposed_weight_units": [{"direction": x, "mode": m, "bound": 8}
                                        for x in directions for m in range(3)],
              "formalization_status": "PENDING", "admitted": False}
    (HERE / "data.json").write_text(json.dumps(frozen, indent=2)+"\n")
    report = {"status": "PLANE65_CAPACITY13_FINITE_DATA_CONTROLS_PASSED",
              "term_limit": 18, "planes": 8, "directions": 24,
              "proposed_positive_live_units": 24,
              "proposed_positive_weight_units": 72,
              "data_sha256": hashlib.sha256((HERE / "data.json").read_bytes()).hexdigest(),
              "known19_all_mode_controls": len(controls)*3, "controls": controls,
              "formalization_status": "PENDING", "global_lower19_claimed": False}
    (HERE / "verification.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
