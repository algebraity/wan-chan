#!/usr/bin/env python3
"""Read-only exact odd tensor, literal bridge and physical release authentication."""
import argparse
import contextlib
import importlib.util
import io
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = "lean/T_7_2/odd_output_rank_10/"
PROOF = "proofs/T_7_2/odd_output_rank_10/"
PRODUCTION = "results/T_7_2/rank17/odd_union_formal_verification.json"
PREVIOUS = "results/T_7_2/rank17/coupling_formal_verification.json"
PREVIOUS_BINDING = "proofs/T_7_2/alternating_output_coupling/agent4_packet_binding.json"
PHYSICAL = "proofs/T_7_2/residual_projection_support/verify_component_bindings.py"
LEGACY = "lean/T_6_2/contraction_rank_constraints/Contraction.lean"
MODULES = ("Core", "RankTight", "Profiles", "Lower", "Witness", "Projection", "Packet")
COMPONENTS = {"core": 27, "rank_tight": 28, "profiles": 28, "witness": 28, "lower": 30,
              "projection": 59}
PINS = {
    PRODUCTION: "12be03082e01dfd598800741d38fc37c36e87ab55aefd77f401f5d23b34cbc34",
    PREVIOUS: "020ad53af8b5cda7679a63c9fd15d53199bce778940db635c74a231d5d8bac33",
    PREVIOUS_BINDING: "02c3eb0de31bbed2b480d44620826f7a012089df015c964b56eddb7407164394",
    PHYSICAL: "33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d",
    BASE + "Core.lean": "b7bf44232b6910ed7079cb5509faef4dd89fc485bebd67417891fe329de6bac9",
    BASE + "RankTight.lean": "ff6102ff37a58ad088e733bd375bd0ec6a3bd686cd83c34d60546f19cc4d4d38",
    BASE + "Profiles.lean": "1202c900d15b739933c8efd98a06ef9624cad44a9e17801ce00bd0260b993975",
    BASE + "Lower.lean": "353d4e3d0de29ae2e04753afb04e677ecf8a3c204b5d493b098fceda67c1cc74",
    BASE + "Witness.lean": "38b26ca1d0f28c5450b23b044148168b4888ac3184817e2bd02581583550340a",
    BASE + "Projection.lean": "d02c41bbb86d29a89a171e5eb0e41157ec789d7bbccc9ccc999f961ee36e0b52",
    BASE + "Packet.lean": "3c8a54292d86634bdf320fb05552f2bc63c6fcdfc19e7ce2515da7021967be32",
    BASE + "core_verification.json": "26255386ca65990901a7bdbf8aa90ea1f999be0c79dc66b4de41b6b531d886da",
    BASE + "rank_tight_verification.json": "a0a7b319c69001bcd21226e06cbdcc1e5e2101af37e3cec4a0c3baf737d51264",
    BASE + "profiles_verification.json": "bfd07db68b9b6cea050281605675d1f93a7850b2d45c6b9fa32a5e81464179f4",
    BASE + "witness_verification.json": "ecceca2cb67e26709f6c2f564b34ab68da207dc502d87b66be4ac081a5ceb70d",
    BASE + "lower_verification.json": "65cf001e75a0caf82ec6ffc9d1d7fea0b4c449415393e4cee93a9cacc70ac9ff",
    BASE + "projection_verification.json": "5ef7f9a5993d7be35cd0c5b85107a4e9231635ae4de7cde0c098d5201ea0c884",
    BASE + "packet_verification.json": "765c4589eda576bb3c3d0308bdc3656abd59ea2b20eeee60d66f90638ae8db15",
    BASE + "semantics.md": "3cf39a915fd88799dbac0ef7b57230fcb8ace99a9438dc78cd7a205047d36305",
    BASE + "reproduce.md": "e6c7ebaac45520e4670d1f8d36597055fcc6572cbcda1ea26694c33a5d9fdffe",
    PROOF + "verify_odd_certificate.py": "357b77ec6e824748fbbd485b70aad4ab17ac348235ef5301166bd7c212b4e9a1",
    PROOF + "agent4_native_review.md": "f55e4a9d488888830f2f8e972e0ffe2c08ccc4b94036e70ae0772ea1c721cc7f",
    PROOF + "agent4_native_verification.json": "7079a555e36ac978a2f73e5f9c41723022e0d804fcef8350dd298d66ebc5aa9f",
    PROOF + "verify_union_literals.py": "46409dbc7990d99ea45243b140952af6e56c4943c19ddb8dc0437166bdb2face",
    PROOF + "agent4_union_native_review.md": "7535870965a1aec42e1fbc0b5cee0f0edcef4d0bc0a3588d447a3a33d80052d8",
    PROOF + "agent4_union_native_verification.json": "ed49c7082bb8135866984d11249aa978eddb0e3ecf1a12dd91cae89308b5584f",
}


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, ROOT / source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(candidate=None):
    physical = load("odd_release_physical", PHYSICAL)
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    accepted_binding = json.loads((ROOT / PREVIOUS_BINDING).read_text())
    artifacts = dict(accepted_binding["artifact_sha256"]) | PINS
    for source, expected in artifacts.items():
        assert physical.digest(source) == expected, source
    clean = physical.audit(PRODUCTION, True)
    previous = physical.audit(PREVIOUS, True)
    historical = physical.audit(BASE + "packet_verification.json", False)
    assert (clean["recursive_public_project_sources"], clean["fresh_successful_commands"],
            clean["authenticated_exact_object_reuses"]) == (167, 7, 160)
    assert (previous["recursive_public_project_sources"], previous["fresh_successful_commands"],
            previous["authenticated_exact_object_reuses"]) == (160, 7, 153)
    assert (historical["recursive_public_project_sources"], historical["fresh_successful_commands"],
            historical["authenticated_exact_object_reuses"]) == (167, 1, 166)
    assert clean["before_command_provenance_complete"] and previous["before_command_provenance_complete"]
    assert clean["physical_before_manifest_checks"] == 167
    assert historical["physical_before_manifest_checks"] == 166
    assert {row["source"] for row in historical["legacy_producer_provenance_limits"]} == {LEGACY}
    components = {}
    for name, count in COMPONENTS.items():
        scope = physical.audit(BASE + name + "_verification.json", name != "projection")
        assert (scope["recursive_public_project_sources"], scope["fresh_successful_commands"],
                scope["authenticated_exact_object_reuses"]) == (count, 1, count - 1)
        if name == "projection":
            assert scope["physical_before_manifest_checks"] == count - 1
            assert {row["source"] for row in scope["legacy_producer_provenance_limits"]} == {LEGACY}
        else:
            assert scope["before_command_provenance_complete"]
        components[name] = {key: value for key, value in scope.items() if key != "records"}
    current = {row["source"]: row for row in clean["records"]}
    old = {row["source"]: row for row in historical["records"]}
    accepted = {row["source"]: row for row in previous["records"]}
    new_sources = {BASE + name + ".lean" for name in MODULES}
    doc = json.loads((ROOT / PRODUCTION).read_text())
    assert {row["source"] for row in doc["checks"]} == new_sources
    assert set(current) == set(old) == set(accepted) | new_sources
    for source, row in accepted.items():
        assert current[source]["authenticated_exact_object_reuse"]
        assert (current[source]["source_sha256"], current[source]["object_sha256"]) == (
            row["source_sha256"], row["object_sha256"])
    comparisons = []
    for source, row in current.items():
        assert row["source_sha256"] == old[source]["source_sha256"]
        equal = row["object_sha256"] == old[source]["object_sha256"]
        assert equal == (source != LEGACY)
        comparisons.append({"source": source, "source_sha256": row["source_sha256"],
                            "original_joint_object_sha256": old[source]["object_sha256"],
                            "clean_Root_object_sha256": row["object_sha256"],
                            "both_actual_object_versions_physically_rehashed": True,
                            "object_bytes_equal": equal})
    texts = {name: (ROOT / (BASE + name + ".lean")).read_text() for name in MODULES}
    assert not re.search(r"\b(axiom|sorry|native_decide|unsafe)\b", "\n".join(texts.values()))
    for text in ("abbrev Input := Fin 6 → F2", "abbrev Output := Fin 3 → F2",
                 "if i.val+j.val=2*k.val+1 then 1 else 0", "{S : Type*} [Fintype S]",
                 "(u v : S → Input) (w : S → Output)", "op q = AlternatingOutputCoupling.slice q * J",
                 "j.val=i.val+2", "theorem active_factorization", "theorem unit_inverse"):
        assert text in texts["Core"], text
    coefficient = re.search(r"def CoefficientExact.*?(?=\ndef mask)", texts["Core"], re.S)[0]
    assert "Residual.coefficientExact" not in coefficient
    for text in ("theorem tight_factors", "L*B=1 ∧ C*D=1 ∧ C=L*(B*C) ∧ B=(B*C)*D",
                 "theorem invertible_constituent_pairing", "C*X*B=1", "theorem rank_tight_incompatible"):
        assert text in texts["RankTight"], text
    certificate = json.loads((ROOT / (PROOF + "certificate.json")).read_text())
    profile_def = re.search(r"def Profiles.*?(?=\ntheorem profiles_complete)", texts["Profiles"], re.S)[0]
    profiles = [[int(x) for x in body.split(",")] for body in re.findall(r"!\[([0-9,]+)\]", profile_def)]
    assert profiles == [[0] + row["multiplicities"] for row in certificate["nine_output_profiles"]]
    for text in ("theorem profiles_complete", "(ht : (∑ z : Fin 8, n z)≤9)", "by omega",
                 "theorem profiles_structure", "def ThreeCase", "def FourCase"):
        assert text in texts["Profiles"], text
    witness = json.loads((ROOT / (PROOF + "witness.json")).read_text())
    arrays = {}
    for name, key in (("alpha", "alpha"), ("beta", "beta"), ("gamma", "odd_gamma")):
        body = re.search(r"def " + name + r"[^\n]*:= !\[([0-9,]+)\]", texts["Witness"])[1]
        arrays[name] = [int(x) for x in body.split(",")]
        assert arrays[name] == [term[key] for term in witness["terms"]]
    assert "theorem witness_coefficient_exact : CoefficientExact witnessFirst witnessSecond witnessOutput" in texts["Witness"]
    assert "theorem coefficient_implies_bilinear" in texts["Witness"]
    assert "theorem witness_all_input_pairs (a b : Input)" in texts["Witness"]
    for text in ("![0,1,4,5]", "theorem forced_rank", "theorem three_case_impossible",
                 "theorem four_case_impossible", "theorem extract_nonzero", "theorem standalone_support_lower",
                 "theorem standalone_length_lower {r : Nat}", "(h : CoefficientExact u v w) : 10 ≤ r"):
        assert text in texts["Lower"], text
    exact_type = re.search(r"theorem ordinary_rank_exactly_ten.*? :=", texts["Projection"], re.S)[0]
    assert "(∀ r : Nat, ∀ u v : Fin r → Input, ∀ w : Fin r → Output, CoefficientExact u v w → 10 ≤ r)" in exact_type
    assert "(∃ u v : Fin 10 → Input, ∃ w : Fin 10 → Output, CoefficientExact u v w)" in exact_type
    assert "Residual.coefficientExact" not in exact_type
    for text in ("theorem residual_projects", "theorem odd_nonzero_exact", "theorem residual_odd_support",
                 "(h : Residual.coefficientExact u v w)", "10≤(SubsetCardinality.trueSet"):
        assert text in texts["Projection"], text
    endpoint = re.search(r"theorem ordinary_bound_iff_odd_union_packet.*? := by", texts["Packet"], re.S)[0]
    predicates = ("r ≤ 17", "BilateralSocle.ShapeClauses a b c", "Fin 14 → Comparator.Aux",
                  "BooleanCircuit.Circuit", "ResidualProjection.TripletClauses c",
                  "ResidualSupportPacket.MonomialClauses a b c", "ResidualHyperplanes.InputClauses a b",
                  "ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out",
                  "ResidualTailCaps.TailInputClauses a b", "ResidualOutputUnion.UnionClauses out",
                  "ResidualLowInputCaps.LowInputClauses a b", "ResidualInputUnion.InputUnionClauses a b",
                  "CouplingPacket a b c coupling", "UnionClauses coupling")
    for text in predicates:
        assert text in endpoint, text
    for text in ("SubsetCardinality.allSubsetClauses x.odd 6", "rw [gates_sound a b c x hx]",
                 "theorem preserve_existing_auxiliary_assignment", "previous ∧ CouplingPacket a b c x ∧ UnionClauses x",
                 "BilateralSocle.same_final_formula_extension u v w h", "normalized_packet_extension a b c he hn",
                 "normalized_union_of_gates a b c he hn coupling hcoupling.1",
                 "ZeroPadding.extend_seventeen", "BooleanCircuit.circuit_sound",
                 "theorem original_circuit_genuine", "fromCoordinates x * fromCoordinates y",
                 "Nat.choose 15 6=5005", "Nat.choose 15 6*6=30030"):
        assert text in texts["Packet"], text
    literal = load("odd_release_literals", PROOF + "verify_union_literals.py").verify(candidate)
    assert (literal["input_variables"], literal["variables"], literal["fresh_variables"],
            literal["clauses"], literal["positive_literals"]) == (12645, 12645, 0, 5005, 30030)
    capture = io.StringIO()
    with contextlib.redirect_stdout(capture):
        load("odd_release_finite", PROOF + "verify_odd_certificate.py").main()
    native = json.loads(capture.getvalue())
    assert native == json.loads((ROOT / (PROOF + "agent4_native_verification.json")).read_text())
    artifacts |= literal["public_commitments"] | native["public_commitments"]
    for scope in (clean, previous, historical):
        for row in scope["records"]:
            artifacts[row["source"]] = physical.digest(row["source"])
            producer = row["accepted_producer_audit"]
            if not producer.startswith(".work/"):
                artifacts[producer] = physical.digest(producer)
    artifacts[str(Path(__file__).resolve().relative_to(ROOT))] = physical.digest(Path(__file__).resolve())
    artifacts[PROOF + "agent4_packet_review.md"] = physical.digest(PROOF + "agent4_packet_review.md")
    return {"status": "INDEPENDENT_ODD_RANK_TEN_AND_T7_UNION_PACKET_BINDING_PASSED",
            "standalone_tensor_dimensions": [6, 6, 3], "standalone_actual_output_coordinates": [1, 3, 5],
            "standalone_coefficient_lower_for_all_natural_lengths": True,
            "standalone_lower_requires_no_full_residual_formula": True,
            "independent_input_factors_zero_and_repeated_terms_permitted": True,
            "standalone_exact_rank": 10, "actual_ten_term_witness_kernel_checked": True,
            "same_actual_ten_term_witness_bilinear_identity_for_all_inputs_kernel_checked": True,
            "typed_profile_arrays_and_all30_witness_mask_literals_match_frozen_certificate": True,
            "typed_profile_arrays": profiles, "typed_witness_mask_arrays": arrays,
            "unconditional_full_residual_odd_support_lower": 10,
            "clean_production_closure": clean, "historical_original_joint_closure": historical,
            "original_component_scopes": components,
            "all160_prior_approved_source_and_object_versions_retained": True,
            "actual_historical_and_clean_object_comparisons": comparisons,
            "all7_new_objects_physically_equal_original_component_and_joint_versions": True,
            "finite_native_corroboration": native, "literal_and_native_precheck": literal,
            "standalone_exact_rank_endpoint": "TanukiT72.OddOutputRankTen.ordinary_rank_exactly_ten",
            "accepted_joint_endpoint": "TanukiT72.OddOutputRankTen.ordinary_bound_iff_odd_union_packet",
            "actual_genuine_quotient_endpoint": "TanukiT72.OddOutputRankTen.original_circuit_genuine",
            "same_final_formula_all_ten_prior_predicates_and_original_auxiliaries_retained": True,
            "same_all293_coupling_flags_and_fifteen_odd_OR_flags_retained": True,
            "historical_single_legacy_provenance_gap_not_retroattributed": True,
            "source_equality_substituted_for_object_equality": False,
            "native_enumeration_or_outside_rank_theorem_used_as_Lean_axiom": False,
            "full_T7_rank_claim": False, "production_insertion_or_process_acknowledgment_claimed": False,
            "new_Lean_solver_or_replay_execution_by_this_checker": False,
            "artifact_sha256": artifacts}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate", help="Optional exact original unapproved numeric candidate.")
    args = parser.parse_args()
    print(json.dumps(verify(args.candidate), indent=2))
