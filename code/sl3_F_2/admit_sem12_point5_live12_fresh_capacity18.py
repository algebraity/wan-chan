"""Prepare, audit and append the scoped SEM point5/live12 packet.

Default mode checks readiness. --hold retains sealed anonymous RAM bytes;
--admit is the only mode that changes the production manifest. CNF clauses
and proof histories are never written to disk by this script.
"""
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import time

import sem12_point5_live12_fresh_capacity18 as suffix
from ram_cdcl import REPO, utc
from verified_packet_dependencies import validate_packet_variables

NAME = "sem12_point5_live12_fresh_capacity18"
DIRECTORY = REPO/"results/sl3_F_2"/NAME
BEFORE = "e4e8976e1b49e1084ed79199a4373f6aa9a331d55fc18f996d7dd517c7454f1f"
PREFIX = "7e16afb06561e57ea5ff1e2cab4c08dbd94f961148a02af610605f21d33d871c"
FULL = "8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1"
BODY = "9c0777b0b98e4df320656519e01b519bda99d260005181966278bb4c02a324c4"
STATUS = "UNCONDITIONAL_RAW_ONLY_ACTUAL_SEM_POINT5_LIVE12_MODEL_EXACT_FULL_CNF_LEAN_PASS"
PINS = {
    "code/sl3_F_2/sem12_point5_live12_fresh_capacity18.py": "5c9062b195c3eb3cfc06116ddc500238dae2ca372a4a77c935c7abb2189cce00",
    "code/sl3_F_2/verify_sem12_point5_live12_fresh_capacity18_lean_ram.py": "ebaa025031f6d045cb8f34e2ef9584cea5d28c79d4a37f99c76bc462e8275522",
    "lean/sl3_F_2/sem12_point5_live12_fresh_capacity18/verification.json": "573bc4f4874b276f5a982fc12b5d8967c6a67d9c4bc740ec3ce0fce519687d0c",
    "proofs/sl3_F_2/sem12_point5_live12_fresh_capacity18/independent_audit.py": "afe728110aaa96aad5b8ae30ef64563254ac4d365badf1d1686d1fbee2783571",
    "proofs/sl3_F_2/sem12_point5_live12_fresh_capacity18/independent_audit.json": "507fd0078e2f1456f268d3d98df8ddd0d9d787ed5535fe0d90282eac55cddbdb",
    "lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/verification.json": "43b3174bb20702e6ce1230cce912d105ede6a8cc10dfc40656849c20bf416afa",
    "results/sl3_F_2/semisimple_minimal12_point5_obstruction18/root_fresh_actual_lean_0724.json": "8ecddcd24165288dc4de7cd93fc7889df6b80b85f8576fa4c9ecc69f58c3ac4c",
    "proofs/sl3_F_2/semisimple_minimal12_point5_obstruction18/independent_lean_audit.json": "0710a7c694ef258b695fce4b42dd8b9c753a35d1b357b0ac00b21cfa59aaab10",
}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load(path):
    return json.loads(Path(path).read_bytes())


def authenticate(table):
    for path, expected in table.items():
        assert sha(REPO/path) == expected, path


def process(pid):
    fields = Path(f"/proc/{pid}/stat").read_text().rsplit(")", 1)[1].split()
    assert fields[0] != "Z", pid
    return int(fields[19])


def ready(root_sha):
    authenticate(PINS)
    parent = DIRECTORY/"parent_audit.json"
    assert sha(parent) == root_sha
    record = load(parent)
    assert record["status"] == STATUS and record["axiom_count"] == 127
    assert record["new_native_premises"] == 0 and record["fresh_sources_compiled"] == 5
    assert record["lean_python_byte_identical"] and record["raw_inputs_and_fresh_variables_only"]
    assert record["admitted_prefix_manifest_sha256"] == BEFORE
    assert record["prefix_CNF_sha256"] == PREFIX and record["full_CNF_sha256"] == FULL
    assert record["suffix_DIMACS_sha256"] == BODY
    assert (record["full_variables"], record["full_clauses"], record["guard_count"]) == (1235953, 3401743, 84)
    assert not record["intrinsic_SEM_rank13_claim"]
    assert not record["actual_whole_SEM12_completion_exclusion_proved"]
    for key in ["formal_source_hashes", "reproducer_source_hashes", "reviewed_input_hashes",
                "authenticated_prior_receipt_hashes", "authenticated_prior_source_object_log_and_input_hashes",
                "inherited_cached_dependency_olean_hashes", "existing_RAM_object_hashes", "admitted_packet_pins"]:
        authenticate(record[key])
    for name, item in record["rebuilt_objects_and_logs"].items():
        assert sha(REPO/item["log_path"]) == item["log_sha256"]
        if name == "UnconditionalFinal":
            assert not Path(item["source"]).exists() and not Path(item["olean_path"]).exists()
        else:
            assert sha(item["source"]) == item["source_sha256"]
            assert sha(item["olean_path"]) == item["olean_sha256"]
    h = record["existing_sealed_prefix_holder"]
    assert process(h["holder_pid"]) == h["holder_start_ticks"]
    assert not Path(h["release_file"]).exists()
    assert sha(h["packet_path"]) == h["packet_sha256"]
    return record


def packet():
    enc, counts, _ = suffix.build()
    assert (counts["start_var"], enc.n, len(enc.clauses)) == (1179031, 1235953, 130668)
    digest = hashlib.sha256()
    for clause in enc.clauses:
        digest.update((" ".join(map(str, clause))+" 0\n").encode())
    assert digest.hexdigest() == BODY
    p = dict(rank=18, start_var=1179031, variables=enc.n, clauses=enc.clauses)
    policy = validate_packet_variables(REPO, {"name": NAME}, p, 1179031, range(1, 433))
    assert policy == {"policy": "RAW_INPUTS_AND_FRESH_VARIABLES", "cached_variables": 0}
    blob = (json.dumps(p, separators=(",", ":"))+"\n").encode()
    return p, blob, counts, policy


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--hold", action="store_true")
    mode.add_argument("--admit", action="store_true")
    parser.add_argument("--root-sha", required=True)
    parser.add_argument("--release", type=Path)
    parser.add_argument("--search", type=Path, action="append", default=[])
    args = parser.parse_args()
    started, tick = utc(), time.monotonic()
    manifest = REPO/".work/sl3_F_2/admitted_tau18.json"
    original = manifest.read_bytes()
    assert hashlib.sha256(original).hexdigest() == BEFORE
    prefix = json.loads(original)
    assert len(prefix) == 19 and prefix[-1]["name"] == "flag_no5_live14_fresh_capacity18"
    audit = ready(args.root_sha)
    p, blob, counts, policy = packet()
    digest = hashlib.sha256(blob).hexdigest()
    holder_path = DIRECTORY/"packet_holder.json"
    DIRECTORY.mkdir(parents=True, exist_ok=True)
    if args.hold:
        assert args.release is not None and not args.release.exists() and not holder_path.exists()
        fd = os.memfd_create("sl3-sem12-point5-live12-packet18", os.MFD_ALLOW_SEALING)
        try:
            view = memoryview(blob)
            while view:
                view = view[os.write(fd, view):]
            fcntl.fcntl(fd, fcntl.F_ADD_SEALS, 15)
            assert fcntl.fcntl(fd, fcntl.F_GET_SEALS) == 15
            path = f"/proc/{os.getpid()}/fd/{fd}"
            assert sha(path) == digest and manifest.read_bytes() == original
            h = dict(status="SEALED_RAM_PACKET_PREPARED_ADMISSION_PENDING", prepared_utc=utc(),
                     holder_pid=os.getpid(), holder_start_ticks=process(os.getpid()), packet_path=path,
                     packet_bytes=len(blob), packet_sha256=digest, memory_seals=15,
                     counts=counts, dependency_policy=policy, expected_full_CNF_sha256=FULL,
                     suffix_DIMACS_body_sha256=BODY, root_audit_sha256=args.root_sha,
                     manifest_before_sha256=BEFORE, holder_source_sha256=sha(__file__),
                     release_file=str(args.release.resolve()), production_admitted=False,
                     clause_bytes_written_to_disk=False, global_rank_claim=None)
            holder_path.write_text(json.dumps(h, indent=2)+"\n")
            print(json.dumps(h, indent=2), flush=True)
            while not args.release.exists():
                time.sleep(1)
        finally:
            os.close(fd)
        return
    h = load(holder_path)
    assert h["root_audit_sha256"] == args.root_sha and h["holder_source_sha256"] == sha(__file__)
    assert process(h["holder_pid"]) == h["holder_start_ticks"] and not Path(h["release_file"]).exists()
    handle = os.open(h["packet_path"], os.O_RDONLY)
    try:
        assert fcntl.fcntl(handle, fcntl.F_GET_SEALS) == 15
        assert os.pread(handle, os.fstat(handle).st_size, 0) == blob
    finally:
        os.close(handle)
    assert digest == h["packet_sha256"] and manifest.read_bytes() == original
    result = dict(status="READY_FOR_SCOPED_SEM_POINT5_LIVE12_PACKET_ADMISSION", started_utc=started,
                  stopped_utc=utc(), elapsed_s=time.monotonic()-tick, root_audit_sha256=args.root_sha,
                  packet_sha256=digest, holder_record_sha256=sha(holder_path), packet_path=h["packet_path"],
                  holder_pid=h["holder_pid"], holder_start_ticks=h["holder_start_ticks"], packet_seals=15,
                  dependency_policy=policy, variables=1235953, clauses=3401743, full_cnf_sha256=FULL,
                  manifest_before_sha256=BEFORE, pinned_inputs=PINS, admission_script_sha256=sha(__file__),
                  production_admitted=False, clause_bytes_written_to_disk=False, global_rank_claim=None)
    destination = DIRECTORY/"admission_readiness.json"
    if args.admit:
        destination = DIRECTORY/"admission.json"
        assert not destination.exists() and len(args.search) == 2
        baseline = load(REPO/"results/sl3_F_2/campaign_20261016/capture_observation_0730_epoch19.json")
        by_seed = {row["seed"]: row["original_process_identities"] for row in baseline["searches"]}
        identities = []
        for directory in args.search:
            state = load(directory/"status.json")
            assert state["status"] == "RUNNING" and state["epoch"] == 19 and state["cnf_sha256"] == PREFIX
            expected = by_seed[state["seed"]]
            ids = {role: dict(pid=state[role], start_ticks=process(state[role])) for role in expected}
            assert all(ids[role]["pid"] == expected[role]["pid"] and
                       ids[role]["start_ticks"] == expected[role]["start_ticks"] for role in ids)
            identities.append(dict(directory=str(directory), seed=state["seed"], processes=ids))
        assert {row["seed"] for row in identities} == {17, 18}
        entry = dict(name=NAME, admitted_by="Agent1", lean_verified=True,
                     clauses_file=h["packet_path"], clauses_sha256=digest,
                     formalization=f"lean/sl3_F_2/{NAME}/Main.lean",
                     semantic_review=f"proofs/sl3_F_2/{NAME}/LEAN_SEMANTICS.md",
                     verification=f"lean/sl3_F_2/{NAME}/verification.json", full_cnf_sha256=FULL)
        snapshot = manifest.with_name("admitted_tau18_before_sem12_point5_live12.json")
        assert not snapshot.exists()
        snapshot.write_bytes(original)
        updated = (json.dumps([*prefix, entry], indent=2)+"\n").encode()
        temporary = manifest.with_name("admitted_tau18_sem12_point5_live12.tmp")
        assert not temporary.exists()
        temporary.write_bytes(updated)
        assert manifest.read_bytes() == original
        temporary.replace(manifest)
        result.update(status="ADMITTED_SCOPED_SEM_POINT5_LIVE12_AFTER_FRESH_MODEL_AND_EXACT_FULL_CNF_ROOT_PASS",
                      admitted_utc=utc(), epoch=20, entry=entry, production_admitted=True,
                      manifest_after_sha256=hashlib.sha256(updated).hexdigest(),
                      original_live_processes=identities, live_search_confirmation_pending=True)
    destination.write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps({k: v for k, v in result.items() if k != "pinned_inputs"}, indent=2))


if __name__ == "__main__":
    main()
