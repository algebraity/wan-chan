"""Packed-matrix/exhaustive-span audit of mandatory near-tight triangles."""
from pathlib import Path
import importlib.util
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "packed_matrix_core", HERE.parent / "cross_mode_directions18" / "independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
RAD = {x: [y for y in range(1, 256) if all(C.dot(r, y) == 0 for r in rows)]
       for x, rows in C.ROWS.items()}


def vector_span(vectors):
    out = {0}
    for v in vectors:
        out |= {x ^ v for x in out}
    return out


def independent_labelled(vectors):
    out, values = [], {0}
    for v, label in vectors:
        if v not in values:
            out.append({"vector": v, **label})
            values |= {x ^ v for x in values}
    assert len(values) == 1 << len(out)
    return out, values


def audit_triangle(family):
    A, cycle = family["A"], family["mandatory_odd_cycle"]
    weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
    assert all(weights[x] >= C.RANK[x] for x in C.ROWS)
    tight = [x for x in C.ROWS if weights[x] == C.RANK[x]]
    near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
    assert tight == family["tight_directions"] and near == family["near_directions"]
    assert len(cycle["vertices"]) == len(cycle["edge_slots"]) == 3
    edges = []
    for x, y, t in zip(cycle["vertices"], cycle["vertices"][1:] + cycle["vertices"][:1],
                       cycle["edge_slots"]):
        assert x != y and x in near and y in near
        assert C.dot(A[t], x) == C.dot(A[t], y) == 1
        active_tight = [z for z in tight if C.dot(A[t], z)]
        assert active_tight
        rt_generators = [(v, {"kind": "tight", "direction": z})
                         for z in active_tight for v in RAD[z]]
        assert vector_span(v for v, _ in rt_generators) == vector_span(family["tight_radical_bases"][t])
        all_generators = rt_generators + [(v, {"kind": "near", "direction": z})
                                         for z in [x, y] for v in RAD[z]]
        basis, full_span = independent_labelled(all_generators)
        assert len(basis) == 8 and len(full_span) == 256
        for w in basis:
            z = w["direction"]
            assert C.dot(A[t], z) == 1
            assert all(C.dot(row, w["vector"]) == 0 for row in C.ROWS[z])
            assert weights[z] == C.RANK[z] + (w["kind"] == "near")
        edges.append({"x": x, "y": y, "slot": t,
                      "near_rank_weight": [[C.RANK[z], weights[z]] for z in [x, y]],
                      "tight_nonzero_witness": {"direction": active_tight[0],
                                                "slice_rank": C.RANK[active_tight[0]],
                                                "weight": weights[active_tight[0]]},
                      "eight_independent_labelled_radical_vectors": basis})
    return {"seed": family["seed"], "A": A, "triangle": cycle,
            "all_mandatory_edge_premises_checked": True,
            "global_rank17_lower_bound_not_used": True, "edges": edges}


def pack(bits):
    return sum(b << i for i, b in enumerate(bits))


GRAM = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
        for a in C.BASIS]


def gram(v):
    return sum(C.dot(g, v) << i for i, g in enumerate(GRAM))


def controls():
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    out = []
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert all(all(t) for t in terms)
        assert all(sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        for mode in range(3):
            other = [m for m in range(3) if m != mode]
            A = [t[mode] for t in terms]
            weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
            assert all(weights[x] >= C.RANK[x] for x in C.ROWS)
            tight = [x for x in C.ROWS if weights[x] == C.RANK[x]]
            near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
            choices = {}
            for x in near:
                active = [t for t, a in enumerate(A) if C.dot(a, x)]
                good = [m for m in other if all(C.dot(terms[t][m], v) == 0
                                              for t in active for v in RAD[x])]
                assert good
                choices[x] = good[0]
            for t, a in enumerate(A):
                tight_vectors = [v for z in tight if C.dot(a, z) for v in RAD[z]]
                for m in other:
                    vectors = tight_vectors + [v for x in near
                                               if C.dot(a, x) and choices[x] == m
                                               for v in RAD[x]]
                    assert all(C.dot(terms[t][m], v) == 0 for v in vectors)
                    assert len(vector_span(vectors)) < 256
            out.append({"path": str(path.relative_to(ROOT)), "mode": mode,
                        "actual512_coefficients_checked": True,
                        "actual_nonzero_opposite_factors_supply_compatible_choices": True,
                        "near_direction_count": len(near)})
    return out


def main():
    source = HERE / "certificate.json"
    data = json.loads(source.read_text())
    reports = [audit_triangle(f) for f in data["families"]]
    positive = controls()
    out = {"status": "INDEPENDENT_MANDATORY_TRIANGLES_VERIFIED",
           "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
           "tensor_source": "packed actual3x3 commutators and trace",
           "rank_method": "exhaustive row spans, no Gaussian elimination",
           "reports": reports, "known19_positive_controls": positive,
           "proof_review": "Mandatory near-choice odd cycles exclude fixed families without a nonzero ansatz, minimality premise, or global rank lower bound.",
           "new_global_rank_bound_admitted": False}
    path = HERE / "independent_audit.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"seeds": [r["seed"] for r in reports],
                      "independent_triangle_edges": sum(len(r["edges"]) for r in reports),
                      "positive19_modes": len(positive), "output": str(path)}, indent=2))


if __name__ == "__main__":
    main()
