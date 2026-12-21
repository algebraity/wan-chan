"""Full exactly13-W-live completion query; negative coverage awaits Lean."""
import argparse
import hashlib
import json
from pathlib import Path

import centralizer13_completion as query
from ram_cdcl import solve_cnf, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--seconds', type=float, default=1800)
    p.add_argument('--cpu', type=int, default=30)
    p.add_argument('--seed', type=int, default=0)
    p.add_argument('--control', action='store_true')
    p.add_argument('--ordered', action='store_true')
    a = p.parse_args()
    global query
    if a.ordered:
        import centralizer13_completion_ordered as ordered
        query = ordered
    if a.control:
        enc, factors, alpha, delta, added_first, added_opposite, meta, target, _ = query.positive_control()
    else:
        enc, factors, alpha, delta, added_first, added_opposite, meta = query.build()
        target = query.F.G.TAU if a.ordered else query.G.TAU
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(meta, status='RUNNING', control=a.control, controller_started_utc=utc(),
                 encoder_sha256=hashlib.sha256(Path(query.__file__).read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 ordered=a.ordered,
                 scope='Exactly13 terms live on flag centralizer; universal negative coverage awaits Lean',
                 global_rank_claim=None)

    def started(metadata):
        state.update(metadata)
        (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
        print(json.dumps({k:state[k] for k in ('status','started_utc','variables','clauses','control')}), flush=True)

    result = solve_cnf(enc.n, enc.clauses, a.seconds, a.cpu, a.seed, started)
    model = result.pop('model', None)
    result.pop('solver_output', None)
    if result['status'] == 'SAT_CNF_VERIFIED':
        trace_terms = query.decode(model, factors, alpha, delta, added_first, added_opposite)
        assert query.verify(trace_terms, target)
        result['trace_coefficients_checked'] = 512
        if a.control:
            result['status'] = 'SYNTHETIC18_CONTROL_VERIFIED'
        else:
            from sl3 import TENSOR
            algebra = query.F.G if a.ordered else query.G
            terms = [t for t in algebra.bracket_terms(trace_terms) if all(t)]
            assert all(TENSOR[i][j][k] == sum((u>>i&1)*(v>>j&1)*(w>>k&1) for u,v,w in terms)%2
                       for i in range(8) for j in range(8) for k in range(8))
            witness = dict(field=2, shape=[8,8,8], rank=len(terms),
                           terms=[{key:[(value>>i)&1 for i in range(8)]
                                   for key,value in zip('abc',term)} for term in terms])
            (out/'decomposition.json').write_text(json.dumps(witness, indent=2)+'\n')
            result.update(status='SAT_BRACKET_VERIFIED', rank=len(terms), bracket_coefficients_checked=512)
    elif result['status'] == 'UNSAT_VERIFIED':
        result['status'] = 'C13_COMPLETION_UNSAT_LRAT_VERIFIED_PENDING_COVERAGE_SEMANTICS'
    state.update(result)
    (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
    print(json.dumps({k:state.get(k) for k in ('status','elapsed_s','variables','clauses','stopped_utc')}), flush=True)


if __name__ == '__main__':
    main()
