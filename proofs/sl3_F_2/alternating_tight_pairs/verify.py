"""Check finite dimension<2 obstructions and all known19 positive controls."""
from pathlib import Path
import importlib.util
import json

HERE = Path(__file__).resolve().parent
SPAN_PATH = HERE.parent / "orientation_linear_span" / "verify.py"
spec = importlib.util.spec_from_file_location("orientation_linear_span", SPAN_PATH)
span = importlib.util.module_from_spec(spec)
spec.loader.exec_module(span)
core = span.core
assert all(core.TAU[i][j][j] == 0 for i in range(8) for j in range(8))
assert all(core.ROWS[x][j] >> j & 1 == 0 for x in core.ROWS for j in range(8))


def certificate(A):
    report = span.audit_family(A)
    bad = report["tight_pair_violations"]
    assert bad
    t = bad[0]
    active = [x for x in report["tight_directions"] if core.dot(A[t], x)]
    assert active
    chosen, vectors = [], []
    for x in active:
        for y in core.RAD[x]:
            if core.rank(vectors + [y]) > len(vectors):
                vectors.append(y)
                chosen.append({"x": x, "radical_vector": y,
                               "slice_rank": core.RANK[x],
                               "weight": sum(core.dot(a, x) for a in A)})
    assert len(vectors) >= 7
    assert len(vectors) + report["domain_dimensions"][t] == 8
    assert all(core.dot(A[t], w["x"]) == 1 for w in chosen)
    assert all(all(core.dot(row, w["radical_vector"]) == 0
                   for row in core.ROWS[w["x"]]) for w in chosen)
    return {"A": A, "slot": t, "a": A[t], "tight_active_direction": active[0],
            "radical_basis": vectors, "radical_constraints": chosen,
            "allowed_space_dimension": report["domain_dimensions"][t],
            "bad_slot_count": len(bad)}


def main():
    sources, reports = [], []
    import hashlib
    for rel in [".work/analytic/anneal18_family_checked.json",
                ".work/analytic/families18_batch.json",
                ".work/analytic/families18_batch2.json"]:
        blob = (span.ROOT / rel).read_bytes()
        sources.append({"path": rel, "sha256": hashlib.sha256(blob).hexdigest()})
        for family in span.read_families(json.loads(blob)):
            r = certificate(family["lex_ordered_trace_A"])
            r.update(seed=family.get("seed", 11), input=rel)
            reports.append(r)
    positives = span.known19_controls()
    output = {"status": "FINITE_TIGHT_PAIR_DIMENSION_OBSTRUCTIONS_CHECKED",
              "not_a_global_rank_bound": True,
              "does_not_require_global_rank17_lower_bound": True,
              "all_contractions_alternating_checked": True,
              "source_files": sources, "reports": reports,
              "known19_positive_controls": positives}
    out = HERE / "certificate.json"
    out.write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({"families": len(reports), "positive19_modes": len(positives),
                      "output": str(out)}, indent=2))


if __name__ == "__main__":
    main()
