"""Independent row-elimination replay of canonical matrix-cell experiments.

Uses packed3x3 matrices and exhaustive eight-bit subspace tests; does not
import the reconstruction code or its tracked-column elimination helpers.
"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[2]
PACKED = ROOT / "proofs/sl3_F_2/cross_mode_directions18/independent_audit.py"
spec = importlib.util.spec_from_file_location("independent_packed_tensor", PACKED)
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
TARGET = sum(C.TAU[i][j][k] << (64 * i + 8 * j + k)
             for i in range(8) for j in range(8) for k in range(8))
RAD = {x: [v for v in range(1, 256) if all(C.dot(v, row) == 0 for row in rows)]
       for x, rows in C.ROWS.items()}
GRAM = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS)) for a in C.BASIS]


def gram(v):
    return sum(C.dot(v, row) << i for i, row in enumerate(GRAM))


def outer(a, b, c):
    return sum(c << (64 * i + 8 * j) for i in range(8) for j in range(8)
               if (a >> i) & 1 and (b >> j) & 1)


def xor_vectors(L, mask):
    out = 0
    for i, v in enumerate(L):
        if (mask >> i) & 1:
            out ^= v
    return out


def domain_basis(A):
    weight = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
    assert all(weight[x] >= C.RANK[x] for x in C.ROWS)
    tight = [x for x in C.ROWS if weight[x] == C.RANK[x]]
    spaces = []
    for a in A:
        constraints = [v for x in tight if C.dot(a, x) for v in RAD[x]]
        allowed = [v for v in range(1, 256) if all(C.dot(v, z) == 0 for z in constraints)]
        values, basis = {0}, []
        for v in allowed:
            if v not in values:
                basis.append(v)
                values |= {x ^ v for x in values}
        assert len(values) == len(allowed) + 1 == 1 << len(basis)
        spaces.append(basis)
    return tight, spaces


def system(A, spaces):
    origin, vectors, slots = 0, [], []
    for a, L in zip(A, spaces):
        d, offset = len(L), len(vectors)
        if d == 2:
            u, v = L
            origin ^= outer(a, u, v)
            vectors += [outer(a, u, u), outer(a, v, v), outer(a, u, v) ^ outer(a, v, u)]
            width = 3
        else:
            vectors += [outer(a, u, v) for u in L for v in L]
            width = d * d
        slots.append((offset, width, d))
    return origin, vectors, slots


def eliminate_rows(vectors, target):
    rows = [(sum(((v >> j) & 1) << i for i, v in enumerate(vectors)), (target >> j) & 1)
            for j in range(512)]
    pivots = {}
    for value, rhs in rows:
        while value:
            p = value.bit_length() - 1
            if p not in pivots:
                pivots[p] = value, rhs
                break
            old, old_rhs = pivots[p]
            value ^= old
            rhs ^= old_rhs
        assert value or rhs == 0
    free = [i for i in range(len(vectors)) if i not in pivots]
    return pivots, free


def solve_assignment(assignment, free, pivots):
    value = sum(((assignment >> i) & 1) << p for i, p in enumerate(free))
    for p in sorted(pivots):
        row, rhs = pivots[p]
        if C.dot(value, row) ^ rhs:
            value ^= 1 << p
    return value


def factor_rows(cells, slot):
    offset, width, d = slot
    value = (cells >> offset) & ((1 << width) - 1)
    if d == 2:
        alpha, delta, gamma = [(value >> i) & 1 for i in range(3)]
        rows = [alpha | ((1 ^ gamma) << 1), gamma | (delta << 1)]
    else:
        rows = [(value >> (i * d)) & ((1 << d) - 1) for i in range(d)]
    distinct = set(rows) - {0}
    if len(distinct) > 1:
        return None
    if not distinct:
        return 0, 0
    c = next(iter(distinct))
    return sum((row == c) << i for i, row in enumerate(rows)), c


def check_terms(terms):
    total = 0
    for t in terms:
        total ^= outer(*t)
    assert total == TARGET
    assert all(gram(gram(c)) == c for _, _, c in terms)
    raw = [(a, b, gram(c)) for a, b, c in terms if all((a, b, c))]
    positions = [1, 2, 3, 5, 6, 7, 0, 8]
    for i in range(8):
        for j in range(8):
            bracket = C.multiply(C.BASIS[i], C.BASIS[j]) ^ C.multiply(C.BASIS[j], C.BASIS[i])
            for k, position in enumerate(positions):
                assert sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                           for a, b, c in raw) % 2 == ((bracket >> position) & 1)
    return len(raw)


def source_families(path):
    """Independently tie reported arrays to the frozen input, not just its hash."""
    source = json.loads(path.read_text())
    if isinstance(source, dict) and "terms" in source:
        terms = [(sum(bit << i for i, bit in enumerate(t["a"])),
                  sum(bit << i for i, bit in enumerate(t["b"])),
                  gram(sum(bit << i for i, bit in enumerate(t["c"]))))
                 for t in source["terms"]]
        check_terms(terms)
        return {f"{path.stem}_mode{mode}": [term[mode] for term in terms]
                for mode in range(3)}
    families = source if isinstance(source, list) else source.get(
        "families", source.get("records", source.get("reports", [source])))
    out = {}
    for index, family in enumerate(families):
        seed = family.get("seed", family.get("family_seed", index))
        A = family.get("lex_ordered_trace_A", family.get("trace_covectors", family.get("A")))
        assert A is not None
        label = f"{path.stem}_seed{seed}"
        assert label not in out
        out[label] = A
    return out


def main():
    p = argparse.ArgumentParser()
    p.add_argument("summary")
    args = p.parse_args()
    path = Path(args.summary)
    if not path.is_absolute():
        path = ROOT / path
    data = json.loads(path.read_text())
    assert hashlib.sha256((ROOT / "code/sl3_F_2/reconstruct_matrix_cells.py").read_bytes()).hexdigest() == data["code_sha256"]
    reports = []
    for r in data["reports"]:
        source = ROOT / r["source"]
        assert hashlib.sha256(source.read_bytes()).hexdigest() == r["source_sha256"]
        A = r["A"]
        assert A == source_families(source)[r["label"]]
        tight, spaces = domain_basis(A)
        assert tight == r["tight_directions"]
        assert [len(L) for L in spaces] == r["domain_dimensions"]
        origin, vectors, slots = system(A, spaces)
        pivots, free = eliminate_rows(vectors, TARGET ^ origin)
        assert len(vectors) == r["affine_cells"] and len(pivots) == r["affine_system_rank"]
        assert len(free) == r["free_affine_cells"]
        if r["status"] == "SKIPPED_LARGE_AFFINE_SPACE":
            assert len(free) > data["max_free_cells"]
            reports.append({"label": r["label"], "independently_checked_large_space_skip": True})
            continue
        assert r["status"] == "COMPLETE_FINITE_PARAMETER_ENUMERATION"
        count, minimum, hashes = 0, None, set()
        for assignment in range(1 << len(free)):
            cells = solve_assignment(assignment, free, pivots)
            factors = [factor_rows(cells, slot) for slot in slots]
            if any(pair is None for pair in factors):
                continue
            terms = [(a, xor_vectors(L, b), xor_vectors(L, c))
                     for a, L, (b, c) in zip(A, spaces, factors)]
            n = check_terms(terms)
            nonzero = [term for term in terms if all(term)]
            hashes.add(hashlib.sha256(json.dumps(sorted(nonzero)).encode()).hexdigest())
            count += 1
            minimum = n if minimum is None else min(minimum, n)
        assert count == r["rank_one_solutions"]
        assert minimum == r["minimum_nonzero_terms_found"]
        assert len(hashes) == r["distinct_unordered_trace_terms"]
        assert 1 << len(free) == r["parameter_assignments_examined"]
        if r["example"] is None:
            assert count == 0
        else:
            assert check_terms(r["example"]["trace_terms"]) == r["example"]["term_count"]
        reports.append({"label": r["label"], "independent_row_elimination_replayed": True,
                        "assignments": 1 << len(free), "rank_one_solutions": count,
                        "minimum_nonzero_terms": minimum, "trace512_and_raw512_checked": True})
    report = {"status": "INDEPENDENT_MATRIX_CELL_RECONSTRUCTION_REPLAY_PASSED",
              "summary_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
              "independent_tensor_source": "packed3x3 commutators and trace",
              "independent_affine_solver": "row elimination with direct free-variable assignments",
              "no_solver_used": True, "global_rank_bound_claim": None, "reports": reports}
    out = path.with_name("verification.json")
    out.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"reports": len(reports),
                      "complete_enumerations": sum(r.get("independent_row_elimination_replayed", False) for r in reports),
                      "total_assignments": sum(r.get("assignments", 0) for r in reports),
                      "output": str(out)}, indent=2))


if __name__ == "__main__":
    main()
