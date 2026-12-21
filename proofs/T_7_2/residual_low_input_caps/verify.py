#!/usr/bin/env python3
"""Read-only actual low-mask covers, prefix subtraction and clause-scope replay.

No generator, solver, or Lean process is imported. Universal child support
and the final joint semantics remain referenced formal proof interfaces.
"""
import hashlib
import itertools
import json
import math
from pathlib import Path
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SOURCE = ROOT / "proofs/T_7_2/rank_16_lower_bound/certificate.json"
COORDINATES = ROOT / "proofs/T_7_2/rank_16_lower_bound/edge_coordinates.json"
SOURCE_SHA = "33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c"
COORDINATE_SHA = "62a2aa062bf6b81850e717df524e514df027ce0b0e918c8fc6c1a3faf10a90cb"


def check(condition, message):
    if not condition:
        raise ValueError(message)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def parity(word):
    return word.bit_count() & 1


def linear(columns, word):
    result = 0
    for i, c in enumerate(columns):
        if (word >> i) & 1:
            result ^= c
    return result


def multiply(a, b):
    result = 0
    for i in range(7):
        if (a >> i) & 1:
            result ^= b << i
    return result & 127


def verify():
    check(sha(SOURCE) == SOURCE_SHA, "Changed original support certificate")
    check(sha(COORDINATES) == COORDINATE_SHA, "Changed original edge coordinates")
    source = json.loads(SOURCE.read_text())
    coordinates = json.loads(COORDINATES.read_text())
    table = json.loads((HERE / "cover_table.json").read_text())
    check(table["format"] == "T72_RESIDUAL_LOW_INPUT_CAPS_V1", "Wrong scope")
    check(table["source_certificate"] == {
        "path": str(SOURCE.relative_to(ROOT)), "sha256": SOURCE_SHA,
    }, "Wrong support source binding")
    check(table["source_edge_coordinates"] == {
        "path": str(COORDINATES.relative_to(ROOT)), "sha256": COORDINATE_SHA,
    }, "Wrong coordinate source binding")
    check(table["formula_length"] == 17, "Wrong full length")
    check(table["tail_positions"] == list(range(2, 17)), "Wrong actual tail slots")
    check(table["prefix_first_masks"] == [64, 1]
          and table["prefix_second_masks"] == [1, 64], "Wrong bilateral prefixes")
    parent = source["nodes"][199]
    check(parent["index"] == 199 and parent["dimension"] == 7
          and parent["basis"] == table["parent_basis"] == [1, 2, 4, 8, 16, 32, 64],
          "Wrong actual parent coordinate system")
    rows = table["rows"]
    check([r["covector"] for r in rows] == [1, 2, 3], "Wrong three-row domain")
    tensor_vectors = coordinate_vectors = inverse_vectors = 0
    annihilator_words = word_differences = prefix_subtractions = 0
    for q, row in enumerate(rows, 1):
        edge = parent["children"][q - 1]
        child = source["nodes"][edge["node"]]
        witness = coordinates["parents"][199]["edges"][q - 1]
        expected_child = 198 if q == 1 else 197
        expected_map = 3 if q == 3 else 0
        expected_bound = 13 if q == 1 else 14
        check(edge == {"covector": q, "node": expected_child, "map": expected_map},
              "Wrong actual source root edge")
        check(row["parent"] == 199 and row["position"] == q - 1
              and row["child"] == expected_child and row["map"] == expected_map,
              "Wrong saved root-edge address")
        check(child["index"] == expected_child and child["dimension"] == 6
              and child["bound"] == expected_bound, "Wrong actual child support bound")
        check(row["child_dimension"] == 6 and row["child_basis"] == child["basis"],
              "Wrong actual child basis")
        check(row["support_lower"] == expected_bound
              and row["full_inactive_cap"] == 17 - expected_bound, "Wrong full cap")
        actual_map = source["maps"][expected_map]
        check(row["actual_map"] == actual_map, "Changed actual isotopy matrices")
        for name in ["P", "Q", "H", "P_inverse", "Q_inverse", "H_inverse"]:
            check(len(actual_map[name]) == 7
                  and all(type(v) is int and 0 <= v < 128 for v in actual_map[name]),
                  "Unbounded actual map column")
        for i in range(7):
            for j in range(7):
                lhs = linear(actual_map["H"], multiply(actual_map["P"][i], actual_map["Q"][j]))
                check(lhs == multiply(1 << i, 1 << j), "Actual tensor-preserving equation failed")
                tensor_vectors += 1
        for name in ["P", "Q", "H"]:
            for w in range(128):
                check(linear(actual_map[name], linear(actual_map[name + "_inverse"], w)) == w,
                      "Actual map/inverse composition failed")
                check(linear(actual_map[name + "_inverse"], linear(actual_map[name], w)) == w,
                      "Actual inverse/map composition failed")
                inverse_vectors += 2
        check(witness["position"] == q - 1 and witness["covector"] == q
              and witness["child"] == expected_child and witness["map"] == expected_map,
              "Wrong actual kernel-coordinate source address")
        check(row["kernel_coordinates"] == witness["coordinates"]
              and len(witness["coordinates"]) == 6, "Changed child containment coordinates")
        for c, z in zip(child["basis"], row["kernel_coordinates"]):
            check(type(z) is int and 0 <= z < 128 and parity(q & z) == 0,
                  "Child coordinate not in the actual parent kernel")
            check(linear(actual_map["P"], c) == linear(parent["basis"], z),
                  "Actual child image/parent combination equation failed")
            coordinate_vectors += 1
        kernel = [w for w in range(128) if parity(q & w) == 0]
        check(len(kernel) == 64, "Wrong actual hyperplane size")
        for u in range(128):
            inactive = all(parity(u & w) == 0 for w in kernel)
            check(inactive == (u == 0 or u == q), "Actual kernel annihilator identity failed")
            annihilator_words += 1
        for word in range(1, 64):
            different = any(((word >> i) & 1) != ((q >> i) & 1) for i in range(6))
            check(different == (word != q), "Signed word-difference predicate failed")
            word_differences += 1
        for family in ["first", "second"]:
            prefix = table["prefix_" + family + "_masks"]
            check(all(w != 0 for w in prefix), "Zero canonical input")
            equal = sum(w == q for w in prefix)
            active = sum(w != 0 and w != q for w in prefix)
            check(row["prefix_equal_occurrences"][family] == equal
                  and row["prefix_active_occurrences"][family] == active,
                  "Wrong family-specific prefix occurrence")
            check(equal == (1 if q == 1 else 0) and active == (1 if q == 1 else 2),
                  "Missing mask-one canonical subtraction")
            check(row["full_inactive_cap"] - equal == row["tail_cap"] == 3,
                  "Wrong tail cap after the canonical subtraction")
            check(expected_bound - active == 12, "Wrong active-tail support")
            # All possible tail multiplicities: both support arithmetic and
            # full cap arithmetic must give exactly the same cap of three.
            for n in range(16):
                check((equal + n <= 17 - expected_bound) == (n <= 3),
                      "Full inactive cap/tail multiplicity join failed")
                check((active + (15 - n) >= expected_bound) == (n <= 3),
                      "Full active support/tail multiplicity join failed")
                prefix_subtractions += 1
    check(table["clause_scope"] == {
        "families": ["first", "second"], "queries": [1, 2, 3],
        "tail_count": 15, "subset_size": 4, "word_coordinates": list(range(6)),
        "negative_literal_condition": "the corresponding covector bit equals one",
        "clauses": 8190, "literals": 196560, "literals_per_clause": 24, "new_variables": 0,
    }, "Wrong all-four-subset clause scope")
    subsets = list(itertools.combinations(range(15), 4))
    check(len(subsets) == math.comb(15, 4) == 1365, "Wrong subset count")
    signed_scope_entries = 0
    for family in ["first", "second"]:
        for q in [1, 2, 3]:
            for subset in subsets:
                clause = [(family, s + 2, i, -1 if (q >> i) & 1 else 1)
                          for s in subset for i in range(6)]
                check(len(clause) == 24 and len(set(clause)) == 24,
                      "Wrong actual signed literal scope")
                signed_scope_entries += len(clause)
    check(signed_scope_entries == 196560, "Wrong literal count")
    # These clauses depend only on which tails match q. A clause is false
    # exactly on a four-subset of that matching set.
    for matching in range(1 << 15):
        count = matching.bit_count()
        false_clauses = math.comb(count, 4) if count >= 4 else 0
        check((false_clauses == 0) == (count <= 3), "All-four-subset/cardinality identity failed")
    artifacts = {str((HERE / name).relative_to(ROOT)): sha(HERE / name)
                 for name in ["proof.md", "cover_table.json", "verify.py"]}
    artifacts[str(SOURCE.relative_to(ROOT))] = SOURCE_SHA
    artifacts[str(COORDINATES.relative_to(ROOT))] = COORDINATE_SHA
    return {
        "status": "ACTUAL_T7_RESIDUAL_LOW_INPUT_CAPS_WITNESSES_PASSED",
        "artifact_sha256": artifacts,
        "actual_cover_rows": 3,
        "tensor_vector_equations": tensor_vectors,
        "tensor_scalar_entries": tensor_vectors * 7,
        "two_order_map_inverse_vectors": inverse_vectors,
        "kernel_coordinate_equations": coordinate_vectors,
        "kernel_coordinate_scalar_entries": coordinate_vectors * 7,
        "actual_annihilator_words": annihilator_words,
        "signed_word_predicate_cases": word_differences,
        "both_family_prefix_subtraction_cases": prefix_subtractions,
        "tail_matching_patterns": 1 << 15,
        "clauses": 8190,
        "signed_literals": signed_scope_entries,
        "new_variables": 0,
        "logical_boundary": "Universal child support and joint same-formula extension require the referenced formal proof; native identities alone authorize no solver insertion.",
        "native_verification_only": True,
        "rank_conclusion_claimed": False,
    }


if __name__ == "__main__":
    print(json.dumps(verify(), indent=2))
