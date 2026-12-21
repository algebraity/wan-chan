"""Run a fixed-P completion branch, checking every model and RAM proof."""
import argparse
import hashlib
import json
from pathlib import Path

import centralizer13_fixed_p as query
from ram_cdcl import solve_cnf, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--frame', type=int, default=0, choices=range(30))
    p.add_argument('--out', required=True)
    p.add_argument('--control', action='store_true')
    p.add_argument('--seconds', type=float, default=300)
    p.add_argument('--cpu', type=int, default=30)
    p.add_argument('--seed', type=int, default=0)
    a = p.parse_args()
    if a.control:
        enc, factors, alpha, delta, gamma, meta, target, _ = query.positive_control(a.frame)
    else:
        enc, factors, alpha, delta, gamma, meta = query.build(a.frame)
        target = query.G.TAU
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(meta, status='RUNNING', control=a.control,
                 controller_started_utc=utc(), global_rank_claim=None,
                 encoder_sha256=hashlib.sha256(Path(query.__file__).read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())

    def started(metadata):
        state.update(metadata)
        (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
        print(json.dumps({k: state[k] for k in ('status', 'frame_index', 'started_utc',
                                               'variables', 'clauses', 'control')}), flush=True)

    result = solve_cnf(enc.n, enc.clauses, a.seconds, a.cpu, a.seed, started)
    model = result.pop('model', None)
    result.pop('solver_output', None)
    if result['status'] == 'SAT_CNF_VERIFIED':
        terms = query.decode(model, factors, alpha, delta, gamma, a.frame)
        assert query.verify(terms, target)
        result['trace_coefficients_checked'] = 512
        if a.control:
            result['status'] = 'SYNTHETIC18_FIXED_P_CONTROL_VERIFIED'
        else:
            from sl3 import TENSOR
            bracket = query.G.bracket_terms(terms)
            assert all(TENSOR[i][j][k] == sum((u >> i & 1)*(v >> j & 1)*(w >> k & 1)
                       for u, v, w in bracket) % 2
                       for i in range(8) for j in range(8) for k in range(8))
            witness = dict(field=2, shape=[8, 8, 8], rank=18,
                           terms=[{key: [(value >> i) & 1 for i in range(8)]
                                   for key, value in zip('abc', term)} for term in bracket])
            (out/'decomposition.json').write_text(json.dumps(witness, indent=2)+'\n')
            result.update(status='SAT_BRACKET_VERIFIED', rank=18, bracket_coefficients_checked=512)
    elif result['status'] == 'UNSAT_VERIFIED':
        result['status'] = 'FIXED_P_BRANCH_UNSAT_LRAT_VERIFIED_PENDING_COVERAGE_SEMANTICS'
    state.update(result)
    (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
    print(json.dumps({k: state.get(k) for k in ('status', 'frame_index', 'elapsed_s',
                                              'variables', 'clauses', 'stopped_utc')}), flush=True)


if __name__ == '__main__':
    main()
