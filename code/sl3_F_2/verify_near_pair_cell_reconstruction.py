"""Independent exact near-pair affine-cell reconstruction replay.

No imports from the primary near-pair filter or reconstruction tool. Local
spaces use low-pivot reduced bases; global equations use row elimination.
"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location(
    "independent_actual_reconstruction_core", ROOT / "code/sl3_F_2/verify_matrix_cell_reconstruction.py")
V = importlib.util.module_from_spec(spec)
spec.loader.exec_module(V)
C = V.C


def embed(a, matrix):
    return sum(matrix << (64 * i) for i in range(8) if (a >> i) & 1)


def local_basis(differences):
    pivots = {}
    for difference in differences:
        value = difference
        while value:
            p = (value & -value).bit_length() - 1
            if p in pivots:
                value ^= pivots[p]
            else:
                pivots[p] = value
                break
    return [(p, pivots[p]) for p in sorted(pivots)]


def local_coordinates(matrix, basis):
    value, mask = matrix, 0
    for i, (p, vector) in enumerate(basis):
        if (value >> p) & 1:
            value ^= vector
            mask ^= 1 << i
    assert value == 0
    return mask


def prepare(A):
    weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
    failures = [x for x in C.ROWS if weights[x] < C.RANK[x]]
    if failures:
        return None, {"status": "CONTRACTION_FLOOR_FAILURE", "floor_violations": failures}
    tight = [x for x in C.ROWS if weights[x] == C.RANK[x]]
    near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
    generators, origin, slots = [], 0, []
    for t, a in enumerate(A):
        xt = [x for x in tight if C.dot(a, x)]
        xn = [x for x in near if C.dot(a, x)]
        allowed = [b for b in range(1, 256)
                   if all(C.dot(b, z) == 0 for x in xt for z in V.RAD[x])]
        bad = {b: sum(any(C.dot(b, z) for z in V.RAD[x]) << i for i, x in enumerate(xn))
               for b in allowed}
        pairs = {sum(c << (8 * j) for j in range(8) if (b >> j) & 1): (b, c)
                 for b in allowed for c in allowed if not bad[b] & bad[c]}
        if not xt:
            pairs[0] = (0, 0)
        if not pairs:
            return None, {"status": "EMPTY_TIGHT_ACTIVE_PAIR_DOMAIN", "slot": t,
                          "tight_active_directions": xt, "near_active_directions": xn}
        local_origin = min(pairs)
        basis = local_basis(matrix ^ local_origin for matrix in sorted(pairs))
        labels = {local_coordinates(matrix ^ local_origin, basis): pair
                  for matrix, pair in pairs.items()}
        assert len(labels) == len(pairs)
        slots.append({"offset": len(generators), "width": len(basis),
                      "labels": labels, "pair_count": len(pairs), "zero_allowed": not xt})
        origin ^= embed(a, local_origin)
        generators.extend(embed(a, vector) for p, vector in basis)
    return (origin, generators, slots, tight, near), None


def eliminate_rows(vectors, target):
    pivots, consistent = {}, True
    for coordinate in range(512):
        value = sum(((v >> coordinate) & 1) << i for i, v in enumerate(vectors))
        rhs = (target >> coordinate) & 1
        while value:
            p = value.bit_length() - 1
            if p not in pivots:
                pivots[p] = value, rhs
                break
            old, old_rhs = pivots[p]
            value ^= old
            rhs ^= old_rhs
        if value == 0 and rhs:
            consistent = False
    free = [i for i in range(len(vectors)) if i not in pivots]
    return pivots, free, consistent


def independently_replay(r, max_free):
    source = ROOT / r["source"]
    assert hashlib.sha256(source.read_bytes()).hexdigest() == r["source_sha256"]
    A = r["A"]
    assert A == V.source_families(source)[r["label"]]
    system, failure = prepare(A)
    if failure:
        assert all(r[key] == value for key, value in failure.items())
        return {"label": r["label"], "independent_geometric_failure_verified": failure}
    origin, generators, slots, tight, near = system
    assert tight == r["tight_directions"] and near == r["near_directions"]
    assert [slot["pair_count"] for slot in slots] == r["local_pair_counts"]
    assert [slot["width"] for slot in slots] == r["local_affine_dimensions"]
    assert [slot["zero_allowed"] for slot in slots] == r["local_zero_allowed"]
    assert len(generators) == r["affine_cells"]
    pivots, free, consistent = eliminate_rows(generators, V.TARGET ^ origin)
    assert len(pivots) == r["affine_system_rank"] and len(free) == r["free_affine_cells"]
    if not consistent:
        assert r["status"] == "NEAR_PAIR_AFFINE_HULL_INCONSISTENT"
        f = int(r["affine_separation"]["separating_functional_hex"], 16)
        assert all(C.dot(f, vector) == 0 for vector in generators)
        assert C.dot(f, V.TARGET ^ origin) == 1
        return {"label": r["label"], "independent_affine_inconsistency_verified": True,
                "separating_functional_rechecked_against_independent_basis_and_origin": True}
    if len(free) > max_free:
        assert r["status"] == "SKIPPED_LARGE_NEAR_PAIR_AFFINE_SPACE"
        return {"label": r["label"], "independent_large_space_skip_verified": True}
    assert r["status"] == "COMPLETE_NEAR_PAIR_CELL_ENUMERATION"
    particular = V.solve_assignment(0, free, pivots)
    kernel = [V.solve_assignment(1 << i, free, pivots) ^ particular for i in range(len(free))]
    cells, count, minimum, hashes = particular, 0, None, set()
    for step in range(1 << len(free)):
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
        n = V.check_terms(terms)
        count += 1
        minimum = n if minimum is None else min(minimum, n)
        hashes.add(hashlib.sha256(json.dumps(sorted(t for t in terms if all(t))).encode()).hexdigest())
    assert count == r["rank_one_solutions"]
    assert minimum == r["minimum_nonzero_terms_found"]
    assert len(hashes) == r["distinct_unordered_trace_terms"]
    assert 1 << len(free) == r["parameter_assignments_examined"]
    if r["example"] is None:
        assert count == 0
    else:
        assert V.check_terms(r["example"]["trace_terms"]) == r["example"]["term_count"]
    return {"label": r["label"], "independent_exact_enumeration_passed": True,
            "assignments": 1 << len(free), "solutions": count, "minimum_terms": minimum,
            "actual512_trace_and_raw_coefficients_verified": True}


def main():
    p = argparse.ArgumentParser()
    p.add_argument("summary")
    args = p.parse_args()
    path = Path(args.summary)
    if not path.is_absolute():
        path = ROOT / path
    data = json.loads(path.read_text())
    assert hashlib.sha256((ROOT / "code/sl3_F_2/reconstruct_near_pair_cells.py").read_bytes()).hexdigest() == data["code_sha256"]
    reports = [independently_replay(r, data["max_free_cells"]) for r in data["reports"]]
    out = {"status": "INDEPENDENT_NEAR_PAIR_CELL_RECONSTRUCTION_VERIFIED",
           "summary_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
           "tensor_source": "actual packed3x3 commutators and trace",
           "local_basis_method": "low-pivot reduced bases with minimum local origins",
           "global_equation_method": "row elimination and explicit free-variable assignments",
           "no_solver_used": True, "global_rank_bound_claim": None, "reports": reports}
    output = path.with_name("verification.json")
    output.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"status": out["status"], "cases": len(reports),
                      "complete_enumerations": sum(r.get("independent_exact_enumeration_passed", False) for r in reports),
                      "assignments": sum(r.get("assignments", 0) for r in reports),
                      "solutions": sum(r.get("solutions", 0) for r in reports)}, indent=2))


if __name__ == "__main__":
    main()
