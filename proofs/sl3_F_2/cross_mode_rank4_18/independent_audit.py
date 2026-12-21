"""Independent packed-matrix/radical audit of the rank4 cross-mode cut."""
from collections import Counter
from pathlib import Path
import hashlib
import importlib.util
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "independent_actual_matrix_core", HERE.parent / "cross_mode_directions18" / "independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)


def span(vectors):
    values = {0}
    for vector in vectors:
        values |= {value ^ vector for value in values}
    return values


def pack(bits):
    return sum(bit << i for i, bit in enumerate(bits))


GRAM = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
        for a in C.BASIS]


def gram(v):
    return sum(C.dot(row, v) << i for i, row in enumerate(GRAM))


def main():
    path = HERE / "directions.json"
    data = json.loads(path.read_text())
    directions = data["directions"]
    assert len(directions) == 49 and data["term_limit"] == 19
    assert {d["x"] for d in directions} == {x for x in C.RANK if C.RANK[x] == 4}
    classes = Counter()
    for d in directions:
        x, basis = d["x"], d["radical_basis"]
        assert d["contraction_rank"] == C.RANK[x] == 4
        actual_radical = {y for y in range(256) if all(C.dot(row, y) == 0 for row in C.ROWS[x])}
        assert span(basis) == actual_radical and len(basis) == 4 and len(actual_radical) == 16
        assert x in actual_radical
        physical = C.physical(x)
        if d["class"] == "rank_one_nilpotent":
            assert C.multiply(physical, physical) == 0
            assert C.span_rank([(physical >> (3 * i)) & 7 for i in range(3)]) == 1
        else:
            assert d["class"] == "semisimple_rank_four"
            assert C.multiply(physical, physical) == physical
        classes[d["class"]] += 1
    assert classes == {"rank_one_nilpotent": 21, "semisimple_rank_four": 28}
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses").glob("walk_r19_job*.json"))
    controls, tight_pair_patterns = [], Counter()
    for witness in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(witness.read_text())["terms"]]
        assert len(terms) == 19
        assert all(sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        for x in (d["x"] for d in directions):
            weights = [sum(C.dot(term[m], x) for term in terms) for m in range(3)]
            assert all(w >= 4 for w in weights)
            if weights.count(4) >= 2:
                tight_pair_patterns[tuple(sorted(weights))] += 1
            for third in range(3):
                other = [m for m in range(3) if m != third]
                assert weights[other[0]] >= 5 or weights[other[1]] >= 5 or weights[third] >= 6
        for mode in range(3):
            controls.append({"path": str(witness.relative_to(ROOT)), "mode": mode,
                             "source_sha256": hashlib.sha256(witness.read_bytes()).hexdigest(),
                             "all512_actual_trace_coefficients_checked": True,
                             "all147_threshold_clauses_checked": True})
    out = {"status": "INDEPENDENT_RANK4_CROSS_MODE_PREMISES_VERIFIED",
           "directions_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
           "actual_matrix_tensor_source": True, "rank_method": "exhaustive row spans",
           "direction_count": 49, "class_counts": dict(classes),
           "x_in_own_radical_all49": True, "positive19_mode_controls": controls,
           "nonvacuous_two_tight_control_patterns": {str(k): v for k, v in tight_pair_patterns.items()},
           "semantic_proof_review": "Disjoint tight4 groups follow from x in its radical; C4 removes8 radical-active slots and C5 near-choice removes9 from one mode. For r<=19 the surviving live counts are <=11 or <=10, contradicting the existing radical restriction lower12. No minimality, nonzero, or distinctness premise.",
           "local_lower_bound_source": "lean/Sl3Rank/LowerBound.lean:45 rrank_radical_ge_12, transported between modes by trace symmetry",
           "formalization_status": "PENDING", "new_global_rank_bound_admitted": False}
    output = HERE / "independent_audit.json"
    output.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"status": out["status"], "directions": 49, "controls": len(controls),
                      "tight_pair_patterns": out["nonvacuous_two_tight_control_patterns"]}, indent=2))


if __name__ == "__main__":
    main()
