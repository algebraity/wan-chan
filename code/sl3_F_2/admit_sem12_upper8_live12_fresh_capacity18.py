"""Prepare, audit and append the scoped SEM upper8/live12 packet.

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

import sem12_upper8_live12_fresh_capacity18 as suffix
from ram_cdcl import REPO, utc
from verified_packet_dependencies import validate_packet_variables

NAME = "sem12_upper8_live12_fresh_capacity18"
DIRECTORY = REPO/"results/sl3_F_2"/NAME
BEFORE = "df596c0106f6fb96b5abbc0392ea17bf132628a891d4f708a608087a92c0d952"
PREFIX = "8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1"
FULL = "a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03"
BODY = "d36a7d8ad2f77246c55baa0af15c6a57a39f186ff0c2eefbf64ad8e54f185993"
STATUS = "UNCONDITIONAL_RAW_ONLY_ACTUAL_SEM_UPPER8_LIVE12_MODEL_EXACT_FULL_CNF_LEAN_PASS"
PINS = {
    'code/sl3_F_2/sem12_upper8_live12_fresh_capacity18.py': '2439a562b7371cee4f94a8f2ca29eb566551b9e1205c3f6a45f32242f82d6ceb',
    'code/sl3_F_2/verify_sem12_upper8_live12_fresh_capacity18_lean_ram.py': 'a939e643bab4d2b416d96ab11901747327e872bdd9a49b894aa5e5202a1b44d3',
    'code/sl3_F_2/verified_packet_dependencies.py': '5ee804e95d321ede6e4d5fd3853b42b05e915facd11e3a7a6009f90122b93c40',
    'code/sl3_F_2/ram_cdcl.py': '5e9e43226e111c920b67c52d360e1973067d0af0641bc743452c64bb1a5023d9',
    'lean/sl3_F_2/sem12_upper8_live12_fresh_capacity18/verification.json': '0ad39a626e722cfe9f6d94ba50f7b6859b3bddba995452aad3d9027a9781ce8b',
    'proofs/sl3_F_2/sem12_upper8_live12_fresh_capacity18/independent_audit.py': '0854f526d08806813b6828add5ad601c175f012c8b478aac72dd10ed1a345c83',
    'proofs/sl3_F_2/sem12_upper8_live12_fresh_capacity18/independent_audit.json': '185ed40f774536d683c69e0caf6ff65b3e1d20b74405df4dd9ff9738729f9ea5',
    'proofs/sl3_F_2/sem12_upper8_live12_fresh_capacity18/independent_model_lean_audit.py': '4f5e5749e42bb3e0e807f6a9ee0b45f421793340ef87368bbd9dc8dff507b90b',
    'proofs/sl3_F_2/sem12_upper8_live12_fresh_capacity18/independent_model_lean_audit.json': '9f496c910f82b3c7bcc5e8f75387890405fa2627d68e634dfaa7b7a20584e07d',
    'results/sl3_F_2/sem12_upper8_live12_fresh_capacity18/root_fresh_verification.json': '4814d5c24202da406b681c26824db75a60af484eeb9214b0cf961fb1136683a4',
    'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json': '9464b4a7780781993153366065a253760204b62b57d7acd48ced5f725d629720',
    'proofs/sl3_F_2/semisimple_minimal12_point_upper8_18/independent_actual_upper8_lean_audit.json': '929292a99f2f6a30b6ea2ff0b5b113e6b8bd3bab36a3793df40c9c63545ea8ea',
    'results/sl3_F_2/campaign_20261016/capture_observation_1254_epoch20_new_batch.json': '0988c8322dd32b3b05afe8d30ce4adc223dc5a869dd94daeeb642cb9656fec4a',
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
    assert record["new_native_premises"] == 0 and record["fresh_sources_compiled"] == 0
    assert record["reused_successful_source_objects"] == 4
    assert record["one_ephemeral_unconditional_final_theorem_freshly_compiled"]
    assert record["independent_model_source_artifact_and_full_byte_review_pass"]
    assert record["lean_python_byte_identical"] and record["raw_inputs_and_fresh_variables_only"]
    assert record["admitted_prefix_manifest_sha256"] == BEFORE
    assert record["prefix_CNF_sha256"] == PREFIX and record["full_CNF_sha256"] == FULL
    assert record["suffix_DIMACS_sha256"] == BODY
    assert (record["full_variables"], record["full_clauses"], record["guard_count"]) == (1282879, 3513931, 84)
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
    for h in record["existing_sealed_prefix_holders"].values():
        assert process(h["holder_pid"]) == h["holder_start_ticks"]
        assert not Path(h["release_file"]).exists()
        fd = os.open(h["packet_path"], os.O_RDONLY)
        try:
            assert fcntl.fcntl(fd, fcntl.F_GET_SEALS) == 15
        finally:
            os.close(fd)
        assert sha(h["packet_path"]) == h["packet_sha256"]
    return record


def packet():
    enc, counts, _ = suffix.build()
    assert (counts["start_var"], enc.n, len(enc.clauses)) == (1235953, 1282879, 112188)
    digest = hashlib.sha256()
    for clause in enc.clauses:
        digest.update((" ".join(map(str, clause))+" 0\n").encode())
    assert digest.hexdigest() == BODY
    p = dict(rank=18, start_var=1235953, variables=enc.n, clauses=enc.clauses)
    policy = validate_packet_variables(REPO, {"name": NAME}, p, 1235953, range(1, 433))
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
    assert len(prefix) == 20 and prefix[-1]["name"] == "sem12_point5_live12_fresh_capacity18"
    audit = ready(args.root_sha)
    p, blob, counts, policy = packet()
    digest = hashlib.sha256(blob).hexdigest()
    holder_path = DIRECTORY/"packet_holder.json"
    DIRECTORY.mkdir(parents=True, exist_ok=True)
    if args.hold:
        assert args.release is not None and not args.release.exists() and not holder_path.exists()
        fd = os.memfd_create("sl3-sem12-upper8-live12-packet18", os.MFD_ALLOW_SEALING)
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
    result = dict(status="READY_FOR_SCOPED_SEM_UPPER8_LIVE12_PACKET_ADMISSION", started_utc=started,
                  stopped_utc=utc(), elapsed_s=time.monotonic()-tick, root_audit_sha256=args.root_sha,
                  packet_sha256=digest, holder_record_sha256=sha(holder_path), packet_path=h["packet_path"],
                  holder_pid=h["holder_pid"], holder_start_ticks=h["holder_start_ticks"], packet_seals=15,
                  dependency_policy=policy, variables=1282879, clauses=3513931, full_cnf_sha256=FULL,
                  manifest_before_sha256=BEFORE, pinned_inputs=PINS, admission_script_sha256=sha(__file__),
                  production_admitted=False, clause_bytes_written_to_disk=False, global_rank_claim=None)
    destination = DIRECTORY/"admission_readiness.json"
    if args.admit:
        destination = DIRECTORY/"admission.json"
        assert not destination.exists() and len(args.search) == 2
        baseline = load(REPO/"results/sl3_F_2/campaign_20261016/capture_observation_1254_epoch20_new_batch.json")
        by_seed = {row["seed"]: row["original_process_identities"] for row in baseline["searches"]}
        identities = []
        for directory in args.search:
            state = load(directory/"status.json")
            assert state["status"] == "RUNNING" and state["epoch"] == 20 and state["cnf_sha256"] == PREFIX
            expected = by_seed[state["seed"]]
            ids = {role: dict(pid=state[role], start_ticks=process(state[role])) for role in expected}
            assert all(ids[role]["pid"] == expected[role]["pid"] and
                       ids[role]["start_ticks"] == expected[role]["start_ticks"] for role in ids)
            identities.append(dict(directory=str(directory), seed=state["seed"], processes=ids))
        assert {row["seed"] for row in identities} == {21, 22}
        entry = dict(name=NAME, admitted_by="Agent1", lean_verified=True,
                     clauses_file=h["packet_path"], clauses_sha256=digest,
                     formalization=f"lean/sl3_F_2/{NAME}/Main.lean",
                     semantic_review=f"proofs/sl3_F_2/{NAME}/MODEL_LEAN_SEMANTICS.md",
                     verification=f"lean/sl3_F_2/{NAME}/verification.json", full_cnf_sha256=FULL)
        snapshot = manifest.with_name("admitted_tau18_before_sem12_upper8_live12.json")
        assert not snapshot.exists()
        snapshot.write_bytes(original)
        updated = (json.dumps([*prefix, entry], indent=2)+"\n").encode()
        temporary = manifest.with_name("admitted_tau18_sem12_upper8_live12.tmp")
        assert not temporary.exists()
        temporary.write_bytes(updated)
        assert manifest.read_bytes() == original
        temporary.replace(manifest)
        result.update(status="ADMITTED_SCOPED_SEM_UPPER8_LIVE12_AFTER_FRESH_MODEL_AND_EXACT_FULL_CNF_ROOT_PASS",
                      admitted_utc=utc(), epoch=21, entry=entry, production_admitted=True,
                      manifest_after_sha256=hashlib.sha256(updated).hexdigest(),
                      original_live_processes=identities, live_search_confirmation_pending=True)
    destination.write_text(json.dumps(result, indent=2)+"\n")
    print(json.dumps({k: v for k, v in result.items() if k != "pinned_inputs"}, indent=2))


if __name__ == "__main__":
    main()
