#!/usr/bin/env python3
"""Read-only additive exact epoch-ten input audit; no solver or proof replay."""
import argparse
import copy
from datetime import datetime
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = "results/T_7_2/rank17/"
PRIOR = "proofs/T_7_2/ram_replay_verification/agent4_prefix_nine_binding.json"
RECEIPT = BASE + "coupling_injection.json"
BINDING = "proofs/T_7_2/alternating_output_coupling/agent4_packet_binding.json"
LITERALS = "proofs/T_7_2/alternating_output_coupling/verify_coupling_literals.py"
PINS = {
    PRIOR: "81f6cde03b40135eef10e258783f7a5948d6d59518a78c6a50b85d690acd7279",
    RECEIPT: "92b5922dcde3cb143c416e929b9f57a2cf648f1e709eb9b9e4a7805c4b26c490",
    BINDING: "02c3eb0de31bbed2b480d44620826f7a012089df015c964b56eddb7407164394",
    LITERALS: "d4b13a8c8be0da5c1ef775944ffb997a1e28a3d6e95dd5545c975a13ab7aedd9",
}
DIMACS_SHA = "0f2ca767c299af651042c8752606d511994c536328d229af8f98b6d96e251ea0"
FIELDS = {"name", "tensor", "dimension", "output_dimension", "field", "rank",
          "input_variables", "variables", "clauses"}


def path(value):
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def sha(value):
    p = path(value)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, path(source))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def merge(artifacts, additional):
    for source, expected in additional.items():
        assert sha(source) == expected, source
        assert source not in artifacts or artifacts[source] == expected
        artifacts[source] = expected


def verify(manifest_path=BASE + "status.json", packets=None):
    artifacts = {}
    merge(artifacts, PINS)
    prior = json.loads(path(PRIOR).read_text())
    merge(artifacts, prior["artifact_sha256"])
    binding = json.loads(path(BINDING).read_text())
    assert binding["status"] == "INDEPENDENT_T7_ALTERNATING_COUPLING_PACKET_BINDING_PASSED"
    merge(artifacts, binding["artifact_sha256"])
    baseline = load("prefix_ten_pure_closed_index_baseline", "proofs/T_7_2/ram_replay_verification/verify_preparation.py")
    # Only the two pure functions below are called; no old protocol test or verifier is run.
    rows = baseline.independent_baseline()
    variables = 12166
    assert hashlib.sha256(baseline.dimacs(variables, rows)).hexdigest() == \
        "d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734"
    prep = json.loads(path("proofs/T_7_2/ram_replay_verification/agent4_preparation_binding.json").read_text())
    build = prep["independent_actual_preparation_checks"]["build_authentication"]
    assert sha(build["actual_build_receipt"]) == build["actual_build_receipt_sha256"]
    for source, expected in build["all_original_input_sha256"].items():
        assert sha(source) == expected, source
    for name, expected in build["actual_binary_sha256"].items():
        assert sha(path(build["actual_build_receipt"]).parent / name) == expected, name
    manifest_bytes = path(manifest_path).read_bytes()
    manifest = json.loads(manifest_bytes)
    assert manifest["algebra"] == "T_7_2" and manifest["primary_variables"] == 357
    assert (manifest["tensor"], manifest["field"], manifest["dimension"], manifest["output_dimension"],
            manifest["rank"], manifest["tensor_dimensions"]) == ("truncated", 2, 7, 7, 17, [7, 7, 7])
    assert len(manifest["constraint_packets"]) >= 10
    for table in ("baseline_artifact_sha256", "implementation_sha256"):
        assert manifest[table]
        merge(artifacts, manifest[table])
    specs = prior["actual_independent_public_only_checks"]["all_nine_public_receipt_certificate_and_bound_artifact_checks"]
    assert len(specs) == 9 and [row["epoch"] for row in specs] == list(range(1, 10))
    receipts = [(row["receipt"], row["receipt_sha256"]) for row in specs] + [(RECEIPT, PINS[RECEIPT])]
    native = load("prefix_ten_closed_index_coupling_literals", LITERALS)
    literal_report = native.verify()
    reports = []
    ninth_bytes = None
    for epoch, (receipt_name, expected_sha) in enumerate(receipts, 1):
        assert sha(receipt_name) == expected_sha
        receipt = json.loads(path(receipt_name).read_text())
        assert receipt["epoch"] == epoch
        assert (receipt["tensor"], receipt["field"], receipt["dimension"], receipt["output_dimension"],
                receipt["rank"]) == ("truncated", 2, 7, 7, 17)
        assert datetime.fromisoformat(receipt["search_started_utc"]) <= datetime.fromisoformat(receipt["added_utc"]) \
            <= datetime.fromisoformat(receipt["acknowledged_utc"])
        bind_name = receipt["independent_binding"]
        assert sha(bind_name) == receipt["independent_binding_sha256"]
        packet_binding = json.loads(path(bind_name).read_text())
        assert packet_binding["status"].startswith("INDEPENDENT_T7_") and packet_binding["status"].endswith("_PASSED")
        merge(artifacts, packet_binding["artifact_sha256"])
        cert_name = receipt["literal_certificate"]
        assert sha(cert_name) == receipt["literal_certificate_sha256"]
        cert = json.loads(path(cert_name).read_text())
        assert set(cert) == FIELDS
        assert (cert["tensor"], cert["field"], cert["dimension"], cert["output_dimension"], cert["rank"]) \
            == ("truncated", 2, 7, 7, 17)
        math_sha = hashlib.sha256(json.dumps(cert, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
        assert math_sha == receipt["mathematical_packet_sha256"] == packet_binding["mathematical_packet_sha256"]
        assert cert["input_variables"] == variables and cert["variables"] >= variables
        if epoch >= 6:
            assert (receipt["previous_variables"], receipt["previous_clauses"]) == (variables, len(rows))
            assert receipt["added_variables"] == cert["variables"] - variables
            assert receipt["literal_count"] == sum(map(len, cert["clauses"]))
        entry = manifest["constraint_packets"][epoch - 1]
        assert entry["epoch"] == epoch and Path(entry["file"]).name == entry["file"]
        assert entry["sha256"] == receipt["applied_packet_sha256"]
        assert entry["clauses"] == receipt["added_clauses"] == len(cert["clauses"])
        assert entry["added_utc"] == receipt["added_utc"]
        assert all(isinstance(row, list) and all(type(v) is int and 0 < abs(v) <= cert["variables"] for v in row)
                   for row in cert["clauses"])
        if packets is not None:
            approved_path = path(packets) / entry["file"]
            assert sha(approved_path) == entry["sha256"]
            approved = json.loads(approved_path.read_text())
            assert approved["lean_verified"] is True
            assert {key: approved[key] for key in FIELDS} == cert
        formal = receipt["formal_audit"]
        assert sha(formal) == receipt["formal_audit_sha256"]
        assert json.loads(path(formal).read_text())["status"] == "CHECKED"
        generator = receipt["constraint_generator"]
        assert sha(generator) == receipt["constraint_generator_sha256"]
        variables = cert["variables"]
        rows.extend(cert["clauses"])
        encoded = baseline.dimacs(variables, rows)
        prefix_sha = hashlib.sha256(encoded).hexdigest()
        assert (variables, len(rows)) == (receipt["variables"], receipt["clauses"])
        assert [value for key, value in receipt.items() if key.endswith("_dimacs_sha256")] == [prefix_sha]
        if epoch <= 9:
            prior_row = specs[epoch - 1]
            assert (variables, len(rows), prefix_sha) == (prior_row["variables"], prior_row["clauses"], prior_row["cnf_sha256"])
        if epoch == 9:
            ninth_bytes = encoded
        if epoch == 10:
            assert (variables, len(rows), prefix_sha) == (12645, 177112, DIMACS_SHA)
            assert bind_name == BINDING and cert_name == "proofs/T_7_2/alternating_output_coupling/packet_literal_certificate.json"
            assert (receipt["added_variables"], receipt["added_clauses"], receipt["literal_count"]) == (293, 15643, 119430)
            assert receipt["same_final_formula_equivalence"] == \
                "TanukiT72.AlternatingOutputCoupling.ordinary_bound_iff_coupling_packet"
            for flag in ("same_final_primary_formula_and_existing_auxiliaries_retained", "all_nine_prior_packet_predicates_jointly_retained",
                         "existing_primaries_and_all_existing_auxiliary_values_preserved", "original_coefficient_circuit_and_genuine_quotient_semantics_retained"):
                assert receipt[flag] is True
            assert receipt["exact_new_auxiliary_variables"] == 293
            assert math_sha == literal_report["mathematical_nine_field_sha256"]
        merge(artifacts, {receipt_name: expected_sha, bind_name: receipt["independent_binding_sha256"],
                          cert_name: receipt["literal_certificate_sha256"], formal: receipt["formal_audit_sha256"],
                          generator: receipt["constraint_generator_sha256"]})
        reports.append({"epoch": epoch, "receipt": receipt_name, "receipt_sha256": expected_sha,
                        "binding": bind_name, "binding_sha256": receipt["independent_binding_sha256"],
                        "literal_certificate": cert_name, "mathematical_packet_sha256": math_sha,
                        "approved_packet_sha256": entry["sha256"], "variables": variables,
                        "clauses": len(rows), "cnf_sha256": prefix_sha})
    sys.path.insert(0, str(ROOT / "code/T_7_2"))
    reconstruct = load("prefix_ten_actual_reconstruction", "code/T_7_2/reconstruct.py")
    actual, actual_report = reconstruct.reconstruct(manifest, epoch=10)
    assert (actual.variables, actual.clauses) == (12645, rows)
    assert actual.dimacs().encode() == encoded
    if packets is not None:
        retained, _ = reconstruct.reconstruct(manifest, epoch=10, packet_directory=path(packets))
        assert retained.dimacs().encode() == encoded
    memory = copy.deepcopy(manifest)
    memory.update(decisive_epoch=9, decisive_variables=12352, decisive_clauses=161469)
    earlier, earlier_report = reconstruct.reconstruct(memory)
    assert earlier_report["epoch"] == 9 and earlier.dimacs().encode() == ninth_bytes
    merge(artifacts, {str(Path(__file__).resolve().relative_to(ROOT)): sha(Path(__file__).resolve()),
                      "proofs/T_7_2/ram_replay_verification/agent4_prefix_ten_review.md":
                      sha("proofs/T_7_2/ram_replay_verification/agent4_prefix_ten_review.md")})
    for source, expected in artifacts.items():
        assert sha(source) == expected
    return {"status": "INDEPENDENT_T7_RAM_REPLAY_PREFIX_TEN_CHECKS_PASSED", "previous_prefix_nine_binding": PRIOR,
            "all_frozen_preparation_six_to_eight_and_nine_records_unchanged": True,
            "all_ten_public_receipt_certificate_and_bound_artifact_checks": reports,
            "exact_public_only_epoch_ten_reconstruction": {key: actual_report[key] for key in ("epoch", "variables", "clauses", "cnf_sha256")},
            "all_ten_retained_approved_mathematical_fields_and_exact_bytes_also_checked": packets is not None,
            "actual_tenth_packet_closed_index_literal_checker_result": literal_report,
            "independent_closed_index_baseline_without_importing_emitter": True,
            "all_ordered_clause_literal_header_spacing_terminator_and_newline_bytes_compared": True,
            "older_decisive_epoch_nine_default_selection_memory_only_case_passed": True,
            "memory_only_decisive_fields_are_not_actual_solver_results": True,
            "observed_search_manifest_sha256": hashlib.sha256(manifest_bytes).hexdigest(), "observed_search_status": manifest["status"],
            "same_native_build_receipt_inputs_and_binaries_rehashed": True,
            "native_build_receipt_sha256": build["actual_build_receipt_sha256"], "native_protocol_tests_repeated": False,
            "new_native_compiler_solver_checker_or_production_replay_execution": False,
            "new_rank_witness_terminal_or_replay_claim": False, "proof_clauses_saved_to_disk": False, "artifact_sha256": artifacts}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", default=BASE + "status.json")
    parser.add_argument("--packets", help="Optional actual retained approved packet directory.")
    args = parser.parse_args()
    print(json.dumps(verify(args.manifest, args.packets), indent=2))
