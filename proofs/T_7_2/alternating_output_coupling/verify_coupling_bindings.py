#!/usr/bin/env python3
"""Read-only literal, same-formula and actual compiler release authentication."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BASE = "lean/T_7_2/alternating_output_coupling/"
PROOF = "proofs/T_7_2/alternating_output_coupling/"
PRODUCTION = "results/T_7_2/rank17/coupling_formal_verification.json"
PREVIOUS = "results/T_7_2/rank17/input_union_formal_verification.json"
PHYSICAL = "proofs/T_7_2/residual_projection_support/verify_component_bindings.py"
PINS = {
    PRODUCTION: "020ad53af8b5cda7679a63c9fd15d53199bce778940db635c74a231d5d8bac33",
    PREVIOUS: "ef0abd28392b62a8dee83de62558d4e787abf7948d9d8a8ffc69ec1a36e40bfe",
    PHYSICAL: "33765f227606a0c51be7013262f66673b07cd684582e8be1a1177bb09e6d323d",
    BASE + "RankTight.lean": "7e642f8afaaed9aeacce00b6cd74f9be5efc8b5ea15cfd7fd5e6f5e360798f8e",
    BASE + "Slices.lean": "60a3839f8f8220eefe9a0b46b56a9401164f4c1e9e8e22c8e68d27a2b54c0da8",
    BASE + "Counting.lean": "c3e947e1491a7ac105507e574d923abf22f3f033d6f6f96c575de3d927bd985c",
    BASE + "PrimitiveGates.lean": "15cce55e4240cc6c1b8df82fa1ef90824c50c825e43be3fa58d737b32ac621a2",
    BASE + "Gates.lean": "dd683fac1280798abcbb7195016b89d022d089621ee23f0337bc8eded765ebc6",
    BASE + "Bounds.lean": "c80a400bd1e2aa77cf8e7ffecbe799904e94ac1b06cc7edbedae08d57677081b",
    BASE + "Packet.lean": "dac57c6cf2829f05decc59fc0a6aa98d9d5eb221413ea89f2883407efec73de0",
    BASE + "rank_tight_verification.json": "7dbb3b0762fb8cfafbfd4b8c6d4d35511fe7179068485fd0785013688029ae62",
    BASE + "slices_verification.json": "cc0a2bb05fd5cdd94d9dbf58686fc47060676f903f83510fd7b9649cd3ec4259",
    BASE + "counting_verification.json": "7544bea997c48ecf1fb077a1b3f5cde904219bcb7961a0d536b1edd52f1b8937",
    BASE + "primitive_gates_verification.json": "bf8d513b36db4749448c4733901e25d1d5b5cd24d165cc7781267ee11fa72ce8",
    BASE + "gates_verification.json": "119e24e13360bf59e90d2b8b4abd7cb76ca5a42a026acb12ae1dfdedca5e7b3c",
    BASE + "bounds_verification.json": "3ec31f6056705aff10cb2bc2f4d5992b6a98aacbd9b385d4996357025893f53c",
    BASE + "packet_verification.json": "123d04ab4dfe9fbbf4612cd6e7bbb2ea5a579b6452a750c683e9cf2ff5464b9d",
    BASE + "semantics.md": "7d2e89f8afdf353d341b325a2f2b2b31962178e931bb1f012f76fb6b40e5edfd",
    BASE + "reproduce.md": "bedac2771ebefe1719aaf919fe912794cd1f98f22c5b6ab6e9ba7738f9836a81",
    PROOF + "verify_coupling_literals.py": "d4b13a8c8be0da5c1ef775944ffb997a1e28a3d6e95dd5545c975a13ab7aedd9",
    PROOF + "agent4_native_review.md": "5f26faa36c3b13f4bc6ce13f5a25ab548ba5fc04bb81c4fec387793b5bb98977",
    PROOF + "agent4_native_verification.json": "e3abb4b5bd898bcac5be72e91ec2ba5281cb8d3e226c3f3d241a02efec424887",
}
LEGACY = {
    "lean/T_6_2/encoding_semantics/Quotient.lean",
    "lean/T_6_2/contraction_rank_constraints/Contraction.lean",
    "lean/T_6_2/square_zero_pencil_bound/Pencil.lean",
}
COMPONENTS = {"rank_tight": 25, "slices": 26, "counting": 53,
              "primitive_gates": 2, "gates": 55, "bounds": 56}


def load(name, source):
    spec = importlib.util.spec_from_file_location(name, ROOT / source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(candidate=None):
    physical = load("coupling_physical_release", PHYSICAL)
    for source, expected in PINS.items():
        assert physical.digest(source) == expected, source
    clean = physical.audit(PRODUCTION, True)
    previous = physical.audit(PREVIOUS, True)
    historical = physical.audit(BASE + "packet_verification.json", False)
    assert (clean["recursive_public_project_sources"], clean["fresh_successful_commands"],
            clean["authenticated_exact_object_reuses"]) == (160, 7, 153)
    assert (previous["recursive_public_project_sources"], previous["fresh_successful_commands"],
            previous["authenticated_exact_object_reuses"]) == (153, 2, 151)
    assert (historical["recursive_public_project_sources"], historical["fresh_successful_commands"],
            historical["authenticated_exact_object_reuses"]) == (160, 1, 159)
    assert clean["before_command_provenance_complete"] and previous["before_command_provenance_complete"]
    assert historical["physical_before_manifest_checks"] == 157
    assert {row["source"] for row in historical["legacy_producer_provenance_limits"]} == LEGACY
    components = {}
    for name, count in COMPONENTS.items():
        scope = physical.audit(BASE + name + "_verification.json", True)
        assert (scope["recursive_public_project_sources"], scope["fresh_successful_commands"],
                scope["authenticated_exact_object_reuses"]) == (count, 1, count - 1)
        assert scope["before_command_provenance_complete"]
        components[name] = {key: value for key, value in scope.items() if key != "records"}
    current = {row["source"]: row for row in clean["records"]}
    old = {row["source"]: row for row in historical["records"]}
    accepted = {row["source"]: row for row in previous["records"]}
    assert set(old) == set(current)
    new_sources = {BASE + name + ".lean" for name in
                   ("RankTight", "Slices", "Counting", "PrimitiveGates", "Gates", "Bounds", "Packet")}
    doc = json.loads((ROOT / PRODUCTION).read_text())
    assert {row["source"] for row in doc["checks"]} == new_sources
    assert set(accepted) == set(current) - new_sources
    for source, row in accepted.items():
        assert current[source]["authenticated_exact_object_reuse"]
        assert (current[source]["source_sha256"], current[source]["object_sha256"]) == (
            row["source_sha256"], row["object_sha256"])
    comparisons = []
    for source, row in current.items():
        assert row["source_sha256"] == old[source]["source_sha256"]
        equal = row["object_sha256"] == old[source]["object_sha256"]
        assert equal == (source not in LEGACY)
        comparisons.append({"source": source, "source_sha256": row["source_sha256"],
                            "original_joint_object_sha256": old[source]["object_sha256"],
                            "clean_Root_object_sha256": row["object_sha256"],
                            "both_actual_object_versions_physically_rehashed": True,
                            "object_bytes_equal": equal})
    texts = {name: (ROOT / (BASE + name + ".lean")).read_text() for name in
             ("RankTight", "Slices", "Counting", "PrimitiveGates", "Gates", "Bounds", "Packet")}
    assert not re.search(r"\b(axiom|sorry|native_decide|unsafe)\b", "\n".join(texts.values()))
    for text in ("![2,8,10,32,34,40,42]", "![2,4,4,6,6,6,6]",
                 "slice q = activeFirst q u w * activeSecond q v w", "sliceBound q + (if Trigger q u v w then 1 else 0)"):
        assert text in texts["Slices"], text
    for text in ("independent_columns_left_inverse", "rank_tight_independent", "alternating_equal_factor_strict"):
        assert "theorem " + text in texts["RankTight"]
    for text in ("= 34", "4 * (SubsetCardinality.trueSet", "theorem any_trigger_at_least_four", "theorem odd_union_bounds"):
        assert text in texts["Counting"], text
    for text in ("theorem gates_sound", "theorem gates_extension", "theorem equal_six_exact",
                 "Residual.projected (Masks.mask (a s.succ.succ))", "odd := fun s => expectedOdd (c s.succ.succ)"):
        assert text in texts["Gates"], text
    for text in ("theorem clauses_iff_counts", "x.someTrigger = false", "x.triggers q = false",
                 "theorem normalized_packet_extension", "= 293", "= 15643", "= 119430"):
        assert text in texts["Bounds"], text
    endpoint = re.search(r"theorem ordinary_bound_iff_coupling_packet.*? := by", texts["Packet"], re.S)[0]
    predicates = ("r ≤ 17", "BilateralSocle.ShapeClauses a b c", "Fin 14 → Comparator.Aux",
                  "BooleanCircuit.Circuit", "ResidualProjection.TripletClauses c",
                  "ResidualSupportPacket.MonomialClauses a b c", "ResidualHyperplanes.InputClauses a b",
                  "ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out",
                  "ResidualTailCaps.TailInputClauses a b", "ResidualOutputUnion.UnionClauses out",
                  "ResidualLowInputCaps.LowInputClauses a b", "ResidualInputUnion.InputUnionClauses a b",
                  "CouplingPacket a b c coupling")
    for text in predicates:
        assert text in endpoint, text
    assert "BilateralSocle.same_final_formula_extension u v w h" in texts["Packet"]
    assert "normalized_packet_extension a b c he hn" in texts["Packet"]
    assert "ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout" in texts["Packet"]
    assert "ZeroPadding.extend_seventeen" in texts["Packet"]
    assert "BooleanCircuit.circuit_sound" in texts["Packet"]
    assert "theorem original_circuit_genuine" in texts["Packet"]
    native = load("coupling_native_literal_release", PROOF + "verify_coupling_literals.py")
    literals = native.verify(candidate)
    assert (literals["input_variables"], literals["variables"], literals["new_variables"],
            literals["clauses"], literals["literal_count"]) == (12352, 12645, 293, 15643, 119430)
    artifacts = dict(PINS) | literals["artifact_sha256"]
    for scope in (clean, previous, historical):
        for row in scope["records"]:
            artifacts[row["source"]] = physical.digest(row["source"])
            producer = row["accepted_producer_audit"]
            if not producer.startswith(".work/"):
                artifacts[producer] = physical.digest(producer)
    artifacts[str(Path(__file__).resolve().relative_to(ROOT))] = physical.digest(Path(__file__).resolve())
    artifacts[PROOF + "agent4_packet_review.md"] = physical.digest(PROOF + "agent4_packet_review.md")
    return {"status": "INDEPENDENT_T7_ALTERNATING_COUPLING_PACKET_BINDING_PASSED",
            "clean_production_closure": clean, "historical_original_joint_closure": historical,
            "original_clean_component_scopes": components,
            "all153_prior_approved_source_and_object_versions_retained": True,
            "actual_historical_and_clean_object_comparisons": comparisons,
            "all7_new_objects_physically_equal_original_component_and_joint_versions": True,
            "literal_and_native_precheck": literals,
            "accepted_joint_endpoint": "TanukiT72.AlternatingOutputCoupling.ordinary_bound_iff_coupling_packet",
            "same_final_formula_all_nine_prior_predicates_and_original_auxiliaries_retained": True,
            "actual_genuine_quotient_endpoint": "TanukiT72.AlternatingOutputCoupling.original_circuit_genuine",
            "historical_legacy_provenance_gaps_not_retroattributed": True,
            "source_equality_substituted_for_object_equality": False,
            "new_Lean_solver_or_replay_execution_by_this_checker": False,
            "artifact_sha256": artifacts}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidate", help="Optional exact original unapproved numeric candidate.")
    args = parser.parse_args()
    print(json.dumps(verify(args.candidate), indent=2))
