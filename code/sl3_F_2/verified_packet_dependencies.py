"""Admission policy for reviewed references to earlier counter variables.

The default remains raw inputs plus fresh variables. The single cached-counter
packet below has an exact same-decomposition full-CNF Lean proof and root byte
audit. Unknown cached references fail closed before the solver is changed.
"""
import hashlib
import json

VERIFIED_CACHED = {
    "flag_commuting_no5_capacity18": {
        "packet": "2e2058756a27fd482a120ce7c0b5fc69e22c17639594af3d211ef2e9b86dbe3d",
        "formal": "521ead92ef15f680eea626fc2e9bf920fd7aed356f3c74a57ba8ae5f9eda729c",
        "parent": "01108a9c0e1ce87cc7f4e2201d47b76867c87cf1826180f10ca7221c3fa9f561",
        "formula": "3308100dad911dfbd65e5a8049ad3f987f1e2d0e8b6d17935bc2ecd38564671e",
        "prefix_variables": 1143112,
        "counter_block_start": 1106752,
    }
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def validate_packet_variables(repo, spec, packet, previous_variables, raw):
    n, clauses = packet["variables"], packet["clauses"]
    if not isinstance(n, int) or n < previous_variables:
        raise ValueError("packet variable bound decreases")
    if packet.get("start_var") != previous_variables:
        raise ValueError("packet does not extend the current variable prefix")
    if not all(isinstance(v, int) and v != 0 and abs(v) <= n for c in clauses for v in c):
        raise ValueError("invalid clause literal")
    raw_set = set(raw)
    cached = {abs(v) for c in clauses for v in c
              if abs(v) <= previous_variables and abs(v) not in raw_set}
    if not cached:
        return {"policy": "RAW_INPUTS_AND_FRESH_VARIABLES", "cached_variables": 0}
    known = VERIFIED_CACHED.get(spec.get("name"))
    if known is None:
        raise ValueError("cached references lack a registered full-model proof")
    name = spec["name"]
    formal_path = repo/"lean/sl3_F_2"/name/"verification.json"
    parent_path = repo/"results/sl3_F_2"/name/"parent_admission.json"
    if spec["clauses_sha256"] != known["packet"] or sha(repo/spec["clauses_file"]) != known["packet"]:
        raise ValueError("cached packet pin differs")
    if json.loads((repo/spec["clauses_file"]).read_text()) != packet:
        raise ValueError("cached packet does not match its pinned bytes")
    if sha(formal_path) != known["formal"] or sha(parent_path) != known["parent"]:
        raise ValueError("cached full-model proof or byte audit pin differs")
    formal, parent = json.loads(formal_path.read_text()), json.loads(parent_path.read_text())
    if formal["status"] != "UNCONDITIONAL_FLAG_COMMUTING_NO5_MODEL_AND_EXACT_FULL_CNF_LEAN_VERIFIED":
        raise ValueError("cached full-model proof incomplete")
    for path, digest in formal["formal_source_hashes"].items():
        if sha(repo/path) != digest:
            raise ValueError("cached formal source changed: "+path)
    if parent["status"] != "UNCONDITIONAL_FULL_MODEL_AND_EXACT_STAGE18_PARENT_AUDIT_PASS":
        raise ValueError("cached parent audit incomplete")
    if not parent["byte_identical"] or not parent["packet_uses_only_verified_cached_counter_variables"]:
        raise ValueError("cached variable binding not verified")
    if spec["full_cnf_sha256"] != known["formula"]:
        raise ValueError("cached formula prefix differs")
    if previous_variables != known["prefix_variables"] or n != previous_variables:
        raise ValueError("cached formula variable bound differs")
    if not all(known["counter_block_start"] < v <= n for c in clauses for v in c):
        raise ValueError("cached packet is not positive point counters")
    return {"policy": "PINNED_SAME_DECOMPOSITION_FULL_CNF_MODEL",
            "cached_variables": len(cached), "formal_sha256": known["formal"],
            "parent_audit_sha256": known["parent"]}
