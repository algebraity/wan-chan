#!/usr/bin/env python3
"""Read-only exact odd-output support clauses; formal release remains separate."""
import argparse
import hashlib
import itertools
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
BASE = "proofs/T_7_2/odd_output_rank_10/"
CERTIFICATE = BASE + "packet_literal_certificate.json"
FIELDS = ("name", "tensor", "dimension", "output_dimension", "field", "rank",
          "input_variables", "variables", "clauses")
MATH_SHA = "73cb0e0266bdf2f6f2635c5631b695013d40fd49a1dae216ff3764cbe2157889"
CANDIDATE_SHA = "d7ac83bf01d77616de3d17eb859c2ef05fca62629fcebc7af9261fc0aea14e91"
PINS = {
    CERTIFICATE: "78d6d592917fbae6ad13687378635973172c92a5446fbabf4b25bdf7be9f0421",
    "code/T_7_2/odd_output_union.py": "fed8377a6be67892bceaaa2cf6dbb32fd0d1ae315ec172d966dcab1dd0aa96aa",
    BASE + "proof.md": "1eaa1c14915285de6b53dd1c12200c01977c4202211e29ccc2a217cd5055a5a8",
    BASE + "certificate.json": "f0c90a8d749f95538e6b79a7c6cdcbbaf50b50f781e7898bec3967bc69688ed0",
    BASE + "witness.json": "47c1e96d36cec723ddc628c45e52a98c983e246ea018ba1e0048548b467a6fef",
    BASE + "verify_odd_certificate.py": "357b77ec6e824748fbbd485b70aad4ab17ac348235ef5301166bd7c212b4e9a1",
    BASE + "agent4_native_review.md": "f55e4a9d488888830f2f8e972e0ffe2c08ccc4b94036e70ae0772ea1c721cc7f",
    BASE + "agent4_native_verification.json": "7079a555e36ac978a2f73e5f9c41723022e0d804fcef8350dd298d66ebc5aa9f",
    "proofs/T_7_2/alternating_output_coupling/packet_literal_certificate.json": "de31a8cd3dbd8397897fa9628747e151d4f25824f4082d463371e9698cc0fc14",
    "proofs/T_7_2/alternating_output_coupling/verify_coupling_literals.py": "d4b13a8c8be0da5c1ef775944ffb997a1e28a3d6e95dd5545c975a13ab7aedd9",
    "proofs/T_7_2/alternating_output_coupling/agent4_native_verification.json": "e3abb4b5bd898bcac5be72e91ec2ba5281cb8d3e226c3f3d241a02efec424887",
}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink()
    return hashlib.sha256(p.read_bytes()).hexdigest()


def subsets(left, after=-1, prefix=()):
    if left == 0:
        yield prefix
    else:
        for position in range(after + 1, 16 - left):
            yield from subsets(left - 1, position, prefix + (position,))


def holds(clause, values):
    return any(values[abs(lit)] == (lit > 0) for lit in clause)


def verify(candidate=None):
    for source, expected in PINS.items():
        assert sha(source) == expected, source
    cert = json.loads(path(CERTIFICATE).read_text())
    assert set(cert) == set(FIELDS)
    expected = {"name": "odd_output_rank_ten_union", "tensor": "truncated", "dimension": 7,
                "output_dimension": 7, "field": 2, "rank": 17,
                "input_variables": 12645, "variables": 12645,
                "clauses": [[12630 + position for position in selected] for selected in subsets(6)]}
    assert cert == expected
    assert hashlib.sha256(json.dumps(cert, sort_keys=True, separators=(",", ":")).encode()).hexdigest() == MATH_SHA
    raw_candidate = None
    if candidate is not None:
        raw_candidate = sha(candidate)
        assert raw_candidate == CANDIDATE_SHA
        supplied = json.loads(path(candidate).read_text())
        assert {field: supplied[field] for field in FIELDS} == cert
    assert len(cert["clauses"]) == 5005
    assert sum(map(len, cert["clauses"])) == 30030
    assert all(len(row) == 6 and row == sorted(set(row)) and all(12630 <= lit <= 12644 for lit in row)
               for row in cert["clauses"])
    previous = json.loads(path("proofs/T_7_2/alternating_output_coupling/packet_literal_certificate.json").read_text())
    assert previous["input_variables"] == 12352 and previous["variables"] == 12645
    offset = 360 + 105 + 240 + 315 + 112
    definitions = []
    gate_cases = 0
    for tail in range(15):
        inputs = [239 + 7 * (tail + 2) + bit for bit in (1, 3, 5)]
        flag = 12630 + tail
        rows = [[-value, flag] for value in inputs] + [[-flag] + inputs]
        definitions.extend(rows)
        for values in itertools.product((False, True), repeat=4):
            assignment = dict(zip(inputs + [flag], values))
            assert all(holds(row, assignment) for row in rows) == (values[3] == any(values[:3]))
            gate_cases += 1
    assert previous["clauses"][offset:offset + 60] == definitions
    row_set = {tuple(row) for row in cert["clauses"]}
    satisfying = 0
    for pattern in range(1 << 15):
        zero_positions = [i for i in range(15) if not pattern & (1 << i)]
        support = pattern.bit_count()
        if len(zero_positions) >= 6:
            witness = tuple(12630 + i for i in zero_positions[:6])
            assert witness in row_set
            assert all(not pattern & (1 << (lit - 12630)) for lit in witness)
            assert support < 10
        else:
            # No six-element subset can be contained in at most five zero positions.
            assert support >= 10
            satisfying += 1
    assert satisfying == 4944
    commitments = PINS | {
        str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve()),
        BASE + "agent4_union_native_review.md": sha(BASE + "agent4_union_native_review.md")}
    return {"status": "PASS_INDEPENDENT_ODD_OUTPUT_UNION_LITERAL_PRECHECK",
            "public_commitments": commitments,
            "mathematical_packet_sha256": MATH_SHA,
            "original_unapproved_candidate_sha256": raw_candidate,
            "all_nine_mathematical_fields_exactly_match": True,
            "input_variables": 12645, "variables": 12645, "fresh_variables": 0,
            "clauses": 5005, "positive_literals": 30030,
            "literal_order": "All increasing six-tail subsets in lexicographic order; ascending tail flags 12630+s.",
            "same_fifteen_odd_flags": list(range(12630, 12645)),
            "preceding_actual_primary_OR_definition_clauses": 60,
            "actual_primary_OR_gate_truth_cases": gate_cases,
            "all_fifteen_flag_patterns": 32768,
            "patterns_with_support_at_least_ten": satisfying,
            "previous_frozen_numeric_and_analytic_reviews_unchanged": True,
            "closed_joint_Lean_claim": False, "production_packet_approval": False,
            "full_T7_rank_claim": False, "new_solver_or_replay_execution": False}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate")
    args = parser.parse_args()
    print(json.dumps(verify(args.candidate), indent=2))
