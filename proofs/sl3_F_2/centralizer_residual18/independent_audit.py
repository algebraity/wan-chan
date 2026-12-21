"""Independent actual-matrix audit of compatible and synthetic residuals."""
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
W, FREE = [1, 2, 32, 64], [2, 3, 4, 7]
QUOTIENT = [128, 16, 8, 4, 32, 192, 2]


def span(vectors):
    values = {0}
    for vector in vectors:
        values |= {v ^ vector for v in values}
    return values


def lift(value, vectors):
    out = 0
    for i, vector in enumerate(vectors):
        if (value >> i) & 1:
            out ^= vector
    return out


def residual_ranks(target, known, delta):
    ranks = []
    for mask in range(1, 16):
        v = lift(mask, [1 << i for i in FREE])
        rows = []
        for j in range(8):
            row = 0
            for k in range(8):
                actual = sum(((v >> i) & 1) * target[i][j][k] for i in range(8)) % 2
                fixed = sum(C.dot(a, v) * ((b >> j) & 1) * ((c >> k) & 1)
                            for a, b, c in known) % 2
                common = ((delta >> j) & 1) * C.dot(C.ROWS[1][k], v)
                row |= (actual ^ fixed ^ common) << k
            rows.append(row)
        assert all((rows[j] >> k) & 1 == (rows[k] >> j) & 1
                   for j in range(8) for k in range(8))
        ranks.append(C.span_rank(rows))
    return ranks


def main():
    path = HERE / "certificate.json"
    data = json.loads(path.read_text())
    source = ROOT / "results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json"
    assert hashlib.sha256(source.read_bytes()).hexdigest() == data["compatible_model_source_sha256"]
    J = json.loads(source.read_text())
    assert J == data["compatible_model"] and J["shape"] == [4, 7, 7]
    delta = J["common_difference"]
    assert 0 <= delta < 256 and not delta & 1 and delta == data["common_difference"]
    known = [(lift(a, W) ^ lift(sum(J["first_extensions"][q][t] << q for q in range(4)),
                             [1 << i for i in FREE]), lift(b, QUOTIENT), lift(c, QUOTIENT))
             for t, (a, b, c) in enumerate(J["terms"])]
    assert len(known) == 13
    assert all(b & 1 == c & 1 == 0 for a, b, c in known)
    for i in [0, 1, 5, 6]:
        for j in range(8):
            for k in range(8):
                assert C.TAU[i][j][k] == sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                                           for a, b, c in known) % 2
    for i in FREE:
        for y in range(256):
            fixed = sum(((a >> i) & 1) * C.dot(b, y) * C.dot(c, y) for a, b, c in known) % 2
            assert fixed == (1 ^ C.dot(delta, y)) * C.dot(C.ROWS[1][i], y)
    actual_profile = residual_ranks(C.TAU, known, delta)
    assert Counter(actual_profile) == {6: 11, 4: 3, 8: 1}
    terms = data["synthetic_positive_control_terms"]
    assert terms[:13] == [list(term) for term in known] and len(terms) == 18
    added = terms[13:]
    P, B, O = [[term[m] for term in added] for m in range(3)]
    assert all(not C.dot(p, w) for p in P for w in W)
    assert len(span(P)) == 16
    assert [mask for mask in range(32) if lift(mask, P) == 0] == [0, 31]
    assert [mask for mask in range(32) if lift(mask, O) == 0] == [0]
    even = {mask for mask in range(32) if mask.bit_count() % 2 == 0}
    assert {sum(C.dot(p, 1 << i) << s for s, p in enumerate(P)) for i in range(8)} <= even
    assert span(sum(C.dot(p, 1 << i) << s for s, p in enumerate(P)) for i in range(8)) == even
    assert all(b ^ c == delta and b & 1 == c & 1 == 1 for b, c in zip(B, O))
    target = [[[sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                    for a, b, c in terms) % 2 for k in range(8)] for j in range(8)] for i in range(8)]
    assert all(target[i][j][k] == C.TAU[i][j][k] for i in [0, 1, 5, 6]
               for j in range(8) for k in range(8))
    # Check the second- and third-mode contraction M, not only the first
    # mode x row (synthetic target need not be symmetric in its first mode).
    assert all(target[i][0][j] == target[i][j][0] == C.TAU[i][0][j]
               for i in range(8) for j in range(8))
    assert all(target[i][j][k] == target[i][k][j] for i in range(8)
               for j in range(8) for k in range(8))
    assert all(target[i][j][j] == 0 for i in range(8) for j in range(8))
    control_profile = residual_ranks(target, known, delta)
    expected_weights = [sum(C.dot(p, lift(mask, [1 << i for i in FREE])) for p in P)
                        for mask in range(1, 16)]
    assert control_profile == expected_weights and Counter(control_profile) == {2: 10, 4: 5}
    out = {"status": "INDEPENDENT_C13_RESIDUAL_PROFILE_AND_ACTUAL_CONTRACTIONS_VERIFIED",
           "certificate_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
           "compatible_source_sha256": data["compatible_model_source_sha256"],
           "source_to_model_mapping_checked": True, "actual_profile": actual_profile,
           "actual_profile_counts": dict(Counter(actual_profile)),
           "synthetic_profile": control_profile, "synthetic_profile_counts": dict(Counter(control_profile)),
           "full256_restriction_coefficients_checked": True,
           "both64_opposite_M_contractions_checked": True,
           "compatible_diagonal_evaluations_checked": 1024,
           "synthetic_P_kernel": [0, 31], "synthetic_C_kernel": [0],
           "synthetic_rowspaceP_is_even5": True,
           "synthetic_residual_ranks_equal_all15_even_weights": True,
           "new_global_rank_bound_admitted": False, "formalization_status": "PENDING"}
    path = HERE / "independent_audit.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"status": out["status"], "actual_profile_counts": out["actual_profile_counts"],
                      "synthetic_profile_counts": out["synthetic_profile_counts"]}, indent=2))


if __name__ == "__main__":
    main()
