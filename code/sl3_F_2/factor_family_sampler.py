"""Upper-search seeds from floors, lex order and tight/near slice radicals.

Remove every tensor-coefficient clause from the existing generic encoding.
Retain its necessary geometric constraints and require nonzero factors as a
constructive ansatz. Models are relaxation witnesses unless their complete
bracket tensor is independently checked. No negative outcome is a rank bound.
"""
import argparse
import hashlib
import json
from pathlib import Path

from ram_cdcl import solve_cnf, utc
from tensor_rank_search import build
from plane65_capacity18 import build as capacity
from sl3 import GRAM, TENSOR, resum


def make(rank, nonzero=True):
    enc = build(rank)
    # These are exactly the initial AND/XOR gates and units for all 512
    # tensor coefficients in check_centralizer.encode.
    prefix = 3*64*rank + 512*(3*rank+4*(rank-1)+1)
    gate_end = 24*rank + 64*rank + 512*(2*rank-1)
    enc.clauses = enc.clauses[prefix:]
    assert all(abs(v) <= 24*rank or abs(v) > gate_end for c in enc.clauses for v in c)
    if rank == 18:
        extra, _ = capacity(rank, enc.n)
        enc.n = extra.n
        enc.clauses.extend(extra.clauses)
    if nonzero:
        for t in range(rank):
            for mode in range(3):
                enc.clauses.append(list(range(24*t+8*mode+1,24*t+8*mode+9)))
    return enc


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--rank', type=int, default=18)
    parser.add_argument('--cpu', type=int, default=16)
    parser.add_argument('--seconds', type=float, default=300)
    parser.add_argument('--seed', type=int, default=0)
    parser.add_argument('--witness-control')
    parser.add_argument('--family-input', help='fix only the supplied lex_ordered_trace_A family')
    parser.add_argument('--allow-zero-factors', action='store_true')
    parser.add_argument('--out', required=True)
    args = parser.parse_args()
    assert not (args.witness_control and args.family_input)
    enc = make(args.rank, nonzero=not args.allow_zero_factors)
    if args.family_input:
        family = json.loads(Path(args.family_input).read_text())['lex_ordered_trace_A']
        assert len(family) == args.rank and all(0 < x < 256 for x in family)
        assert family == sorted(family, key=lambda x: [(x >> i) & 1 for i in range(8)])
        for t, x in enumerate(family):
            for i in range(8):
                v = 24 * t + i + 1
                enc.clauses.append([v if (x >> i) & 1 else -v])
    if args.witness_control:
        terms = json.loads(Path(args.witness_control).read_text())['terms']
        assert len(terms) == args.rank
        rows = []
        for term in terms:
            c = term['c']
            gc = [sum(GRAM[k][j]*c[j] for j in range(8)) % 2 for k in range(8)]
            rows.append(term['a']+term['b']+gc)
        for v, bit in enumerate(sum(sorted(rows),[]),1):
            enc.clauses.append([v if bit else -v])
    out = Path(args.out)
    out.mkdir(parents=True,exist_ok=True)
    state = dict(status='RUNNING', controller_started_utc=utc(),
                 source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 family_input=args.family_input,
                 family_input_sha256=hashlib.sha256(Path(args.family_input).read_bytes()).hexdigest() if args.family_input else None,
                 rank_slots=args.rank,
                 nonzero_factor_ansatz=not args.allow_zero_factors,
                 scope='constructive factor relaxation; tensor equations absent; no unrestricted lower-bound claim')

    def started(metadata):
        state.update(metadata)
        (out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
        print(json.dumps(state),flush=True)

    result = solve_cnf(enc.n,enc.clauses,args.seconds,args.cpu,args.seed,started)
    model = result.pop('model',None)
    if model is not None:
        raw = [[[int(model[24*t+8*m+i+1]) for i in range(8)] for m in range(3)]
               for t in range(args.rank)]
        terms = [(a,b,[sum(GRAM[k][j]*c[j] for j in range(8)) % 2 for k in range(8)])
                 for a,b,c in raw]
        full = resum(terms) == TENSOR
        families = [[sum(bit << i for i,bit in enumerate(row[m])) for row in raw] for m in range(3)]
        witness = dict(status='BRACKET_DECOMPOSITION_VERIFIED' if full else 'RELAXATION_FAMILIES_CNF_VERIFIED',
                       rank_slots=args.rank,trace_families=families,
                       lex_ordered_trace_A=families[0],bracket_verified=full,
                       terms=[dict(zip('abc',term)) for term in terms] if full else None)
        (out/'families.json').write_text(json.dumps(witness,indent=2)+'\n')
        result.update(status=witness['status'],bracket_verified=full)
    state.update(result)
    (out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
    print(json.dumps(state),flush=True)


if __name__ == '__main__':
    main()
