"""Independent finite coverage checker; no frame-generator imports."""
from itertools import combinations
from pathlib import Path
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location(
    "actual_packed_core", HERE.parent / "cross_mode_directions18/independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def linear(imgs, x):
    out = 0
    for i, image in enumerate(imgs):
        if x >> i & 1:
            out ^= image
    return out


def covector(imgs, b):
    return sum(C.dot(image, b) << i for i, image in enumerate(imgs))


def main():
    source = HERE / "frames.json"
    data = json.loads(source.read_text())
    assert data["field"] == 2 and data["opposite_mode_swap_allowed"]
    physical_to_byte = {C.physical(x): x for x in range(256)}
    aut_cache = set()

    def check_aut(imgs):
        key = tuple(imgs)
        if key in aut_cache:
            return
        assert len(imgs) == 8 and len({linear(imgs, x) for x in range(256)}) == 256
        for i in range(8):
            for j in range(8):
                a, b = C.physical(imgs[i]), C.physical(imgs[j])
                original = physical_to_byte[C.multiply(C.BASIS[i], C.BASIS[j]) ^
                                             C.multiply(C.BASIS[j], C.BASIS[i])]
                image = physical_to_byte[C.multiply(a, b) ^ C.multiply(b, a)]
                assert linear(imgs, original) == image
                assert C.trace(C.multiply(a, b)) == C.trace(C.multiply(C.BASIS[i], C.BASIS[j]))
        aut_cache.add(key)

    def check_frame(B, D, M, ann):
        assert len(B) == len(D) == 4 and C.span_rank(B) == C.span_rank(D) == 4
        assert set(B) <= ann and set(D) <= ann
        for i in range(8):
            for j in range(8):
                assert (sum((b >> i & 1) * (d >> j & 1) for b, d in zip(B, D)) & 1) == (M[i] >> j & 1)

    all_points = set()
    reports = []
    for case in data["cases"]:
        x = case["x"]
        assert x in (1, 64) and C.RANK[x] == 4
        M = C.ROWS[x]
        W = {v for v in range(256) if all(not C.dot(row, v) for row in M)}
        ann = {b for b in range(256) if all(not C.dot(b, z) for z in W)}
        assert sorted(W) == case["radical"] and sorted(ann) == case["annihilator"]
        assert case["matrix_rows"] == M
        all_bases = {tuple(B) for B in combinations(sorted(ann - {0}), 4) if C.span_rank(B) == 4}
        assert len(all_bases) == 840
        assert case["unordered_basis_count"] == 840 and case["ordered_basis_count"] == 20160
        stab = case["stabilizers"]
        assert len(stab) == (16 if x == 1 else 12)
        assert len({tuple(images) for images in stab}) == len(stab)
        for images in stab:
            check_aut(images)
            assert linear(images, x) == x
        reps = {tuple(f["B"]): f for f in case["representatives"]}
        assert len(reps) == len(case["representatives"])
        for repB, f in reps.items():
            assert repB == tuple(sorted(repB)) and repB in all_bases
            check_frame(f["B"], f["C"], M, ann)
            # No two retained frames are equivalent under a listed map,
            # opposite-mode swap and a term permutation.
            for images in stab:
                for columns in (f["B"], f["C"]):
                    transformed = tuple(sorted(covector(images, b) for b in columns))
                    if transformed in reps:
                        assert transformed == repB
        seen = set()
        for item in case["coverage"]:
            B, D = item["B"], item["C"]
            Bkey = tuple(B)
            assert Bkey in all_bases and Bkey not in seen
            seen.add(Bkey)
            check_frame(B, D, M, ann)
            target = reps[tuple(item["representative_B"])]
            images = stab[item["stabilizer_index"]]
            perm = item["slot_permutation"]
            assert sorted(perm) == list(range(4))
            if item["swap_opposite_modes"]:
                B, D = D, B
            assert [covector(images, B[i]) for i in perm] == target["B"]
            assert [covector(images, D[i]) for i in perm] == target["C"]
        assert seen == all_bases
        point_witnesses = case["point_transport_witnesses"]
        assert len(point_witnesses) == (21 if x == 1 else 28)
        points = {w["point"] for w in point_witnesses}
        assert len(points) == len(point_witnesses) and sorted(points) == case["point_orbit"]
        for witness in point_witnesses:
            images = witness["images"]
            check_aut(images)
            assert linear(images, x) == witness["point"]
            assert C.RANK[witness["point"]] == 4
        assert not (points & all_points)
        all_points |= points
        reports.append({"x": x, "point_count": len(points), "retained_frames": len(reps),
                        "complete_unordered_basis_count": len(seen),
                        "all840_explicit_witnesses_checked": True})
    assert all_points == {x for x in range(1, 256) if C.RANK[x] == 4}
    report = {"status": "INDEPENDENT_COMPLETE_TIGHT4_FRAME_COVER_PASSED",
              "frames_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "all_actual_rank4_points": len(all_points),
              "verified_actual_automorphism_maps": len(aut_cache),
              "cases": reports, "total_conditional_frame_cases": sum(r["retained_frames"] for r in reports),
              "primary_canonicalizer_not_trusted": True,
              "generic_rank_equality_and_global_transport_need_Lean": True,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
