"""Exact fixed-family reconstruction in near-compatible affine matrix cells.

All accepted candidates are checked on the actual512 trace and raw bracket
coefficients. Negative results concern only the supplied first factors.
"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[2]


def module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    out = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(out)
    return out


N = module("near_pair_filter", ROOT / "proofs/sl3_F_2/near_pair_cover/verify.py")
P = module("tracked_affine_cells", ROOT / "proofs/sl3_F_2/orientation_linear_span/project_slots.py")
V = module("raw_reconstruction_checks", ROOT / "code/sl3_F_2/reconstruct_matrix_cells.py")
C = N.C


def matrix_cell(b, c):
    return sum(c << (8 * j) for j in range(8) if (b >> j) & 1)


def embed_matrix(a, matrix):
    return sum(matrix << (64 * i) for i in range(8) if (a >> i) & 1)


def prepare(A):
    tight, spaces, failures = N.S.domains(A)
    if failures:
        return None, {"status": "CONTRACTION_FLOOR_FAILURE", "floor_violations": failures}
    weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
    near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
    slots, generators, origin = [], [], 0
    for t, (a, L) in enumerate(zip(A, spaces)):
        active_near = [x for x in near if C.dot(a, x)]
        active_tight = [x for x in tight if C.dot(a, x)]
        allowed = [b for b in range(1, 256) if C.rank(L + [b]) == len(L)]
        bad = {b: sum(any(C.dot(b, z) for z in C.RAD[x]) << i
                      for i, x in enumerate(active_near)) for b in allowed}
        pairs = {matrix_cell(b, c): (b, c) for b in allowed for c in allowed
                 if not bad[b] & bad[c]}
        if not active_tight:
            pairs[0] = (0, 0)
        if not pairs:
            return None, {"status": "EMPTY_TIGHT_ACTIVE_PAIR_DOMAIN", "slot": t,
                          "tight_active_directions": active_tight,
                          "near_active_directions": active_near}
        local_origin = next(iter(pairs))
        basis = N.S.basis(matrix ^ local_origin for matrix in pairs)
        pivots, kernel = P.tracked_basis(basis)
        assert not kernel
        labels = {}
        for matrix, pair in pairs.items():
            residual, value = P.reduce_with_labels(matrix ^ local_origin, pivots)
            assert residual == 0 and value not in labels
            labels[value] = pair
        slots.append({"slot": t, "offset": len(generators), "width": len(basis),
                      "pair_count": len(pairs), "basis": basis, "origin": local_origin,
                      "zero_allowed": not active_tight, "labels": labels})
        origin ^= embed_matrix(a, local_origin)
        generators.extend(embed_matrix(a, matrix) for matrix in basis)
    return (origin, generators, slots, tight, near), None


def run_case(case, out_dir, max_free):
    start = V.utc()
    A = case["A"]
    report = {**case, "started_utc": start, "no_solver_used": True,
              "cdcl_variables": 0, "cdcl_clauses": 0, "proof_trace_stored": False,
              "global_rank_bound_claim": None}
    prepared, failure = prepare(A)
    if failure is not None:
        report.update(failure)
    else:
        origin, generators, slots, tight, near = prepared
        pivots, kernel = P.tracked_basis(generators)
        residual, particular = P.reduce_with_labels(N.S.TARGET ^ origin, pivots)
        report.update(tight_directions=tight, near_directions=near,
                      local_pair_counts=[s["pair_count"] for s in slots],
                      local_affine_dimensions=[s["width"] for s in slots],
                      local_zero_allowed=[s["zero_allowed"] for s in slots],
                      affine_cells=len(generators), affine_system_rank=len(pivots),
                      free_affine_cells=len(kernel), affine_origin_hex=f"{origin:0128x}")
        if residual:
            report.update(status="NEAR_PAIR_AFFINE_HULL_INCONSISTENT",
                          affine_separation=N.S.linear_membership(generators, N.S.TARGET ^ origin))
        elif len(kernel) > max_free:
            report.update(status="SKIPPED_LARGE_NEAR_PAIR_AFFINE_SPACE")
        else:
            cells, count, minimum, example, hashes = particular, 0, None, None, set()
            witness_path = None
            for step in range(1 << len(kernel)):
                if step:
                    cells ^= kernel[(step & -step).bit_length() - 1]
                pairs = []
                for slot in slots:
                    value = (cells >> slot["offset"]) & ((1 << slot["width"]) - 1)
                    if value not in slot["labels"]:
                        break
                    pairs.append(slot["labels"][value])
                if len(pairs) != len(A):
                    continue
                terms = [(a, b, c) for a, (b, c) in zip(A, pairs)]
                raw = V.check_trace_and_raw(terms)
                nonzero = [term for term in terms if all(term)]
                count += 1
                n = len(nonzero)
                hashes.add(hashlib.sha256(json.dumps(sorted(nonzero)).encode()).hexdigest())
                minimum = n if minimum is None else min(minimum, n)
                if example is None or n < example["term_count"]:
                    example = {"term_count": n, "trace_terms": nonzero}
                if n <= 18:
                    path = out_dir / f"{case['label']}_rank{n}_witness.json"
                    raw_terms = [{"a": [(a >> i) & 1 for i in range(8)],
                                  "b": [(b >> i) & 1 for i in range(8)],
                                  "c": [(c >> i) & 1 for i in range(8)]}
                                 for a, b, c in raw]
                    path.write_text(json.dumps({"rank_upper": n, "terms": raw_terms,
                                                "all512_trace_and_raw_coefficients_checked": True}, indent=2) + "\n")
                    witness_path = str(path.relative_to(ROOT))
            report.update(status="COMPLETE_NEAR_PAIR_CELL_ENUMERATION",
                          parameter_assignments_examined=1 << len(kernel),
                          rank_one_solutions=count, distinct_unordered_trace_terms=len(hashes),
                          minimum_nonzero_terms_found=minimum, example=example,
                          upper18_witness=witness_path)
    report["stopped_utc"] = V.utc()
    path = out_dir / f"{case['label']}.json"
    path.write_text(json.dumps(report, indent=2) + "\n")
    return report


def main():
    p = argparse.ArgumentParser()
    p.add_argument("inputs", nargs="*")
    p.add_argument("--known19", action="store_true")
    p.add_argument("--mode", type=int, choices=range(3), action="append")
    p.add_argument("--max-free", type=int, default=20)
    p.add_argument("--out-dir", required=True)
    args = p.parse_args()
    assert 0 <= args.max_free <= 30
    paths = [Path(name) if Path(name).is_absolute() else ROOT / name for name in args.inputs]
    if args.known19:
        paths += [ROOT / "data/D19_F2.json"]
        paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses").glob("walk_r19_job*.json"))
    if not paths:
        p.error("Provide an input or --known19")
    out = Path(args.out_dir)
    if not out.is_absolute():
        out = ROOT / out
    out.mkdir(parents=True, exist_ok=True)
    start = V.utc()
    cases = [case for path in paths for case in V.cases_from(path, args.mode or [0, 1, 2])]
    assert len({case["label"] for case in cases}) == len(cases)
    reports = [run_case(case, out, args.max_free) for case in cases]
    summary = {"status": "NEAR_PAIR_CELL_RECONSTRUCTION_EXPERIMENT_COMPLETE",
               "started_utc": start, "stopped_utc": V.utc(),
               "code_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
               "max_free_cells": args.max_free, "no_solver_used": True,
               "cdcl_variables": 0, "cdcl_clauses": 0, "proof_trace_stored": False,
               "global_rank_bound_claim": None, "reports": reports}
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps({"cases": len(reports),
                      "complete_enumerations": sum(r["status"] == "COMPLETE_NEAR_PAIR_CELL_ENUMERATION" for r in reports),
                      "assignments": sum(r.get("parameter_assignments_examined", 0) for r in reports),
                      "solutions": sum(r.get("rank_one_solutions", 0) for r in reports),
                      "upper18_witnesses": [r["upper18_witness"] for r in reports if r.get("upper18_witness")]}, indent=2))


if __name__ == "__main__":
    main()
