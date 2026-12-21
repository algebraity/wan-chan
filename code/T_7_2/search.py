#!/usr/bin/env python3
"""At most 20 single-thread CaDiCaL workers, persistent across epochs.

Proof checking is inline in each worker; the only stored outputs are ordinary
logs, status, and (if SAT) a witness. Clause packets can be added in place via
.work/agent1/T_7_2/packets/NNNN.json, after Lean approval recorded in the packet.
"""
import argparse
import hashlib
import json
import os
import resource
import re
from pathlib import Path
import selectors
import subprocess
import sys
import time
from datetime import datetime, timezone

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
from encode import CNF, encode, check_model

STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def baseline_approval(rank):
    """Require the reviewed actual quotient and exact numeric emitter binding."""
    audit_name = f"results/T_7_2/rank{rank}/base_formal_verification.json"
    audit = json.loads((ROOT / audit_name).read_text())
    if audit.get("status") != "CHECKED":
        raise ValueError("baseline lacks completed formal checking")
    checks = {c["source"]: c for c in audit.get("checks", [])}
    sources = sorted(source for source in checks
                     if source.startswith("lean/T_7_2/encoding_semantics/"))
    required = {f"lean/T_7_2/encoding_semantics/{n}.lean" for n in
                ["Quotient", "LinearForms", "ActualForms", "ZeroPadding", "Complete"]}
    if not required <= set(sources):
        raise ValueError("baseline mathematical interface is incomplete")
    for source in sources:
        row = checks.get(source, {})
        if (row.get("exitcode") != 0 or row.get("source_unchanged_during_check") is not True
                or row.get("source_sha256") != hashlib.sha256((ROOT / source).read_bytes()).hexdigest()):
            raise ValueError(f"baseline source lacks unchanged accepted compilation: {source}")
        obj = Path(row["command"][row["command"].index("-o") + 1])
        if not obj.is_absolute():
            obj = ROOT / obj
        if (not obj.is_file() or obj.is_symlink()
                or hashlib.sha256(obj.read_bytes()).hexdigest() != row.get("olean_sha256")):
            raise ValueError(f"baseline accepted object changed: {source}")
        output = row.get("stdout", "") + row.get("stderr", "")
        axes = {x.strip() for group in re.findall(r"depends on axioms:\s*\[([^]]*)\]", output)
                for x in group.split(",") if x.strip()}
        if axes - STANDARD or re.search(r"sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler|declaration uses .sorry.", output):
            raise ValueError(f"baseline has an unaccepted axiom or admission: {source}")
    artifacts = sources + ["lean/T_7_2/encoding_semantics/semantics.md",
        "lean/T_7_2/encoding_semantics/verification.json", audit_name,
        f"lean/T_7_2/encoding_semantics/emitter_audit_rank_{rank}.json"]
    approval = json.loads((ROOT / artifacts[1 + len(sources)]).read_text())
    if approval.get("status") != "CHECKED":
        raise ValueError("baseline lacks the formalization approval")
    emitter = json.loads((ROOT / artifacts[-1]).read_text())
    cnf, _ = encode(7, rank)
    if (emitter.get("status") != "PASS" or emitter.get("tensor_dimensions") != [7, 7, 7]
            or emitter.get("rank") != rank or emitter.get("baseline_sorting_or_nonzero_clauses") is not False
            or emitter.get("cnf_sha256") != hashlib.sha256(cnf.dimacs().encode()).hexdigest()):
        raise ValueError("baseline numeric emitter audit does not match this unrestricted target")
    for source, expected in emitter["sources_sha256"].items():
        if hashlib.sha256((ROOT / source).read_bytes()).hexdigest() != expected:
            raise ValueError(f"baseline emitter binding changed: {source}")
    if not set(sources) <= set(emitter["sources_sha256"]):
        raise ValueError("numeric binding omits mathematical baseline sources")
    independent_name = "proofs/T_7_2/encoding_semantics/agent4_baseline_binding.json"
    independent = json.loads((ROOT / independent_name).read_text())
    if (independent.get("status") != "INDEPENDENT_T7_BASELINE_FORMAL_AND_EXECUTABLE_BINDING_PASSED"
            or independent.get("ordinary_formula_term_bound") != rank
            or independent.get("variables") != cnf.variables
            or independent.get("clauses") != len(cnf.clauses)):
        raise ValueError("baseline lacks its exact independent formal/literal binding")
    for source, expected in independent["artifact_sha256"].items():
        if hashlib.sha256((ROOT / source).read_bytes()).hexdigest() != expected:
            raise ValueError(f"independent baseline evidence changed: {source}")
    artifacts += [independent_name, "proofs/T_7_2/encoding_semantics/agent4_baseline_review.md"]
    return {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in artifacts}


def write_all(stream, contents):
    remaining = memoryview(contents)
    while remaining:
        count = stream.write(remaining)
        if not count:
            raise BrokenPipeError("solver input closed")
        remaining = remaining[count:]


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
    parser.add_argument("--dimension", type=int, default=7)
    parser.add_argument("--rank", type=int, default=17)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--scratch", type=Path, default=ROOT / ".work/agent1/T_7_2",
                        help="Separate controls and logs for an isolated calibration")
    parser.add_argument("--binary", type=Path, default=ROOT / ".work/agent1/T_7_2/live_cadical")
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    if not 1 <= args.workers <= 20 or args.seconds < 0:
        parser.error("workers must be 1..20, seconds >= 0")
    if args.dimension != 7 or args.rank != 17:
        parser.error("the currently accepted ordinary baseline is T_7(2) with seventeen slots")
    approval = baseline_approval(args.rank)
    scratch = args.scratch.resolve()
    if not scratch.is_relative_to(ROOT / ".work"):
        parser.error("controls, logs and original inputs belong under .work")
    scratch.mkdir(parents=True, exist_ok=True)
    packet_directory = scratch / "packets"
    packet_directory.mkdir(exist_ok=True)
    output = (args.output or scratch / f"rank{args.rank}").resolve()
    if not output.is_relative_to(ROOT / ".work"):
        parser.error("raw status and operational details belong under .work")
    output.mkdir(parents=True, exist_ok=True)
    if (output / "status.json").exists() or any(scratch.glob("worker_*.log")):
        parser.error("choose new output/scratch directories to preserve prior process evidence")
    cnf, factors = encode(args.dimension, args.rank)
    dimacs = cnf.dimacs()
    (scratch / f"T{args.dimension}_q2_rank{args.rank}.cnf").write_text(dimacs)
    started = time.monotonic()
    deadline = started + args.seconds if args.seconds else float("inf")
    state = {"started_utc": now(), "stopped_utc": None,
             "status": "RUNNING", "algebra": f"T_{args.dimension}_2", "tensor": "truncated", "field": 2,
             "dimension": args.dimension, "output_dimension": args.dimension,
             "tensor_dimensions": [args.dimension,args.dimension,args.dimension], "rank": args.rank,
             "workers": args.workers, "controller_pid": os.getpid(),
             "seconds_limit": args.seconds, "variables": cnf.variables,
             "clauses": len(cnf.clauses),
             "cnf_sha256": hashlib.sha256(dimacs.encode()).hexdigest(),
             "verification": "Inline CaDiCaL LRAT RAM checking enabled; no conclusion yet",
             "constraint_packets": [], "worker_states": {}}
    state["primary_variables"] = cnf.primary_variables
    state["solver_binary_sha256"] = hashlib.sha256(args.binary.read_bytes()).hexdigest()
    state["baseline_artifact_sha256"] = approval
    state["implementation_sha256"] = {
        p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in
        ["code/T_7_2/search.py", "code/T_7_2/encode.py",
         "code/T_7_2/audit_encoding.py", "code/C_6_2/encode.py", "code/C_6_2/live_cadical.cpp"]}
    selector = selectors.DefaultSelector()
    workers = []
    logs = []
    buffers = {}
    stderr_hashes, stderr_sizes = {}, {}
    # Selecting separate CPUs bounds simultaneous solver execution to 20.
    cpus = sorted(os.sched_getaffinity(0))
    packet = (f"add 0 {cnf.variables} {len(cnf.clauses)} {cnf.primary_variables}\n" +
              " ".join(map(str, range(1, cnf.primary_variables+1))) + "\n" +
              "".join(" ".join(map(str, c)) + " 0\n" for c in cnf.clauses))
    atomic_json(output / "status.json", state)
    next_status = time.monotonic()
    applied = set()
    epoch_inputs = {0: (cnf.variables, len(cnf.clauses))}
    interrupted = False
    pending_epoch = {}
    try:
        for seed in range(args.workers):
            process = subprocess.Popen(["taskset", "-c", str(cpus[seed % len(cpus)]),
                                        str(args.binary), str(seed)],
                                       stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                       stderr=subprocess.PIPE, bufsize=0)
            workers.append(process)
            log = (scratch / f"worker_{seed:02}.log").open("wb")
            logs.append(log)
            buffers[seed] = b""
            pending_epoch[seed] = 0
            stderr_hashes[seed], stderr_sizes[seed] = hashlib.sha256(), 0
            selector.register(process.stdout, selectors.EVENT_READ, (seed, "stdout"))
            selector.register(process.stderr, selectors.EVENT_READ, (seed, "stderr"))
            state["worker_states"][str(seed)] = {"pid": process.pid, "cpu": cpus[seed % len(cpus)],
                                                  "status": "LOADING", "epoch": 0}
            atomic_json(output / "status.json", state)
            write_all(process.stdin, packet.encode())
        atomic_json(output / "status.json", state)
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
            # At most one unacknowledged addition per worker. Loading and
            # previous-epoch acknowledgments must finish before another add.
            live = [seed for seed in range(len(workers)) if workers[seed].poll() is None]
            ready = bool(live) and all(pending_epoch[seed] is None and
                        state["worker_states"][str(seed)]["epoch"] == len(applied)
                        for seed in live)
            for path in (sorted(packet_directory.glob("*.json")) if ready else []):
                if path.name in applied:
                    continue
                if path.name.split("_", 1)[0] != f"{len(applied)+1:04}":
                    continue
                addition = json.loads(path.read_text())
                # Packet preparation and review remain Agent1's responsibility.
                # Verify that its checked formalization artifacts actually exist.
                if addition.get("lean_verified") is not True:
                    continue
                if (addition.get("dimension"), addition.get("rank"), addition.get("tensor")) != (args.dimension, args.rank, "truncated"):
                    raise ValueError("packet targets another algebra or rank")
                if addition.get("field") != 2 or addition.get("output_dimension") != args.dimension:
                    raise ValueError("packet targets another field or output space")
                if addition.get("input_variables") != cnf.variables:
                    raise ValueError("packet starts at another variable allocation")
                artifacts = [ROOT / p for p in addition.get("lean_artifacts", [])]
                if not artifacts or not all(p.is_file() for p in artifacts):
                    raise ValueError("packet lacks verified Lean artifacts")
                hashes = addition.get("lean_artifact_sha256", {})
                if any(hashes.get(str(p.relative_to(ROOT))) != hashlib.sha256(p.read_bytes()).hexdigest()
                       for p in artifacts):
                    raise ValueError("packet artifact changed after approval")
                maximum = int(addition["variables"])
                clauses = addition["clauses"]
                if maximum < cnf.variables:
                    raise ValueError("packet reduces maximum variable")
                if any(any(type(lit) is not int or not lit or abs(lit) > maximum
                           for lit in clause) for clause in clauses):
                    raise ValueError("packet has invalid literals")
                epoch = len(applied) + 1
                update = (f"add {epoch} {maximum} {len(clauses)} 0\n" +
                          "".join(" ".join(map(str, c)) + " 0\n" for c in clauses))
                for seed, process in enumerate(workers):
                    if process.poll() is None:
                        pending_epoch[seed] = epoch
                        write_all(process.stdin, update.encode())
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
                break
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
                        acknowledged = int(words[1])
                        if pending_epoch[seed] != acknowledged:
                            raise ValueError("unexpected worker addition acknowledgment")
                        entry["epoch"] = acknowledged
                        pending_epoch[seed] = None
                        entry["status"] = "RUNNING"
                        write_all(process.stdin, b"run 30\n")
                    elif words[0] == "result":
                        result = int(words[1])
                        entry.update(epoch=int(words[2]), conflicts=int(words[3]),
                                     decisions=int(words[4]), redundant=int(words[5]),
                                     updated_utc=now())
                        if result == 0:
                            # Queued input must be processed before another run.
                            # add commands receive their own run from their ack.
                            if entry["epoch"] == len(applied) and pending_epoch[seed] is None:
                                write_all(process.stdin, b"run 30\n")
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
                        model_cnf = CNF()
                        model_cnf.variables = model_variables
                        model_cnf.clauses = cnf.clauses[:model_clauses]
                        witness = check_model(model_cnf, factors, model)
                        atomic_json(output / "witness.json", witness)
                        entry["independent_sat_verification"] = witness["verification"]
                    elif words[0] == "verification":
                        if entry.get("result") == 10 and "independent_sat_verification" in entry:
                            state["status"] = "SAT_VERIFIED"
                            state["verification"] = "All binary CNF clauses, truncated tensor coefficients, and all ordered inputs independently checked"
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
