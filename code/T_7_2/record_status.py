#!/usr/bin/env python3
"""Publish mathematical search records without process or worker status notes."""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]


def atomic(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(text)
    temporary.replace(path)


def project(state):
    if (state.get('algebra'), state.get('tensor_dimensions'), state.get('tensor'), state.get('field')) != (
            'T_7_2', [7, 7, 7], 'truncated', 2):
        raise ValueError('The search record targets another tensor.')
    allowed = ['status', 'started_utc', 'stopped_utc', 'updated_utc', 'elapsed_seconds',
               'algebra', 'tensor', 'field', 'dimension', 'output_dimension',
               'tensor_dimensions', 'rank', 'seconds_limit', 'variables', 'clauses',
               'primary_variables', 'verification', 'constraint_packets',
               'solver_binary_sha256', 'baseline_artifact_sha256', 'implementation_sha256',
               'decisive_epoch', 'decisive_variables', 'decisive_clauses']
    result = {key: state[key] for key in allowed if key in state}
    rank = state['rank']
    result['base_variables'] = 756 * rank - 686
    result['base_clauses'] = 2548 * rank - 2058
    result['base_cnf_sha256'] = state['cnf_sha256']
    result['parallel_search_count'] = state['workers']
    result['rank_verification_boundary'] = 'A SAT formula needs its own Lean witness; an inline UNSAT result needs independent RAM replay and a complete reviewed model-extension argument before an exact rank is released.'
    if 'decisive_worker' in state:
        result['decisive_seed'] = state['decisive_worker']
    return result


def record(state, destination):
    public = project(state)
    atomic(destination / 'status.json', json.dumps(public, indent=2) + '\n')
    status, rank = public['status'], public['rank']
    conclusion = {
        'RUNNING': 'No SAT or UNSAT conclusion has been reached.',
        'SAT_VERIFIED': 'A formula passed every actual clause, all 343 tensor identities and all 16,384 input pairs. Its separate Lean witness and complete lower certification are required for an exact-rank claim.',
        'UNSAT_VERIFIED': 'The inline CaDiCaL checker accepted the empty clause in RAM. A separate independent RAM replay and the complete reviewed model-extension argument are required for a rank lower bound.',
    }.get(status, 'No certified rank conclusion follows from this state.')
    packets = '\n'.join(
        f"- Epoch {p['epoch']}: {p['clauses']} clauses, added {p['added_utc']}; "
        f"packet SHA-256 `{p['sha256']}`. " + ' '.join(
            f'[Formal artifact](../../../{source})' for source in p['lean_artifacts'])
        for p in public['constraint_packets']) or 'No constraint packets have been added.'
    text = f'''# T_7(2): ordinary length-{rank} search

**Status: {status}.** {conclusion}

The algebra is F2[x]/(x^7), with basis 1,x,...,x^6. Its 7×7×7 tensor
has coefficient T[i,j,k]=[i+j=k]; every product of degree at least seven
vanishes. The two input-factor families are independent and every output
has seven arbitrary coefficients. Zero and repeated terms are permitted.

- Search started UTC: {public['started_utc']}.
- Search stopped UTC: {public.get('stopped_utc') or 'not stopped'}.
- Search elapsed seconds: {public.get('elapsed_seconds', 0)}.
- Parallel search count: {public['parallel_search_count']}, each single threaded.
- Time limit seconds: {public['seconds_limit']} (zero means unlimited).
- Baseline variables: {public['base_variables']}; baseline clauses: {public['base_clauses']}.
- Current variables: {public['variables']}; current clauses: {public['clauses']}.
- Independent primary bits: {public['primary_variables']}.
- Baseline CNF SHA-256: `{public['base_cnf_sha256']}`.
- Verification scope: {public['verification']}.

The baseline hash identifies the original unrestricted circuit. Its counts
and digest remain distinct from any later strengthened circuit. The
[machine record](status.json) retains exact formal artifact and implementation
commitments. [The controller](../../../code/T_7_2/search.py) preserves the same
solver searches across approved additions. Derived proof clauses and rejected
proof diagnostics are consumed only in RAM; no clausal proof is stored.

The [genuine quotient and circuit proof](../../../proofs/T_7_2/encoding_semantics/proof.md),
[Lean semantics](../../../lean/T_7_2/encoding_semantics/semantics.md),
[independent fresh baseline check](base_formal_verification.json), and
[exact emitter audit](../../../lean/T_7_2/encoding_semantics/emitter_audit_rank_{rank}.json)
cover the original ordinary problem. Their mathematical and executable
boundaries are distinct. The base circuit contains no nonzero-row, sorting,
socle, symmetry or rank-minimality restriction.

## Applied constraints

{packets}

Each necessary condition or existence normalization needs its complete proved
scope, Lean acceptance, semantic correspondence and exact emitted-literal
review before insertion. The final normalized formula must satisfy every
earlier packet jointly. Approval metadata alone supplies no mathematical
premise. The [overall summary](../SUMMARY.md) gives the current verified
bounds, witnesses, references and independent reviews.
'''
    atomic(destination / 'result.md', text)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path, required=True)
    parser.add_argument('--destination', type=Path, required=True)
    parser.add_argument('--once', action='store_true')
    args = parser.parse_args()
    source, destination = args.source.resolve(), args.destination.resolve()
    if not source.is_relative_to(ROOT / '.work'):
        parser.error('Read operational state from its private scratch directory.')
    if not destination.is_relative_to(ROOT / 'results/T_7_2'):
        parser.error('Public search records belong under results/T_7_2.')
    while True:
        state = json.loads(source.read_text())
        record(state, destination)
        if args.once or state['status'] != 'RUNNING':
            return
        time.sleep(10)


if __name__ == '__main__':
    main()
