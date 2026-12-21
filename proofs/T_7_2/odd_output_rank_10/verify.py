#!/usr/bin/env python3
"""Read-only checks of the actual operators, small code cover, and upper witness."""

import hashlib
import itertools
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
QUERIES = [2, 8, 10, 32, 34, 40, 42]
RANKS = [2, 4, 4, 6, 6, 6, 6]


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def dot(a, b):
    return (a & b).bit_count() % 2


def xor_all(xs):
    answer = 0
    for x in xs:
        answer ^= x
    return answer


def mul(a, b):
    return [xor_all(b[k] for k in range(len(b)) if row >> k & 1)
            for row in a]


def act(a, x):
    return sum(dot(row, x) << i for i, row in enumerate(a))


def compositions(total, length, prefix=()):
    if length == 1:
        yield prefix + (total,)
        return
    for n in range(total + 1):
        yield from compositions(total - n, length - 1, prefix + (n,))


def main():
    cert_path = HERE / "certificate.json"
    cert = json.loads(cert_path.read_text())
    assert cert["schema"] == "actual_odd_residual_rank_ten_certificate_v1"
    assert cert["field"] == "F2" and cert["tensor_dimensions"] == [6, 6, 3]
    assert cert["actual_output_coordinates"] == [1, 3, 5]
    assert cert["actual_seven_bit_query_order"] == QUERIES
    assert cert["rank_order"] == RANKS
    src = cert["source_minors"]
    assert src["path"] == "proofs/T_7_2/normalized_residual_support/certificate.json"
    src_path = REPO / src["path"]
    assert sha(src_path) == src["sha256"]
    old = json.loads(src_path.read_text())
    identity = [1 << i for i in range(6)]
    zero = [0] * 6
    reversal = [1 << (5 - i) for i in range(6)]
    n = [1 << (i + 2) if i + 2 < 6 else 0 for i in range(6)]
    n2 = [1 << (i + 4) if i + 4 < 6 else 0 for i in range(6)]
    assert cert["identity_rows"] == identity
    assert cert["reversal_rows"] == reversal
    assert cert["nilpotent_rows"] == n
    assert cert["nilpotent_square_rows"] == n2
    assert mul(reversal, reversal) == identity
    assert mul(n, n) == n2 and mul(n, n2) == mul(n2, n) == zero
    assert cert["radical_points"] == list(range(16))
    assert cert["socle_points"] == list(range(4))
    assert sorted({act(n, x) for x in range(64)}) == list(range(16))
    assert [x for x in range(64) if act(n, x) == 0] == list(range(4))
    assert sorted({act(n2, x) for x in range(64)}) == list(range(4))
    assert [x for x in range(64) if act(n2, x) == 0] == list(range(16))
    assert sorted({act([a ^ b for a, b in zip(n, n2)], x)
                   for x in range(64)}) == list(range(16))
    inverse_entries = 0
    for j, (record, q, rank) in enumerate(zip(cert["slice_minors"], QUERIES, RANKS)):
        original = next(r for r in old["outputs"] if r["mask"] == q)
        assert record == {k: original[k] for k in
                          ["mask", "bound", "rows", "columns", "inverse_columns"]}
        assert record["bound"] == rank
        actual = [sum((((q >> (i + t)) & 1) if i + t < 7 else 0) << t
                      for t in range(6)) for i in range(6)]
        compact_q = j + 1
        operator = [(n2[i] if compact_q & 1 else 0)
                    ^ (n[i] if compact_q & 2 else 0)
                    ^ (identity[i] if compact_q & 4 else 0) for i in range(6)]
        assert mul(actual, reversal) == operator
        rr, cc, invcols = (record[k] for k in
                           ["rows", "columns", "inverse_columns"])
        assert len(rr) == len(cc) == len(invcols) == rank
        assert len(set(rr)) == len(set(cc)) == rank
        assert all(0 <= x < 6 for x in rr + cc)
        assert all(0 <= x < 1 << rank for x in invcols)
        minor = [sum(((actual[i] >> t) & 1) << k for k, t in enumerate(cc))
                 for i in rr]
        inverse = [sum(((invcols[k] >> i) & 1) << k for k in range(rank))
                   for i in range(rank)]
        eye = [1 << i for i in range(rank)]
        assert mul(minor, inverse) == mul(inverse, minor) == eye
        inverse_entries += 2 * rank * rank
    assert len(cert["units"]) == 4
    for unit, (b, c) in zip(cert["units"], itertools.product(range(2), repeat=2)):
        a = [identity[i] ^ (n[i] if b else 0) ^ (n2[i] if c else 0)
             for i in range(6)]
        inv = [identity[i] ^ (n[i] if b else 0) ^ (n2[i] if b ^ c else 0)
               for i in range(6)]
        assert unit == {"b": b, "c": c, "rows": a, "inverse_rows": inv}
        assert mul(a, inv) == mul(inv, a) == identity
        assert mul(inv, n2) == n2
        assert all(act(a, x) == act(inv, x) == x for x in range(4))
    for z, row in enumerate(cert["pattern_values"]):
        vals = [dot(q, z) for q in range(1, 8)]
        assert row == {"word": z, "covector_values": vals}
        assert sum(vals) == (4 if z else 0)
        assert sum(vals[:3]) == (0 if z in [0, 4] else 2)
        assert sum(vals[3:]) == (0 if z == 0 else 4 if z == 4 else 2)
    assert len(cert["pattern_values"]) == 8
    profiles = []
    checked = 0
    for ns in compositions(9, 7):
        checked += 1
        weights = [sum(ns[z - 1] * dot(q, z) for z in range(1, 8))
                   for q in range(1, 8)]
        if any(w < r for w, r in zip(weights, RANKS)):
            continue
        assert ns[3] in [3, 4]
        assert sum(weights[:3]) == 2 * (9 - ns[3])
        assert sum(weights[3:]) == 18 + 2 * ns[3]
        row = {"multiplicities": list(ns), "weights": weights,
               "pure_degree_five_count": ns[3]}
        if ns[3] == 3:
            assert all(w == 6 for w in weights[3:])
            assert ns[0] == ns[4] and ns[1] == ns[5] and ns[2] == ns[6]
            assert weights[:3] in [[4, 4, 4], [2, 6, 4], [2, 4, 6]]
            tight = [q for q in range(1, 4) if weights[q - 1] == RANKS[q - 1]]
            assert len(tight) == 2
            labels = [z for z in range(1, 8) if z != 4 and ns[z - 1]]
            assert all(any(dot(q, z) for q in tight) for z in labels)
            row["selected_tight_nonunit_covectors"] = tight
            row["nonpure_output_labels"] = labels
        else:
            assert weights[:3] == [2, 4, 4]
            assert [ns[i] + ns[i + 4] for i in range(3)] == [1, 3, 1]
            assert sorted(weights[3:]) == [6, 6, 6, 8]
            tight = [q for q in range(4, 8) if weights[q - 1] == 6]
            assert len(tight) == 3
            assert all(any(dot(q, z) for q in tight)
                       for z in range(1, 8) if ns[z - 1] and dot(1, z))
            row["rank_tight_unit_covectors"] = tight
        profiles.append(row)
    assert checked == cert["nine_profile_domain_compositions"] == 5005
    assert profiles == cert["nine_output_profiles"] and len(profiles) == 7
    minor_rows = []
    for x in range(16):
        m = [1 | (((x >> 0) & 1) << 2) | (((x >> 1) & 1) << 3),
             2 | (((x >> 2) & 1) << 2) | (((x >> 3) & 1) << 3), 4, 8]
        assert mul(m, m) == [1, 2, 4, 8]
        minor_rows.append(m)
    assert cert["pure_sum_forced_minor"] == {
        "actual_indices": [0, 1, 4, 5],
        "possible_rows": minor_rows,
        "inverse_is_same": True,
    }
    ws = cert["witness"]
    assert ws["path"] == "witness.json"
    witness_path = HERE / ws["path"]
    assert sha(witness_path) == ws["sha256"]
    witness = json.loads(witness_path.read_text())
    assert witness["schema"] == "actual_odd_residual_ten_term_witness_v1"
    assert witness["field"] == "F2" and witness["tensor_dimensions"] == [6, 6, 3]
    assert witness["actual_output_coordinates"] == [1, 3, 5]
    assert witness["coefficient_target"] == "integer i+j=2*k+1"
    terms = [(s["alpha"], s["beta"], s["odd_gamma"]) for s in witness["terms"]]
    assert len(terms) == 10
    assert all(0 <= a < 64 and 0 <= b < 64 and 0 <= c < 8 for a, b, c in terms)
    for i in range(6):
        for j in range(6):
            for k in range(3):
                got = sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                          for a, b, c in terms) % 2
                assert got == int(i + j == 2 * k + 1)
    for a in range(64):
        for b in range(64):
            actual = sum((sum(((a >> i) & 1) * ((b >> j) & 1)
                              for i in range(6) for j in range(6)
                              if i + j == 2 * k + 1) % 2) << k for k in range(3))
            got = xor_all(c for u, v, c in terms if dot(u, a) and dot(v, b))
            assert actual == got
    print(json.dumps({
        "status": "PASSED_ACTUAL_FINITE_FACTS_AND_TEN_TERM_WITNESS",
        "scope": "Finite operator/minor/counting facts and the explicit actual odd-output witness. The unrestricted lower bound uses the generic proof in proof.md; no finite search failure is a rank premise.",
        "sha256": {"proof": sha(HERE / "proof.md"), "certificate": sha(cert_path),
                   "witness": sha(witness_path), "verifier": sha(Path(__file__).resolve()),
                   "original_residual_minors": sha(src_path)},
        "actual_slice_minors": 7,
        "two_order_inverse_scalar_entries": inverse_entries,
        "actual_operator_identities": "J²=I, K0J=N², K1J=N, K2J=I, N³=0",
        "actual_operator_images_and_kernels_checked_on_inputs": 64,
        "actual_unit_inverse_pairs": 4,
        "nine_output_multiplicity_compositions": checked,
        "remaining_necessary_output_profiles": len(profiles),
        "pure_sum_forced_minor_cases": 16,
        "ten_term_witness_actual_coefficients": 108,
        "ten_term_witness_full_input_pairs": 4096,
        "lean_certification_claim": False,
        "full_T7_rank_boundary_claim": False,
    }, indent=2))


if __name__ == "__main__":
    main()

