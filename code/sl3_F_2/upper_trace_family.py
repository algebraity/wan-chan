"""Resynthesize two free factor modes from a fixed trace-covector family.

Every solver proof is streamed through RAM verification. Conditional UNSAT
eliminates only the supplied family. A positive result is checked against every
encoded clause and all 512 bracket coefficients before saving a witness.
"""
import argparse
import hashlib
import json
from pathlib import Path

import upper_fixed_family as fixed
from ram_cdcl import solve_cnf, utc


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('input')
    parser.add_argument('--field', default='lex_ordered_trace_A')
    parser.add_argument('--mode', type=int, choices=range(3), default=0)
    parser.add_argument('--seconds', type=float, default=600)
    parser.add_argument('--cpu', type=int, default=16)
    parser.add_argument('--seed', type=int, default=0)
    parser.add_argument('--full-tau', action='store_true', help='use the verified generic tensor encoding, mode 0 only')
    parser.add_argument('--out', required=True)
    args = parser.parse_args()
    source = Path(args.input)
    covectors = json.loads(source.read_text())[args.field]
    assert covectors and all(isinstance(x, int) and 0 < x < 256 for x in covectors)
    # The first two raw bracket factors equal the trace-tensor covectors. In
    # mode 2 the output vector is GRAM times the trace covector.
    factors = covectors
    if args.mode == 2:
        from sl3 import GRAM
        factors = [sum((sum(GRAM[i][j] * (x >> j & 1) for j in range(8)) % 2) << i
                       for i in range(8)) for x in covectors]
    target, order = fixed.target_permute(args.mode)
    assert all(sum((x & a).bit_count() % 2 for a in factors) >= rank
               for x, rank in fixed.u.contraction_ranks(target, (8, 8, 8), 0))
    if args.full_tau:
        assert args.mode == 0
        import tensor_rank_search as full
        import plane65_capacity18 as capacity
        assert factors == sorted(factors, key=lambda x: fixed.u.bits(x, 8))
        cnf = full.build(len(factors))
        if len(factors) == 18:
            packet, _ = capacity.build(18, cnf.n)
            cnf.n = packet.n
            cnf.clauses.extend(packet.clauses)
        for t, a in enumerate(factors):
            cnf.clauses.extend([24*t+i+1 if a >> i & 1 else -(24*t+i+1)] for i in range(8))
        b = [[24*t+8+i+1 for i in range(8)] for t in range(len(factors))]
        c = [[24*t+16+i+1 for i in range(8)] for t in range(len(factors))]
    else:
        cnf, b, c = fixed.encode_fixed(factors, target)
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(status='RUNNING', controller_started_utc=utc(),
                 input=str(source), input_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                 source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 mode=args.mode, trace_covectors=covectors, rank_slots=len(factors), full_tau=args.full_tau,
                 scope='fixed-family constructive ansatz; no unrestricted lower-bound claim')

    def started(metadata):
        state.update(metadata)
        (out / 'status.json').write_text(json.dumps(state, indent=2) + '\n')
        print(json.dumps(state), flush=True)

    result = solve_cnf(cnf.n, cnf.clauses, args.seconds, args.cpu, args.seed, started)
    model = result.pop('model', None)
    if result['status'] == 'SAT_CNF_VERIFIED':
        assert model is not None
        terms = []
        if args.full_tau:
            terms = [tuple(sum(bit << i for i, bit in enumerate(f)) for f in term)
                     for term in full.factor_terms(model, len(factors))]
            terms = [term for term in terms if all(term)]
        else:
            for s, a in enumerate(factors):
                values = [a, sum(int(model[v]) << j for j, v in enumerate(b[s])),
                          sum(int(model[v]) << k for k, v in enumerate(c[s]))]
                term = [0] * 3
                for mode, value in zip(order, values):
                    term[mode] = value
                if all(term):
                    terms.append(tuple(term))
        assert fixed.u.fullcheck(terms)
        witness = dict(field=2, shape=[8, 8, 8], rank=len(terms),
                       terms=[fixed.u.unpack(term) for term in terms])
        (out / 'decomposition.json').write_text(json.dumps(witness, indent=2) + '\n')
        result.update(status='SAT_BRACKET_VERIFIED', rank=len(terms), bracket_coefficients_checked=512)
    elif result['status'] == 'UNSAT_VERIFIED':
        result['status'] = 'FIXED_FAMILY_UNSAT_LRAT_VERIFIED'
    state.update(result)
    (out / 'status.json').write_text(json.dumps(state, indent=2) + '\n')
    print(json.dumps(state), flush=True)


if __name__ == '__main__':
    main()
