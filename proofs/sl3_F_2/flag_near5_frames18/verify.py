"""Complete finite flag five-frame cover and actual contraction controls."""
from itertools import combinations
from pathlib import Path
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
base_path = HERE.parent / "rank4_tight_frames18/frames.json"
spec = importlib.util.spec_from_file_location(
    "actual_packed_core", HERE.parent / "cross_mode_directions18/independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def xor(values):
    out = 0
    for value in values:
        out ^= value
    return out


def covector(images, b):
    return sum(C.dot(image, b) << i for i, image in enumerate(images))


def particular(P, M):
    sums = {xor(P[i] for i in range(4) if u >> i & 1): u for u in range(16)}
    assert len(sums) == 16
    columns = [0] * 5
    for j in range(8):
        value = sum((M[i] >> j & 1) << i for i in range(8))
        coords = sums[value]
        for i in range(4):
            columns[i] |= (coords >> i & 1) << j
    return columns


def main():
    base = json.loads(base_path.read_text())["cases"][0]
    assert base["x"] == 1 and len(base["stabilizers"]) == 16
    ann = base["annihilator"]
    frames = [P for P in combinations(ann[1:], 5) if xor(P) == 0 and C.span_rank(P) == 4]
    assert len(frames) == 168
    reps, coverage = {}, []
    for P in frames:
        transformed = [tuple(sorted(covector(images, p) for p in P)) for images in base["stabilizers"]]
        rep = min(transformed)
        if rep not in reps:
            D = particular(rep, C.ROWS[1])
            reps[rep] = {"P": list(rep),
                         "P_free_coordinates": [sum((p >> i & 1) << j for j, i in enumerate((2, 3, 4, 7))) for p in rep],
                         "particular_opposite": D,
                         "particular_opposite_x1": [d ^ 1 for d in D]}
        idx = transformed.index(rep)
        images = base["stabilizers"][idx]
        images_P = [covector(images, p) for p in P]
        perm = [images_P.index(p) for p in rep]
        coverage.append({"P": list(P), "representative_P": list(rep),
                         "stabilizer_index": idx, "slot_permutation": perm})
    assert len(reps) == 30
    controls = 0
    for rep in reps.values():
        P, D = rep["P"], rep["particular_opposite"]
        assert all(not C.dot(d, 1) for d in D)
        for delta in range(1, 256, 2):
            extended = [d ^ delta for d in D]
            assert all(C.dot(d, 1) for d in extended)
            assert all((sum((p >> i & 1) * (d >> j & 1) for p, d in zip(P, extended)) & 1)
                       == (C.ROWS[1][i] >> j & 1) for i in range(8) for j in range(8))
            controls += 1
    data = {"status": "EXACT_FLAG_NEAR5_FRAME_COVER_CHECKED", "x": 1,
            "free_coordinates": [2, 3, 4, 7],
            "base_source": "../rank4_tight_frames18/frames.json",
            "base_source_sha256": hashlib.sha256(base_path.read_bytes()).hexdigest(),
            "radical": base["radical"], "annihilator": ann,
            "matrix_rows": C.ROWS[1], "stabilizers": base["stabilizers"],
            "flag_point_transport_witnesses": base["point_transport_witnesses"],
            "representatives": [reps[P] for P in sorted(reps)], "coverage": coverage,
            "fixed_frame_opposite_free_bits": 14,
            "generic_near5_to_minimal13_coverage_needs_Lean": True,
            "formalization_status": "PENDING", "no_global_rank_bound_claim": True}
    (HERE / "frames.json").write_text(json.dumps(data, indent=2) + "\n")
    report = {"status": data["status"],
              "frames_sha256": hashlib.sha256((HERE / "frames.json").read_bytes()).hexdigest(),
              "unordered_all_ones_kernel_frames": len(frames), "retained_frame_cases": len(reps),
              "actual_stabilizer_maps": 16, "explicit_coverage_witnesses": len(coverage),
              "actual_matrix_common_extension_controls": controls,
              "all64_contraction_coefficients_checked": True,
              "semisimple_near5_branch_covered": False,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
