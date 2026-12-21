#!/usr/bin/env python3
"""Read-only replay of actual residual output matrices and the four-flag scope.

No rank routine, certificate generator, solver, or Lean process is imported.
The output is finite witness verification, not a tensor-rank conclusion.
"""
import argparse
import hashlib
import itertools
import json
import math
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
CERTIFICATE = HERE / "certificate.json"
SOURCE_PATH = ROOT / "proofs/T_7_2/normalized_residual_support/certificate.json"
SOURCE_HASH = "010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8"
QUERIES = [65, 72, 80, 96]
NON_TOP_BITS = [0, 3, 4, 5]
EXPECTED_RANKS = [6, 6, 4, 6, 5, 5, 6, 6, 6, 6, 6, 6, 5, 5, 6]
KEYS = {
    "name", "tensor", "dimension", "output_dimension", "field", "rank",
    "input_variables", "variables", "clauses",
}


def check(condition, message):
    if not condition:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def bit(word, index):
    return (word >> index) & 1


def parity(word):
    return word.bit_count() & 1


def actual_entry(q, i, j):
    return bit(q, i + j) if i + j <= 6 else 0


def linear_combinations(vectors):
    values = {0}
    for v in vectors:
        values |= {x ^ v for x in values}
    return values


def actual_query(h):
    q = 0
    for j in range(4):
        if bit(h, j):
            q ^= QUERIES[j]
    return q


def packet_payload():
    return {
        "name": "residual_output_flag_union",
        "tensor": "truncated",
        "dimension": 7,
        "output_dimension": 7,
        "field": 2,
        "rank": 17,
        "input_variables": 12352,
        "variables": 12352,
        "clauses": [
            [12293 + 15 * j + s for s in subset for j in range(4)]
            for subset in itertools.combinations(range(15), 5)
        ],
    }


def verify(packet=None):
    d = json.loads(CERTIFICATE.read_text())
    check(d["schema"] == "T72_residual_output_contractions_v1", "Wrong schema")
    check(d["field"] == 2 and d["tensor_dimensions"] == [6, 6, 7], "Wrong tensor")
    check(d["actual_entry"] == "bit_q(i+j) when i+j<=6, otherwise zero", "Wrong entry")
    check(d["source_certificate"] == {
        "path": str(SOURCE_PATH.relative_to(ROOT)), "sha256": SOURCE_HASH,
    }, "Wrong source binding")
    check(sha(SOURCE_PATH) == SOURCE_HASH, "Changed frozen minor source")
    original = json.loads(SOURCE_PATH.read_text())
    profile = d["rank_profile"]
    check(len(profile) == 127, "Incomplete nonzero output domain")
    inverse_entries = kernel_entries = minor_indices = 0
    for q, row in enumerate(profile, 1):
        check(set(row) == {"mask", "rank", "matrix_rows", "minor", "kernel_basis"},
              "Unspecified rank-profile fields")
        check(row["mask"] == q, "Wrong rank-profile position")
        n = row["rank"]
        check(type(n) is int and 1 <= n <= 6, "Unbounded declared rank")
        actual = [[actual_entry(q, i, j) for j in range(6)] for i in range(6)]
        packed = [sum(actual[i][j] << j for j in range(6)) for i in range(6)]
        check(row["matrix_rows"] == packed, "Not the actual truncated contraction")
        minor = row["minor"]
        check(minor == original["outputs"][q - 1], "Altered original minor witness")
        check(minor["mask"] == q and minor["bound"] == n, "Minor address/rank mismatch")
        rows, cols, inverse = minor["rows"], minor["columns"], minor["inverse_columns"]
        check(len(rows) == len(cols) == len(inverse) == n, "Minor dimension mismatch")
        check(len(set(rows)) == len(set(cols)) == n, "Repeated minor coordinate")
        check(all(type(x) is int and 0 <= x < 6 for x in rows + cols), "Non-actual index")
        check(all(type(x) is int and 0 <= x < (1 << n) for x in inverse),
              "Unbounded inverse mask")
        matrix = [[actual[rows[i]][cols[j]] for j in range(n)] for i in range(n)]
        inv = [[bit(inverse[j], i) for j in range(n)] for i in range(n)]
        for i in range(n):
            for j in range(n):
                check(sum(matrix[i][k] * inv[k][j] for k in range(n)) % 2 == (i == j),
                      "Actual minor times inverse failed")
                check(sum(inv[i][k] * matrix[k][j] for k in range(n)) % 2 == (i == j),
                      "Inverse times actual minor failed")
                inverse_entries += 2
        minor_indices += 2 * n
        kernel = row["kernel_basis"]
        check(len(kernel) == 6 - n, "Wrong upper-rank witness size")
        check(all(type(z) is int and 0 < z < 64 for z in kernel), "Unbounded kernel word")
        for z in kernel:
            for i in range(6):
                check(sum(actual[i][j] * bit(z, j) for j in range(6)) % 2 == 0,
                      "Actual kernel equation failed")
                kernel_entries += 1
        check(len(linear_combinations(kernel)) == 1 << len(kernel),
              "Kernel witness vectors are dependent")
        e = q.bit_length() - 1
        delta = (bit(q, 0) ^ bit(q, 3) ^ bit(q, 4) ^ bit(q, 5)
                 ^ (bit(q, 4) & bit(q, 5)) ^ (bit(q, 2) & bit(q, 5)))
        check(n == (e + 1 if e <= 5 else 5 + delta), "Closed rank expression mismatch")
    distribution = {str(n): sum(row["rank"] == n for row in profile) for n in range(1, 7)}
    check(distribution == d["rank_distribution"] ==
          {"1": 1, "2": 2, "3": 4, "4": 8, "5": 48, "6": 64}, "Wrong rank distribution")
    check(d["previous_rank_six_queries"] == [32] + QUERIES, "Wrong previous query scope")
    new_six = [row["mask"] for row in profile if row["rank"] == 6
               and row["mask"] not in d["previous_rank_six_queries"]]
    check(new_six == d["new_rank_six_queries"] and len(new_six) == 59,
          "Wrong new rank-six list")
    group = d["group"]
    check(group["existing_queries"] == QUERIES, "Changed existing flag order")
    check(group["non_top_output_bits"] == NON_TOP_BITS, "Changed selected actual bits")
    combos = group["nonzero_combinations"]
    check(len(combos) == 15, "Incomplete nonzero four-bit domain")
    for h, row in enumerate(combos, 1):
        q = actual_query(h)
        check(row == {"coordinate_mask": h, "actual_mask": q, "record_index": q - 1,
                      "rank": profile[q - 1]["rank"]}, "Wrong actual combination address")
        check(row["rank"] == EXPECTED_RANKS[h - 1], "Wrong combination rank")
    check(len({row["actual_mask"] for row in combos}) == 15
          and all(0 < row["actual_mask"] < 128 for row in combos), "Dependent four covectors")
    check(sum(row["rank"] for row in combos) == group["rank_sum"] == 84, "Wrong rank sum")
    check(group["active_evaluations_per_nonzero_pattern"] == 8
          and group["union_support_lower_bound"] == 11, "Wrong group bound")
    evaluation_cases = linearity_cases = old_flag_cases = 0
    for e in range(16):
        active = sum(parity(e & h) for h in range(1, 16))
        check(active == (8 if e else 0), "Pointwise double-count identity failed")
        evaluation_cases += 15
    for c in range(128):
        e = sum(parity(q & c) << j for j, q in enumerate(QUERIES))
        for h in range(1, 16):
            check(parity(actual_query(h) & c) == parity(h & e), "Actual evaluation not linear")
            linearity_cases += 1
        for j in range(4):
            check(bit(e, j) == bit(c, NON_TOP_BITS[j]) ^ bit(c, 6),
                  "Existing XOR flag does not evaluate its covector")
            old_flag_cases += 1
    scope = d["clause_scope"]
    check(scope == {
        "name": "residual_output_flag_union", "tail_count": 15, "subset_size": 5,
        "flag_variable_base": 12293, "flag_query_stride": 15,
        "variables_before": 12352, "variables_after": 12352,
        "clause_count": 3003, "literal_count": 60060,
        "literal_order": "tail-major, then query-major",
        "subset_order": "lexicographic increasing five-tail combinations",
        "emitter_path": "code/T_7_2/output_union.py",
        "emitter_sha256": "145cd05a707794c746ac668c07c6e4cf0e78b0906eaf54bdc1dcaa7f97641b24",
        "canonical_mathematical_packet_sha256":
            "78d92a666eb0ec8711800e33857583d0c970105df39a8f0080d8ab3f8682575c",
    }, "Changed compact clause scope")
    check(sha(ROOT / scope["emitter_path"]) == scope["emitter_sha256"], "Changed emitter")
    payload = packet_payload()
    canonical = json.dumps(payload, sort_keys=True, separators=(",", ":")).encode()
    check(hashlib.sha256(canonical).hexdigest() == scope["canonical_mathematical_packet_sha256"],
          "Wrong canonical nine-field payload")
    clauses = payload["clauses"]
    check(len(clauses) == math.comb(15, 5) == 3003, "Incomplete subset clause scope")
    check(sum(map(len, clauses)) == 60060, "Wrong literal count")
    check(all(len(clause) == len(set(clause)) == 20
              and all(12293 <= v <= 12352 for v in clause) for clause in clauses),
          "Wrong existing literal bounds or duplicate literals")
    if packet is not None:
        actual = json.loads(packet.read_text())
        check({k: actual[k] for k in KEYS} == payload, "Candidate clauses differ from exact scope")
    # Every clause depends on the row-wise OR only. A false clause is precisely
    # a five-subset of the inactive tails, so their count is choose(inactive,5).
    # Check every possible row-wise OR pattern, without replacing that identity
    # by an arbitrary SAT query or enumerating redundant four-bit assignments.
    for pattern in range(1 << 15):
        inactive = 15 - pattern.bit_count()
        false_clause_count = math.comb(inactive, 5) if inactive >= 5 else 0
        check((false_clause_count == 0) == (pattern.bit_count() >= 11),
              "Five-subset clause/cardinality equivalence failed")
    artifacts = {
        str(CERTIFICATE.relative_to(ROOT)): sha(CERTIFICATE),
        str((HERE / "proof.md").relative_to(ROOT)): sha(HERE / "proof.md"),
        str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve()),
        str(SOURCE_PATH.relative_to(ROOT)): SOURCE_HASH,
        scope["emitter_path"]: scope["emitter_sha256"],
    }
    return {
        "status": "ACTUAL_T7_RESIDUAL_OUTPUT_CONTRACTIONS_WITNESSES_PASSED",
        "artifact_sha256": artifacts,
        "actual_nonzero_output_queries": 127,
        "actual_matrix_entries": 127 * 36,
        "two_order_inverse_entries": inverse_entries,
        "actual_minor_index_entries": minor_indices,
        "actual_kernel_equations": kernel_entries,
        "rank_distribution": distribution,
        "additional_rank_six_queries": 59,
        "group_combination_count": 15,
        "group_rank_sum": 84,
        "four_bit_dot_product_cases": evaluation_cases,
        "actual_output_linearity_cases": linearity_cases,
        "existing_flag_meaning_cases": old_flag_cases,
        "row_union_patterns": 1 << 15,
        "clauses": 3003,
        "literals": 60060,
        "new_variables": 0,
        "canonical_mathematical_packet_sha256": scope["canonical_mathematical_packet_sha256"],
        "optional_candidate_exact_match": packet is not None,
        "native_verification_only": True,
        "rank_conclusion_claimed": False,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--packet", type=Path, help="Optional read-only exact candidate comparison")
    args = parser.parse_args()
    print(json.dumps(verify(args.packet), indent=2))


if __name__ == "__main__":
    main()
