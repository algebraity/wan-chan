"""RAM-verified constructive centralizer extension, with exact witness checks."""
import argparse
import hashlib
import json
from pathlib import Path

import centralizer_glue18 as glue
from ram_cdcl import solve_cnf, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--seconds', type=float, default=600)
    p.add_argument('--cpu', type=int, default=30)
    p.add_argument('--seed', type=int, default=0)
    p.add_argument('--control', action='store_true')
    p.add_argument('--algorithm', help='packed concise C13 terms from a compatible query')
    p.add_argument('--fix-extensions', action='store_true')
    a = p.parse_args()
    assert not (a.control and a.algorithm)
    assert not a.fix_extensions or a.algorithm
    if a.control:
        enc, factors, meta, target, _ = glue.positive_control(42)
    elif a.algorithm:
        import centralizer_variants18 as variants
        algorithm = json.loads(Path(a.algorithm).read_text())
        enc, factors, meta = variants.build_for(algorithm['terms'])
        target = glue.TAU
        meta['algorithm_input'] = a.algorithm
        meta['algorithm_sha256'] = hashlib.sha256(Path(a.algorithm).read_bytes()).hexdigest()
        meta['variant_encoder_sha256'] = hashlib.sha256(Path(variants.__file__).read_bytes()).hexdigest()
        meta['fixed_extensions'] = a.fix_extensions
        if a.fix_extensions:
            extensions = algorithm['first_extensions']
            assert len(extensions) == 4 and all(len(row) == 13 for row in extensions)
            for i, row in zip((2, 3, 4, 7), extensions):
                for t, bit in enumerate(row):
                    v = factors[t][0][i]
                    assert isinstance(v, int) and not isinstance(v, bool) and bit in (0, 1)
                    enc.clauses.append([v if bit else -v])
    else:
        enc, factors, meta = glue.build()
        target = glue.TAU
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(meta, status='RUNNING', controller_started_utc=utc(),
                 control=a.control,
                 scope='Constructive 13+5 ansatz; negative results exclude only this ansatz',
                 encoder_sha256=hashlib.sha256(Path(glue.__file__).read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 proof_spec='proofs/sl3_F_2/centralizer_glue18/README.md',
                 global_rank_claim=None)

    def started(metadata):
        state.update(metadata)
        (out / 'status.json').write_text(json.dumps(state, indent=2) + '\n')
        print(json.dumps(state), flush=True)

    result = solve_cnf(enc.n, enc.clauses, a.seconds, a.cpu, a.seed, started)
    model = result.pop('model', None)
    if result['status'] == 'SAT_CNF_VERIFIED':
        assert model is not None
        trace_terms = glue.decode(model, factors)
        assert glue.verify(trace_terms, target)
        result['trace_coefficients_checked'] = 512
        if a.control:
            result['status'] = 'SYNTHETIC_CONTROL_SAT_COEFFICIENTS_VERIFIED'
        else:
            from sl3 import TENSOR
            terms = [t for t in glue.bracket_terms(trace_terms) if all(t)]
            assert all(TENSOR[i][j][k] == sum((u >> i & 1) * (v >> j & 1) * (w >> k & 1)
                       for u, v, w in terms) % 2
                       for i in range(8) for j in range(8) for k in range(8))
            witness = dict(field=2, shape=[8, 8, 8], rank=len(terms),
                           terms=[{key: [(value >> j) & 1 for j in range(8)]
                                   for key, value in zip(('a', 'b', 'c'), term)} for term in terms])
            (out / 'decomposition.json').write_text(json.dumps(witness, indent=2) + '\n')
            result.update(status='SAT_BRACKET_VERIFIED', rank=len(terms), bracket_coefficients_checked=512)
    elif result['status'] == 'UNSAT_VERIFIED':
        result['status'] = 'CENTRALIZER_GLUE_ANSATZ_UNSAT_LRAT_VERIFIED'
    result.pop('solver_output', None)
    state.update(result)
    (out / 'status.json').write_text(json.dumps(state, indent=2) + '\n')
    print(json.dumps(state), flush=True)


if __name__ == '__main__':
    main()
