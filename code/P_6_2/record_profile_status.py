#!/usr/bin/env python3
"""Publish reproducible profile-search evidence from private operational state."""
import argparse
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]


def atomic(path, text):
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(text)
    temporary.replace(path)


def record(state, destination):
    if tuple(state.get(k) for k in ('source_algebra', 'tensor', 'field', 'dimension', 'column_count')) != (
            'P_6_2', 'output_weight_profile', 2, 8, 13):
        raise ValueError('state is not the necessary thirteen-column output profile')
    keys = ('started_utc', 'stopped_utc', 'status', 'source_algebra', 'tensor', 'field',
            'dimension', 'column_count', 'scope', 'workers', 'seconds_limit', 'variables',
            'clauses', 'cnf_sha256', 'verification', 'constraint_packets', 'primary_variables',
            'solver_binary_sha256', 'baseline_artifact_sha256', 'implementation_sha256',
            'elapsed_seconds', 'updated_utc', 'decisive_worker', 'decisive_epoch',
            'decisive_variables', 'decisive_clauses')
    destination.mkdir(parents=True, exist_ok=True)
    atomic(destination / 'status.json', json.dumps({k: state[k] for k in keys if k in state}, indent=2) + '\n')
    conclusions = {
        'RUNNING': 'No satisfiability or rank conclusion has been obtained.',
        'PROFILE_SAT_VERIFIED': 'Every original clause and all 255 weight inequalities passed direct checking. These rows alone do not supply a tensor decomposition.',
        'PROFILE_UNSAT_INLINE_CHECKED': 'The inline RAM checker accepted an empty clause. Independent RAM replay and the complete formal projection audit remain required before a rank conclusion.'}
    witness_record = destination / 'satisfying_witness_verification.json'
    witness_note = ''
    if witness_record.exists():
        witness = json.loads(witness_record.read_text())
        if (witness.get('status'), witness.get('variables'), witness.get('clauses')) == (
                'PROFILE_SAT_VERIFIED', state['variables'], state['clauses']):
            witness_note = '''A concrete [satisfying assignment](satisfying_assignment.json) has
passed [independent checking](satisfying_witness_verification.json) against
every current original clause and all 255 support inequalities. Thus the
necessary profile is satisfiable. Its [thirteen columns](profile_columns.json)
do not supply a tensor decomposition. The search was closed after this
independent witness verification; the controller status records that stop.
'''
    packets = '\n'.join(f"- Epoch {p['epoch']}: `{p['file']}`, {p['clauses']} clauses, added {p['added_utc']}; SHA-256 `{p['sha256']}`."
                        for p in state['constraint_packets']) or 'No additional packets applied.'
    text = f'''# Necessary output profile for P_6(2)

**Status: {state['status']}.** {conclusions.get(state['status'], 'No verified rank conclusion follows from this state.')}

{witness_note}

This instance has thirteen arbitrary eight-bit columns. Zero and repeated
columns are permitted. For each nonzero eight-bit mask, their evaluations
must meet the checked minimum contraction rank over its eight lifts modulo
the three evaluation covectors. This is a necessary condition for every
ordinary full-polynomial formula of length at most sixteen.

- Started UTC: {state['started_utc']}.
- Stopped UTC: {state['stopped_utc'] or 'not stopped'}.
- Latest recorded update UTC: {state.get('updated_utc', state['started_utc'])}.
- Search portfolio size: {state['workers']}.
- Time limit: {state['seconds_limit']} seconds; zero means unlimited.
- Variables: {state['variables']}; clauses: {state['clauses']}.
- Baseline: 104 primary bits, 3,315 variables and 144,040 clauses.
- Baseline CNF SHA-256: `{state['cnf_sha256']}`.
- Verification: {state['verification']}.

{packets}

The [analytic projection](../../../proofs/P_6_2/output_profile_projection/proof.md),
[Lean projection theorem](../../../lean/P_6_2/output_profile_projection/Projection.lean),
[semantic explanation](../../../lean/P_6_2/output_profile_projection/semantics.md),
[independent formal check](../rank16/output_quotient_tail_formal_verification.json),
and [exact literal audit](../../../lean/P_6_2/output_profile_projection/emitter_audit.json)
bind the ordinary tensor problem to this instance. The [full support proof](../../../proofs/P_6_2/output_quotient_tail_support/proof.md)
and [complete support theorem](../../../lean/P_6_2/output_quotient_tail_support/Complete.lean)
establish all 255 inequalities from actual polynomial contractions.

The [row-sorting proof](../../../proofs/P_6_2/output_profile_row_sorting/proof.md),
[Lean sorting theorem](../../../lean/P_6_2/output_profile_row_sorting/Sorting.lean),
[independent check](../output_profile_row_sorting/formal_verification.json),
and [literal audit](../../../lean/P_6_2/output_profile_row_sorting/emitter_audit.json)
justify an optional permutation of whole profile columns and their states.

[Reconstruction](../../../code/P_6_2/profile_reconstruct.py) authenticates every
ordered original clause and artifact hash. [Independent replay](../../../code/P_6_2/profile_stream_verify.py)
feeds derived proofs through an anonymous RAM pipe to a separate RUP checker.
A satisfying profile gives only these necessary output weights. A checked
refutation, combined with the formal projection, excludes ordinary formulas
of length at most sixteen. Neither outcome is claimed before its required checks.
'''
    atomic(destination / 'result.md', text)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path,
                        default=ROOT / '.work/agent1/P_6_2/output_profile/private_results/status.json')
    parser.add_argument('--destination', type=Path, default=ROOT / 'results/P_6_2/output_profile')
    parser.add_argument('--once', action='store_true')
    args = parser.parse_args()
    while True:
        state = json.loads(args.source.read_text())
        record(state, args.destination)
        if args.once or state['status'] != 'RUNNING':
            break
        time.sleep(10)
