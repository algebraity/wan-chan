#!/usr/bin/env python3
"""Independent read-only finite checks; no unrestricted lower-bound proof claim."""

import hashlib
import itertools
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PINS = {
    "proof.md": "1eaa1c14915285de6b53dd1c12200c01977c4202211e29ccc2a217cd5055a5a8",
    "certificate.json": "f0c90a8d749f95538e6b79a7c6cdcbbaf50b50f781e7898bec3967bc69688ed0",
    "witness.json": "47c1e96d36cec723ddc628c45e52a98c983e246ea018ba1e0048548b467a6fef",
    "verify.py": "d001bab73a9c9489a2128a42491cbdf78ffc9b338da939f05e53afcdf373312a",
}
SOURCE = "proofs/T_7_2/normalized_residual_support/certificate.json"
SOURCE_SHA = "010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def bits(word, size):
    return [(word >> i) & 1 for i in range(size)]


def dot(left, right):
    return sum(a * b for a, b in zip(left, right)) % 2


def trans(matrix):
    return [list(column) for column in zip(*matrix)]


def product(left, right):
    return [[dot(row, column) for column in trans(right)] for row in left]


def act(matrix, vector):
    return [dot(row, vector) for row in matrix]


def rank(matrix):
    rows = [row[:] for row in matrix]
    pivot = 0
    for column in range(len(rows[0])):
        index = next((j for j in range(pivot, len(rows)) if rows[j][column]), None)
        if index is None:
            continue
        rows[index], rows[pivot] = rows[pivot], rows[index]
        for j in range(len(rows)):
            if j != pivot and rows[j][column]:
                rows[j] = [a ^ b for a, b in zip(rows[j], rows[pivot])]
        pivot += 1
        if pivot == len(rows):
            break
    return pivot


def compositions(total, parts):
    if parts == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for tail in compositions(total - first, parts - 1):
                yield (first,) + tail


def main():
    commitments = {}
    for name, expected in PINS.items():
        actual = digest(HERE / name)
        assert actual == expected, (name, actual)
        commitments[str((HERE / name).relative_to(ROOT))] = actual
    assert digest(ROOT / SOURCE) == SOURCE_SHA
    commitments[SOURCE] = SOURCE_SHA
    certificate = json.loads((HERE / "certificate.json").read_text())
    original = json.loads((ROOT / SOURCE).read_text())
    assert certificate["schema"] == "actual_odd_residual_rank_ten_certificate_v1"
    assert certificate["field"] == "F2"
    assert certificate["tensor_dimensions"] == [6, 6, 3]
    assert certificate["actual_output_coordinates"] == [1, 3, 5]
    assert certificate["source_minors"] == {"path": SOURCE, "sha256": SOURCE_SHA}
    eye = [[int(i == j) for j in range(6)] for i in range(6)]
    zero = [[0] * 6 for _ in range(6)]
    reversal = [[int(i + j == 5) for j in range(6)] for i in range(6)]
    n = [[int(j == i + 2) for j in range(6)] for i in range(6)]
    n2 = product(n, n)
    assert product(reversal, reversal) == eye
    assert product(n, n2) == product(n2, n) == zero
    for key, matrix in (("identity_rows", eye), ("reversal_rows", reversal),
                        ("nilpotent_rows", n), ("nilpotent_square_rows", n2)):
        assert certificate[key] == [sum(x << j for j, x in enumerate(row)) for row in matrix]
    vectors = [bits(word, 6) for word in range(64)]
    r, s = vectors[:16], vectors[:4]
    assert certificate["radical_points"] == list(range(16))
    assert certificate["socle_points"] == list(range(4))
    assert {tuple(act(n, v)) for v in vectors} == {tuple(v) for v in r}
    assert [v for v in vectors if act(n, v) == [0] * 6] == s
    assert {tuple(act(n2, v)) for v in vectors} == {tuple(v) for v in s}
    assert [v for v in vectors if act(n2, v) == [0] * 6] == r
    queries = [sum(((q >> k) & 1) << (2 * k + 1) for k in range(3)) for q in range(1, 8)]
    matrices, ranks = [], []
    inverse_entries = 0
    assert len(certificate["slice_minors"]) == 7
    for q, record in zip(queries, certificate["slice_minors"]):
        matrix = [[int(i + j < 7 and bool(q & (1 << (i + j)))) for j in range(6)]
                  for i in range(6)]
        compact = sum(((q >> (2 * k + 1)) & 1) << k for k in range(3))
        operator = [[((n2[i][j] if compact & 1 else 0)
                     ^ (n[i][j] if compact & 2 else 0)
                     ^ (eye[i][j] if compact & 4 else 0)) for j in range(6)] for i in range(6)]
        assert product(matrix, reversal) == operator
        matrices.append(operator)
        ranks.append(rank(matrix))
        old = next(item for item in original["outputs"] if item["mask"] == q)
        assert record == {key: old[key] for key in ("mask", "bound", "rows", "columns", "inverse_columns")}
        size = record["bound"]
        assert size == ranks[-1]
        rr, cc = record["rows"], record["columns"]
        assert len(rr) == len(cc) == len(set(rr)) == len(set(cc)) == size
        assert all(0 <= i < 6 for i in rr + cc)
        assert len(record["inverse_columns"]) == size
        assert all(0 <= x < 1 << size for x in record["inverse_columns"])
        minor = [[matrix[i][j] for j in cc] for i in rr]
        inverse = trans([bits(word, size) for word in record["inverse_columns"]])
        identity = [[int(i == j) for j in range(size)] for i in range(size)]
        assert product(minor, inverse) == product(inverse, minor) == identity
        inverse_entries += 2 * size * size
    assert queries == certificate["actual_seven_bit_query_order"]
    assert ranks == certificate["rank_order"] == [2, 4, 4, 6, 6, 6, 6]
    assert len(certificate["units"]) == 4
    incompatible_pair_checks = 0
    for record, (b, c) in zip(certificate["units"], itertools.product(range(2), repeat=2)):
        unit = [[eye[i][j] ^ (b * n[i][j]) ^ (c * n2[i][j]) for j in range(6)] for i in range(6)]
        inverse = [[eye[i][j] ^ (b * n[i][j]) ^ ((b ^ c) * n2[i][j]) for j in range(6)] for i in range(6)]
        assert record == {"b": b, "c": c,
                          "rows": [sum(x << j for j, x in enumerate(row)) for row in unit],
                          "inverse_rows": [sum(x << j for j, x in enumerate(row)) for row in inverse]}
        assert product(unit, inverse) == product(inverse, unit) == eye
        assert all(act(unit, v) == act(inverse, v) == v for v in s)
        for u in s:
            for ell in (bits(word, 6) for word in (0, 16, 32, 48)):
                assert all(dot(ell, v) == 0 for v in r)
                assert dot(ell, act(inverse, u)) == 0
                incompatible_pair_checks += 1
    assert certificate["pattern_values"] == [
        {"word": z, "covector_values": [dot(bits(q, 3), bits(z, 3)) for q in range(1, 8)]}
        for z in range(8)]
    profiles = []
    checked = 0
    below_nine = 0
    for length in range(10):
        for counts in compositions(length, 7):
            checked += 1
            weights = [sum(counts[z - 1] * dot(bits(q, 3), bits(z, 3)) for z in range(1, 8))
                       for q in range(1, 8)]
            if any(w < lower for w, lower in zip(weights, ranks)):
                continue
            assert length == 9
            pure = counts[3]
            assert pure in (3, 4)
            row = {"multiplicities": list(counts), "weights": weights, "pure_degree_five_count": pure}
            if pure == 3:
                selected = [q for q in range(1, 4) if weights[q - 1] == ranks[q - 1]]
                assert len(selected) == 2
                assert weights[:3] in ([4, 4, 4], [2, 6, 4], [2, 4, 6])
                assert counts[:3] == counts[4:]
                labels = [z for z in range(1, 8) if z != 4 and counts[z - 1]]
                assert all(any(dot(bits(q, 3), bits(z, 3)) for q in selected) for z in range(1, 8) if z != 4)
                assert all({tuple(act(matrices[q - 1], v)) for v in vectors}.issubset({tuple(v) for v in r})
                           and all(act(matrices[q - 1], v) == [0] * 6 for v in s) for q in selected)
                row.update(selected_tight_nonunit_covectors=selected, nonpure_output_labels=labels)
            else:
                selected = [q for q in range(4, 8) if weights[q - 1] == 6]
                assert weights[:3] == [2, 4, 4] and sorted(weights[3:]) == [6, 6, 6, 8]
                assert len(selected) == 3
                assert all(any(dot(bits(q, 3), bits(z, 3)) for q in selected)
                           for z in range(1, 8) if dot(bits(1, 3), bits(z, 3)))
                row["rank_tight_unit_covectors"] = selected
            profiles.append(row)
        if length < 9:
            below_nine += sum(1 for _ in compositions(length, 7))
    assert checked == 11440 and below_nine == 6435
    assert certificate["nine_profile_domain_compositions"] == 5005
    assert profiles == certificate["nine_output_profiles"] and len(profiles) == 7
    forced = []
    for word in range(16):
        rows = [1 | ((word & 1) << 2) | ((word & 2) << 2),
                2 | ((word & 4)) | ((word & 8)), 4, 8]
        matrix = [bits(value, 4) for value in rows]
        assert rank(matrix) == 4
        assert product(matrix, matrix) == [[int(i == j) for j in range(4)] for i in range(4)]
        forced.append(rows)
    assert certificate["pure_sum_forced_minor"] == {
        "actual_indices": [0, 1, 4, 5], "possible_rows": forced, "inverse_is_same": True}
    assert certificate["witness"] == {"path": "witness.json", "sha256": PINS["witness.json"]}
    witness = json.loads((HERE / "witness.json").read_text())
    assert witness["field"] == "F2" and witness["tensor_dimensions"] == [6, 6, 3]
    assert witness["actual_output_coordinates"] == [1, 3, 5]
    assert witness["coefficient_target"] == "integer i+j=2*k+1"
    terms = witness["terms"]
    assert len(terms) == 10
    assert all(set(t) == {"alpha", "beta", "odd_gamma"} and 0 <= t["alpha"] < 64
               and 0 <= t["beta"] < 64 and 0 <= t["odd_gamma"] < 8 for t in terms)
    for i, j, k in itertools.product(range(6), range(6), range(3)):
        actual = sum(bits(t["alpha"], 6)[i] * bits(t["beta"], 6)[j] * bits(t["odd_gamma"], 3)[k]
                     for t in terms) % 2
        assert actual == int(i + j == 2 * k + 1)
    for a, b in itertools.product(vectors, repeat=2):
        actual = [sum(a[i] * b[j] for i in range(6) for j in range(6) if i + j == 2 * k + 1) % 2
                  for k in range(3)]
        got = [sum(dot(bits(t["alpha"], 6), a) * dot(bits(t["beta"], 6), b)
                   * bits(t["odd_gamma"], 3)[k] for t in terms) % 2 for k in range(3)]
        assert actual == got
    commitments[str(Path(__file__).resolve().relative_to(ROOT))] = digest(Path(__file__).resolve())
    for name in ("verification.json", "agent4_native_review.md"):
        commitments[str((HERE / name).relative_to(ROOT))] = digest(HERE / name)
    print(json.dumps({"status": "PASS_INDEPENDENT_FINITE_ODD_OUTPUT_CHECKS",
                      "public_commitments": commitments,
                      "actual_slice_entries": 252,
                      "actual_slice_ranks": ranks,
                      "original_minor_two_order_scalar_entries": inverse_entries,
                      "actual_operator_vectors": 64,
                      "tight_incompatibility_zero_pair_checks": incompatible_pair_checks,
                      "all_lengths_zero_through_nine_compositions": checked,
                      "below_nine_compositions_excluded_by_slice_ranks": below_nine,
                      "nine_term_profiles": len(profiles),
                      "forced_four_by_four_minors": len(forced),
                      "witness_coefficients": 108, "witness_full_input_pairs": 4096,
                      "native_scope": "Finite identities and exact witness; generic rank-tight arguments reviewed in agent4_native_review.md.",
                      "closed_Lean_claim": False, "production_packet_approval": False,
                      "full_T7_rank_claim": False}, indent=2))


if __name__ == "__main__":
    main()
