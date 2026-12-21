"""Audit readiness, then optionally append the sealed RAM-only FLAG packet.

The default is read-only with respect to production. --admit additionally
requires the completed actual fresh-leaf composition and live search identities.
Neither mode writes clause bytes or proof histories to disk.
"""
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import time

import flag_no5_live14_fresh_capacity18 as suffix
import check_centralizer as cc
from sl3 import TAU
from ram_cdcl import REPO, utc
from verified_packet_dependencies import validate_packet_variables

NAME = "flag_no5_live14_fresh_capacity18"
BEFORE = "a5ce52bc14c505a9e70712a5ef35678e4e64952b1594d2b1d2503f688fd0ac0c"
FULL = "7e16afb06561e57ea5ff1e2cab4c08dbd94f961148a02af610605f21d33d871c"
PACKET = "64d5dca8b81b3e76e13b6a1554b44b103a072fc3448f9aceaa18113816b03466"
PINS = {
    "code/sl3_F_2/flag_no5_live14_fresh_capacity18.py": "18d187fb719423473e33328f5b20fcd91f30596a7f6c07c1433e843850e9ac62",
    "code/sl3_F_2/hold_flag_no5_live14_fresh_packet18.py": "c331c2a511274a628afafd9ea5f5b812e4afda34576273a3b74916b6298e3fa7",
    "code/sl3_F_2/verify_flag_no5_live14_fresh_capacity18_lean_ram.py": "1d7f5fd16dc1a6aa47880bb6c08d8d4d290d9eadb3c1a7f2e3fc38e4db06b345",
    "code/sl3_F_2/verify_flag_no5_from_fresh_leaves.py": "a3415109aa3227e8e98546ff1c7da7c11abab466f51b6737618b032fa42cdade",
    "code/sl3_F_2/audit_flag_actual_fresh_replays.py": "ab821d89414e33589f832690d80e2d747601f6bf1755dc6f173f3bb6de7dca73",
    "lean/sl3_F_2/flag_no5_live14_fresh_capacity18/verification.json": "eb4528ec278e1ab19094c242ef8a7de1c476618101cc8900266390ad9d5727c4",
    "lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json": "26702c77862cb3ba1412564676e3f90973a893ae3a8ca8800cec8bd0273f36f4",
    "results/sl3_F_2/flag_no5_live14_fresh_capacity18/parent_audit.json": "3c5d788786f1c1f07325177a1164d2d47b278cd62628d08ea3dee00d54d1160c",
    "results/sl3_F_2/flag_no5_live14_fresh_capacity18/packet_holder.json": "f2890e2299f578125ce315fe0a4847f87239e2aec41c59ec93a91b7d1105e3fb",
    "proofs/sl3_F_2/flag_no5_live14_fresh_capacity18/independent_audit.py": "c44049710efd0b6d7871f723e994af55a0b6cdb4a54fdcebddc1131d07ff386f",
    "proofs/sl3_F_2/flag_no5_live14_fresh_capacity18/independent_audit.json": "be6a044386567021f148416e38de7fef96feff12df8b17e79717a041f4dad9e5",
}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load(path):
    return json.loads(Path(path).read_text())


def pins(mapping):
    for path, expected in mapping.items():
        assert sha(REPO/path) == expected, path


def process(pid):
    fields = Path(f"/proc/{pid}/stat").read_text().rsplit(")", 1)[1].split()
    assert fields[0] != "Z", pid
    return int(fields[19])


def actual_fresh_gates():
    composition = REPO/"results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json"
    required = [composition] + [REPO/"results/sl3_F_2"/
        f"flag_middle_ten_rep{n}_mode_reduction18/actual_parent_audit.json" for n in [26, 1, 5]]
    missing = [str(p.relative_to(REPO)) for p in required if not p.is_file()]
    if missing:
        return dict(ready=False, missing=missing)
    audit = load(composition)
    assert audit["status"] == "ACTUAL_NO_FLAG_FIVE_LIVE14_COMPOSITION_USING_THREE_FRESH_LEAF_LIBRARIES_PASS"
    for field in ["actual_no_FLAG_five_complete", "three_new_leaf_imports_use_independently_rebuilt_objects",
                  "other_seven_actual_cases_have_separate_root_replays", "original_frozen_composition_receipt_preserved"]:
        assert audit[field] is True, field
    assert audit["new_native_premises"] == 0 and audit["production_changed"] is False
    assert audit["global_tensor_rank_claim"] is None
    assert sha(REPO/audit["reproducer"]) == audit["reproducer_sha256"] == PINS["code/sl3_F_2/verify_flag_no5_from_fresh_leaves.py"]
    frozen_path = REPO/"lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json"
    frozen = load(frozen_path)
    assert audit["frozen_composition_receipt_sha256"] == sha(frozen_path)
    assert set(audit["qualified_axioms"]) == set(frozen["qualified_axioms"])
    assert len(audit["qualified_axioms"]) == 74
    for field in ["formal_source_hashes", "input_hashes", "leaf_receipt_hashes"]:
        pins(frozen[field])
    for field in ["independent_fresh_leaf_audit_hashes", "earlier_seven_representative_root_audit_hashes"]:
        pins(audit[field])
    assert len(audit["independent_fresh_leaf_audit_hashes"]) == 3
    checked = 0
    for n in [26, 1, 5]:
        name = f"flag_middle_ten_rep{n}_mode_reduction18"
        relative = f"results/sl3_F_2/{name}/actual_parent_audit.json"
        leaf = load(REPO/relative)
        assert sha(REPO/relative) == audit["independent_fresh_leaf_audit_hashes"][relative]
        assert leaf["status"] == f"FRESH_SOURCE_ACTUAL_REP{n}_ORDINARY_COMPLETION_IMPOSSIBLE_REPLAY_PASS"
        assert leaf["all_inventoried_compile_objects_fresh_regular_files"]
        assert leaf["exact_export_bytes_rechecked"] and leaf["original_primary_receipt_preserved"]
        assert leaf["new_native_premises"] == 0
        meta_path = REPO/"lean/sl3_F_2"/name/"verification.json"
        meta = load(meta_path)
        assert sha(meta_path) == leaf["frozen_primary_receipt_sha256"]
        for field in ["formal_source_hashes", "input_hashes"]:
            pins(meta[field])
        assert {r["source"] for r in leaf["rebuilt_objects"]} == set(meta["compile_sources"])
        directory = REPO/f".work/agent3/independent_20261016/rep{n}"
        for row in leaf["rebuilt_objects"]:
            source = Path(row["source"]).relative_to("lean")
            obj = directory/"lib"/source.with_suffix(".olean")
            log = directory/(str(source.with_suffix("")).replace("/", "_")+".log")
            assert obj.is_file() and not obj.is_symlink()
            assert sha(obj) == row["rebuilt_olean_sha256"] and sha(log) == row["compile_log_sha256"]
            checked += 1
    return dict(ready=True, composition=str(composition.relative_to(REPO)),
                composition_sha256=sha(composition), fresh_objects_reauthenticated=checked,
                fresh_leaf_receipt_pins=audit["independent_fresh_leaf_audit_hashes"],
                earlier_root_receipt_pins=audit["earlier_seven_representative_root_audit_hashes"])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--admit", action="store_true")
    parser.add_argument("--search", type=Path, action="append", default=[])
    args = parser.parse_args()
    start, tick = utc(), time.monotonic()
    directory = REPO/"results/sl3_F_2"/NAME
    output = directory/("admission.json" if args.admit else "admission_readiness.json")
    if args.admit:
        assert not output.exists(), "Preserve original admission record"
    pins(PINS)
    path = REPO/".work/sl3_F_2/admitted_tau18.json"
    original = path.read_bytes()
    assert hashlib.sha256(original).hexdigest() == BEFORE
    manifest = json.loads(original)
    assert len(manifest) == 18 and manifest[-1]["name"] == "flag_commuting_no5_capacity18"
    parent = load(REPO/"results/sl3_F_2"/NAME/"parent_audit.json")
    assert parent["axiom_count"] == 127 and parent["new_native_premises"] == 0
    assert parent["lean_python_byte_identical"] and parent["full_CNF_sha256"] == FULL
    for field in ["formal_source_hashes", "input_hashes", "admitted_packet_pins", "existing_RAM_object_hashes"]:
        pins(parent[field])
    holder = load(REPO/"results/sl3_F_2"/NAME/"packet_holder.json")
    assert process(holder["holder_pid"]) == holder["holder_start_ticks"]
    assert not Path(holder["release_file"]).exists()
    descriptor = os.open(holder["packet_path"], os.O_RDONLY)
    try:
        assert fcntl.fcntl(descriptor, fcntl.F_GET_SEALS) == 15
        blob = os.pread(descriptor, os.fstat(descriptor).st_size, 0)
    finally:
        os.close(descriptor)
    assert hashlib.sha256(blob).hexdigest() == holder["packet_sha256"] == PACKET
    packet = json.loads(blob)
    assert (packet["start_var"], packet["variables"], len(packet["clauses"])) == (1143112, 1179031, 84708)
    policy = validate_packet_variables(REPO, {"name": NAME}, packet, 1143112, range(1, 433))
    assert policy == {"policy": "RAW_INPUTS_AND_FRESH_VARIABLES", "cached_variables": 0}
    cc.TERMS = 18
    base = cc.encode(TAU)
    assert (base.n, len(base.clauses)) == (225133, 667195)
    digest = hashlib.sha256(b"p cnf 1179031 3271075\n")

    def feed(clauses):
        for clause in clauses:
            digest.update((" ".join(map(str, clause))+" 0\n").encode())

    feed(base.clauses)
    n, count = base.n, len(base.clauses)
    for spec in manifest:
        assert sha(spec["clauses_file"]) == spec["clauses_sha256"]
        p = load(spec["clauses_file"])
        assert p["start_var"] == n
        n, count = p["variables"], count+len(p["clauses"])
        feed(p["clauses"])
    assert (n, count) == (1143112, 3186367)
    feed(packet["clauses"])
    assert digest.hexdigest() == FULL
    gates = actual_fresh_gates()
    record = dict(status="READY_FOR_RAW_ONLY_FLAG_PACKET_ADMISSION" if gates["ready"] else "WAITING_FOR_ACTUAL_FRESH_LEAF_AND_COMPOSITION_GATES",
        started_utc=start, stopped_utc=utc(), elapsed_s=time.monotonic()-tick,
        packet_sha256=PACKET, packet_path=holder["packet_path"], holder_pid=holder["holder_pid"],
        holder_start_ticks=holder["holder_start_ticks"], packet_seals=15, dependency_policy=policy,
        variables=1179031, clauses=3271075, full_cnf_sha256=FULL,
        manifest_before_sha256=BEFORE, actual_fresh_gates=gates, pinned_inputs=PINS,
        admission_script_sha256=sha(__file__), production_admitted=False,
        clause_bytes_written_to_disk=False, global_rank_claim=None)
    assert path.read_bytes() == original
    if args.admit:
        assert gates["ready"], "Actual fresh representative and composition gates are incomplete"
        assert len(args.search) >= 2, "Identify both persistent searches before admission"
        identities = []
        for directory in args.search:
            state = load(directory/"status.json")
            with (directory/"events.jsonl").open() as stream:
                initial = json.loads(next(stream))["start"]
            assert state["status"] == "RUNNING" and state["epoch"] == 18
            assert state["cnf_sha256"] == manifest[-1]["full_cnf_sha256"]
            ids = {}
            for role in ["controller_pid", "solver_pid", "checker_pid"]:
                pid = state[role]
                assert pid == initial[role]
                ids[role] = dict(pid=pid, start_ticks=process(pid))
            identities.append(dict(directory=str(directory), processes=ids))
        assert len({r["processes"]["controller_pid"]["pid"] for r in identities}) >= 2
        assert len({r["processes"]["solver_pid"]["pid"] for r in identities}) >= 2
        entry = dict(name=NAME, admitted_by="Agent1", lean_verified=True,
            clauses_file=holder["packet_path"], clauses_sha256=PACKET,
            formalization=f"lean/sl3_F_2/{NAME}/Main.lean",
            semantic_review=f"lean/sl3_F_2/{NAME}/README.md",
            verification=f"lean/sl3_F_2/{NAME}/verification.json", full_cnf_sha256=FULL)
        snapshot = path.with_name("admitted_tau18_before_no5_live14_fresh.json")
        if snapshot.exists():
            assert snapshot.read_bytes() == original
        else:
            snapshot.write_bytes(original)
        updated = (json.dumps([*manifest, entry], indent=2)+"\n").encode()
        temporary = path.with_name("admitted_tau18_no5_live14_fresh.tmp")
        assert not temporary.exists()
        temporary.write_bytes(updated)
        assert path.read_bytes() == original
        temporary.replace(path)
        record.update(status="ADMITTED_AFTER_ACTUAL_FRESH_COMPOSITION_AND_EXACT_FULL_CNF_ROOT_PASS",
            admitted_utc=utc(), epoch=19, entry=entry, production_admitted=True,
            manifest_after_sha256=hashlib.sha256(updated).hexdigest(),
            original_live_processes=identities, live_search_confirmation_pending=True)
    output.write_text(json.dumps(record, indent=2)+"\n")
    print(json.dumps({k: v for k, v in record.items() if k != "pinned_inputs"}, indent=2))


if __name__ == "__main__":
    main()
