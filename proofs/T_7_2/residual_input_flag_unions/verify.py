#!/usr/bin/env python3
"""Read-only actual residual inverse minors, input union identities and literals.

No rank routine, generator, solver, or Lean process is imported. Mathematical
query evaluations are determined by primary words; no query flags are allocated.
"""
import argparse
import hashlib
import itertools
import json
import math
from pathlib import Path
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SOURCE = ROOT / "proofs/T_7_2/normalized_residual_support/certificate.json"
SOURCE_SHA = "010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8"
MATHEMATICAL_SHA = "936bad54d7a1a2e6c5909aafedf052a84a83e3b14c348b7334bbc3e1027a37c3"
KEYS = {
    "name", "tensor", "dimension", "output_dimension", "field", "rank",
    "input_variables", "variables", "clauses",
}


def check(condition, message):
    if not condition:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def bit(w, i):
    return (w >> i) & 1


def parity(w):
    return w.bit_count() & 1


def actual_entry(q, k, j):
    return bit(q, k - j) if 0 <= k - j <= 5 else 0


def payload():
    clauses = []
    for offset in [1, 120]:
        for bits, subset_size in [(2, 7), (3, 5)]:
            for subset in itertools.combinations(range(15), subset_size):
                clauses.append([offset + 7 * (s + 2) + i for s in subset for i in range(bits)])
    return {
        "name": "residual_input_flag_unions", "tensor": "truncated",
        "dimension": 7, "output_dimension": 7, "field": 2, "rank": 17,
        "input_variables": 12352, "variables": 12352, "clauses": clauses,
    }


def verify(packet=None):
    certificate = HERE / "certificate.json"
    d = json.loads(certificate.read_text())
    check(d["format"] == "T72_RESIDUAL_INPUT_FLAG_UNIONS_V1", "Wrong certificate format")
    check(d["field"] == 2 and d["tensor_dimensions"] == [6, 6, 7]
          and d["actual_entry"] == "integer i+j=k; retain output degree six",
          "Wrong actual residual tensor")
    check(d["source_certificate"] == {
        "path": str(SOURCE.relative_to(ROOT)), "sha256": SOURCE_SHA,
    }, "Wrong source address")
    check(sha(SOURCE) == SOURCE_SHA, "Changed original residual certificate")
    original = json.loads(SOURCE.read_text())
    records = d["input_minor_records"]
    check(len(records) == 7, "Incomplete selected input domain")
    inverse_entries = minor_indices = 0
    for q, row in enumerate(records, 1):
        check(row["mask"] == q and row["source_record_index"] == q - 1,
              "Wrong actual input-minor source position")
        minor = row["minor"]
        check(minor == original["inputs"][q - 1], "Changed original actual inverse minor")
        check(minor["mask"] == q, "Wrong actual minor input")
        n = minor["bound"]
        check(n == (5 if q == 4 else 6), "Wrong retained-output rank lower bound")
        matrix = [[actual_entry(q, k, j) for j in range(6)] for k in range(7)]
        check(row["matrix_rows"] == [sum(matrix[k][j] << j for j in range(6))
                                     for k in range(7)], "Wrong actual seven-output contraction")
        rows, cols, inverse = minor["rows"], minor["columns"], minor["inverse_columns"]
        check(len(rows) == len(cols) == len(inverse) == n, "Wrong square minor dimension")
        check(len(set(rows)) == len(set(cols)) == n, "Repeated minor coordinate")
        check(all(type(k) is int and 0 <= k < 7 for k in rows)
              and all(type(j) is int and 0 <= j < 6 for j in cols),
              "Minor coordinate outside actual residual tensor")
        check(all(type(w) is int and 0 <= w < (1 << n) for w in inverse),
              "Unbounded inverse word")
        minor_matrix = [[matrix[rows[i]][cols[j]] for j in range(n)] for i in range(n)]
        inverse_matrix = [[bit(inverse[j], i) for j in range(n)] for i in range(n)]
        for i in range(n):
            for j in range(n):
                check(sum(minor_matrix[i][k] * inverse_matrix[k][j] for k in range(n)) % 2
                      == int(i == j), "Actual minor times inverse failed")
                check(sum(inverse_matrix[i][k] * minor_matrix[k][j] for k in range(n)) % 2
                      == int(i == j), "Inverse times actual minor failed")
                inverse_entries += 2
        minor_indices += 2 * n
    groups = d["groups"]
    check(groups == [
        {"bits": [0, 1], "queries": [1, 2, 3], "lower_bounds": [6, 6, 6],
         "bound_sum": 18, "multiplicity": 2, "union_support_lower_bound": 9,
         "subset_size": 7, "clauses_per_family": 6435, "literals_per_clause": 14},
        {"bits": [0, 1, 2], "queries": list(range(1, 8)),
         "lower_bounds": [6, 6, 6, 5, 6, 6, 6],
         "bound_sum": 41, "multiplicity": 4, "union_support_lower_bound": 11,
         "subset_size": 5, "clauses_per_family": 3003, "literals_per_clause": 15},
    ], "Wrong query groups or support sums")
    for group in groups:
        check(group["lower_bounds"] == [records[q - 1]["minor"]["bound"]
                                        for q in group["queries"]], "Wrong minor references")
        check(group["bound_sum"] == sum(group["lower_bounds"]), "Wrong support sum")
        mult = group["multiplicity"]
        check(group["union_support_lower_bound"] == (group["bound_sum"] + mult - 1) // mult,
              "Wrong integer union lower bound")
        check(group["subset_size"] == 15 - group["union_support_lower_bound"] + 1,
              "Wrong subset/cardinality threshold")
    words = d["word_identities"]
    check(len(words) == 64, "Incomplete six-bit input-word scope")
    dot_product_cases = union_identities = 0
    for w, row in enumerate(words):
        two = [parity(q & w) for q in range(1, 4)]
        three = [parity(q & w) for q in range(1, 8)]
        check(row == {
            "word": w, "two_bit_evaluations": two, "three_bit_evaluations": three,
            "two_bit_union": int(bool(w & 3)), "three_bit_union": int(bool(w & 7)),
        }, "Wrong exact word evaluation table")
        check(sum(two) == 2 * int(bit(w, 0) or bit(w, 1)), "Two-bit pointwise count failed")
        check(sum(three) == 4 * int(bit(w, 0) or bit(w, 1) or bit(w, 2)),
              "Three-bit pointwise count failed")
        for q in range(1, 8):
            actual_dot = sum(bit(w, i) * bit(q, i) for i in range(6)) % 2
            check(actual_dot == parity(q & w), "Actual six-coordinate evaluation mismatch")
            dot_product_cases += 1
        union_identities += 2
    scope = d["clause_scope"]
    check(scope == {
        "family_order": ["u", "v"], "family_offsets": [1, 120],
        "term_stride": 7, "tail_positions": list(range(2, 17)), "tail_count": 15,
        "group_order": ["two-bit", "three-bit"],
        "subset_order": "lexicographic increasing tail subsets",
        "literal_order": "tail-major then bit-major", "literal_sign": "positive",
        "clauses": 18876, "literals": 270270,
        "variables_before": 12352, "variables_after": 12352,
        "new_variables": 0, "new_gates": 0, "new_flags": 0,
        "emitter_path": "code/T_7_2/input_flag_unions.py",
        "emitter_sha256": "4c27bc80546eba7e702625dfc6e0bc1a573475dcddb08791456aa3b20413be68",
        "canonical_mathematical_packet_sha256": MATHEMATICAL_SHA,
    }, "Wrong existing-primary literal scope")
    check(sha(ROOT / scope["emitter_path"]) == scope["emitter_sha256"], "Changed emitter")
    expected = payload()
    clauses = expected["clauses"]
    check(len(clauses) == 2 * (math.comb(15, 7) + math.comb(15, 5)) == 18876,
          "Wrong complete subset count")
    check(sum(map(len, clauses)) == 270270, "Wrong positive literal count")
    for clause in clauses:
        check(len(clause) in [14, 15] and len(set(clause)) == len(clause),
              "Incorrect or duplicate clause coordinates")
        check(all(type(lit) is int and 0 < lit <= 238 for lit in clause),
              "Literal not an existing positive input primary")
        family = 0 if clause[0] <= 119 else 1
        offset = [1, 120][family]
        for lit in clause:
            full_slot, bit_index = divmod(lit - offset, 7)
            check(2 <= full_slot <= 16 and bit_index < (2 if len(clause) == 14 else 3),
                  "Wrong family/actual full slot/low input bit")
    digest = hashlib.sha256(json.dumps(expected, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
    check(digest == MATHEMATICAL_SHA, "Wrong canonical nine-field payload")
    if packet is not None:
        actual = json.loads(packet.read_text())
        check({k: actual[k] for k in KEYS} == expected, "Actual candidate differs from exact scope")
    # The expanded positive clauses depend on the row-wise OR alone.
    # An unsatisfied k-subset is exactly a k-subset of inactive rows.
    for pattern in range(1 << 15):
        active = pattern.bit_count()
        inactive = 15 - active
        for group in groups:
            k = group["subset_size"]
            false_count = math.comb(inactive, k) if inactive >= k else 0
            check((false_count == 0) == (active >= group["union_support_lower_bound"]),
                  "Subset clauses do not match the primary union count")
    artifacts = {
        str((HERE / name).relative_to(ROOT)): sha(HERE / name)
        for name in ["proof.md", "certificate.json", "verify.py"]
    }
    artifacts[str(SOURCE.relative_to(ROOT))] = SOURCE_SHA
    artifacts[scope["emitter_path"]] = scope["emitter_sha256"]
    return {
        "status": "ACTUAL_T7_RESIDUAL_INPUT_FLAG_UNIONS_WITNESSES_PASSED",
        "artifact_sha256": artifacts,
        "actual_input_minor_records": 7,
        "actual_contraction_entries": 7 * 7 * 6,
        "actual_minor_index_entries": minor_indices,
        "two_order_inverse_entries": inverse_entries,
        "actual_six_bit_words": 64,
        "actual_dot_product_cases": dot_product_cases,
        "pointwise_union_identities": union_identities,
        "two_bit_bound_sum": 18,
        "three_bit_bound_sum": 41,
        "two_bit_union_support": 9,
        "three_bit_union_support": 11,
        "row_union_pattern_checks": 2 * (1 << 15),
        "clauses": 18876,
        "positive_literals": 270270,
        "new_variables": 0,
        "new_gates": 0,
        "new_flags": 0,
        "canonical_mathematical_packet_sha256": digest,
        "optional_exact_candidate_match": packet is not None,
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
