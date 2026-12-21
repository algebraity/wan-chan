"""Keep read-only references to live search evidence after controller exit.

This keeper never commands a solver, changes its capture offsets, copies a
proof to disk, or creates a release marker. The existing anonymous RAM files
are shared by inode. Launch evidence is immutable; observations are separate.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import time

from ram_cdcl import REPO, utc

NAMES = {
    "compressed_proof": "sl3-live-proof-gzip",
    "authenticated_axioms": "sl3-live-authenticated-axioms",
    "solver_log": "sl3-live-solver-log",
    "checker_log": "sl3-live-checker-log",
}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def identity(pid):
    fields = Path(f"/proc/{pid}/stat").read_text().rsplit(")", 1)[1].split()
    assert fields[0] != "Z", pid
    return dict(pid=pid, start_ticks=int(fields[19]))


def find_fd(pid, name):
    found = [p for p in Path(f"/proc/{pid}/fd").iterdir()
             if f"memfd:{name} " in str(p.readlink())]
    assert found, (pid, name)
    # The gzip writer owns a duplicate of the proof descriptor. Every
    # matching descriptor must still refer to the same anonymous inode.
    assert len({(p.stat().st_dev, p.stat().st_ino) for p in found}) == 1
    return min(found, key=lambda p: int(p.name))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--baseline", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--status", type=Path, required=True)
    parser.add_argument("--release", type=Path, required=True)
    parser.add_argument("--seeds", type=int, nargs=2, required=True)
    args = parser.parse_args()
    assert len(set(args.seeds)) == 2
    assert not args.out.exists() and not args.status.exists() and not args.release.exists()
    assert args.out.resolve() != args.status.resolve()
    baseline_bytes = args.baseline.read_bytes()
    baseline = json.loads(baseline_bytes)
    assert baseline["status"] == "LIVE_CAPTURE_AUTHENTICATED_FORMULA_AND_CONTINUITY_PASS"
    assert len(baseline["searches"]) == 2
    keeper_id = identity(os.getpid())
    opened = []
    records = []
    try:
        for original in baseline["searches"]:
            source_status = REPO/original["status_file"]
            state = json.loads(source_status.read_text())
            assert state["status"] == "RUNNING" and state["rank"] == 18
            assert state["seed"] == original["seed"] and state["epoch"] == original["epoch"]
            assert state["cnf_sha256"] == original["authenticated_full_cnf_sha256"]
            ids = {}
            for role, old in original["original_process_identities"].items():
                ids[role] = identity(state[role])
                assert ids[role] == {k: old[k] for k in ("pid", "start_ticks")}
            controller = state["controller_pid"]
            files = {}
            for role, name in NAMES.items():
                source = find_fd(controller, name)
                fd = os.open(source, os.O_RDONLY)
                opened.append(fd)
                stat = os.fstat(fd)
                live_stat = source.stat()
                assert (stat.st_dev, stat.st_ino) == (live_stat.st_dev, live_stat.st_ino)
                path = f"/proc/{os.getpid()}/fd/{fd}"
                assert Path(path).stat().st_ino == stat.st_ino
                files[role] = dict(keeper_path=path, original_path=str(source),
                                   device=stat.st_dev, inode=stat.st_ino,
                                   bytes_at_launch=stat.st_size, descriptor=fd,
                                   read_only=True)
            proof = files["compressed_proof"]
            assert os.pread(proof["descriptor"], 2, 0) == b"\x1f\x8b"
            axioms = files["authenticated_axioms"]
            fd = axioms["descriptor"]
            digest = hashlib.sha256(f"p cnf {state['variables']} {state['clauses']}\n".encode())
            offset = 0
            while data := os.pread(fd, 1024*1024, offset):
                digest.update(data)
                offset += len(data)
            assert digest.hexdigest() == state["cnf_sha256"]
            assert json.loads(source_status.read_text())["cnf_sha256"] == state["cnf_sha256"]
            records.append(dict(seed=state["seed"], source_status=str(source_status),
                                original_processes=ids, epoch_at_launch=state["epoch"],
                                formula_sha256_at_launch=state["cnf_sha256"],
                                formula_body_bytes_at_launch=offset, files=files))
        assert {r["seed"] for r in records} == set(args.seeds)
        assert args.baseline.read_bytes() == baseline_bytes
        record = dict(status="READ_ONLY_SEARCH_EVIDENCE_MEMFDS_RETAINED",
                      started_utc=utc(), keeper_process=keeper_id,
                      source_sha256=sha(__file__), baseline=str(args.baseline.resolve()),
                      baseline_sha256=hashlib.sha256(baseline_bytes).hexdigest(),
                      release_marker=str(args.release.resolve()), searches=records,
                      original_inodes_shared_without_copy=True,
                      descriptors_read_only=True, solver_commands_sent=0,
                      original_capture_offsets_unchanged=True,
                      clause_or_proof_bytes_written_to_disk=False,
                      terminal_proof_validation_performed=False, global_rank_claim=None)
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(json.dumps(record, indent=2)+"\n")
        print(json.dumps(record, indent=2), flush=True)
        last_error = None
        while not args.release.exists():
            try:
                observations = []
                for r in records:
                    states = {}
                    for role, p in r["original_processes"].items():
                        try:
                            states[role] = dict(identity_matches=identity(p["pid"]) == p)
                        except (OSError, AssertionError):
                            states[role] = dict(identity_matches=False)
                    try:
                        reported = json.loads(Path(r["source_status"]).read_text())
                        status = {k: reported.get(k) for k in ("status", "observed_utc", "epoch", "cnf_sha256")}
                    except (OSError, ValueError):
                        status = dict(status="OBSERVATION_UNAVAILABLE")
                    files = {}
                    for role, item in r["files"].items():
                        stat = os.fstat(item["descriptor"])
                        assert (stat.st_dev, stat.st_ino) == (item["device"], item["inode"])
                        files[role] = dict(bytes=stat.st_size, keeper_path=item["keeper_path"])
                    observations.append(dict(seed=r["seed"], original_processes=states,
                                             reported_search=status, retained_files=files))
                obs = dict(status="SEARCH_EVIDENCE_REFERENCES_ALIVE", observed_utc=utc(),
                           keeper_process=keeper_id, searches=observations,
                           terminal_proof_validation_performed=False, global_rank_claim=None)
                args.status.parent.mkdir(parents=True, exist_ok=True)
                temporary = args.status.with_suffix(".tmp")
                temporary.write_text(json.dumps(obs, indent=2)+"\n")
                temporary.replace(args.status)
                last_error = None
            except Exception as error:
                # Preserve the RAM references even if a metadata observation
                # fails. An observation failure is never a solver action.
                if repr(error) != last_error:
                    print(json.dumps(dict(observation_error=repr(error), references_retained=True)), flush=True)
                    last_error = repr(error)
            for _ in range(10):
                if args.release.exists():
                    break
                time.sleep(1)
    finally:
        for fd in opened:
            os.close(fd)


if __name__ == "__main__":
    main()
