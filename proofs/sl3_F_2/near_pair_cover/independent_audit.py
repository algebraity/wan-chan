"""Independent packed-matrix/exhaustive-vector audit of near pair covers."""
from collections import Counter
from pathlib import Path
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "independent_packed_matrix_core", HERE.parent / "cross_mode_directions18" / "independent_audit.py")
C = importlib.util.module_from_spec(spec)
spec.loader.exec_module(C)
RAD = {x: [v for v in range(1, 256) if all(C.dot(row, v) == 0 for row in rows)]
       for x, rows in C.ROWS.items()}


def span(vectors):
    out = {0}
    for v in vectors:
        out |= {w ^ v for w in out}
    return out


def count_pairs(masks):
    # Group equal masks; this counts all ordered pairs without Gaussian code.
    counts = Counter(masks)
    return sum(n * m for a, n in counts.items() for b, m in counts.items() if not a & b)


def independently_audit_family(report, source_family):
    A = report["A"]
    assert A == source_family["lex_ordered_trace_A"] and len(A) == 18
    assert report["seed"] == source_family["seed"]
    assert all(isinstance(a, int) and 0 < a < 256 for a in A)
    weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
    assert all(weights[x] >= C.RANK[x] for x in C.ROWS)
    tight = [x for x in C.ROWS if weights[x] == C.RANK[x]]
    near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
    assert tight == report["tight_directions"] and near == report["near_directions"]
    assert not report["floor_violations"] and len(report["slots"]) == 18
    empty, compact_reports = [], []
    permitted_tensor_support = 0
    for t, row in enumerate(report["slots"]):
        assert row["slot"] == t
        active_tight = [x for x in tight if C.dot(A[t], x)]
        active_near = [x for x in near if C.dot(A[t], x)]
        tight_radicals = [v for x in active_tight for v in RAD[x]]
        allowed = [b for b in range(1, 256) if all(C.dot(b, v) == 0 for v in tight_radicals)]
        assert span(row["allowed_basis"]) == {0, *allowed}
        assert len(row["allowed_basis"]) == row["allowed_dimension"]
        assert row["tight_active_directions"] == active_tight
        assert row["near_active_directions"] == active_near
        masks = [sum(any(C.dot(b, v) for v in RAD[x]) << i
                     for i, x in enumerate(active_near)) for b in allowed]
        count = count_pairs(masks)
        assert count == row["compatible_ordered_nonzero_pairs"]
        for b, bad_b in zip(allowed, masks):
            for c, bad_c in zip(allowed, masks):
                if not bad_b & bad_c:
                    permitted_tensor_support |= sum(c << (64 * i + 8 * j)
                                                    for i in range(8) for j in range(8)
                                                    if (A[t] >> i) & 1 and (b >> j) & 1)
        if count == 0:
            empty.append(t)
        if "compact_empty_witness" not in row:
            continue
        cert = row["compact_empty_witness"]
        dirs = cert["directions"]
        assert len(dirs) == len(set(dirs)) and all(x in active_near for x in dirs)
        assert cert["allowed_nonzero_vectors"] == allowed
        assert cert["slice_ranks"] == [C.RANK[x] for x in dirs]
        assert len(cert["radical_bases"]) == len(dirs)
        for x, basis in zip(dirs, cert["radical_bases"]):
            assert span(basis) == {0, *RAD[x]}
            assert len(span(basis)) == 1 << len(basis)
            assert C.RANK[x] == 8 - len(basis)
        compact_masks = [sum(any(C.dot(b, v) for v in RAD[x]) << i
                             for i, x in enumerate(dirs)) for b in allowed]
        assert compact_masks == cert["bad_direction_masks"]
        assert count_pairs(compact_masks) == 0
        assert cert["all_ordered_nonzero_pairs_excluded"]
        # Check all ordered pairs explicitly as well, independently of grouping.
        assert all(bad_b & bad_c for bad_b in compact_masks for bad_c in compact_masks)
        # A second formulation avoids enumerating covectors: every partition
        # of near radicals between two colors makes one color's span full.
        # The first direction may be fixed to color0 by exchanging the colors.
        partition_count = 1 << max(0, len(dirs) - 1)
        full_span_side_counts = [0, 0]
        for mask in range(partition_count):
            sides = [list(tight_radicals), list(tight_radicals)]
            for i, x in enumerate(dirs):
                color = 0 if i == 0 else (mask >> (i - 1)) & 1
                sides[color].extend(RAD[x])
            full = [len(span(vectors)) == 256 for vectors in sides]
            assert any(full)
            for color in range(2):
                full_span_side_counts[color] += full[color]
        compact_reports.append({"slot": t, "direction_count": len(dirs),
                                "directions": dirs, "nonzero_vector_count": len(allowed),
                                "ordered_pairs_checked": len(allowed) ** 2,
                                "tight_active": bool(active_tight),
                                "color_partitions_up_to_exchange_checked": partition_count,
                                "full_radical_span_side_counts": full_span_side_counts})
    assert empty == report["forced_zero_slots"]
    assert sorted(r["slot"] for r in compact_reports) == sorted(report["selected_certificate_slots"])
    assert len(compact_reports) == 2 and len(empty) >= 2
    assert report["excluded_using_certified_lower17"]
    assert report["excluded_by_tight_nonzero"] == any(report["slots"][t]["tight_active_directions"] for t in empty)
    target = sum(C.TAU[i][j][k] << (64 * i + 8 * j + k)
                 for i in range(8) for j in range(8) for k in range(8))
    missing = target & ~permitted_tensor_support
    assert report["coefficient_support_tested"]
    assert report["missing_target_one_coordinates"] == [
        [i // 64, (i // 8) % 8, i % 8] for i in range(512) if (missing >> i) & 1]
    obstruction = report["coordinate_obstruction"]
    i, j, k = obstruction["coordinate"]
    assert C.TAU[i][j][k] == obstruction["trace_tensor_value"] == 1
    assert obstruction["active_first_slots"] == [t for t, a in enumerate(A) if (a >> i) & 1]
    assert not (permitted_tensor_support >> (64 * i + 8 * j + k)) & 1
    assert obstruction["all_near_compatible_summands_zero_on_coordinate"]
    assert obstruction["global_lower17_not_used"]
    return {"seed": report["seed"], "near_count": len(near),
            "forced_zero_slots": empty, "compact_slot_certificates": compact_reports,
            "exclusion_composes_with_certified_lower17": True,
            "independent_single_coefficient_obstruction": obstruction,
            "direct_coordinate_exclusion_uses_no_lower_bound": True}


def pack(bits):
    return sum(b << i for i, b in enumerate(bits))


GRAM = [sum(C.trace(C.multiply(a, b)) << j for j, b in enumerate(C.BASIS))
        for a in C.BASIS]


def gram(v):
    return sum(C.dot(row, v) << i for i, row in enumerate(GRAM))


def positive_controls():
    paths = [ROOT / "data/D19_F2.json"]
    paths += sorted((ROOT / "results/sl3_F_2/upper_neighborhood_20261013/witnesses")
                    .glob("walk_r19_job*.json"))
    out = []
    for path in paths:
        terms = [(pack(t["a"]), pack(t["b"]), gram(pack(t["c"])))
                 for t in json.loads(path.read_text())["terms"]]
        assert len(terms) == 19 and all(all(term) for term in terms)
        assert all(sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                       for a, b, c in terms) % 2 == C.TAU[i][j][k]
                   for i in range(8) for j in range(8) for k in range(8))
        for mode in range(3):
            A = [term[mode] for term in terms]
            other = [m for m in range(3) if m != mode]
            weights = {x: sum(C.dot(a, x) for a in A) for x in C.ROWS}
            assert all(weights[x] >= C.RANK[x] for x in C.ROWS)
            tight = [x for x in C.ROWS if weights[x] == C.RANK[x]]
            near = [x for x in C.ROWS if weights[x] == C.RANK[x] + 1]
            for t, a in enumerate(A):
                b, c = [terms[t][m] for m in other]
                assert all(C.dot(b, v) == C.dot(c, v) == 0
                           for x in tight if C.dot(a, x) for v in RAD[x])
                assert all(not any(C.dot(b, v) for v in RAD[x]) or
                           not any(C.dot(c, v) for v in RAD[x])
                           for x in near if C.dot(a, x))
            out.append({"path": str(path.relative_to(ROOT)), "mode": mode,
                        "input_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                        "actual512_coefficients_checked": True,
                        "actual_nonzero_opposite_pairs_retained": True})
    return out


def main():
    started = time.time()
    path = HERE / "certificate.json"
    data = json.loads(path.read_text())
    sources = {}
    for record in data["source_files"]:
        source = ROOT / record["path"]
        assert hashlib.sha256(source.read_bytes()).hexdigest() == record["sha256"]
        families = json.loads(source.read_text())["families"]
        sources[record["path"]] = {family["seed"]: family for family in families}
    reports = [independently_audit_family(r, sources[r["source"]][r["seed"]])
               for r in data["reports"]]
    controls = positive_controls()
    assert len(controls) == len(data["known19_positive_controls"]) == 18
    out = {"status": "INDEPENDENT_NEAR_PAIR_COVERS_VERIFIED",
           "certificate_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
           "tensor_source": "actual packed3x3 commutators and trace",
           "rank_method": "exhaustive row spans; kernels by exhaustive byte vectors",
           "reports": reports, "known19_positive_controls": controls,
           "elapsed_seconds": time.time() - started,
           "new_global_rank_bound_admitted": False,
           "formalization_status": "FINITE_SPECIALIZATION_PENDING"}
    output = HERE / "independent_audit.json"
    output.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"status": out["status"], "families": len(reports),
                      "compact_slot_certificates": sum(len(r["compact_slot_certificates"]) for r in reports),
                      "positive19_modes": len(controls), "elapsed_seconds": out["elapsed_seconds"]}, indent=2))


if __name__ == "__main__":
    main()
