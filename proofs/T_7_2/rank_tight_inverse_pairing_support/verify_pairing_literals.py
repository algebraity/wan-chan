#!/usr/bin/env python3
"""Independent read-only inverse-pairing identities and complete numeric packet."""
import argparse
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = "proofs/T_7_2/rank_tight_inverse_pairing_support/"
CERTIFICATE = BASE + "packet_literal_certificate.json"
FIELDS = ("name", "tensor", "dimension", "output_dimension", "field", "rank",
          "input_variables", "variables", "clauses")
MATH_SHA = "5200e91f928c4f8a31ae4cab4f28e9d3249eb61327e27a8dd7668ff6aa315c38"
CANDIDATE_SHA = "f442ca7a51de5f9ab8846d47ef30f9eabdb26378f97c859c50cf7982fd89bc47"
BASELINE_SHA = "d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734"
PINS = {
    CERTIFICATE: "1f8b4010786e0af6b6e9e1e2d108d6371f9d08a9ffebee5d961979cfa732447e",
    BASE + "proof.md": "ac7443206d572a12e13db692151c7ec7809a27f58dfef4a8a4670c1b83bb4cc5",
    BASE + "certificate.json": "bdc68a3022eda86970cde2d1da96df5eeafe2c4ed989d0801c4e2ae775c99864",
    BASE + "verify.py": "0ceaa6b5851184b9dd6d172a87d6330d28bef18081fb02c7fdb030ecb6e4019c",
    BASE + "verification.json": "4375827cec5b4bb377fbfa192b55dc1359fd17fc39bfb361405a637c80f91f01",
    BASE + "trigger_semantics.md": "c37e8b5648097311fb2e88bebdd2205a4280469e60895ba0217b02a654bcc207",
    "code/T_7_2/inverse_pairing_support.py": "a4547f0e46d7b392fb6ef0a3b95ae7abd252a2c74a45981f12d9cb38cf470c33",
    "proofs/T_7_2/normalized_residual_support/certificate.json": "010942b19bcca92155696f50019203fa159c598d0d65846355b85e1c985888c8",
    "proofs/T_7_2/odd_output_rank_10/proof.md": "1eaa1c14915285de6b53dd1c12200c01977c4202211e29ccc2a217cd5055a5a8",
    "proofs/T_7_2/odd_output_rank_10/verify_odd_certificate.py": "357b77ec6e824748fbbd485b70aad4ab17ac348235ef5301166bd7c212b4e9a1",
    "proofs/T_7_2/ram_replay_verification/verify_preparation.py": "4e38c06e70422e068d940046eef6919f916b96b3617f2c859aa732bd40897e1b",
    "proofs/T_7_2/alternating_output_coupling/packet_literal_certificate.json": "de31a8cd3dbd8397897fa9628747e151d4f25824f4082d463371e9698cc0fc14",
    "proofs/T_7_2/alternating_output_coupling/agent4_packet_binding.json": "02c3eb0de31bbed2b480d44620826f7a012089df015c964b56eddb7407164394",
}
QUERIES = (32, 34, 40, 42)
DEGREES = (5, 7, 9)
WIDTH = {5: 5, 7: 3, 9: 1}
START = {5: 12646, 7: 12721, 9: 12766}
COMBO = {34: 12781, 42: 12796, 40: 12811}


def path(value):
    value = Path(value)
    return value if value.is_absolute() else ROOT / value


def sha(value):
    value = path(value)
    assert value.is_file() and not value.is_symlink()
    return hashlib.sha256(value.read_bytes()).hexdigest()


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, path(source))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def positions(count, after=-1, prefix=()):
    if count == 0:
        yield prefix
    else:
        for i in range(after + 1, 16 - count):
            yield from positions(count - 1, i, prefix + (i,))


def pair_id(tail, i, j):
    return 358 + 49 * (tail + 2) + 7 * i + j


def output_id(q, tail):
    return 239 + 7 * (tail + 2) + 5 if q == 32 else {34: 12473, 40: 12488, 42: 12503}[q] + tail


def active_id(q, tail):
    return 12826 + 15 * QUERIES.index(q) + tail


def trigger_id(q):
    return 12886 + QUERIES.index(q)


def coordinates(degree):
    return [(i, degree - i) for i in range(6) if 0 <= degree - i < 6]


def states(degree, tail):
    return list(range(START[degree] + WIDTH[degree] * tail,
                      START[degree] + WIDTH[degree] * (tail + 1)))


def xor_rows(first, second, out):
    return [[first, second, -out], [first, -second, out],
            [-first, second, out], [-first, -second, -out]]


def holds(row, assignment):
    return any(assignment[abs(lit)] == (lit > 0) for lit in row)


def verify(candidate=None):
    for source, expected in PINS.items():
        assert sha(source) == expected, source
    matrices = load("inverse_pairing_dense_finite", "proofs/T_7_2/odd_output_rank_10/verify_odd_certificate.py")
    analytic = json.loads(path(BASE + "certificate.json").read_text())
    original = json.loads(path("proofs/T_7_2/normalized_residual_support/certificate.json").read_text())
    assert analytic["field"] == "F2" and analytic["tensor_dimensions"] == [6, 6, 7]
    assert analytic["query_order"] == list(QUERIES)
    assert analytic["features"] == [{"degree": d, "pair_coordinates": [list(p) for p in coordinates(d)]} for d in DEGREES]
    inverses = {}
    inverse_entries = 0
    pair_checks = 0
    equality_zero_checks = 0
    for q, record in zip(QUERIES, analytic["records"]):
        actual = [[int(i + j < 7 and bool(q & (1 << (i + j)))) for j in range(6)] for i in range(6)]
        assert record["query"] == q
        assert record["actual_matrix_rows"] == [sum(x << j for j, x in enumerate(row)) for row in actual]
        assert matrices.rank(actual) == 6
        inverse = [matrices.bits(row, 6) for row in record["inverse_rows"]]
        eye = [[int(i == j) for j in range(6)] for i in range(6)]
        assert matrices.product(actual, inverse) == matrices.product(inverse, actual) == eye
        inverses[q] = inverse
        inverse_entries += 72
        old = next(row for row in original["outputs"] if row["mask"] == q)
        assert record["retained_rank_minor"] == {k: old[k] for k in ("mask", "bound", "rows", "columns", "inverse_columns")}
        minor = [[actual[i][j] for j in old["columns"]] for i in old["rows"]]
        old_inv = matrices.trans([matrices.bits(word, 6) for word in old["inverse_columns"]])
        assert matrices.product(minor, old_inv) == matrices.product(old_inv, minor) == eye
        inverse_entries += 72
        for uword, vword in itertools.product(range(64), repeat=2):
            u, v = matrices.bits(uword, 6), matrices.bits(vword, 6)
            actual_pairing = matrices.dot(v, matrices.act(inverse, u))
            expression = sum(u[i] * v[j] for d in record["product_coefficient_indices"] for i, j in coordinates(d)) % 2
            assert actual_pairing == expression
            pair_checks += 1
            if uword == vword:
                assert actual_pairing == 0
                equality_zero_checks += 1
    baseline_module = load("inverse_pairing_pure_baseline", "proofs/T_7_2/ram_replay_verification/verify_preparation.py")
    baseline = baseline_module.independent_baseline()
    assert hashlib.sha256(baseline_module.dimacs(12166, baseline)).hexdigest() == BASELINE_SHA
    retained_ids = []
    for d in DEGREES:
        for tail in range(15):
            for i, j in coordinates(d):
                term = tail + 2
                z = pair_id(tail, i, j)
                u, v = 1 + 7 * term + i, 120 + 7 * term + j
                offset = 3 * (49 * term + 7 * i + j)
                assert baseline[offset:offset + 3] == [[-z, u], [-z, v], [z, -u, -v]]
                retained_ids.append(z)
    assert len(retained_ids) == len(set(retained_ids)) == 180
    prior = json.loads(path("proofs/T_7_2/alternating_output_coupling/packet_literal_certificate.json").read_text())
    assert prior["variables"] == 12645
    prior_parities = []
    for q, first in ((34, 1), (40, 3), (42, None)):
        for tail in range(15):
            first_id = 12458 + tail if first is None else 239 + 7 * (tail + 2) + first
            prior_parities.extend(xor_rows(first_id, 239 + 7 * (tail + 2) + 5, output_id(q, tail)))
    assert prior["clauses"][525:705] == prior_parities
    rows = []
    operations = []
    for degree in DEGREES:
        for tail in range(15):
            inputs = [pair_id(tail, i, j) for i, j in coordinates(degree)]
            last = inputs[0]
            for new, value in zip(states(degree, tail), inputs[1:]):
                gates = xor_rows(last, value, new)
                rows.extend(gates)
                operations.append(("xor", new, [last, value], gates))
                last = new
    for tail in range(15):
        f5, f7, f9 = [states(d, tail)[-1] for d in DEGREES]
        for q, inputs in ((34, [f5, f9]), (42, [f5, f7]), (40, [COMBO[42] + tail, f9])):
            new = COMBO[q] + tail
            gates = xor_rows(*inputs, new)
            rows.extend(gates)
            operations.append(("xor", new, inputs, gates))
    for q in QUERIES:
        for tail in range(15):
            out = output_id(q, tail)
            pairing = states(5, tail)[-1] if q == 32 else COMBO[q] + tail
            new = active_id(q, tail)
            gates = [[-new, out], [-new, -pairing], [new, -out, pairing]]
            rows.extend(gates)
            operations.append(("and_not", new, [out, pairing], gates))
    for q in QUERIES:
        inputs = [active_id(q, tail) for tail in range(15)]
        new = trigger_id(q)
        gates = [[-value, new] for value in inputs] + [[-new] + inputs]
        rows.extend(gates)
        operations.append(("or", new, inputs, gates))
    definitions = rows[:]
    assert len(definitions) == 964 and sum(map(len, definitions)) == 2764
    defined = set()
    truth_cases = 0
    for kind, out, inputs, gates in operations:
        assert 12645 < out <= 12889 and out not in defined
        assert all(value <= 12645 or value in defined for value in inputs)
        defined.add(out)
        for pattern in range(1 << len(inputs)):
            values = [bool(pattern & (1 << i)) for i in range(len(inputs))]
            expected = values[0] ^ values[1] if kind == "xor" else values[0] and not values[1] if kind == "and_not" else any(values)
            assignment = dict(zip(inputs, values))
            for output in (False, True):
                assignment[out] = output
                assert all(holds(row, assignment) for row in gates) == (output == expected)
                truth_cases += 1
    assert defined == set(range(12646, 12890)) and len(operations) == 244
    unconditionals = {}
    conditionals = {}
    for q in QUERIES:
        block = [[output_id(q, tail) for tail in subset] for subset in positions(10)]
        unconditionals[q] = {tuple(row) for row in block}
        assert len(block) == 3003
        rows.extend(block)
    for q in QUERIES:
        block = [[-trigger_id(q)] + [output_id(q, tail) for tail in subset] for subset in positions(9)]
        conditionals[q] = {tuple(row) for row in block}
        assert len(block) == 5005
        rows.extend(block)
    expected = {"name": "rank_tight_inverse_pairing_support", "tensor": "truncated", "dimension": 7,
                "output_dimension": 7, "field": 2, "rank": 17, "input_variables": 12645,
                "variables": 12889, "clauses": rows}
    certificate = json.loads(path(CERTIFICATE).read_text())
    assert set(certificate) == set(FIELDS) and certificate == expected
    assert hashlib.sha256(json.dumps(certificate, sort_keys=True, separators=(",", ":")).encode()).hexdigest() == MATH_SHA
    assert len(rows) == 32996 and sum(map(len, rows)) == 323084
    raw_candidate = None
    if candidate is not None:
        raw_candidate = sha(candidate)
        assert raw_candidate == CANDIDATE_SHA
        supplied = json.loads(path(candidate).read_text())
        assert {field: supplied[field] for field in FIELDS} == certificate
    flag_patterns = 0
    for q in QUERIES:
        for pattern in range(1 << 15):
            zeros = [i for i in range(15) if not pattern & (1 << i)]
            if len(zeros) >= 10:
                assert tuple(output_id(q, i) for i in zeros[:10]) in unconditionals[q]
                assert pattern.bit_count() < 6
            else:
                assert pattern.bit_count() >= 6
            for trigger in (False, True):
                if trigger and len(zeros) >= 9:
                    assert tuple([-trigger_id(q)] + [output_id(q, i) for i in zeros[:9]]) in conditionals[q]
                    assert pattern.bit_count() < 7
                else:
                    assert not trigger or pattern.bit_count() >= 7
                flag_patterns += 1
    model_count = 0
    for sample in range(128):
        assignment = {}
        for tail in range(15):
            u, v, c = (sample + 13 * tail) % 64, (3 * sample + 7 * tail + 1) % 64, (11 * sample + 17 * tail + 3) % 128
            for d in DEGREES:
                for i, j in coordinates(d):
                    assignment[pair_id(tail, i, j)] = bool((u & (1 << i)) and (v & (1 << j)))
            for q in QUERIES:
                assignment[output_id(q, tail)] = bool((q & c).bit_count() % 2)
        original_values = dict(assignment)
        for kind, out, inputs, gates in operations:
            values = [assignment[i] for i in inputs]
            assignment[out] = values[0] ^ values[1] if kind == "xor" else values[0] and not values[1] if kind == "and_not" else any(values)
        assert all(holds(row, assignment) for row in definitions)
        assert all(assignment[i] == value for i, value in original_values.items())
        for q in QUERIES:
            assert assignment[trigger_id(q)] == any(assignment[output_id(q, s)] and not assignment[states(5, s)[-1] if q == 32 else COMBO[q] + s] for s in range(15))
        if sample == 0:
            for out in defined:
                assignment[out] = not assignment[out]
                assert not all(holds(row, assignment) for row in definitions)
                assignment[out] = not assignment[out]
        model_count += 1
    assert matrices.dot(matrices.bits(2, 6), matrices.act(inverses[32], matrices.bits(1, 6))) == 0
    artifacts = PINS | {str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve()),
                       BASE + "agent4_native_review.md": sha(BASE + "agent4_native_review.md")}
    return {"status": "PASS_INDEPENDENT_INVERSE_PAIRING_MATH_AND_LITERAL_PRECHECK",
            "public_commitments": artifacts, "mathematical_packet_sha256": MATH_SHA,
            "original_unapproved_candidate_sha256": raw_candidate,
            "all_nine_mathematical_fields_and_ordered_clauses_exact": True,
            "actual_dense_and_retained_minor_two_order_inverse_entries": inverse_entries,
            "actual_covector_inverse_pairing_word_pair_checks": pair_checks,
            "equal_covector_zero_inverse_pairing_checks": equality_zero_checks,
            "original_independent_baseline_dimacs_sha256": BASELINE_SHA,
            "actual_existing_baseline_pair_ids_and_three_clause_gates": 180,
            "unchanged_old_query_parity_gate_clauses": 180,
            "input_variables": 12645, "variables": 12889, "new_variables": 244,
            "definition_clauses": 964, "definition_literals": 2764,
            "clauses": 32996, "literal_count": 323084,
            "new_gate_outputs_unique_and_strictly_topological": True,
            "local_gate_truth_cases": truth_cases,
            "all_four_query_patterns_and_two_guard_values": flag_patterns,
            "full_fifteen_tail_definition_models": model_count,
            "every_single_new_flag_flip_rejected_in_first_definition_model": 244,
            "feature_degrees_seven_and_nine_are_input_covector_products": True,
            "new_zero_inverse_pairing_triggers_distinct_from_unchanged_equality_triggers": True,
            "arbitrary_length_generic_support_argument_separately_reviewed": True,
            "closed_joint_Lean_or_production_approval_claim": False,
            "native_model_is_T7_formula_or_SAT_witness_claim": False,
            "solver_replay_protocol_or_compiler_execution": False}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate")
    args = parser.parse_args()
    print(json.dumps(verify(args.candidate), indent=2))
