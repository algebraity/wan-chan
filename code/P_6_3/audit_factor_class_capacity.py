#!/usr/bin/env python3
"""Audit the literal map; mathematical support approval remains separate."""
import hashlib
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
from factor_class_capacity import factor_class_capacity_packet

ROOT = Path(__file__).resolve().parents[2]
COLOR = "proofs/P_6_3/factor_compatibility_rank_15/color_certificate.json"


def audit():
    # Enumerate actual ternary rows independently of the emitter's construction.
    digits = {word: tuple(word // 3 ** i % 3 for i in range(6))
              for word in range(729)}
    words = [word for word, row in digits.items() if word and
             row[max(i for i in range(6) if row[i])] == 1]
    evaluations = [1, 243, 364, 455]
    color = json.loads((ROOT / COLOR).read_text())["color_table"]
    assert len(words) == 364
    assert set(map(int, color)) == set(words) - set(evaluations)
    assert all(type(c) is int and 0 <= c < 4 for c in color.values())
    classes = {word: (4 + evaluations.index(word) if word in evaluations
                      else color[str(word)]) for word in words}
    assert [sum(c == label for c in classes.values()) for label in range(8)] == [103, 91, 91, 75, 1, 1, 1, 1]
    table_source = "lean/P_6_3/sorted_factor_classification/Data.lean"
    table = (ROOT / table_source).read_text()
    retained = {}
    for name in ("codesArray", "classCodesArray"):
        match = re.search(r"^def " + name + r" : Array Nat := #\[([^\]]*)\]$", table, re.M)
        assert match is not None
        retained[name] = json.loads("[" + match.group(1) + "]")
    assert retained["codesArray"] == words
    assert retained["classCodesArray"] == [classes[word] for word in words]
    assert "⟨(codes i / 3^j.val) % 3, Nat.mod_lt _ (by decide)⟩" in table

    for starting in (35010, 35200):
        actual = factor_class_capacity_packet(starting)
        label = lambda s, c: starting + 8 * s + c + 1
        expected = []
        for s in range(14):
            expected.append([label(s, c) for c in range(8)])
            for c in range(8):
                for d in range(c + 1, 8):
                    expected.append([-label(s, c), -label(s, d)])
        for word in words:
            for s in range(14):
                expected.append([-(18 * s + 3 * i + digits[word][i] + 1)
                                 for i in range(6)] + [label(s, classes[word])])
        for c in range(4):
            for s in range(14):
                for t in range(s + 1, 14):
                    expected.append([-label(s, c), -label(t, c)])
        for c in range(4, 8):
            for s in range(14):
                for t in range(s + 1, 14):
                    for u in range(t + 1, 14):
                        expected.append([-label(s, c), -label(t, c), -label(u, c)])
        assert actual["clauses"] == expected
        assert actual["input_variables"] == starting
        assert actual["variables"] == starting + 112
        assert actual["lean_verified"] is False
        assert len(expected) == 7322 and sum(map(len, expected)) == 41664
        assert all(expected)
        assert set(abs(lit) for clause in expected for lit in clause if abs(lit) > starting) == set(range(starting + 1, starting + 113))

    # Exhaust the actual eight-Boolean exactly-one family, then every actual
    # normalized row against every possible label. Match implications select
    # precisely its class, without classifying zero or unnormalized inputs.
    domain = actual["clauses"][:29]
    accepted = [mask for mask in range(256) if all(any(
        bool(mask >> (abs(lit) - starting - 1) & 1) == (lit > 0)
        for lit in clause) for clause in domain)]
    assert len(accepted) == 8
    assert accepted == [1 << c for c in range(8)]
    for word in words:
        allowed = []
        for chosen in range(8):
            if all(digits[word] != digits[other] or chosen == classes[other]
                   for other in words):
                allowed.append(chosen)
        assert allowed == [classes[word]]
    # Exhaust occurrence counts for each negative pair/triple capacity family.
    pair_clauses = actual["clauses"][5502:5593]
    triple_clauses = actual["clauses"][5866:6230]
    required_pairs = [sum(1 << ((abs(lit) - starting - 1) // 8)
                          for lit in clause) for clause in pair_clauses]
    required_triples = [sum(1 << ((abs(lit) - starting - 1) // 8)
                            for lit in clause) for clause in triple_clauses]
    assert len(required_pairs) == 91 and all(m.bit_count() == 2 for m in required_pairs)
    assert len(required_triples) == 364 and all(m.bit_count() == 3 for m in required_triples)
    for mask in range(1 << 14):
        assert all(mask & need != need for need in required_pairs) == (mask.bit_count() <= 1)
        assert all(mask & need != need for need in required_triples) == (mask.bit_count() <= 2)

    sources = ["code/P_6_3/factor_class_capacity.py",
               "code/P_6_3/audit_factor_class_capacity.py", COLOR,
               table_source,
               "proofs/P_6_3/factor_class_capacity/proof.md"]
    return {"status": "LITERAL_MAPPING_PASS",
            "packet": "first_factor_four_colors_four_evaluations_capacity",
            "clauses": 7322, "literals": 41664, "fresh_boolean_variables": 112,
            "all_ordered_clause_literals_match": True,
            "normalized_nonzero_rows_exhausted": 364,
            "actual_lean_digit_and_class_tables_match": True,
            "exactly_one_label_assignments_exhausted": 256,
            "position_activity_masks_exhausted": 16384,
            "scope": "Exact Boolean emitter only; concrete support and joint-extension approval are recorded separately",
            "sources_sha256": {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in sources}}


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
