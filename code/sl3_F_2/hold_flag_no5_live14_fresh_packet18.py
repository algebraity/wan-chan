"""Hold the reviewed raw-factor suffix as immutable anonymous RAM bytes.

This prepares a packet for a future append-only admission. It never edits the
production manifest, starts a solver, or writes clause bytes to a disk file.
The actual representative and fresh composition gates remain separate.
"""
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import time

import flag_no5_live14_fresh_capacity18 as suffix
from ram_cdcl import REPO, utc
from verified_packet_dependencies import validate_packet_variables

NAME = "flag_no5_live14_fresh_capacity18"
PREFIX = "a5ce52bc14c505a9e70712a5ef35678e4e64952b1594d2b1d2503f688fd0ac0c"
FORMAL = "eb4528ec278e1ab19094c242ef8a7de1c476618101cc8900266390ad9d5727c4"
EMITTER = "18d187fb719423473e33328f5b20fcd91f30596a7f6c07c1433e843850e9ac62"
SUFFIX = "fb9f6d1ecef676e477f9a1b52645ee3737b61f5cd04890b52f49e5a9a0b06caf"
FULL = "7e16afb06561e57ea5ff1e2cab4c08dbd94f961148a02af610605f21d33d871c"


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--release", type=Path, required=True)
    args = parser.parse_args()
    args.out = args.out.resolve()
    args.release = args.release.resolve()
    assert not args.out.exists(), "Preserve the original holder record"
    assert not args.release.exists(), "Stale release marker"
    manifest = REPO/".work/sl3_F_2/admitted_tau18.json"
    original = manifest.read_bytes()
    assert hashlib.sha256(original).hexdigest() == PREFIX
    assert len(json.loads(original)) == 18
    formal = REPO/"lean/sl3_F_2"/NAME/"verification.json"
    parent = REPO/"results/sl3_F_2"/NAME/"parent_audit.json"
    assert sha(formal) == FORMAL and sha(suffix.__file__) == EMITTER
    audit = json.loads(parent.read_text())
    assert audit["status"] == "UNCONDITIONAL_RAW_ONLY_NO_FLAG_FIVE_AND_FLAG_LIVE14_MODEL_EXACT_FULL_CNF_LEAN_PASS"
    assert audit["lean_python_byte_identical"] and audit["axiom_count"] == 127
    assert audit["new_native_premises"] == 0 and audit["full_CNF_sha256"] == FULL
    assert audit["admitted_prefix_manifest_sha256"] == PREFIX
    for field in ["formal_source_hashes", "input_hashes", "admitted_packet_pins", "existing_RAM_object_hashes"]:
        for path, pin in audit[field].items():
            assert sha(REPO/path) == pin, path
    enc, counts, _ = suffix.build()
    assert (counts["start_var"], enc.n, len(enc.clauses)) == (1143112, 1179031, 84708)
    digest = hashlib.sha256(f"p cnf {enc.n} {len(enc.clauses)}\n".encode())
    for clause in enc.clauses:
        digest.update((" ".join(map(str, clause))+" 0\n").encode())
    assert digest.hexdigest() == SUFFIX
    packet = dict(rank=18, start_var=1143112, variables=enc.n, clauses=enc.clauses)
    policy = validate_packet_variables(REPO, {"name": NAME}, packet, 1143112, range(1, 433))
    assert policy == {"policy": "RAW_INPUTS_AND_FRESH_VARIABLES", "cached_variables": 0}
    blob = (json.dumps(packet, separators=(",", ":"))+"\n").encode()
    fd = os.memfd_create("sl3-no5-live14-fresh-packet18", os.MFD_ALLOW_SEALING)
    try:
        view = memoryview(blob)
        while view:
            view = view[os.write(fd, view):]
        seals = fcntl.F_SEAL_WRITE | fcntl.F_SEAL_GROW | fcntl.F_SEAL_SHRINK | fcntl.F_SEAL_SEAL
        fcntl.fcntl(fd, fcntl.F_ADD_SEALS, seals)
        assert fcntl.fcntl(fd, fcntl.F_GET_SEALS) == seals
        path = Path(f"/proc/{os.getpid()}/fd/{fd}")
        assert path.read_bytes() == blob
        assert manifest.read_bytes() == original
        fields = Path(f"/proc/{os.getpid()}/stat").read_text().rsplit(")", 1)[1].split()
        report = dict(status="SEALED_RAM_PACKET_PREPARED_ADMISSION_PENDING", prepared_utc=utc(),
            holder_pid=os.getpid(), holder_start_ticks=int(fields[19]), packet_path=str(path),
            packet_bytes=len(blob), packet_sha256=hashlib.sha256(blob).hexdigest(),
            memory_seals=seals, dependency_policy=policy, counts=counts,
            suffix_DIMACS_sha256=SUFFIX, expected_full_CNF_sha256=FULL,
            manifest_before_sha256=PREFIX, formal_verification_sha256=FORMAL,
            parent_audit_sha256=sha(parent), emitter_sha256=EMITTER,
            holder_source_sha256=sha(__file__), release_file=str(args.release),
            actual_fresh_leaf_and_composition_gates_separate=True,
            production_manifest_unchanged=True, production_admitted=False,
            clause_bytes_written_to_disk=False, global_rank_claim=None)
        args.out.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.out.with_suffix(".tmp")
        assert not temporary.exists()
        temporary.write_text(json.dumps(report, indent=2)+"\n")
        temporary.replace(args.out)
        print(json.dumps(report, indent=2), flush=True)
        while not args.release.exists():
            time.sleep(1)
    finally:
        os.close(fd)


if __name__ == "__main__":
    main()
