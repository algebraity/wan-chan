#!/usr/bin/env python3
"""Publish statistics and result state, never clausal proof events."""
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
    if (state.get("tensor"), state["dimension"], state["rank"]) != ("truncated", 6, 13):
        raise ValueError("status is not the reviewed truncated rank13 target")
    destination.mkdir(parents=True, exist_ok=True)
    atomic(destination / "status.json", json.dumps(state, indent=2) + "\n")
    status = state["status"]
    conclusion = {
        "RUNNING": "No SAT or UNSAT conclusion. The search continues without a time limit.",
        "SAT_VERIFIED": "An ordinary formula with at most thirteen terms passed independent clause, coefficient and product checks. The lower bound thirteen is independently formalized; final witness formalization and manual certification remain required for the exact-rank record.",
        "UNSAT_VERIFIED": "The strengthened thirteen-slot CNF was refuted by the inline RAM checker. Independent replay and complete manual certification are required before publishing the final exact-rank claim."
    }.get(status, "No verified rank conclusion follows from this state.")
    conflicts = sum(w.get("conflicts", 0) for w in state["worker_states"].values())
    packets = "\n".join(
        f"- Epoch {p['epoch']}: {p['file']}, {p['clauses']} clauses, "
        f"added {p['added_utc']}; SHA-256 `{p['sha256']}`. " +
        " ".join(f"[Formal artifact](../../../{a})" for a in p["lean_artifacts"])
        for p in state["constraint_packets"]) or "No packets applied."
    text = f"""# WAN-CHAN: T_6(2), ordinary rank13 search

**Status: {status}.** {conclusion}

The target is the genuine algebra F2[x]/(x^6), in basis 1,x,...,x^5.
T[i,j,k] is one exactly when i+j=k; products of degree at least six vanish.
The thirteen independent first/second/output triples may be zero or repeated,
so the base problem covers every ordinary rank-at-most-thirteen formula.

- Started UTC: {state['started_utc']}.
- Stopped UTC: {state['stopped_utc'] or 'not stopped'}.
- Latest update UTC: {state.get('updated_utc', state['started_utc'])}.
- Time limit: {state['seconds_limit']} (zero means unlimited).
- Workers: {state['workers']} single-thread CaDiCaL workers; inline RAM checking uses those same threads.
- Current variables: {state['variables']}; current clauses: {state['clauses']}.
- Base variables: 5,886; base clauses: 19,764.
- Base CNF SHA-256: `{state['cnf_sha256']}`.
- Last recorded cumulative conflicts: {conflicts:,}.
- Verification state: {state['verification']}.

The original portfolio remains persistent across packets. Its live controller
was launched from a scratch copy of the public
[search adapter](../../../code/T_6_2/search.py); the only differences are the
repository-root calculation and default status destination. This recorder
publishes that live status. Controls and worker logs remain in
`.work/agent1/T_6_2`; no clausal proof bytes are written to disk.

## Applied constraints

{packets}

Necessary constraints and existence normalizations have distinct scopes.
Each packet is used only after its full Lean/semantic approval and Agent1
review. [Packet generators](../../../code/T_6_2/constraints.py) retain exact
numeric allocation; approval metadata alone does not prove soundness.

The [genuine quotient semantics](../../../lean/T_6_2/encoding_semantics/semantics.md)
and [first-input contraction semantics](../../../lean/T_6_2/contraction_rank_constraints/semantics.md)
are independently checked. The
[fourteen-term construction](../../../proofs/T_6_2/rank_14_upper_bound/proof.md)
and its [Lean proof](../../../lean/T_6_2/rank_14_upper_bound/semantics.md)
give a verified upper bound; they do not exclude thirteen terms.
The [closed support proof](../../../lean/T_6_2/ker_a2_lower_bound/semantics.md)
and [global length theorem](../../../lean/T_6_2/ker_a2_exclusion_packet/semantics.md)
independently establish the ordinary lower bound thirteen. Its complete
[fresh root audit](ker_a2_packet_formal_verification.json) recompiled all eight
new proof sources. The literature assertion is not a trusted proof premise.

Independent source compilation is available through
[verify_formalizations.py](../../../code/T_6_2/verify_formalizations.py).
The [reproduction guide](reproduce.md) covers fresh Lean checking, exact
packet reconstruction, a separate solver run and independent RAM replay.
Executable clause numbering, compiler and OS remain implementation trust
boundaries; Lean checks the mathematical object and packet statements.
SAT models are checked against all clauses, all 216 coefficients, and all 4,096
ordered inputs. Every worker checks UNSAT steps and the global empty clause
in CaDiCaL RAM. A final independent RAM replay must be recorded separately.

The C_6_2 result is separately certified in
[its summary](../../C_6_2/SUMMARY.md). README.md is unchanged; agents do not
commit or push.
"""
    atomic(destination / "result.md", text)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--source", type=Path,
                   default=ROOT / ".work/agent1/T_6_2/rank13/status.json")
    p.add_argument("--destination", type=Path,
                   default=ROOT / "results/T_6_2/rank13")
    p.add_argument("--once", action="store_true")
    args = p.parse_args()
    while True:
        state = json.loads(args.source.read_text())
        record(state, args.destination)
        if args.once or state["status"] != "RUNNING":
            break
        time.sleep(10)
