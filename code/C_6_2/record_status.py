#!/usr/bin/env python3
"""Maintain the mandatory Markdown search record from atomic status JSON."""
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]
DIRECTORY = ROOT / "results/C_6_2/rank11"


def record(state):
    workers = state["worker_states"]
    conflicts = sum(w.get("conflicts", 0) for w in workers.values())
    decisions = sum(w.get("decisions", 0) for w in workers.values())
    packets = state["constraint_packets"]
    status = state["status"]
    decisive = state.get("decisive_worker")
    decisive_text = ""
    if decisive is not None:
        worker = workers[str(decisive)]
        decisive_text = (f"- Decisive worker: {decisive}; PID {worker['pid']}; "
                         f"epoch {worker['epoch']}; solver exit code {worker.get('exitcode')}.\n")
    audit_links = []
    for name, label in (("formal_verification.json", "Base formalization audit"),
                        ("base_artifact_verification.json", "Fresh base source/artifact audit"),
                        ("constraint_formal_verification.json", "Additional constraint audit"),
                        ("final_formal_verification.json", "Final lower-bound audit")):
        path = DIRECTORY / name
        if path.is_file() and json.loads(path.read_text()).get("status") == "CHECKED":
            audit_links.append(f"[{label}]({name})")
    audits = "; ".join(audit_links) or "No independently repeated compilation audit recorded yet."
    independent = DIRECTORY / "independent_replay.json"
    if independent.is_file() and json.loads(independent.read_text()).get("status") == "UNSAT_INDEPENDENT_RUP_RAM_CHECKED":
        independent_text = "A fresh replay also passed the independent forward-RUP checker, which links no CaDiCaL code. See [replay verification](independent_replay.json)."
    else:
        independent_text = "The independent forward-RUP checker passed [calibration](ram_checker_calibration.json); a decisive replay is not recorded yet."
    if status == "SAT_VERIFIED":
        conclusion = "A rank-at-most-11 decomposition was found and independently checked."
    elif status == "UNSAT_VERIFIED":
        conclusion = "The strengthened rank-at-most-11 CNF was refuted with a checked RAM LRAT proof; all added constraints are Lean-verified necessary conditions."
    elif status == "RUNNING":
        conclusion = "No SAT or UNSAT conclusion yet. The search continues until a verified answer."
    else:
        conclusion = "The run has no verified rank conclusion. This status is not an UNSAT proof."
    if status == "UNSAT_VERIFIED" and any(p["file"] == "0004_cardinality.json" for p in packets):
        conclusion += " The Lean-verified lower-bound chain and explicit rank-12 upper witness establish ordinary rank exactly 12."
    descriptions = "\n".join(
        f"- Epoch {p['epoch']}: {p['file']}, {p['clauses']} additional clauses, "
        f"added {p['added_utc']}. Packet SHA-256 `{p['sha256']}`. "
        + " ".join(f"[Formalization]({('../../../' + a)})" for a in p['lean_artifacts'])
        for p in packets) or "No additional constraint packets have been applied."
    text = f"""# WAN-CHAN: C_6(2), ordinary rank 11 search

WAN-CHAN is supported by the larger TANUKI-CD research program.

**Status: {status}.** {conclusion}

## Run and resources

- Search started (UTC): {state['started_utc']}.
- Search stopped (UTC): {state['stopped_utc'] or 'not stopped'}.
- Recorded elapsed wall time: {state.get('elapsed_seconds', 0):.3f} seconds.
- Time limit: {'none; continue until SAT or verified UNSAT' if state['seconds_limit'] == 0 else str(state['seconds_limit']) + ' seconds'}.
- {state['workers']} single-thread CaDiCaL workers, seeds 0–{state['workers']-1}, separate CPU affinities. The inline proof checkers use the same threads.
- CaDiCaL 3.0.1, local source commit `c60730422e758ef1cebe7aeddf2dda31c996bf04`.
- Machine: Dell PowerEdge T440, Intel Xeon Gold 6148, two sockets; this project uses at most 20 solver threads.
- Current input variables: {state['variables']}; current input clauses: {state['clauses']}.
{decisive_text}\
- Base CNF: 4,914 variables, 16,524 clauses; SHA-256 `{state['cnf_sha256']}`.
- Last recorded cumulative conflicts across workers: {conflicts:,}; decisions: {decisions:,}.

The complete changing worker statistics, PIDs, epochs and verification status
are in [status.json](status.json). Counts include each worker's entire persistent
search, not an independent partition of the problem. Logs and generated CNF
are scratch artifacts in `.work/agent1`; they contain no clausal proof data.

## Problem and verification

The target is multiplication in F₂[x]/(x⁶−1), in the basis 1,x,…,x⁵.
The tensor coefficient T[i,j,k] is one precisely when k=(i+j) mod 6.
The model uses eleven independently chosen triples of six-bit factors;
it imposes no equality between the two input factors. Zero and repeated
summands are allowed in the base model. Consequently the decision problem
is ordinary tensor rank at most 11.

There are 198 primary Boolean variables. Auxiliary gates encode each
triple product and the XOR of its eleven contributions. The source is
[encode.py](../../../code/C_6_2/encode.py). The solver and its RAM LRAT
checking are in [live_cadical.cpp](../../../code/C_6_2/live_cadical.cpp).
Every worker enables `check=1, checkproof=2` before its first input clause;
all learned proof steps go directly to CaDiCaL's in-memory LRAT checker.
An UNSAT conclusion additionally calls `conclude()` to check the global
empty clause. This checker is part of CaDiCaL, not an independent Lean
verification of the solver executable. No proof bytes are stored on disk.
SAT models are checked against every generated clause, all 216 tensor
coefficients, and all 4,096 ordered input pairs by a separate Python checker.

Current verification state: **{state['verification']}**.
{independent_text}

Independent source-hashed Lean compilations: {audits}.

See [gate and tensor semantics](../../../lean/C_6_2/encoding_semantics/semantics.md)
for the exact scope of Lean verification and its remaining implementation
trust boundary. No timeout, running status or partial proof certifies rank 12.

## Calibration and supporting evidence

Before production search, C₂(2) at rank 2 returned RAM-verified UNSAT;
C₂(2) at rank 3 returned SAT and passed exhaustive multiplication checks.
The explicit C₆(2) rank-12 construction passed all 216 coefficients and all
4,096 products. A fixed-witness rank-12 CNF then returned independently
verified SAT (5,400 variables and 18,360 clauses, including 216 fixed
primary literals); one production worker was briefly paused to keep the
total number of active CaDiCaL threads at 20. This is a positive calibration
and does not rule out rank 11.

The reviewed prior published interval is 11–12, corroborated by Wang's author preprint (2026),
Appendix A Table 5. The older 2012 upper construction is symmetric;
its availability gives an ordinary upper bound without imposing symmetry
on the search. See [current literature](../../../references/C_6_2/wang_2026/notes.md)
and [2012 upper-bound source](../../../references/C_6_2/barbulescu_detrey_estibals_zimmermann_2012/notes.md).
The explicit local construction is in
[proofs/C_6_2/rank_12_upper_bound](../../../proofs/C_6_2/rank_12_upper_bound/proof.md)
and [its Lean formalization](../../../lean/C_6_2/rank_12_upper_bound/Witness.lean).

## Incremental constraints

{descriptions}

Each packet is added to the existing instances, retaining solver PIDs
and learned clauses. Its generator is retained in
[constraints.py](../../../code/C_6_2/constraints.py), and its mathematical
use is allowed only after Agent 3 checks the corresponding Lean files
and writes their semantic explanation. A packet's approval metadata alone
is not a proof; Agent 1 must inspect the actual checked artifacts and
the implementation before publishing the packet.

The support-count packet, when present in the list, is generated by
[cardinality.py](../../../code/C_6_2/cardinality.py); it requires its own
verified analytic lower-bound chain before publication.

## Reproduce and next problem

Run `bash code/C_6_2/build.sh` with `CADICAL_DIR` pointing to a matching
CaDiCaL source/build directory. [verify_run.py](../../../code/C_6_2/verify_run.py)
can regenerate and check a solver calculation entirely in RAM;
[search.py](../../../code/C_6_2/search.py) manages the persistent 20-worker
portfolio. Approved packet generators and all semantic proof artifacts
are required when reproducing a strengthened problem.

To regenerate the exact recorded packet bytes in separate scratch storage,
run `python3 code/C_6_2/reproduce_constraints.py`. Their hashes must match
the retained manifest. For an independent proof replay, build with
`bash code/C_6_2/build_replay.sh` and run
`python3 code/C_6_2/stream_verify.py --packets .work/agent1/reproduced_packets`.
The replay uses two threads, so it should be run after the portfolio stops
or with enough solver slots available. Proof events travel through an
anonymous pipe; authentic original clauses are held in a sealed RAM file.

After a decisive rank-11 result is fully documented and verified under
[PROCESS.md](../../../PROCESS.md), proceed to F₂[x]/(x⁶), following
[ALGEBRAS.md](../../../ALGEBRAS.md). No commit or push is performed by agents.
"""
    path = DIRECTORY / "result.md"
    temporary = path.with_suffix(".md.tmp")
    temporary.write_text(text)
    temporary.replace(path)


if __name__ == "__main__":
    while True:
        state = json.loads((DIRECTORY / "status.json").read_text())
        record(state)
        if state["status"] != "RUNNING":
            break
        time.sleep(10)
