"""Necessary orientation filters for fixed first factors of the actual tau.

No solver is used.  A passing report is not a tensor decomposition.  A failing
span report includes a 512-coordinate separating functional, checked directly
on every generator and on tau.  This module is usable by the analytic sampler.
"""
from itertools import product
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[3]
CORE_PATH = Path(__file__).parents[1] / "tight_radical_orientation" / "verify.py"
_spec = importlib.util.spec_from_file_location("tight_radical_core", CORE_PATH)
core = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(core)


def basis(vectors):
    """Return original independent input vectors, without changing their span."""
    chosen, pivots = [], {}
    for value in vectors:
        v = value
        while v:
            p = v.bit_length() - 1
            if p in pivots:
                v ^= pivots[p]
            else:
                pivots[p] = v
                chosen.append(value)
                break
    return chosen


def outer(a, b, c):
    """Bit index 64*i+8*j+k is the (i,j,k) trace coefficient."""
    out = 0
    for i in range(8):
        if (a >> i) & 1:
            for j in range(8):
                if (b >> j) & 1:
                    out ^= c << (64 * i + 8 * j)
    return out


TARGET = sum(core.TAU[i][j][k] << (64 * i + 8 * j + k)
             for i, j, k in product(range(8), repeat=3))


def linear_membership(generators, target=TARGET):
    pivots = {}
    for original in generators:
        v = original
        while v:
            p = v.bit_length() - 1
            if p in pivots:
                v ^= pivots[p]
            else:
                pivots[p] = v
                break
    residual = target
    for p in sorted(pivots, reverse=True):
        if (residual >> p) & 1:
            residual ^= pivots[p]
    result = {"generator_count": len(generators), "span_rank": len(pivots),
              "target_in_span": residual == 0}
    if residual:
        # Choose a free coordinate detecting the residual.  The triangular
        # equations below extend it to a functional annihilating the span.
        free = residual.bit_length() - 1
        assert free not in pivots
        functional = 1 << free
        for p in sorted(pivots):
            if core.dot(functional, pivots[p]):
                functional ^= 1 << p
        assert core.dot(functional, target) == 1
        assert all(core.dot(functional, g) == 0 for g in generators)
        result["separating_functional_hex"] = f"{functional:0128x}"
        result["separating_functional_checked"] = True
    return result


def domains(A):
    assert A and all(isinstance(a, int) and 0 < a < 256 for a in A)
    weights = {x: sum(core.dot(a, x) for a in A) for x in core.ROWS}
    floor_violations = [x for x in core.ROWS if weights[x] < core.RANK[x]]
    tight = [x for x in core.ROWS if weights[x] == core.RANK[x]]
    spaces = []
    for a in A:
        radical_basis = basis(y for x in tight if core.dot(a, x)
                              for y in core.RAD[x])
        allowed = [v for v in range(1, 256)
                   if all(core.dot(v, y) == 0 for y in radical_basis)]
        L = basis(allowed)
        assert len(L) + len(radical_basis) == 8
        spaces.append(L)
    return tight, spaces, floor_violations


def first_hall_violation(A, tight, spaces):
    for x in tight:
        active = [t for t, a in enumerate(A) if core.dot(a, x)]
        for mask in range(1, 1 << len(active)):
            subset = [t for s, t in enumerate(active) if (mask >> s) & 1]
            span_rank = core.rank(v for t in subset for v in spaces[t])
            if span_rank < len(subset):
                return {"x": x, "slice_rank": core.RANK[x],
                        "active_slots": active, "subset_slots": subset,
                        "subset_span_rank": span_rank,
                        "required_rank": len(subset)}
    return None


def affine_membership(A, spaces):
    """Use independent-pair restrictions in every two-dimensional domain.

    Higher-dimensional domains retain the unrestricted linear relaxation.
    The two-dimensional origins need not themselves constitute a tensor
    decomposition; only their affine span is being tested.
    """
    if any(len(L) < 2 for L in spaces):
        return {"tested": False, "reason": "tight_pair_dimension_failure"}
    origin, generators, two_dimensional = 0, [], []
    for t, (a, L) in enumerate(zip(A, spaces)):
        if len(L) == 2:
            u, v = L
            origin ^= outer(a, u, v)
            generators.extend([outer(a, u, u), outer(a, v, v),
                               outer(a, u, v) ^ outer(a, v, u)])
            two_dimensional.append(t)
        else:
            generators.extend(outer(a, u, v) for u in L for v in L)
    report = linear_membership(generators, TARGET ^ origin)
    report.update(tested=True, two_dimensional_slots=two_dimensional,
                  affine_origin_hex=f"{origin:0128x}")
    return report


def audit_family(A, check_hall=True):
    tight, spaces, floor_violations = domains(A)
    generators = [outer(a, u, v) for a, L in zip(A, spaces)
                  for u in L for v in L]
    result = {"A": A, "length": len(A), "floor_violations": floor_violations,
              "tight_directions": tight, "domain_bases": spaces,
              "domain_dimensions": [len(L) for L in spaces],
              "forced_zero_slots": [t for t, L in enumerate(spaces) if not L],
              "tight_pair_violations": [t for t, L in enumerate(spaces) if len(L) < 2],
              "linear_span": linear_membership(generators),
              "affine_span": affine_membership(A, spaces)}
    if check_hall:
        result["hall_violation"] = first_hall_violation(A, tight, spaces)
    return result


def known19_controls():
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    reports = []
    for path in paths:
        terms = [(core.pack(t["a"]), core.pack(t["b"]),
                  core.gram(core.pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        total = 0
        for a, b, c in terms:
            total ^= outer(a, b, c)
        assert total == TARGET
        for mode in range(3):
            A = [t[mode] for t in terms]
            report = audit_family(A)
            assert not report["floor_violations"]
            assert not report["forced_zero_slots"]
            assert not report["tight_pair_violations"]
            assert report["hall_violation"] is None
            assert report["linear_span"]["target_in_span"]
            assert report["affine_span"]["tested"]
            assert report["affine_span"]["target_in_span"]
            other = [m for m in range(3) if m != mode]
            for t, L in enumerate(report["domain_bases"]):
                for m in other:
                    assert core.rank(L + [terms[t][m]]) == len(L)
                if any(core.dot(A[t], x) for x in report["tight_directions"]):
                    assert core.rank([terms[t][m] for m in other]) == 2
            reports.append({"path": str(path.relative_to(ROOT)), "mode": mode,
                            "domain_dimensions": report["domain_dimensions"],
                            "linear_span_rank": report["linear_span"]["span_rank"],
                            "affine_span_rank": report["affine_span"]["span_rank"],
                            "full_tensor_checked": True,
                            "actual_opposite_factors_retained": True,
                            "hall_and_linear_span_passed": True})
    return reports


def read_families(source):
    if isinstance(source, list):
        return source
    if "families" in source:
        return source["families"]
    if "reports" in source:
        return source["reports"]
    return [source]


def main():
    p = argparse.ArgumentParser()
    p.add_argument("inputs", nargs="*")
    p.add_argument("--out", default=str(Path(__file__).with_name("certificate.json")))
    p.add_argument("--skip-hall", action="store_true")
    args = p.parse_args()
    inputs = args.inputs or [".work/analytic/anneal18_family_checked.json",
                             ".work/analytic/families18_batch.json",
                             ".work/analytic/families18_batch2.json"]
    sources, reports = [], []
    for rel in inputs:
        path = Path(rel)
        if not path.is_absolute():
            path = ROOT / path
        blob = path.read_bytes()
        sources.append({"path": str(path.relative_to(ROOT)),
                        "sha256": hashlib.sha256(blob).hexdigest()})
        for family in read_families(json.loads(blob)):
            A = family.get("lex_ordered_trace_A", family.get("A"))
            if A is None:
                raise ValueError("No first-factor array found in input family")
            report = audit_family(A, check_hall=not args.skip_hall)
            report.update(seed=family.get("seed", 11), input=str(path.relative_to(ROOT)))
            reports.append(report)
    output = {"status": "EXACT_NECESSARY_ORIENTATION_FILTERS_CHECKED",
              "not_a_global_rank_bound": True,
              "coefficient_index": "64*i+8*j+k",
              "source_files": sources, "reports": reports,
              "known19_positive_controls": known19_controls()}
    Path(args.out).write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({"families": len(reports),
                      "linear_span_failures": sum(not r["linear_span"]["target_in_span"]
                                                  for r in reports),
                      "hall_failures": sum(r.get("hall_violation") is not None for r in reports),
                      "positive19_modes": len(output["known19_positive_controls"]),
                      "output": args.out}, indent=2))


if __name__ == "__main__":
    main()
