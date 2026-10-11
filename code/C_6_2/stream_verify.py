#!/usr/bin/env python3
"""Fresh UNSAT replay with an independent RUP checker, entirely in RAM.

The authentic clause list lives in a sealed memfd. Proof events travel only
through an anonymous pipe. Retained JSON contains counts, hashes and checker
status, never proof bytes. This replay is separate from the live search.
"""
import argparse
from datetime import datetime, timezone
import fcntl
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
from encode import CNF, encode

ROOT = Path(__file__).resolve().parents[2]
SCRATCH = ROOT / ".work/agent1"


def now():
    return datetime.now(timezone.utc).isoformat()


def sealed_axioms(clauses):
    contents = "".join(" ".join(map(str, clause)) + " 0\n" for clause in clauses).encode()
    descriptor = os.memfd_create("wan-chan-authentic-axioms", os.MFD_CLOEXEC | os.MFD_ALLOW_SEALING)
    try:
        pending = memoryview(contents)
        while pending:
            pending = pending[os.write(descriptor, pending):]
        fcntl.fcntl(descriptor, fcntl.F_ADD_SEALS,
                    fcntl.F_SEAL_WRITE | fcntl.F_SEAL_GROW |
                    fcntl.F_SEAL_SHRINK | fcntl.F_SEAL_SEAL)
        os.lseek(descriptor, 0, os.SEEK_SET)
        return descriptor, contents
    except BaseException:
        os.close(descriptor)
        raise


def replay(cnf, *, seconds=60, seed=0):
    descriptor, contents = sealed_axioms(cnf.clauses)
    read_end, write_end = os.pipe2(os.O_CLOEXEC)
    checker = solver = None
    started = now()
    try:
        checker = subprocess.Popen([str(SCRATCH / "rup_check"), f"/proc/self/fd/{descriptor}"],
                                   stdin=read_end, stdout=subprocess.PIPE,
                                   stderr=subprocess.PIPE, pass_fds=(descriptor,))
        os.close(read_end)
        read_end = None
        solver = subprocess.Popen([str(SCRATCH / "replay_cadical"), str(write_end),
                                   str(cnf.variables), str(len(cnf.clauses)),
                                   str(seconds), str(seed)], stdin=subprocess.PIPE,
                                  stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                  pass_fds=(write_end,))
        os.close(write_end)
        write_end = None
        # communicate drains only solver statistics. Its proof descriptor is
        # connected directly to checker stdin and never captured by Python.
        solver_output, solver_error = solver.communicate(contents)
        checker_output, checker_error = checker.communicate()
        result = {"started_utc": started, "stopped_utc": now(),
                  "variables": cnf.variables, "clauses": len(cnf.clauses),
                  "cnf_sha256": hashlib.sha256(cnf.dimacs().encode()).hexdigest(),
                  "solver_exitcode": solver.returncode, "checker_exitcode": checker.returncode,
                  "solver_statistics": solver_output.decode(),
                  # CaDiCaL's failed proof-check diagnostics can contain a
                  # derived clause. Never persist the diagnostic bytes.
                  "solver_stderr_summary": {"bytes": len(solver_error),
                                            "sha256": hashlib.sha256(solver_error).hexdigest()},
                  "checker_statistics": checker_output.decode(),
                  "checker_stderr": checker_error.decode(),
                  "proof_transport": "anonymous pipe; authenticated axioms in sealed memfd; no proof bytes stored"}
        result["artifact_sha256"] = {
            str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest()
            for path in (SCRATCH / "replay_cadical", SCRATCH / "rup_check",
                         ROOT / "code/C_6_2/replay_cadical.cpp",
                         ROOT / "code/C_6_2/rup_check.cpp",
                         ROOT / "code/C_6_2/stream_verify.py")}
        accepted = (solver.returncode == 20 and checker.returncode == 0 and
                    checker_output.startswith(b"UNSAT_RUP_RAM_CHECKED "))
        result["status"] = "UNSAT_INDEPENDENT_RUP_RAM_CHECKED" if accepted else "NO_VERIFIED_UNSAT"
        return result
    finally:
        for process in (solver, checker):
            if process is not None and process.poll() is None:
                process.terminate()
                process.wait(timeout=15)
        for fd in (read_end, write_end, descriptor):
            if fd is not None:
                os.close(fd)


def rejection_calibration():
    """Known-valid tiny proof and three independently malformed streams.

    Every synthetic event string is generated and consumed in memory.
    """
    axioms = [[1], [-1]]
    cases = {
        "valid": b"o 1 1 0\no 2 -1 0\na 3 0 1 2 0\nz 20\n",
        "unauthorized_original": b"o 1 2 0\nz 20\n",
        "unknown_hint": b"o 1 1 0\no 2 -1 0\na 3 0 99 0\nz 20\n",
        "unproved_empty": b"o 1 1 0\no 2 -1 0\na 3 0 0\nz 20\n",
        "omitted_original": b"o 1 1 0\no 2 -1 0\na 3 0 1 2 0\nz 20\n",
    }
    results = {}
    for name, stream in cases.items():
        descriptor, _ = sealed_axioms(axioms + ([[2]] if name == "omitted_original" else []))
        try:
            run = subprocess.run([str(SCRATCH / "rup_check"), f"/proc/self/fd/{descriptor}"],
                                 input=stream, capture_output=True, pass_fds=(descriptor,))
            if (run.returncode == 0) != (name == "valid"):
                raise AssertionError(f"checker calibration failed: {name}")
            results[name] = {"exitcode": run.returncode,
                             "statistics": run.stdout.decode(), "diagnostic": run.stderr.decode()}
        finally:
            os.close(descriptor)
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--dimension", type=int, default=6)
    parser.add_argument("--rank", type=int, default=11)
    parser.add_argument("--seconds", type=int, default=60)
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--packets", type=Path,
                        help="Explicit directory containing the approved ordered clause packets")
    parser.add_argument("--calibrate-checker", action="store_true")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.calibrate_checker:
        report = rejection_calibration()
    else:
        cnf, _ = encode(args.dimension, args.rank)
        packet_metadata = []
        if args.packets:
            for path in sorted(args.packets.glob("*.json")):
                data = json.loads(path.read_text())
                if data.get("lean_verified") is not True or not data.get("lean_artifacts"):
                    parser.error(f"unapproved packet: {path}")
                # The first historical C6/r11 sorting packet predates target
                # metadata. Accept that precise legacy name only at C6/r11.
                legacy = data.get("name") == "summand_sorting" and (args.dimension, args.rank) == (6, 11)
                target = (data.get("dimension", 6 if legacy else None),
                          data.get("rank", 11 if legacy else None),
                          data.get("tensor", "cyclic" if legacy else None))
                if target != (args.dimension, args.rank, "cyclic"):
                    parser.error(f"packet targets another tensor: {path}")
                if not all((ROOT / artifact).is_file() for artifact in data["lean_artifacts"]):
                    parser.error(f"missing formal artifact: {path}")
                if data["variables"] < cnf.variables:
                    parser.error(f"packet shrinks variables: {path}")
                cnf.variables = data["variables"]
                cnf.clauses.extend(data["clauses"])
                packet_metadata.append({"file": path.name, "sha256": hashlib.sha256(path.read_bytes()).hexdigest()})
        report = replay(cnf, seconds=args.seconds, seed=args.seed)
        report["constraint_packets"] = packet_metadata
    if args.output:
        temporary = args.output.with_suffix(".tmp")
        temporary.write_text(json.dumps(report, indent=2) + "\n")
        temporary.replace(args.output)
    print(json.dumps(report, indent=2))
