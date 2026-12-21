"""Complete exact tight rank4 frame cover modulo actual stabilizers/S4.

No SAT or external graph canonicalizer. The finite cover is not yet Lean.
"""
from itertools import combinations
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


def apply(imgs, x):
    out = 0
    for i in range(8):
        if x >> i & 1:
            out ^= imgs[i]
    return out


def covector(imgs, b):
    return sum(C.dot(b, img) << i for i, img in enumerate(imgs))


def maps():
    to_byte = {C.physical(x): x for x in range(256)}
    gl = [g for g in range(512) if C.determinant(g)]
    out = set()
    for g in gl:
        h = next(h for h in gl if C.multiply(g, h) == 273)
        assert C.multiply(h, g) == 273
        for tr in (False, True):
            imgs = tuple(to_byte[C.multiply(C.multiply(g, transpose(a) if tr else a), h)]
                         for a in C.BASIS)
            out.add(imgs)
    assert len(out) == 336
    return sorted(out)


def partner(B, M):
    sums = {}
    for u in range(16):
        value = 0
        for i in range(4):
            if u >> i & 1:
                value ^= B[i]
        sums[value] = u
    assert len(sums) == 16
    Cs = [0] * 4
    for j in range(8):
        column = sum((M[i] >> j & 1) << i for i in range(8))
        coords = sums[column]
        for i in range(4):
            Cs[i] |= (coords >> i & 1) << j
    assert C.span_rank(Cs) == 4
    assert all(C.dot(sum((B[t] >> i & 1) << t for t in range(4)),
                     sum((Cs[t] >> j & 1) << t for t in range(4))) == (M[i] >> j & 1)
               for i in range(8) for j in range(8))
    return tuple(Cs)


def main():
    autos = maps()
    cases = []
    for x, name in ((1, "flag_nilpotent"), (64, "semisimple_idempotent")):
        assert C.RANK[x] == 4
        W = {z for z in range(256) if all(not C.dot(row, z) for row in C.ROWS[x])}
        ann = {b for b in range(256) if all(not C.dot(b, z) for z in W)}
        assert len(W) == len(ann) == 16
        bases = [B for B in combinations(sorted(ann - {0}), 4) if C.span_rank(B) == 4]
        assert len(bases) == 840
        stabilizers = [imgs for imgs in autos if apply(imgs, x) == x]
        assert len(stabilizers) == (16 if x == 1 else 12)
        # Check the actual bracket/trace identities on each stabilizer.
        to_byte = {C.physical(v): v for v in range(256)}
        for imgs in stabilizers:
            for i in range(8):
                for j in range(8):
                    a, b = C.physical(imgs[i]), C.physical(imgs[j])
                    before = to_byte[C.multiply(C.BASIS[i], C.BASIS[j]) ^
                                     C.multiply(C.BASIS[j], C.BASIS[i])]
                    after = to_byte[C.multiply(a, b) ^ C.multiply(b, a)]
                    assert after == apply(imgs, before)
                    assert C.trace(C.multiply(a, b)) == C.trace(C.multiply(C.BASIS[i], C.BASIS[j]))
        reps = {}
        coverage = []
        for B in bases:
            D = partner(B, C.ROWS[x])
            transformed = [(tuple(sorted(covector(imgs, b) for b in (D if swap else B))),
                            aidx, swap) for aidx, imgs in enumerate(stabilizers) for swap in (False, True)]
            rep, aidx, swap = min(transformed)
            if rep not in reps:
                reps[rep] = {"B": list(rep), "C": list(partner(rep, C.ROWS[x]))}
            imgs = stabilizers[aidx]
            image_B = [covector(imgs, b) for b in (D if swap else B)]
            permutation = [image_B.index(b) for b in rep]
            image_C = [covector(imgs, (B if swap else D)[i]) for i in permutation]
            assert image_C == reps[rep]["C"]
            coverage.append({"B": list(B), "C": list(D), "representative_B": list(rep),
                             "stabilizer_index": aidx, "swap_opposite_modes": swap,
                             "slot_permutation": permutation})
        point_orbit = sorted({apply(imgs, x) for imgs in autos})
        assert len(point_orbit) == (21 if x == 1 else 28)
        point_cover = [{"point": y, "images": list(next(imgs for imgs in autos if apply(imgs, x) == y))}
                       for y in point_orbit]
        cases.append({"name": name, "x": x, "matrix_rows": C.ROWS[x],
                      "radical": sorted(W), "annihilator": sorted(ann),
                      "stabilizers": [list(imgs) for imgs in stabilizers],
                      "point_orbit": point_orbit, "point_transport_witnesses": point_cover,
                      "unordered_basis_count": len(bases), "ordered_basis_count": len(bases) * 24,
                      "representatives": [reps[B] for B in sorted(reps)], "coverage": coverage})
    data = {"status": "EXACT_TIGHT_RANK4_FRAME_COVER_CHECKED", "field": 2,
            "frame_covectors_are_all_trace_modes": True,
            "opposite_mode_swap_allowed": True,
            "cases": cases, "generic_rank_equality_coverage_needs_Lean": True,
            "no_tensor_rank_bound_claim": True, "formalization_status": "PENDING"}
    (HERE / "frames.json").write_text(json.dumps(data, indent=2) + "\n")
    report = {"status": data["status"],
              "frames_sha256": hashlib.sha256((HERE / "frames.json").read_bytes()).hexdigest(),
              "cases": [{"name": c["name"], "x": c["x"],
                         "stabilizer_size": len(c["stabilizers"]),
                         "ordered_bases": c["ordered_basis_count"],
                         "unordered_bases": c["unordered_basis_count"],
                         "frame_orbits": len(c["representatives"]),
                         "explicit_coverage_witnesses": len(c["coverage"])} for c in cases],
              "all_actual_matrix_coefficients_checked": True,
              "all_stabilizer_bracket_and_trace_identities_checked": True,
              "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    (HERE / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
