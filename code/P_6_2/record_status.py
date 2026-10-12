#!/usr/bin/env python3
"""Read controller-owned status and publish its human-readable evidence."""
import argparse
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]


def atomic(path, text):
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(text)
    temporary.replace(path)


def publishable_state(state):
    """Retain reproducible search evidence; operational identities stay private."""
    keys = ('started_utc','stopped_utc','status','algebra','tensor','field',
        'dimension','output_dimension','tensor_dimensions','rank','workers',
        'seconds_limit','variables','clauses','cnf_sha256','verification',
        'constraint_packets','primary_variables','solver_binary_sha256',
        'baseline_artifact_sha256','implementation_sha256','elapsed_seconds',
        'updated_utc','decisive_worker','decisive_epoch','decisive_variables',
        'decisive_clauses')
    return {k:state[k] for k in keys if k in state}


def record(state, destination):
    if (state.get('algebra'),state.get('tensor'),state.get('field'),
        state.get('dimension'),state.get('output_dimension'),state.get('rank')) != (
        'P_6_2','full_polynomial',2,6,11,16):
        raise ValueError('status is not ordinary full P_6(2), rank at most16')
    destination.mkdir(parents=True,exist_ok=True)
    # The live controller owns a distinct private source under .work.
    # Only this filtered publication writer owns the public status file.
    atomic(destination/'status.json',json.dumps(publishable_state(state),indent=2)+'\n')
    conclusions = {
        'RUNNING':'No SAT or UNSAT conclusion. The persistent search has no global time limit.',
        'SAT_VERIFIED':'An ordinary formula with sixteen slots passed independent original-clause, coefficient and full-product checks. Its Lean witness and an independent lower bound remain required before exact-rank release.',
        'UNSAT_VERIFIED':'CaDiCaL inline RAM checking accepted the global empty clause. Independent RAM replay, complete analytic/Lean constraint review and the final summary remain required before exact-rank release.'}
    conclusion=conclusions.get(state['status'],'No verified rank conclusion follows from this state.')
    packets='\n'.join(f"- Epoch {p['epoch']}: `{p['file']}`, {p['clauses']} clauses, added {p['added_utc']}; SHA-256 `{p['sha256']}`. " +
        ' '.join(f'[Artifact](../../../{a})' for a in p['lean_artifacts'])
        for p in state['constraint_packets']) or 'No additional packets applied.'
    text=f'''# Ordinary rank-sixteen search for P_6(2)

**Status: {state['status']}.** {conclusion}

This is genuine full polynomial multiplication over F2: degree-less-than-six
inputs produce eleven output coefficients, degrees zero through ten.
The tensor has format6×6×11 with T[i,j,k]=[i+j=k]. First and second factors
are independently arbitrary, outputs have eleven bits, and zero/repeated
terms are allowed. Zero-padding covers every ordinary length at most16.

- Search started UTC: {state['started_utc']}.
- Search stopped UTC: {state['stopped_utc'] or 'not stopped'}.
- Latest recorded update UTC: {state.get('updated_utc',state['started_utc'])}.
- Workers: {state['workers']}; each CaDiCaL worker checks its proof in RAM on its own thread.
- Time limit: {state['seconds_limit']} seconds; zero means unlimited.
- Current variables: {state['variables']}; clauses: {state['clauses']}.
- Baseline:12,824 variables,43,704 clauses,368 independent primary bits.
- Baseline CNF SHA-256: `{state['cnf_sha256']}`.
- Verification state: {state['verification']}.

## Baseline and applied constraints

[Complete.lean](../../../lean/P_6_2/encoding_semantics/Complete.lean) proves both
directions between an arbitrary ordinary length-at-most-sixteen full formula
and the entire Boolean circuit, including all auxiliary extension and padding.
The [semantic explanation](../../../lean/P_6_2/encoding_semantics/semantics.md),
[independent root compilation](base_formal_verification.json) and
[literal allocation audit](../../../lean/P_6_2/encoding_semantics/emitter_audit.json)
separately document actual field arithmetic, polynomial coordinates,
functional completeness and every ordered executable clause/gate.

{packets}

Every packet requires a full analytic proof, a corresponding successful Lean
proof with semantic explanation, and Agent1's review of the actual literals
and joint existence/extension scope. Approval metadata alone is insufficient.
The [persistent controller](../../../code/P_6_2/search.py) adds one epoch at a
time, waits for worker acknowledgments, and retains those workers' learning.
Controls, original CNFs, packets and ordinary logs remain in `.work/agent1/P_6_2`.
Derived proof bytes and failed-checker clause diagnostics are never stored.

The [seventeen-term construction](../../../proofs/P_6_2/rank_17_upper_bound/proof.md)
has a separate [actual-polynomial Lean proof](../../../lean/P_6_2/rank_17_upper_bound/Witness.lean).
Its upper-bound directory makes no ordinary lower-bound assertion.
The retained literature's16–17 interval is context; outside lower certificates
are not correctness premises of this search.

SAT witnesses are checked independently against every original CNF clause,
all396 tensor coefficients and all4,096 ordered input pairs. A terminal UNSAT
result additionally requires a separate RUP replay through an anonymous RAM
pipe before release. The final audit must distinguish Lean mathematical
theorems from numeric allocation, compiler, solver and checker implementations.
README gains a completed-target entry only after exact rank is certified.
Agents do not commit or push.
'''
    atomic(destination/'result.md',text)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--source',type=Path,
        default=ROOT/'.work/agent1/P_6_2/production/private_results/status.json')
    p.add_argument('--destination',type=Path,default=ROOT/'results/P_6_2/rank16')
    p.add_argument('--once',action='store_true')
    args=p.parse_args()
    while True:
        state=json.loads(args.source.read_text())
        record(state,args.destination)
        if args.once or state['status']!='RUNNING':break
        time.sleep(10)
