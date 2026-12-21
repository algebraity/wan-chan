"""Necessary rank-one tests in affine projections of the coefficient system.

Every local equation is accompanied by a functional on all512 coefficients
and checked directly.  Passing every slot does not give simultaneous products.
"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("orientation_span", HERE / "verify.py")
span = importlib.util.module_from_spec(spec)
spec.loader.exec_module(span)
core = span.core


def tracked_basis(vectors):
    pivots, kernel = {}, []
    for i, value in enumerate(vectors):
        v, combination = value, 1 << i
        while v:
            p = v.bit_length() - 1
            if p in pivots:
                old, label = pivots[p]
                v ^= old
                combination ^= label
            else:
                pivots[p] = (v, combination)
                break
        if not v:
            kernel.append(combination)
    return pivots, kernel


def reduce_with_labels(target, pivots):
    residual, combination = target, 0
    for p in sorted(pivots, reverse=True):
        if (residual >> p) & 1:
            value, label = pivots[p]
            residual ^= value
            combination ^= label
    return residual, combination


def xor_selected(vectors, mask):
    out = 0
    while mask:
        bit = mask & -mask
        out ^= vectors[bit.bit_length() - 1]
        mask ^= bit
    return out


def coefficient_system(A, spaces):
    origin, generators, slots = 0, [], []
    for t, (a, L) in enumerate(zip(A, spaces)):
        offset = len(generators)
        d = len(L)
        if d == 2:
            u, v = L
            origin ^= span.outer(a, u, v)
            generators.extend([span.outer(a, u, u), span.outer(a, v, v),
                               span.outer(a, u, v) ^ span.outer(a, v, u)])
            width = 3
        else:
            generators.extend(span.outer(a, u, v) for u in L for v in L)
            width = d * d
        slots.append({"slot": t, "dimension": d, "offset": offset, "width": width})
    return origin, generators, slots


def annihilators(vectors, width):
    pivots, _ = tracked_basis(vectors)
    result = []
    for free in range(width):
        if free in pivots:
            continue
        f = 1 << free
        for p in sorted(pivots):
            if core.dot(f, pivots[p][0]):
                f ^= 1 << p
        assert all(core.dot(f, v) == 0 for v in vectors)
        result.append(f)
    assert len(result) + len(pivots) == width
    return result, len(pivots)


def local_cells(b, c, d):
    matrix = sum(c << (i * d) for i in range(d) if (b >> i) & 1)
    if d == 2:
        assert ((matrix >> 1) ^ (matrix >> 2)) & 1 == 1
        return (matrix & 1) | (((matrix >> 3) & 1) << 1) | (((matrix >> 2) & 1) << 2)
    return matrix


def rank_one_in_projection(d, independent, equations):
    def satisfies(value):
        return all(core.dot(value, e["local_functional"]) == e["rhs"] for e in equations)
    if not independent and satisfies(0):
        return {"exists": True, "witness_coefficients_BC": [0, 0], "pairs_tested": 1}
    tested = 0
    for b in range(1, 1 << d):
        for c in range(1, 1 << d):
            if independent and b == c:
                continue
            tested += 1
            value = local_cells(b, c, d)
            if satisfies(value):
                return {"exists": True, "witness_coefficients_BC": [b, c],
                        "pairs_tested": tested}
    expected = ((1 << d) - 1) * ((1 << d) - (2 if independent else 1))
    assert tested == expected
    return {"exists": False, "all_eligible_pairs_exhausted": True,
            "pairs_tested": tested, "zero_matrix_tested": not independent}


def audit_family(A):
    tight, spaces, floor_violations = span.domains(A)
    if floor_violations:
        return {"A": A, "tested": False, "reason": "contraction_floor_failure"}
    if any(len(L) < 2 for L in spaces):
        return {"A": A, "tested": False, "reason": "tight_pair_dimension_failure"}
    origin, generators, slots = coefficient_system(A, spaces)
    target = span.TARGET ^ origin
    pivots, kernel = tracked_basis(generators)
    residual, particular = reduce_with_labels(target, pivots)
    if residual:
        return {"A": A, "tested": False, "reason": "affine_coefficient_system_inconsistent",
                "affine_span": span.affine_membership(A, spaces)}
    assert xor_selected(generators, particular) == target
    assert all(xor_selected(generators, k) == 0 for k in kernel)
    assert len(kernel) + len(pivots) == len(generators)
    # The transpose maps a full512-coordinate functional to its evaluations
    # on the generators.  It supplies directly checkable local equations.
    transpose_rows = [sum(((g >> j) & 1) << i for i, g in enumerate(generators))
                      for j in range(512)]
    row_pivots, _ = tracked_basis(transpose_rows)
    assert len(row_pivots) == len(pivots)
    slot_reports = []
    for record in slots:
        t, d, offset, width = (record[k] for k in ["slot", "dimension", "offset", "width"])
        mask = (1 << width) - 1
        projected = [(k >> offset) & mask for k in kernel]
        local_origin = (particular >> offset) & mask
        fs, projection_rank = annihilators(projected, width)
        equations = []
        for f in fs:
            global_f = f << offset
            residual_f, h = reduce_with_labels(global_f, row_pivots)
            assert residual_f == 0
            rhs = core.dot(f, local_origin)
            assert all(core.dot(h, g) == ((global_f >> i) & 1)
                       for i, g in enumerate(generators))
            assert core.dot(h, target) == rhs
            equations.append({"local_functional": f, "rhs": rhs,
                              "full_tensor_functional_hex": f"{h:0128x}",
                              "all_generator_pairings_checked": True,
                              "target_pairing_checked": True})
        independent = any(core.dot(A[t], x) for x in tight)
        assert d != 2 or independent
        local = rank_one_in_projection(d, independent, equations)
        local.update(record, independent_pair_required=independent,
                     affine_projection_dimension=projection_rank,
                     local_origin=local_origin,
                     projected_kernel_basis=span.basis(projected),
                     affine_equations=equations)
        slot_reports.append(local)
    return {"A": A, "tested": True, "not_a_decomposition": True,
            "tight_directions": tight, "domain_bases": spaces,
            "affine_origin_hex": f"{origin:0128x}",
            "coefficient_generator_count": len(generators),
            "coefficient_system_rank": len(pivots),
            "coefficient_solution_dimension": len(kernel),
            "empty_rank_one_slots": [r["slot"] for r in slot_reports if not r["exists"]],
            "slot_reports": slot_reports}


def coordinates(L, value):
    values = [xor_selected(L, mask) for mask in range(1 << len(L))]
    assert len(set(values)) == len(values)
    return values.index(value)


def controls():
    paths = [span.ROOT / "data/D19_F2.json"]
    paths += sorted((span.ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    out = []
    for path in paths:
        terms = [(core.pack(t["a"]), core.pack(t["b"]), core.gram(core.pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        total = 0
        for term in terms:
            total ^= span.outer(*term)
        assert total == span.TARGET
        for mode in range(3):
            A = [t[mode] for t in terms]
            report = audit_family(A)
            assert report["tested"] and not report["empty_rank_one_slots"]
            other = [m for m in range(3) if m != mode]
            for r, L in zip(report["slot_reports"], report["domain_bases"]):
                t = r["slot"]
                b, c = [coordinates(L, terms[t][m]) for m in other]
                if r["independent_pair_required"]:
                    assert b != c and b != 0 and c != 0
                local = local_cells(b, c, len(L))
                assert all(core.dot(local, e["local_functional"]) == e["rhs"]
                           for e in r["affine_equations"])
            out.append({"path": str(path.relative_to(span.ROOT)), "mode": mode,
                        "actual512_coefficients_checked": True,
                        "actual_rank_one_products_retained_in_every_projection": True,
                        "solution_dimension": report["coefficient_solution_dimension"]})
    return out


def main():
    p = argparse.ArgumentParser()
    p.add_argument("inputs", nargs="+", help="JSON fixed-family exports")
    p.add_argument("--out", required=True)
    p.add_argument("--skip-controls", action="store_true")
    args = p.parse_args()
    reports, sources = [], []
    for rel in args.inputs:
        path = Path(rel)
        if not path.is_absolute():
            path = span.ROOT / path
        blob = path.read_bytes()
        sources.append({"path": str(path.relative_to(span.ROOT)),
                        "sha256": hashlib.sha256(blob).hexdigest()})
        for f in span.read_families(json.loads(blob)):
            A = f.get("lex_ordered_trace_A", f.get("A"))
            r = audit_family(A)
            r.update(seed=f.get("seed"), input=str(path.relative_to(span.ROOT)))
            reports.append(r)
    positive = [] if args.skip_controls else controls()
    output = {"status": "NECESSARY_AFFINE_SLOT_PROJECTIONS_CHECKED",
              "not_a_global_rank_bound": True, "source_files": sources,
              "reports": reports, "known19_positive_controls": positive}
    Path(args.out).write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({"reports": [{"seed": r.get("seed"), "tested": r["tested"],
                                  "reason": r.get("reason"),
                                  "empty_rank_one_slots": r.get("empty_rank_one_slots")}
                                 for r in reports],
                      "positive19_modes": len(positive), "output": args.out}, indent=2))


if __name__ == "__main__":
    main()
