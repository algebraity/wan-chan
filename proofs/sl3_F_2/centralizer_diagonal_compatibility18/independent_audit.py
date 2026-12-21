"""Independent source-linked sparse evaluation audit of fixed C13+5 glue."""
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
    assert all(bit in (0, 1) for bit in bits)
    return sum(bit << i for i, bit in enumerate(bits))


def lift(value, quotient):
    out = 0
    for i, v in enumerate(quotient):
        if (value >> i) & 1:
            out ^= v
    return out


def pair_column(a, b):
    return sum(b << (7 * i) for i in range(4) if (a >> i) & 1)


def main():
    source = HERE / "certificate.json"
    data = json.loads(source.read_text())
    variant_path = HERE.parent / "centralizer_glue18" / "variants.json"
    variants = json.loads(variant_path.read_text())
    assert hashlib.sha256(variant_path.read_bytes()).hexdigest() == data["variants_source_sha256"]
    original_path = ROOT / "results/claude_rank17_20261010/constraints/flag_centralizer_rank13_witness.json"
    original = json.loads(original_path.read_text())
    algorithms = {"original": [[pack(bits) for bits in term] for term in original["terms"]]}
    algorithms.update({str(v["index"]): v["terms"] for v in variants["variants"]})
    assert len(algorithms) == 257 and variants["count"] == 256
    assert len(data["certificates"]) == 257
    assert len({cert["variant"] for cert in data["certificates"]}) == 257
    W = data["centralizer_basis"]
    quotient = data["quotient_basis"]
    assert W == original["centralizer_basis"] == variants["centralizer_basis"] == [1, 2, 32, 64]
    assert quotient == variants["quotient_basis"] == [128, 16, 8, 4, 32, 192, 2]
    assert span(quotient) == {v for v in range(256) if not v & 1}
    rows = C.ROWS[1]
    assert C.RANK[1] == 4
    assert span(W) == {v for v in range(256) if all(C.dot(row, v) == 0 for row in rows)}
    free = [2, 3, 4, 7]
    reports = []
    for cert in data["certificates"]:
        terms = cert["terms"]
        assert terms == algorithms[str(cert["variant"])] and len(terms) == 13
        assert all(0 < a < 16 and 0 < b < 128 and 0 < c < 128 for a, b, c in terms)
        raw = [(a, lift(b, quotient), lift(c, quotient)) for a, b, c in terms]
        assert all(b & 1 == c & 1 == 0 for a, b, c in raw)
        # The full embedded restriction is stronger than the196 concise checks.
        for wi, vector in enumerate(W):
            i = vector.bit_length() - 1
            for j in range(8):
                for k in range(8):
                    assert C.TAU[i][j][k] == sum(((a >> wi) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                                               for a, b, c in raw) % 2
        # Independently check the pair-column independence used for the lifts.
        assert len(span(pair_column(a, b) for a, b, c in terms)) == 1 << 13
        assert len(span(pair_column(a, c) for a, b, c in terms)) == 1 << 13
        # Use separate coefficient arrays, not packed XOR equation rows.
        alpha_coefficients = [[0] * 13 for _ in free]
        delta_coefficients = [0] * 7
        right_side = 0
        for i, y in cert["selected_evaluation_equations"]:
            assert i in free and 0 < y < 256 and not y & 1
            for t, (a, b, c) in enumerate(raw):
                alpha_coefficients[free.index(i)][t] ^= C.dot(b, y) * C.dot(c, y)
            m = C.dot(rows[i], y)
            for coordinate in range(1, 8):
                delta_coefficients[coordinate - 1] ^= m * ((y >> coordinate) & 1)
            right_side ^= m
        assert all(value == 0 for row in alpha_coefficients for value in row)
        assert delta_coefficients == [0] * 7 and right_side == 1
        reports.append({"variant": cert["variant"],
                        "exact_frozen_input_mapping_checked": True,
                        "full256_restriction_coefficients_checked": True,
                        "both_pair_column_ranks": [13, 13],
                        "selected_evaluation_equations": len(cert["selected_evaluation_equations"]),
                        "all59_left_coefficients_zero": True, "right_sum": 1})
    # A completion-shaped control with exactly the ACTUAL rank4 M contraction.
    P = [1 << i for i in free] + [sum(1 << i for i in free)]
    assert len(span(P)) == 16
    kernel = [mask for mask in range(32) if lift(mask, P) == 0]
    assert kernel == [0, 31]
    c5 = 1
    opposite_c = [rows[i] ^ c5 for i in free] + [c5]
    delta = 42
    opposite_b = [c ^ delta for c in opposite_c]
    assert all(b & 1 == c & 1 == 1 for b, c in zip(opposite_b, opposite_c))
    assert all(b ^ c == delta for b, c in zip(opposite_b, opposite_c))
    # Test both actual contraction equations and the diagonal identity at all
    # v,y; this control validates the algebra independently of a glue solution.
    for v in range(256):
        for y in range(256):
            m = sum(((v >> i) & 1) * C.dot(rows[i], y) for i in range(8)) % 2
            mc = sum(C.dot(p, v) * C.dot(c, y) for p, c in zip(P, opposite_c)) % 2
            mb = sum(C.dot(p, v) * C.dot(b, y) for p, b in zip(P, opposite_b)) % 2
            diagonal = sum(C.dot(p, v) * C.dot(b, y) * C.dot(c, y)
                           for p, b, c in zip(P, opposite_b, opposite_c)) % 2
            assert mc == mb == m
            assert diagonal == (1 ^ C.dot(delta, y)) * m
    out = {"status": "INDEPENDENT_257_C13_DIAGONAL_DUALS_VERIFIED",
           "certificate_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
           "original_source_sha256": hashlib.sha256(original_path.read_bytes()).hexdigest(),
           "variants_source_sha256": hashlib.sha256(variant_path.read_bytes()).hexdigest(),
           "tensor_source": "actual packed3x3 commutators and trace",
           "all257_algorithms_tied_to_frozen_search_inputs": True,
           "rank4_kernel_equals_W": True, "reports": reports,
           "positive_actual_rank4_contraction_and_diagonal_evaluations": 65536,
           "common_difference_semantic_review": "rankP=4; kerP={0,ones}; every coordinate of B+C lies in that kernel, defining one linear delta independent of the added slot. Zero first factors are excluded by rankP and its unique all-ones relation, without assuming nonzero factors.",
           "ordinary_unrestricted_global_bound_claim": None,
           "formalization_status": "PENDING"}
    path = HERE / "independent_audit.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"status": out["status"], "algorithms": len(reports),
                      "positive_actual_M_evaluations": 65536, "output": str(path)}, indent=2))


if __name__ == "__main__":
    main()
