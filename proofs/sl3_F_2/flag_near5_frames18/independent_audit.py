"""Independent exact five-frame cover and compressed quadratic audit."""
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


def xor(values):
    out = 0
    for value in values:
        out ^= value
    return out


def action(images, x):
    return xor(image for i, image in enumerate(images) if x >> i & 1)


def covector(images, b):
    return sum(C.dot(image, b) << i for i, image in enumerate(images))


def main():
    source = HERE / "frames.json"
    data = json.loads(source.read_text())
    precursor = (HERE / data["base_source"]).resolve()
    assert hashlib.sha256(precursor.read_bytes()).hexdigest() == data["base_source_sha256"]
    assert data["x"] == 1 and data["free_coordinates"] == [2, 3, 4, 7]
    W = {v for v in range(256) if all(not C.dot(row, v) for row in C.ROWS[1])}
    ann = {b for b in range(256) if all(not C.dot(b, v) for v in W)}
    assert sorted(W) == data["radical"] and sorted(ann) == data["annihilator"]
    assert data["matrix_rows"] == C.ROWS[1]
    complete = {P for P in combinations(sorted(ann - {0}), 5) if xor(P) == 0 and C.span_rank(P) == 4}
    assert len(complete) == 168
    to_byte = {C.physical(v): v for v in range(256)}
    checked_maps = set()

    def check_map(images):
        key = tuple(images)
        if key in checked_maps:
            return
        assert len(images) == 8 and len({action(images, v) for v in range(256)}) == 256
        for i in range(8):
            for j in range(8):
                a, b = C.physical(images[i]), C.physical(images[j])
                assert to_byte[C.multiply(a, b) ^ C.multiply(b, a)] == action(
                    images, to_byte[C.multiply(C.BASIS[i], C.BASIS[j]) ^ C.multiply(C.BASIS[j], C.BASIS[i])])
                assert C.trace(C.multiply(a, b)) == C.trace(C.multiply(C.BASIS[i], C.BASIS[j]))
        checked_maps.add(key)

    for images in data["stabilizers"]:
        check_map(images)
        assert action(images, 1) == 1
    assert len(data["stabilizers"]) == 16
    representatives = {tuple(item["P"]): item for item in data["representatives"]}
    assert len(representatives) == len(data["representatives"]) == 30
    seen = set()
    for item in data["coverage"]:
        P = tuple(item["P"])
        assert P in complete and P not in seen
        seen.add(P)
        target = representatives[tuple(item["representative_P"])]["P"]
        images = data["stabilizers"][item["stabilizer_index"]]
        perm = item["slot_permutation"]
        assert sorted(perm) == list(range(5))
        assert [covector(images, P[i]) for i in perm] == target
    assert seen == complete
    flags = {w["point"] for w in data["flag_point_transport_witnesses"]}
    assert flags == {x for x in range(1, 256) if C.RANK[x] == 4 and C.characteristic_middle(C.physical(x)) == 0}
    assert len(flags) == 21
    for w in data["flag_point_transport_witnesses"]:
        check_map(w["images"])
        assert action(w["images"], 1) == w["point"]
    controls = 0
    quadratic = 0
    for P, item in representatives.items():
        assert P in complete
        assert [sum((p >> i & 1) << j for j, i in enumerate((2, 3, 4, 7))) for p in P] == item["P_free_coordinates"]
        assert [d ^ 1 for d in item["particular_opposite"]] == item["particular_opposite_x1"]
        kernel = [u for u in range(32) if xor(P[i] for i in range(5) if u >> i & 1) == 0]
        assert kernel == [0, 31]
        assert all(C.span_rank(P[:i] + P[i + 1:]) == 4 for i in range(5))
        base = item["particular_opposite_x1"]
        assert all(d & 1 for d in base)
        for gamma in range(0, 256, 2):
            D = [d ^ gamma for d in base]
            assert all(d & 1 for d in D)
            assert all((sum((p >> i & 1) * (d >> j & 1) for p, d in zip(P, D)) & 1)
                       == (C.ROWS[1][i] >> j & 1) for i in range(8) for j in range(8))
            controls += 1
            # Root's compressed five-term quadratic residual on all84
            # free-coordinate/upper-quotient cells, for every gamma.
            for i in (2, 3, 4, 7):
                for j in range(1, 8):
                    for k in range(j + 1, 8):
                        direct = sum((p >> i & 1) * (d >> j & 1) * (d >> k & 1)
                                     for p, d in zip(P, D)) & 1
                        constant = sum((p >> i & 1) * (d >> j & 1) * (d >> k & 1)
                                       for p, d in zip(P, base)) & 1
                        formula = constant ^ ((gamma >> j & 1) * (C.ROWS[1][i] >> k & 1)) ^ \
                            ((gamma >> k & 1) * (C.ROWS[1][i] >> j & 1))
                        assert direct == formula
                        quadratic += 1
    report = {"status": "INDEPENDENT_FLAG_NEAR5_FRAME_AND_COMPRESSED_RESIDUAL_AUDIT_PASSED",
              "frames_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "precursor_hash_checked": True, "complete_unordered_frames": len(complete),
              "retained_cases": len(representatives), "all168_explicit_witnesses_checked": True,
              "complete_flag_points": len(flags), "verified_actual_automorphism_maps": len(checked_maps),
              "all_ones_kernel_and_any4_basis_checked": True,
              "actual64_matrix_common_extension_controls": controls,
              "compressed_quadratic_actual_cell_checks": quadratic,
              "rawP_compact_free_coordinate_correspondence_checked": True,
              "semisimple_near5_branch_covered": False,
              "generic_minimal13_transport_and_common_shift_need_Lean": True,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "independent_audit.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
