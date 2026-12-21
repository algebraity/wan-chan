"""Finite per-slot near-tight factor-pair filter for the actual trace tensor.

This is an upper-search filter, not a global rank bound.  Empty pair domains
force zero summands without assuming that candidate factors are nonzero.
"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "orientation_span_core", HERE.parent / "orientation_linear_span" / "verify.py")
S = importlib.util.module_from_spec(spec)
spec.loader.exec_module(S)
C = S.core


def pair_count(bad):
    """Count all ordered pairs, including b=c, with disjoint bad sets."""
    return sum(not (u & v) for u in bad for v in bad)


def compact_empty_witness(allowed, bad, near):
    """Retain a small set of directions still excluding EVERY nonzero pair."""
    assert pair_count(bad) == 0
    mask = (1 << len(near)) - 1
    for i in range(len(near)):
        trial = mask ^ (1 << i)
        signatures = set(value & trial for value in bad)
        if pair_count(signatures) == 0:
            mask = trial
    chosen = [x for i, x in enumerate(near) if (mask >> i) & 1]
    masks = [sum(((value >> i) & 1) << j
                 for j, i in enumerate(i for i in range(len(near)) if (mask >> i) & 1))
             for value in bad]
    assert pair_count(masks) == 0
    return {"directions": chosen,
            "slice_ranks": [C.RANK[x] for x in chosen],
            "radical_bases": [S.basis(C.RAD[x]) for x in chosen],
            "allowed_nonzero_vectors": allowed,
            "bad_direction_masks": masks,
            "all_ordered_nonzero_pairs_excluded": True}


def audit(A, compact=True, check_coefficients=False):
    weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
    tight, spaces, failures = S.domains(A)
    near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
    bad_all = {b: sum((not all(C.dot(b, v) == 0 for v in C.RAD[x])) << i
                     for i, x in enumerate(near)) for b in range(1, 256)}
    slots, empty, permitted_tensor_support = [], [], 0
    for t, (a, L) in enumerate(zip(A, spaces)):
        allowed = [v for v in range(1, 256) if C.rank(L + [v]) == len(L)]
        active = sum(C.dot(a, x) << i for i, x in enumerate(near))
        bad = [bad_all[b] & active for b in allowed]
        count = pair_count(bad)
        if check_coefficients:
            for i, b in enumerate(allowed):
                for j, c in enumerate(allowed):
                    if not bad[i] & bad[j]:
                        permitted_tensor_support |= S.outer(a, b, c)
        row = {"slot": t, "allowed_basis": L, "allowed_dimension": len(L),
               "compatible_ordered_nonzero_pairs": count,
               "tight_active_directions": [x for x in tight if C.dot(a, x)],
               "near_active_directions": [x for x in near if C.dot(a, x)]}
        if count == 0:
            empty.append(t)
        slots.append(row)
    selected = [t for t in empty if slots[t]["tight_active_directions"]][:1]
    selected += [t for t in empty if t not in selected][:max(0, 2 - len(selected))]
    if compact:
        for t in selected:
            a, L = A[t], spaces[t]
            allowed = [v for v in range(1, 256) if C.rank(L + [v]) == len(L)]
            active = sum(C.dot(a, x) << i for i, x in enumerate(near))
            slots[t]["compact_empty_witness"] = compact_empty_witness(
                allowed, [bad_all[b] & active for b in allowed], near)
    report = {"A": A, "length": len(A), "floor_violations": failures,
            "tight_directions": tight, "near_directions": near,
            "slots": slots, "forced_zero_slots": empty,
            "selected_certificate_slots": selected,
            "excluded_by_tight_nonzero": any(slots[t]["tight_active_directions"] for t in empty),
            "excluded_using_certified_lower17": len(A) == 18 and len(empty) >= 2}
    if check_coefficients:
        missing = S.TARGET & ~permitted_tensor_support
        report["coefficient_support_tested"] = True
        report["missing_target_one_coordinates"] = [
            [i // 64, (i // 8) % 8, i % 8] for i in range(512) if (missing >> i) & 1]
        if missing:
            index = (missing & -missing).bit_length() - 1
            i, j, k = index // 64, (index // 8) % 8, index % 8
            assert C.TAU[i][j][k] == 1
            report["coordinate_obstruction"] = {
                "coordinate": [i, j, k], "trace_tensor_value": 1,
                "active_first_slots": [t for t, a in enumerate(A) if (a >> i) & 1],
                "all_near_compatible_summands_zero_on_coordinate": True,
                "global_lower17_not_used": True}
    return report


def positive_controls():
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    out = []
    for path in paths:
        terms = [(C.pack(t["a"]), C.pack(t["b"]), C.gram(C.pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        total = 0
        for term in terms:
            total ^= S.outer(*term)
        assert total == S.TARGET and all(all(t) for t in terms)
        for mode in range(3):
            A = [t[mode] for t in terms]
            other = [m for m in range(3) if m != mode]
            report = audit(A, compact=False)
            assert not report["floor_violations"] and not report["forced_zero_slots"]
            for t, slot in enumerate(report["slots"]):
                b, c = [terms[t][m] for m in other]
                L = slot["allowed_basis"]
                assert C.rank(L + [b]) == C.rank(L + [c]) == len(L)
                for x in slot["near_active_directions"]:
                    assert (all(C.dot(b, v) == 0 for v in C.RAD[x]) or
                            all(C.dot(c, v) == 0 for v in C.RAD[x]))
            out.append({"path": str(path.relative_to(ROOT)),
                        "input_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                        "mode": mode, "actual512_coefficients_checked": True,
                        "all_actual_nonzero_factor_pairs_retained": True,
                        "near_direction_count": len(report["near_directions"])})
    return out


def main():
    p = argparse.ArgumentParser()
    p.add_argument("inputs", nargs="*", default=[str(ROOT / "results/sl3_F_2/upper_trace_family_20261013/family_inputs702_717.json")])
    p.add_argument("--out", default=str(HERE / "certificate.json"))
    args = p.parse_args()
    started = time.time()
    reports, sources = [], []
    for name in args.inputs:
        path = Path(name).resolve()
        blob = path.read_bytes()
        sources.append({"path": str(path.relative_to(ROOT)), "sha256": hashlib.sha256(blob).hexdigest()})
        for family in S.read_families(json.loads(blob)):
            A = family.get("lex_ordered_trace_A", family.get("A", family.get("trace_covectors")))
            assert A is not None
            report = audit(A, check_coefficients=True)
            report.update(seed=family.get("seed", family.get("family_seed")),
                          source=str(path.relative_to(ROOT)))
            reports.append(report)
    controls = positive_controls()
    out = {"status": "EXACT_NEAR_PAIR_DOMAINS_CHECKED", "source_files": sources,
           "reports": reports, "known19_positive_controls": controls,
           "elapsed_seconds": time.time() - started,
           "ordinary_unrestricted_factors": True,
           "zero_factors_allowed_in_theorem": True,
           "new_global_rank_bound_admitted": False,
           "formalization_status": "GENERIC_SLICE_LEMMAS_CHECKED_FINITE_SPECIALIZATION_PENDING"}
    Path(args.out).write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"forced_zero_counts": {r["seed"]: len(r["forced_zero_slots"]) for r in reports},
                      "positive19_modes": len(controls), "elapsed_seconds": out["elapsed_seconds"],
                      "output": args.out}, indent=2))


if __name__ == "__main__":
    main()
