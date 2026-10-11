#!/usr/bin/env python3
"""Reproduce a SAT/UNSAT calculation without writing a clausal proof.

Regenerates the unrestricted CNF, runs one seeded worker, and independently
checks SAT witnesses. UNSAT is checked by the inline LRAT checker; no proof
data is retained. A published run using additional constraints also needs
its explicitly approved packet generator; never silently omit those packets.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
from encode import encode, check_model

ROOT = Path(__file__).resolve().parents[2]


def run(n, rank, seed, seconds, fixed_terms=None, tensor=None, extra_packet=None):
    cnf, factors = encode(n, rank, tensor)
    if extra_packet:
        cnf.variables = extra_packet["variables"]
        cnf.clauses.extend(extra_packet["clauses"])
    if fixed_terms is not None:
        if len(fixed_terms) != rank:
            raise ValueError("fixed witness has wrong length")
        for t, term in enumerate(fixed_terms):
            for f, mask in enumerate(term):
                for i in range(n):
                    var = factors[f][t][i]
                    cnf.add(var if (mask >> i) & 1 else -var)
    payload = (f"add 0 {cnf.variables} {len(cnf.clauses)} 0\n" +
               "".join(" ".join(map(str, c)) + " 0\n" for c in cnf.clauses))
    process = subprocess.Popen([str(ROOT / ".work/agent1/live_cadical"), str(seed)],
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                               stderr=subprocess.PIPE, text=True, bufsize=1)
    result, verification, witness = None, None, None
    try:
        process.stdin.write(payload)
        process.stdin.flush()
        for line in process.stdout:
            words = line.split()
            if not words:
                continue
            if words[0] == "added":
                process.stdin.write(f"run {seconds}\n")
                process.stdin.flush()
            elif words[0] == "result":
                result = int(words[1])
                if result == 0:
                    process.stdin.write("quit\n")
                    process.stdin.flush()
            elif words[0] == "v":
                witness = check_model(cnf, factors,
                                      [int(x) for x in words[1:] if x != "0"], tensor)
            elif words[0] == "verification":
                verification = words[1]
        process.wait(timeout=15)
        stderr = process.stderr.read()
        if result is None or process.returncode not in (0, 10, 20):
            raise RuntimeError(f"worker failed: exit={process.returncode}; "
                               f"stderr_bytes={len(stderr.encode())}; "
                               f"stderr_sha256={hashlib.sha256(stderr.encode()).hexdigest()}")
        if result == 20 and verification != "UNSAT_LRAT_RAM_CHECKED":
            raise RuntimeError("UNSAT without checked global empty clause")
        if result == 10 and (witness is None or verification != "SAT_MODEL_INTERNAL_CHECKED"):
            raise RuntimeError("SAT without independently checked witness")
        return {"result": result, "verification": verification,
                "variables": cnf.variables, "clauses": len(cnf.clauses),
                "witness": witness}
    finally:
        if process.poll() is None:
            process.terminate()
            process.wait(timeout=15)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--dimension", type=int, default=6)
    parser.add_argument("--rank", type=int, default=11)
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--seconds", type=int, default=3600)
    parser.add_argument("--witness", type=Path)
    parser.add_argument("--sorting", action="store_true")
    args = parser.parse_args()
    terms = None
    if args.witness:
        document = json.loads(args.witness.read_text())
        terms = document.get("summands")
        if terms is None:
            terms = [[t["alpha"], t["beta"], t["gamma"]] for t in document["terms"]]
    extra = None
    if args.sorting:
        from constraints import sorting_packet
        if args.dimension != 6 or args.rank != 11:
            parser.error("reviewed sorting packet targets dimension6/rank11")
        extra = sorting_packet()
    print(json.dumps(run(args.dimension, args.rank, args.seed, args.seconds, terms,
                         extra_packet=extra), indent=2))
