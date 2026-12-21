"""Run exact restricted-plane queries with RAM-only LRAT verification."""
import argparse
import hashlib
import json
from pathlib import Path

import plane65_live13_query as query
from ram_cdcl import solve_cnf, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--plane', type=int, default=0)
    p.add_argument('--case', type=int, default=0, choices=range(len(query.CASES)))
    p.add_argument('--seconds', type=float, default=300)
    p.add_argument('--cpu', type=int, default=30)
    p.add_argument('--seed', type=int, default=0)
    p.add_argument('--control', action='store_true')
    p.add_argument('--point-floors', action='store_true')
    a = p.parse_args()
    if a.control:
        enc, factors, colors, target, meta, _ = query.positive_control(a.plane, a.point_floors)
    else:
        enc, factors, colors, target, meta = query.build(a.plane, query.CASES[a.case],
                                                       point_floors=a.point_floors)
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(meta, status='RUNNING', control=a.control, case_index=a.case,
                 controller_started_utc=utc(),
                 encoder_sha256=hashlib.sha256(Path(query.__file__).read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 global_rank_claim=None)

    def started(metadata):
        state.update(metadata)
        (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
        print(json.dumps({k: state[k] for k in ('status', 'case_index', 'started_utc',
                                               'variables', 'clauses', 'control')}), flush=True)

    result = solve_cnf(enc.n, enc.clauses, a.seconds, a.cpu, a.seed, started)
    model = result.pop('model', None)
    result.pop('solver_output', None)
    if result['status'] == 'SAT_CNF_VERIFIED':
        terms = query.decode(model, factors)
        assert query.verify(terms, colors, target, a.plane, a.point_floors)
        result.update(status='ACTUAL19_RESTRICTED_CONTROL_VERIFIED' if a.control
                      else 'SAT_RESTRICTED_RELAXATION_VERIFIED', restricted_coefficients_checked=128)
        if not a.control:
            (out/'relaxation.json').write_text(json.dumps(dict(
                plane=query.PLANES[a.plane], colors=colors, opposite_factors=terms,
                restricted_coefficients_checked=128, full_bracket_decomposition=False), indent=2)+'\n')
    elif result['status'] == 'UNSAT_VERIFIED':
        result['status'] = 'RESTRICTED_CASE_UNSAT_LRAT_VERIFIED_PENDING_COVERAGE_SEMANTICS'
    state.update(result)
    (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
    print(json.dumps({k: state.get(k) for k in ('status', 'case_index', 'elapsed_s',
                                              'variables', 'clauses', 'stopped_utc')}), flush=True)


if __name__ == '__main__':
    main()
