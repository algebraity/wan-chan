#!/usr/bin/env python3
"""At most 20 single-thread CaDiCaL workers, persistent across epochs.

Proof checking is inline in each worker; the only stored outputs are ordinary
logs, status, and (if SAT) a witness. Clause packets can be added in place via
.work/agent1/T_6_2/packets/NNNN.json, after Lean approval recorded in the packet.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import selectors
import subprocess
import sys
import time
from datetime import datetime, timezone

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "code/C_6_2"))
from encode import encode as encode_base, check_model as check_model_base


def truncated_tensor(n):
    return [[[int(i + j == k) for k in range(n)] for j in range(n)] for i in range(n)]


def encode(n, rank):
    return encode_base(n, rank, truncated_tensor(n))


def check_model(cnf, factors, model):
    return check_model_base(cnf, factors, model, truncated_tensor(len(factors[0][0])))


def now():
    return datetime.now(timezone.utc).isoformat()


def atomic_json(path, data):
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(json.dumps(data, indent=2) + "\n")
    temporary.replace(path)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--workers", type=int, default=20)
    parser.add_argument("--seconds", type=int, default=0,
                        help="0 means run until decisive result or STOP file")
    parser.add_argument("--dimension", type=int, default=6)
    parser.add_argument("--rank", type=int, default=13)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--scratch", type=Path, default=ROOT / ".work/agent1/T_6_2",
                        help="Separate controls and logs for an isolated calibration")
    parser.add_argument("--binary", type=Path, default=ROOT / ".work/agent1/live_cadical_reviewed")
    args = parser.parse_args()
    if not 1 <= args.workers <= 20 or args.seconds < 0:
        parser.error("workers must be 1..20, seconds >= 0")
    scratch = args.scratch
    scratch.mkdir(parents=True, exist_ok=True)
    packet_directory = scratch / "packets"
    packet_directory.mkdir(exist_ok=True)
    output = args.output or ROOT / "results/T_6_2/rank13"
    output.mkdir(parents=True, exist_ok=True)
    cnf, factors = encode(args.dimension, args.rank)
    dimacs = cnf.dimacs()
    (scratch / f"T{args.dimension}_rank{args.rank}.cnf").write_text(dimacs)
    started = time.monotonic()
    deadline = started + args.seconds if args.seconds else float("inf")
    state = {"started_utc": now(), "stopped_utc": None,
             "status": "RUNNING", "algebra": f"T_{args.dimension}_2", "tensor": "truncated", "dimension": args.dimension, "rank": args.rank,
             "workers": args.workers, "controller_pid": os.getpid(),
             "seconds_limit": args.seconds, "variables": cnf.variables,
             "clauses": len(cnf.clauses),
             "cnf_sha256": hashlib.sha256(dimacs.encode()).hexdigest(),
             "verification": "Inline CaDiCaL LRAT RAM checking enabled; no conclusion yet",
             "constraint_packets": [], "worker_states": {}}
    selector = selectors.DefaultSelector()
    workers = []
    logs = []
    buffers = {}
    stderr_hashes, stderr_sizes = {}, {}
    # Selecting separate CPUs bounds simultaneous solver execution to 20.
    cpus = sorted(os.sched_getaffinity(0))
    packet = (f"add 0 {cnf.variables} {len(cnf.clauses)} {3*args.dimension*args.rank}\n" +
              " ".join(map(str, range(1, 3*args.dimension*args.rank+1))) + "\n" +
              "".join(" ".join(map(str, c)) + " 0\n" for c in cnf.clauses))
    for seed in range(args.workers):
        process = subprocess.Popen(["taskset", "-c", str(cpus[seed % len(cpus)]),
                                    str(args.binary), str(seed)],
                                   stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                   stderr=subprocess.PIPE, bufsize=0)
        workers.append(process)
        log = (scratch / f"worker_{seed:02}.log").open("wb")
        logs.append(log)
        buffers[seed] = b""
        stderr_hashes[seed], stderr_sizes[seed] = hashlib.sha256(), 0
        selector.register(process.stdout, selectors.EVENT_READ, (seed, "stdout"))
        selector.register(process.stderr, selectors.EVENT_READ, (seed, "stderr"))
        process.stdin.write(packet.encode())
        state["worker_states"][str(seed)] = {"pid": process.pid, "cpu": cpus[seed % len(cpus)],
                                              "status": "LOADING", "epoch": 0}
    atomic_json(output / "status.json", state)
    next_status = time.monotonic()
    applied = set()
    epoch_inputs = {0: (cnf.variables, len(cnf.clauses))}
    interrupted = False
    try:
        while state["status"] == "RUNNING":
            current = time.monotonic()
            if current >= deadline or (scratch / "STOP").exists():
                state["status"] = "UNKNOWN_TIME_LIMIT" if current >= deadline else "UNKNOWN_STOPPED"
                break
            # Explicit duration steering while the controller remains alive.
            control = scratch / "control.json"
            if control.exists():
                settings = json.loads(control.read_text())
                duration = int(settings["seconds_limit"])
                deadline = started + duration if duration else float("inf")
                state["seconds_limit"] = duration
            for path in sorted(packet_directory.glob("*.json")):
                if path.name in applied:
                    continue
                addition = json.loads(path.read_text())
                # Packet preparation and review remain Agent1's responsibility.
                # Verify that its checked formalization artifacts actually exist.
                if addition.get("lean_verified") is not True:
                    continue
                if (addition.get("dimension"), addition.get("rank"), addition.get("tensor")) != (args.dimension, args.rank, "truncated"):
                    raise ValueError("packet targets another algebra or rank")
                artifacts = [ROOT / p for p in addition.get("lean_artifacts", [])]
                if not artifacts or not all(p.is_file() for p in artifacts):
                    raise ValueError("packet lacks verified Lean artifacts")
                maximum = int(addition["variables"])
                clauses = addition["clauses"]
                if maximum < cnf.variables:
                    raise ValueError("packet reduces maximum variable")
                if any(any(not isinstance(lit, int) or not lit or abs(lit) > maximum
                           for lit in clause) for clause in clauses):
                    raise ValueError("packet has invalid literals")
                epoch = len(applied) + 1
                update = (f"add {epoch} {maximum} {len(clauses)} 0\n" +
                          "".join(" ".join(map(str, c)) + " 0\n" for c in clauses))
                for process in workers:
                    if process.poll() is None:
                        process.stdin.write(update.encode())
                cnf.variables = maximum
                cnf.clauses.extend(clauses)
                epoch_inputs[epoch] = (maximum, len(cnf.clauses))
                state["variables"] = maximum
                state["clauses"] = len(cnf.clauses)
                state["constraint_packets"].append({"file": path.name,
                    "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                    "lean_artifacts": addition["lean_artifacts"], "epoch": epoch,
                    "clauses": len(clauses), "added_utc": now()})
                applied.add(path.name)
            for key, _ in selector.select(timeout=1):
                seed, channel = key.data
                process = workers[seed]
                chunk = os.read(key.fileobj.fileno(), 1048576)
                if channel == "stderr":
                    # A failed internal proof-check diagnostic can include
                    # derived clause literals. Consume it in RAM; retain only
                    # a digest/size, never raw diagnostic or proof bytes.
                    stderr_hashes[seed].update(chunk)
                    stderr_sizes[seed] += len(chunk)
                    state["worker_states"][str(seed)].update(
                        stderr_bytes=stderr_sizes[seed],
                        stderr_sha256=stderr_hashes[seed].hexdigest())
                    if not chunk:
                        selector.unregister(key.fileobj)
                    continue
                if not chunk:
                    selector.unregister(key.fileobj)
                    exitcode = process.poll()
                    state["worker_states"][str(seed)]["exitcode"] = exitcode
                    if state["worker_states"][str(seed)]["status"] not in ("SAT", "UNSAT"):
                        state["worker_states"][str(seed)]["status"] = "ERROR_EXIT"
                    continue
                logs[seed].write(chunk)
                logs[seed].flush()
                buffers[seed] += chunk
                while b"\n" in buffers[seed]:
                    line, buffers[seed] = buffers[seed].split(b"\n", 1)
                    words = line.decode().split()
                    if not words:
                        continue
                    entry = state["worker_states"][str(seed)]
                    if words[0] == "added":
                        entry["epoch"] = int(words[1])
                        entry["status"] = "RUNNING"
                        process.stdin.write(b"run 30\n")
                    elif words[0] == "result":
                        result = int(words[1])
                        entry.update(epoch=int(words[2]), conflicts=int(words[3]),
                                     decisions=int(words[4]), redundant=int(words[5]),
                                     updated_utc=now())
                        if result == 0:
                            # Queued input must be processed before another run.
                            # add commands receive their own run from their ack.
                            if entry["epoch"] == len(applied):
                                process.stdin.write(b"run 30\n")
                        else:
                            entry["status"] = "SAT" if result == 10 else "UNSAT"
                            entry["result"] = result
                    elif words[0] == "v":
                        model = [int(word) for word in words[1:] if word != "0"]
                        # A solver can finish an older epoch while a newer
                        # packet is being delivered. Check its actual inputs;
                        # the independent tensor check still establishes SAT
                        # for the original rank problem in either case.
                        model_variables, model_clauses = epoch_inputs[entry["epoch"]]
                        from encode import CNF
                        model_cnf = CNF()
                        model_cnf.variables = model_variables
                        model_cnf.clauses = cnf.clauses[:model_clauses]
                        witness = check_model(model_cnf, factors, model)
                        atomic_json(output / "witness.json", witness)
                        entry["independent_sat_verification"] = witness["verification"]
                    elif words[0] == "verification":
                        if entry.get("result") == 10 and "independent_sat_verification" in entry:
                            state["status"] = "SAT_VERIFIED"
                            state["verification"] = "All CNF clauses, tensor coefficients, and input pairs independently checked"
                        elif entry.get("result") == 20 and words[1] == "UNSAT_LRAT_RAM_CHECKED":
                            state["status"] = "UNSAT_VERIFIED"
                            state["verification"] = "CaDiCaL inline LRAT checker accepted global empty clause in RAM"
                        else:
                            raise ValueError("unverified solver conclusion")
                        state["decisive_worker"] = seed
                        state["decisive_epoch"] = entry["epoch"]
                        state["decisive_variables"], state["decisive_clauses"] = epoch_inputs[entry["epoch"]]
            if not selector.get_map() and state["status"] == "RUNNING":
                state["status"] = "ERROR_ALL_WORKERS_EXITED"
            if current >= next_status:
                state["elapsed_seconds"] = round(current - started, 3)
                state["updated_utc"] = now()
                atomic_json(output / "status.json", state)
                print(json.dumps({k: state[k] for k in ["status", "elapsed_seconds", "variables", "clauses"]}), flush=True)
                next_status = current + 30
    except KeyboardInterrupt:
        interrupted = True
        state["status"] = "UNKNOWN_INTERRUPTED"
    except Exception as error:
        state["status"] = "ERROR"
        state["error"] = f"{type(error).__name__}: {error}"
        raise
    finally:
        for process in workers:
            if process.poll() is None:
                try:
                    process.stdin.write(b"quit\n")
                except (BrokenPipeError, OSError):
                    pass
        for process in workers:
            try:
                process.wait(timeout=15)
            except subprocess.TimeoutExpired:
                process.terminate()
                try:
                    process.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait()
        for seed, log in enumerate(logs):
            while True:
                chunk = workers[seed].stderr.read(1048576)
                if not chunk:
                    break
                stderr_hashes[seed].update(chunk)
                stderr_sizes[seed] += len(chunk)
            log.close()
            state["worker_states"][str(seed)]["exitcode"] = workers[seed].returncode
            state["worker_states"][str(seed)].update(stderr_bytes=stderr_sizes[seed],
                                                   stderr_sha256=stderr_hashes[seed].hexdigest())
        state["stopped_utc"] = now()
        state["elapsed_seconds"] = round(time.monotonic() - started, 3)
        atomic_json(output / "status.json", state)
    return 130 if interrupted else 0


if __name__ == "__main__":
    raise SystemExit(main())
