#!/usr/bin/env python3
"""Publish mathematical profile evidence, excluding private process state."""
import argparse
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]


def atomic(path, contents):
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(contents)
    temporary.replace(path)


def record(state, destination):
    if tuple(state.get(k) for k in
             ('source_algebra', 'tensor', 'field', 'dimension', 'column_count', 'prefix_column_count')) != (
            'P_6_2', 'prefix_refined_output_weight_profile', 2, 8, 13, 3):
        raise ValueError('state is not the necessary joint prefix profile')
    keys = ('started_utc', 'stopped_utc', 'status', 'source_algebra', 'tensor', 'field',
            'dimension', 'column_count', 'prefix_column_count', 'scope', 'workers',
            'seconds_limit', 'variables', 'clauses', 'cnf_sha256', 'verification',
            'constraint_packets', 'primary_variables', 'solver_binary_sha256',
            'baseline_artifact_sha256', 'implementation_sha256', 'elapsed_seconds',
            'updated_utc', 'decisive_epoch', 'decisive_variables', 'decisive_clauses')
    public = {k: state[k] for k in keys if k in state}
    if 'decisive_worker' in state:
        public['decisive_seed'] = state['decisive_worker']
    destination.mkdir(parents=True, exist_ok=True)
    atomic(destination / 'status.json', json.dumps(public, indent=2) + '\n')
    conclusion = {
        'RUNNING': 'No satisfiability or rank conclusion has been obtained.',
        'PROFILE_SAT_VERIFIED': 'Every original clause passed direct model checking. Necessary prefix/output data alone supplies no tensor decomposition.',
        'PROFILE_UNSAT_INLINE_CHECKED': 'The inline RAM checker accepted an empty clause. Independent RAM replay and final formal-scope audit are required before a rank conclusion.',
    }.get(state['status'], 'No verified rank conclusion follows from this state.')
    packets = '\n'.join(
        f"- Epoch {p['epoch']}: `{p['file']}`, {p['clauses']} clauses, added {p['added_utc']}; SHA-256 `{p['sha256']}`."
        for p in state['constraint_packets']) or 'No additional packets applied.'
    contents = f'''# Necessary joint prefix/output profile for P_6(2)

**Status: {state['status']}.** {conclusion}

This instance keeps three actual eight-bit prefix outputs and thirteen
eight-bit tail outputs. Whole tail rows are sorted by their integer masks;
zero and repeated rows remain permitted. All 255 unconditional support
bounds and the 342 saved prefix-conditioned support bounds are included.
It is a necessary condition for ordinary full-polynomial formulas of
length at most sixteen.

- Started UTC: {state['started_utc']}.
- Stopped UTC: {state['stopped_utc'] or 'not stopped'}.
- Latest recorded update UTC: {state.get('updated_utc', state['started_utc'])}.
- Search portfolio size: {state['workers']}.
- Time limit: {state['seconds_limit']} seconds; zero means unlimited.
- Variables: {state['variables']}; clauses: {state['clauses']}.
- Baseline: 128 consecutive primary bits, 4,236 variables and 430,961 clauses.
- Baseline CNF SHA-256: `{state['cnf_sha256']}`.
- Verification: {state['verification']}.

{packets}

The [analytic projection](../../../proofs/P_6_2/prefix_refined_output_profile_projection/proof.md),
[complete Lean projection](../../../lean/P_6_2/prefix_refined_output_profile_projection/Complete.lean),
[semantic explanation](../../../lean/P_6_2/prefix_refined_output_profile_projection/semantics.md),
[independent formal check](../prefix_refined_output_profile_projection/formal_verification.json),
and [exact literal audit](../../../lean/P_6_2/prefix_refined_output_profile_projection/emitter_audit.json)
bind every ordinary formula to this separate necessary instance. The
[conditional support proof](../../../proofs/P_6_2/all_prefix_conditional_output_support/proof.md)
and [complete theorem](../../../lean/P_6_2/all_prefix_conditional_output_support/Complete.lean)
establish all 342 bounds from saved actual-coordinate inverse minors.

[Reconstruction](../../../code/P_6_2/prefix_profile_reconstruct.py) authenticates
every ordered original and artifact hash. [Independent replay](../../../code/P_6_2/prefix_profile_stream_verify.py)
passes derived proofs through an anonymous RAM pipe to a separate RUP
checker. No derived proof bytes or private process state are published.
A necessary-profile SAT result supplies no input factors or exact tensor
formula. A refutation requires the complete projection and independent
verification before any ordinary rank conclusion.
'''
    atomic(destination / 'result.md', contents)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path, required=True)
    parser.add_argument('--destination', type=Path, required=True)
    parser.add_argument('--once', action='store_true')
    args = parser.parse_args()
    while True:
        state = json.loads(args.source.read_text())
        record(state, args.destination)
        if args.once or state['status'] != 'RUNNING':
            break
        time.sleep(10)
