"""Checked necessary-compatible C13 query; no unconditional negative claim."""
import argparse
import hashlib
import json
from pathlib import Path

import centralizer13_compatible as query
from ram_cdcl import solve_cnf, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--seconds', type=float, default=1800)
    p.add_argument('--cpu', type=int, default=30)
    p.add_argument('--seed', type=int, default=0)
    p.add_argument('--control', action='store_true')
    a = p.parse_args()
    if a.control:
        enc, factors, alpha, delta, meta, rhs, _ = query.positive_control()
    else:
        enc, factors, alpha, delta, meta = query.build()
        rhs = None
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(meta, status='RUNNING', control=a.control, controller_started_utc=utc(),
                 encoder_sha256=hashlib.sha256(Path(query.__file__).read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 scope='C13 restriction plus necessary diagonal compatibility; semantic implication awaits Lean',
                 global_rank_claim=None)

    def started(metadata):
        state.update(metadata)
        (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
        print(json.dumps({k:state[k] for k in ('status','started_utc','variables','clauses','control')}), flush=True)

    result = solve_cnf(enc.n, enc.clauses, a.seconds, a.cpu, a.seed, started)
    model = result.pop('model', None)
    result.pop('solver_output', None)
    if result['status'] == 'SAT_CNF_VERIFIED':
        terms, first_extensions, difference = query.decode(model, factors, alpha, delta)
        assert query.verify(terms, first_extensions, difference, rhs)
        result.update(status='SYNTHETIC_CONTROL_VERIFIED' if a.control else 'C13_COMPATIBLE_ALGORITHM_VERIFIED',
                      restriction_coefficients_checked=196, diagonal_equations_checked=112)
        if not a.control:
            (out/'compatible_algorithm.json').write_text(json.dumps(dict(
                shape=[4,7,7], terms=terms, first_extensions=first_extensions,
                common_difference=difference, full_bracket_verified=False), indent=2)+'\n')
    elif result['status'] == 'UNSAT_VERIFIED':
        result['status'] = 'C13_COMPATIBILITY_QUERY_UNSAT_LRAT_VERIFIED'
    state.update(result)
    (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
    print(json.dumps({k:state.get(k) for k in ('status','elapsed_s','variables','clauses','stopped_utc')}), flush=True)


if __name__ == '__main__':
    main()
