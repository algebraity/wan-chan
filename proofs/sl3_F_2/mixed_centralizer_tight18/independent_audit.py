"""Independent exhaustive actual-matrix audit of the mixed4/6 packet."""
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
    radical = {x: frozenset(v for v in range(1, 256)
                           if all(C.dot(row, v) == 0 for row in C.ROWS[x]))
               for x in range(1, 256)}
    centralizers = {radical[y] for y in range(1, 256) if C.RANK[y] == 6}
    records, pairs = [], set()
    for R in sorted(centralizers, key=lambda r: sorted(r)):
        if sorted(C.RANK[y] for y in R) != [4, 6, 6]:
            continue
        x = next(x for x in R if C.RANK[x] == 4)
        ys = sorted(R - {x})
        assert len(R) == 3 and ys[0] ^ ys[1] == x
        assert R <= radical[x]
        assert all(radical[y] == R for y in ys)
        for y in ys:
            assert C.multiply(C.physical(x), C.physical(y)) == \
                C.multiply(C.physical(y), C.physical(x))
        for a in range(256):
            assert C.dot(a, x) + C.dot(a, ys[0]) + C.dot(a, ys[1]) == \
                2 * bool(C.dot(a, x) or C.dot(a, ys[0]))
        records.append({"plane": sorted(R), "rank4_point": x, "rank6_points": ys,
                        "rank4_radical": sorted(radical[x]),
                        "rank6_radicals": [sorted(radical[y]) for y in ys]})
        pairs |= {((m, x), (n, y)) for m in range(3) for n in range(3)
                  for y in ys if m != n}
    assert len(records) == 49 and len(pairs) == 588
    assert data["planes"] == records
    assert {tuple(tuple(p) for p in pair)
            for pair in data["forbidden_mixed_tight_pairs"]} == pairs
    # The decisive scalar implication is checked independently as well:
    # w4>=4,w6>=6,w6'>=6 and total<=16 force all three floors.
    feasible = [(a, b, c) for a in range(4, 19) for b in range(6, 19)
                for c in range(6, 19) if a + b + c <= 16]
    assert feasible == [(4, 6, 6)]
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
        tight4 = sum(sum(C.dot(t[m], x) for t in terms) == 4
                     for x in range(1, 256) if C.RANK[x] == 4 for m in range(3))
        for (m, x), (n, y) in pairs:
            assert sum(C.dot(t[m], x) for t in terms) >= 5 or \
                sum(C.dot(t[n], y) for t in terms) >= 7
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_trace_coefficients_checked": True,
                         "all_three_modes_checked": True,
                         "tight_rank4_positions": tight4,
                         "larger_length19_control_only": True})
    report = {"status": "INDEPENDENT_MIXED_CENTRALIZER_AUDIT_PASSED",
              "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "term_limit_for_theorem": 18, "complete_mixed_planes": len(records),
              "forbidden_pairs": len(pairs), "binary_plane_identity_checks": 49 * 256,
              "actual_kernel_containments_and_commutation_checked": True,
              "scalar_floor_equality_forcing_checked": True,
              "no_pencil_or_flag_rank_premise": True,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "controls"}, indent=2))


if __name__ == "__main__":
    main()
