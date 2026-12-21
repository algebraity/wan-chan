"""Exact finite upper search in a fixed family's affine matrix-cell system.

No SAT solver is invoked.  Every reconstructed candidate is checked against
all512 actual bracket coefficients as well as the trace tensor.  Large affine
spaces are explicitly skipped; no global lower bound follows from this tool.
"""
from datetime import datetime, timezone
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import time

ROOT = Path(__file__).resolve().parents[2]
P = ROOT / "proofs/sl3_F_2/orientation_linear_span/project_slots.py"
spec = importlib.util.spec_from_file_location("matrix_cell_core", P)
M = importlib.util.module_from_spec(spec)
spec.loader.exec_module(M)
SPAN, CORE = M.span, M.core
RAW = [[[CORE.bracket(CORE.MATS[i], CORE.MATS[j])[p][q]
         for p, q in [(0, 1), (0, 2), (1, 0), (1, 2), (2, 0), (2, 1), (0, 0), (2, 2)]]
        for j in range(8)] for i in range(8)]


def utc():
    return datetime.now(timezone.utc).isoformat()


def unpack(value):
    return [(value >> i) & 1 for i in range(8)]


def cells_to_matrix(value, dimension):
    if dimension == 2:
        alpha, delta, gamma = [(value >> i) & 1 for i in range(3)]
        return alpha | ((1 ^ gamma) << 1) | (gamma << 2) | (delta << 3)
    return value


def factor_matrix(value, dimension):
    rows = [(value >> (i * dimension)) & ((1 << dimension) - 1)
            for i in range(dimension)]
    c = next((row for row in rows if row), 0)
    if not c:
        return 0, 0
    if any(row not in (0, c) for row in rows):
        return None
    b = sum((row == c) << i for i, row in enumerate(rows))
    assert sum(c << (i * dimension) for i in range(dimension) if (b >> i) & 1) == value
    return b, c


def check_trace_and_raw(terms):
    total = 0
    for term in terms:
        total ^= SPAN.outer(*term)
    assert total == SPAN.TARGET
    raw = [(a, b, CORE.gram(c)) for a, b, c in terms if a and b and c]
    assert all(CORE.gram(CORE.gram(c)) == c for _, _, c in terms)
    assert all(sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                   for a, b, c in raw) % 2 == RAW[i][j][k]
               for i in range(8) for j in range(8) for k in range(8))
    return raw


def run_case(case, out, max_free):
    A = case["A"]
    record = {"label": case["label"], "A": A, "length": len(A),
              "source": case["source"], "source_sha256": case["source_sha256"],
              "started_utc": utc(), "method": "exact affine matrix-cell enumeration",
              "cdcl_variables": 0, "cdcl_clauses": 0,
              "global_rank_bound_claim": None}
    start = time.monotonic()
    tight, spaces, floors = SPAN.domains(A)
    record.update(tight_directions=tight, domain_dimensions=[len(L) for L in spaces])
    if floors:
        record.update(status="CONTRACTION_FLOOR_FAILURE", directions=floors)
    elif any(len(L) < 2 for L in spaces):
        record.update(status="TIGHT_PAIR_DOMAIN_FAILURE")
    else:
        origin, generators, slots = M.coefficient_system(A, spaces)
        pivots, kernel = M.tracked_basis(generators)
        residual, particular = M.reduce_with_labels(SPAN.TARGET ^ origin, pivots)
        record.update(affine_cells=len(generators), affine_system_rank=len(pivots),
                      free_affine_cells=len(kernel))
        if residual:
            record.update(status="AFFINE_SYSTEM_INCONSISTENT",
                          affine_span=SPAN.affine_membership(A, spaces))
        elif len(kernel) > max_free:
            record.update(status="SKIPPED_LARGE_AFFINE_SPACE", maximum_free_cells=max_free)
        else:
            assert M.xor_selected(generators, particular) == SPAN.TARGET ^ origin
            assert all(M.xor_selected(generators, k) == 0 for k in kernel)
            assert len(kernel) + len(pivots) == len(generators)
            cells, solution_count, minimum, example = particular, 0, None, None
            hashes = set()
            for assignment in range(1 << len(kernel)):
                if assignment:
                    cells ^= kernel[(assignment & -assignment).bit_length() - 1]
                factors = []
                for slot, L in zip(slots, spaces):
                    block = (cells >> slot["offset"]) & ((1 << slot["width"]) - 1)
                    pair = factor_matrix(cells_to_matrix(block, len(L)), len(L))
                    if pair is None:
                        break
                    factors.append(pair)
                else:
                    terms = [(a, M.xor_selected(L, b), M.xor_selected(L, c))
                             for a, L, (b, c) in zip(A, spaces, factors)]
                    raw = check_trace_and_raw(terms)
                    nonzero = [term for term in terms if all(term)]
                    digest = hashlib.sha256(json.dumps(sorted(nonzero)).encode()).hexdigest()
                    hashes.add(digest)
                    solution_count += 1
                    minimum = len(raw) if minimum is None else min(minimum, len(raw))
                    if example is None:
                        example = {"gray_assignment_index": assignment,
                                   "trace_terms": nonzero, "term_count": len(raw),
                                   "unordered_trace_terms_sha256": digest,
                                   "trace512_and_raw512_checked": True}
                    if len(raw) <= 18:
                        witness = {"field": 2, "shape": [8, 8, 8], "algebra": "sl3_bracket",
                                   "rank": len(raw), "rank_is_decomposition_term_count": True,
                                   "source": "Exact affine matrix-cell reconstruction; all512 actual bracket coefficients checked.",
                                   "terms": [{"a": unpack(a), "b": unpack(b), "c": unpack(c)}
                                             for a, b, c in raw]}
                        path = out / f"R{len(raw)}_{case['label']}_{assignment}.json"
                        path.write_text(json.dumps(witness, indent=2) + "\n")
                        print("UPPER_WITNESS", str(path), flush=True)
            record.update(status="COMPLETE_FINITE_PARAMETER_ENUMERATION",
                          parameter_assignments_examined=1 << len(kernel),
                          rank_one_solutions=solution_count,
                          distinct_unordered_trace_terms=len(hashes),
                          minimum_nonzero_terms_found=minimum,
                          every_reconstructed_solution_trace512_and_raw512_checked=True,
                          example=example)
    record.update(stopped_utc=utc(), elapsed_s=time.monotonic() - start)
    (out / f"{case['label']}.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps({k: record.get(k) for k in ["label", "status", "free_affine_cells",
                                               "parameter_assignments_examined", "rank_one_solutions",
                                               "minimum_nonzero_terms_found", "elapsed_s"]}), flush=True)
    return record


def cases_from(path, modes):
    blob = path.read_bytes()
    source = json.loads(blob)
    provenance = {"source": str(path.relative_to(ROOT)), "source_sha256": hashlib.sha256(blob).hexdigest()}
    if "terms" in source:
        terms = [(CORE.pack(t["a"]), CORE.pack(t["b"]), CORE.gram(CORE.pack(t["c"])))
                 for t in source["terms"]]
        check_trace_and_raw(terms)
        return [{"A": [t[mode] for t in terms], "label": f"{path.stem}_mode{mode}", **provenance}
                for mode in modes]
    families = source if isinstance(source, list) else source.get("families", source.get("records", source.get("reports", [source])))
    out = []
    for index, family in enumerate(families):
        A = family.get("lex_ordered_trace_A", family.get("trace_covectors", family.get("A")))
        if A is None:
            raise ValueError("Input has no fixed first-factor array")
        seed = family.get("seed", family.get("family_seed", index))
        out.append({"A": A, "label": f"{path.stem}_seed{seed}", **provenance})
    return out


def main():
    p = argparse.ArgumentParser()
    p.add_argument("inputs", nargs="*")
    p.add_argument("--known19", action="store_true")
    p.add_argument("--mode", type=int, choices=range(3), action="append")
    p.add_argument("--max-free", type=int, default=20)
    p.add_argument("--out-dir", required=True)
    args = p.parse_args()
    assert 0 <= args.max_free <= 30
    paths = [Path(x) if Path(x).is_absolute() else ROOT / x for x in args.inputs]
    if args.known19:
        paths += [ROOT / "data/D19_F2.json"]
        paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses").glob("walk_r19_job*.json"))
    if not paths:
        p.error("Provide at least one input or --known19")
    out = Path(args.out_dir)
    if not out.is_absolute():
        out = ROOT / out
    out.mkdir(parents=True, exist_ok=True)
    start = utc()
    cases = [case for path in paths for case in cases_from(path, args.mode or [0, 1, 2])]
    assert len({c["label"] for c in cases}) == len(cases)
    reports = [run_case(case, out, args.max_free) for case in cases]
    summary = {"status": "FIXED_FAMILY_RECONSTRUCTION_EXPERIMENT_COMPLETE",
               "started_utc": start, "stopped_utc": utc(),
               "code_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
               "max_free_cells": args.max_free, "no_solver_used": True,
               "cdcl_variables": 0, "cdcl_clauses": 0,
               "proof_trace_stored": False, "global_rank_bound_claim": None,
               "reports": reports}
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")


if __name__ == "__main__":
    main()
