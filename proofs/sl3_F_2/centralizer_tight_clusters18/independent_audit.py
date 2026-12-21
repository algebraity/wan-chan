"""Independent packed-matrix, exhaustive-kernel, and direct GL3 orbit audit.

Does not import the packet verifier, its geometry library, or symmetry.py.
Existing pencil lower bounds are premises, not reproved numerically here.
"""
from collections import Counter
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


def transpose(a):
    return sum(((a >> (3 * j + i)) & 1) << (3 * i + j)
               for i in range(3) for j in range(3))


def main():
    source = HERE / "clusters.json"
    data = json.loads(source.read_text())
    assert data["term_limit"] == 19
    physical_to_byte = {C.physical(x): x for x in range(256)}
    assert len(physical_to_byte) == 256
    gl = [g for g in range(512) if C.determinant(g)]
    assert len(gl) == 168
    identity = 273
    autos = []
    for g in gl:
        h = next(h for h in gl if C.multiply(g, h) == identity)
        assert C.multiply(h, g) == identity
        for transposed in (False, True):
            def action(x):
                a = C.physical(x)
                if transposed:
                    a = transpose(a)
                return physical_to_byte[C.multiply(C.multiply(g, a), h)]
            autos.append(tuple(action(x) for x in range(256)))
    assert len(set(autos)) == 336
    radical = {x: frozenset(v for v in range(1, 256)
                           if all(C.dot(row, v) == 0 for row in C.ROWS[x]))
               for x in range(1, 256)}
    groups = {}
    for x in range(1, 256):
        if C.RANK[x] == 6:
            R = radical[x]
            assert len(R) == 3 and x in R
            a, b, z = sorted(R)
            assert a ^ b == z
            groups.setdefault(R, []).append(x)
    assert len(groups) == 141 and sum(map(len, groups.values())) == 206
    pencils_path = ROOT / "code/search/packets/pencil_ranks.json"
    pencils = json.loads(pencils_path.read_text())["orbits"]
    orbit_map = {}
    for oi in (2, 16, 58, 65):
        record = pencils[oi]
        x, y, z = record["rep"]
        assert x ^ y == z
        orbit = {frozenset((q[x], q[y], q[z])) for q in autos}
        assert len(orbit) == record["size"]
        for R in orbit:
            assert R not in orbit_map
            orbit_map[R] = (oi, record["rank"])
    assert set(groups) == set(orbit_map)
    expected = []
    pairs, old, planes65 = set(), set(), []
    for R, xs in sorted(groups.items(), key=lambda item: sorted(item[0])):
        oi, lower = orbit_map[R]
        assert lower in (8, 9)
        row = {"plane": sorted(R), "rank6_directions": xs,
               "pencil_orbit": oi, "certified_pencil_rank": lower,
               "all_point_ranks": [C.RANK[y] for y in sorted(R)]}
        expected.append(row)
        positions = [(m, x) for m in range(3) for x in xs]
        for i, a in enumerate(positions):
            for b in positions[i + 1:]:
                if a[0] != b[0] or lower >= 10 or oi == 65:
                    pairs.add(tuple(sorted((a, b))))
        for x in xs:
            for m in range(3):
                for n in range(m + 1, 3):
                    old.add(((m, x), (n, x)))
        if oi == 65:
            assert lower == 9 and len(xs) == 3
            assert all(radical[y] == R for y in R)
            planes65.append(row)
        for a in range(256):
            x, y, z = sorted(R)
            assert C.dot(a, x) + C.dot(a, y) + C.dot(a, z) == \
                2 * bool(C.dot(a, x) or C.dot(a, y))
    decode = lambda xs: {tuple(tuple(p) for p in pair) for pair in xs}
    assert expected == data["clusters"]
    assert decode(data["forbidden_tight_position_pairs"]) == pairs
    assert decode(data["new_position_pairs"]) == pairs - old
    assert data["plane65_pair_clusters"] == planes65
    assert len(pairs) == 1128 and len(pairs - old) == 510 and len(planes65) == 8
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
        for (m, x), (n, y) in pairs:
            assert sum(C.dot(t[m], x) for t in terms) >= 7 or \
                sum(C.dot(t[n], y) for t in terms) >= 7
        profiles = []
        for row in planes65:
            R = row["plane"]
            live = [sum(any(C.dot(t[m], x) for x in R) for t in terms)
                    for m in range(3)]
            assert min(live) >= 10
            assert all(live[m] + live[n] >= 21 for m in range(3) for n in range(m + 1, 3))
            profiles.append(live)
        controls.append({"path": str(path.relative_to(ROOT)),
                         "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                         "actual512_trace_coefficients_checked": True,
                         "all_three_modes_checked": True, "plane65_live_profiles": profiles})
    hist = Counter((r["pencil_orbit"], r["certified_pencil_rank"],
                    len(r["rank6_directions"])) for r in expected)
    report = {"status": "INDEPENDENT_COMMON_CENTRALIZER_CLUSTER_AUDIT_PASSED",
              "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "pencil_premises_sha256": hashlib.sha256(pencils_path.read_bytes()).hexdigest(),
              "pencil_lower_bounds_are_existing_premises": True,
              "actual_packed_matrix_kernels_and_exhaustive_row_ranks": True,
              "direct_GL3_conjugation_and_transpose_maps": len(autos),
              "no_primary_geometry_or_symmetry_import": True,
              "clusters": len(groups), "rank6_directions": 206,
              "cluster_histogram": [{"orbit": o, "rank": r, "regular_points": k,
                                     "count": v} for (o, r, k), v in sorted(hist.items())],
              "rank10_branch_used_for_actual_clusters": False,
              "all_forbidden_pairs": len(pairs), "new_cross_direction_pairs": len(pairs - old),
              "plane65_pair_clauses": 24, "binary_plane_identity_checks": 141 * 256,
              "known19_all_mode_controls": len(controls) * 3, "controls": controls,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k not in
                     ("controls", "cluster_histogram")}, indent=2))


if __name__ == "__main__":
    main()
