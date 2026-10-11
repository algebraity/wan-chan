#!/usr/bin/env python3
"""Publish P6/r14 search statistics without any clausal proof events."""
import argparse
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]


def atomic(path, contents):
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(contents)
    temporary.replace(path)


def record(state, destination):
    if (state.get("algebra"), state.get("tensor"), state.get("field"),
        state.get("dimension"), state.get("output_dimension"), state.get("rank")) != (
        "P_6_3", "full_polynomial", 3, 6, 11, 14):
        raise ValueError("status is not the reviewed ordinary full-polynomial target")
    destination.mkdir(parents=True, exist_ok=True)
    atomic(destination / "status.json", json.dumps(state, indent=2) + "\n")
    conclusion = {
        "RUNNING": "No SAT or UNSAT conclusion. The search continues without a time limit.",
        "SAT_VERIFIED": "An ordinary formula with fourteen slots passed independent clause, coefficient and product checks. Formalizing that witness and an independent lower bound remains necessary for exact-rank certification.",
        "UNSAT_VERIFIED": "The fourteen-slot CNF was refuted by CaDiCaL's inline RAM checker. See the independent replay and final certification records for the completed verification.",
        "UNKNOWN_PROCESS_DISAPPEARED": "The recorded controller and all workers are absent. No terminal SAT/UNSAT event was retained; the exact stop time is unknown. The completed rank certification is recorded separately."
    }.get(state["status"], "No verified rank conclusion follows from this state.")
    conflicts = sum(w.get("conflicts", 0) for w in state["worker_states"].values())
    stop = state['stopped_utc'] or ('not stopped' if state['status'] == 'RUNNING'
                                  else 'unknown; no terminal timestamp retained')
    observation = state.get('process_observation')
    observation_text = (f"\n- Controller/worker absence observed UTC: {observation['observed_utc']}."
                        if observation else '')
    packets = "\n".join(
        f"- Epoch {p['epoch']}: {p['file']}, {p['clauses']} clauses, added {p['added_utc']}; "
        f"SHA-256 `{p['sha256']}`. " + " ".join(
            f"[Formal artifact](../../../{a})" for a in p["lean_artifacts"])
        for p in state["constraint_packets"]) or "No packets applied."
    text = f"""# WAN-CHAN: P_6(3), ordinary rank14 search

**Status: {state['status']}.** {conclusion}

The target is full ordinary polynomial multiplication over F3: degree less
than six inputs produce degree less than eleven outputs. The tensor has
dimensions6×6×11 and coefficient1 exactly when the ordinary integer equality
i+j=k holds. Every degree through ten is retained. The two input families
are independently arbitrary; the fourteen triples may be zero or repeated.
Zero-padding makes this an ordinary rank-at-most-fourteen decision problem.

- Started UTC: {state['started_utc']}.
- Stopped UTC: {stop}.{observation_text}
- Latest update UTC: {state.get('updated_utc', state['started_utc'])}.
- Time limit: {state['seconds_limit']} (zero means unlimited).
- Workers: {state['workers']} single-thread CaDiCaL workers, with inline checking on the same threads.
- Current variables: {state['variables']}; clauses: {state['clauses']}.
- Baseline variables:34,554; clauses:147,232; primary indicators:966.
- Baseline CNF SHA-256: `{state['cnf_sha256']}`.
- Last recorded cumulative conflicts: {conflicts:,}.
- Verification state: {state['verification']}.

The [controller](../../../code/P_6_3/search.py) retains each portfolio's same
workers across packets. Controls, original input clauses and ordinary
worker statistics remain in `.work/agent1/P_6_3`. Derived clausal proof bytes
and raw failed-checker diagnostics are consumed in RAM and never stored.
Only the recorded portfolio PIDs are owned by this research run.

## Formal baseline and applied constraints

The [complete semantics](../../../lean/P_6_3/encoding_semantics/semantics.md)
and [root compilation audit](../rank14/base_complete_formal_verification.json) establish
both directions between an arbitrary ordinary rank≤14 formula and the full
ternary circuit. The [emitter audit](../../../code/P_6_3/audit_encoding.py)
checks every ordered clause, gate and fresh variable against that circuit.
The status binds the baseline sources, audit records, controller, encoder and
solver binary with SHA-256 hashes.

{packets}

Every additional packet requires its own analytic proof, Lean verification,
semantic explanation and Agent1 review. Artifact approval flags alone are
insufficient. The Boolean clauses and the existence of a new complete circuit
model must match the mathematics, including any previous normalizations.

The [fifteen-term construction](../../../proofs/P_6_3/rank_15_upper_bound/proof.md),
its [Lean proof](../../../lean/P_6_3/rank_15_upper_bound/semantics.md), and the
[upper-bound record](../rank_15_upper_bound/result.md) establish rank≤15.
The [literature interval](../published_interval/result.md) is14–15, but an
outside lower-bound assertion is not a trusted premise in this pipeline.
Candidate analytic results awaiting complete Lean approval are not applied.

SAT witnesses are independently checked against every CNF clause, all396
tensor coefficients and all531,441 ordered input pairs. UNSAT conclusions
require a separate RAM-only RUP replay in addition to inline CaDiCaL checking.
The [completed exact-rank record](../SUMMARY.md) gives the final mathematical
conclusion, the separate terminal CDCL certificate and verification boundaries.
Lean proves the mathematical and Boolean interfaces; executable variable
numbering, compilers, solver and independent checker are separately reviewed
implementation boundaries. A final summary will identify precisely which
parts have Lean proof terms and which use external checked certificates.

The preceding targets are separately certified in the
[C_6_2 summary](../../C_6_2/SUMMARY.md) and
[T_6_2 summary](../../T_6_2/SUMMARY.md). Agents do not
commit or push.
"""
    atomic(destination / "result.md", text)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--source", type=Path,
                   default=ROOT / ".work/agent1/P_6_3/rank14/status.json")
    p.add_argument("--destination", type=Path,
                   default=ROOT / "results/P_6_3/rank14")
    p.add_argument("--once", action="store_true")
    args = p.parse_args()
    while True:
        state = json.loads(args.source.read_text())
        record(state, args.destination)
        if args.once or state["status"] != "RUNNING":
            break
        time.sleep(10)
