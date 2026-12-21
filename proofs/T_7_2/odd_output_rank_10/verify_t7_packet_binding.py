#!/usr/bin/env python3
"""Authenticate the T7 packet interface to the frozen exact odd-rank release."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = "proofs/T_7_2/odd_output_rank_10/"
ORIGINAL = BASE + "agent4_packet_binding.json"
PHYSICAL = "proofs/T_7_2/residual_projection_support/verify_component_bindings.py"
PINS = {
    ORIGINAL: "95377a9e89cf9aecb7a928e15608d3ef58e2ad02cac30dd5aab5ab48abee3c18",
    PHYSICAL: "33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d",
    BASE + "verify_odd_bindings.py": "d9e0d54058bb04469f9b1b28bb19a83a6823a299787e7649d111463474bc1a92",
    BASE + "agent4_packet_review.md": "3017b66aee619b8f9dfcd1050c6a3b8fd0860e169494a62d28163175b91b184b",
    BASE + "verify_union_literals.py": "46409dbc7990d99ea45243b140952af6e56c4943c19ddb8dc0437166bdb2face",
}


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, ROOT / source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(candidate=None):
    physical = load("odd_t7_interface_physical", PHYSICAL)
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    original = json.loads((ROOT / ORIGINAL).read_text())
    assert original["status"] == "INDEPENDENT_ODD_RANK_TEN_AND_T7_UNION_PACKET_BINDING_PASSED"
    artifacts = dict(original["artifact_sha256"]) | PINS
    for source, expected in artifacts.items():
        assert physical.digest(source) == expected, source
    clean = physical.audit("results/T_7_2/rank17/odd_union_formal_verification.json", True)
    assert clean == original["clean_production_closure"]
    assert (clean["recursive_public_project_sources"], clean["fresh_successful_commands"],
            clean["authenticated_exact_object_reuses"], clean["physical_before_manifest_checks"]) == (167, 7, 160, 167)
    for flag in ("standalone_lower_and_actual_witness_upper_unconditional_kernel_checked",
                 "all_ten_prior_immutable_packet_bindings_unchanged",
                 "same_final_formula_all_ten_prior_predicates_and_original_auxiliaries_retained",
                 "same_all293_coupling_flags_and_fifteen_odd_OR_flags_retained",
                 "jointly_retains_original_baseline_input_pair_gates",
                 "ordinary_bound_iff_odd_union_packet_semantically_reviewed_and_kernel_authenticated"):
        assert original[flag] is True, flag
    assert original["accepted_joint_endpoint"] == "TanukiT72.OddOutputRankTen.ordinary_bound_iff_odd_union_packet"
    assert original["actual_genuine_quotient_endpoint"] == "TanukiT72.OddOutputRankTen.original_circuit_genuine"
    assert original["source_equality_substituted_for_object_equality"] is False
    assert original["full_T7_rank_claim"] is False
    literal = load("odd_t7_interface_literals", BASE + "verify_union_literals.py").verify(candidate)
    assert literal["all_nine_mathematical_fields_exactly_match"]
    assert literal["mathematical_packet_sha256"] == original["mathematical_packet_sha256"]
    assert (literal["input_variables"], literal["variables"], literal["fresh_variables"],
            literal["clauses"], literal["positive_literals"]) == (12645, 12645, 0, 5005, 30030)
    if candidate is not None:
        assert literal["original_unapproved_candidate_sha256"] == original["original_unapproved_candidate_sha256"]
    artifacts |= literal["public_commitments"]
    artifacts[str(Path(__file__).resolve().relative_to(ROOT))] = physical.digest(Path(__file__).resolve())
    artifacts[BASE + "agent4_t7_packet_review.md"] = physical.digest(BASE + "agent4_t7_packet_review.md")
    result = copy.deepcopy(original)
    result.update(status="INDEPENDENT_T7_ODD_OUTPUT_RANK_TEN_UNION_PACKET_BINDING_PASSED",
                  standalone_exact_rank_binding=ORIGINAL,
                  standalone_exact_rank_binding_sha256=PINS[ORIGINAL],
                  frozen_combined_exact_rank_release_binding_preserved=True,
                  frozen_RAM_reconstruction_T7_status_interface_satisfied=True,
                  candidate_mathematical_fields_exactly_match_public_certificate=True,
                  same_production_packet_allocation_order_and_semantic_scope=True,
                  current_read_only_literal_authentication=literal,
                  artifact_sha256=artifacts)
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate")
    args = parser.parse_args()
    print(json.dumps(verify(args.candidate), indent=2))
