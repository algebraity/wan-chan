"""Prepare fresh plane13 and point8 units; whole-model Lean audit required."""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf

DATA = REPO/'proofs/sl3_F_2/plane65_capacity13_18/data.json'


def build(rank=18, start=519709):
    assert rank in (18, 19)
    data = json.loads(DATA.read_text())
    planes = sorted(tuple(p) for p in data['planes'])
    assert len(planes) == 8 and sorted(x for p in planes for x in p) == data['directions']
    enc = circuits.CNF()
    enc.n = start
    units = []
    for mode in range(3):
        for x, y, z in planes:
            assert x ^ y == z
            xs, ys, zs = [], [], []
            for t in range(rank):
                raw = list(range(24*t+8*mode+1, 24*t+8*mode+9))
                a = circuits.evaluation(enc, raw, x)
                b = circuits.evaluation(enc, raw, y)
                xs.append(a)
                ys.append(b)
                zs.append(enc.XOR(a, b))
            rows = [circuits.thresholds(enc, values, 8)[8] for values in (xs, ys, zs)]
            lives = [-enc.AND(-a, -b) for a, b in zip(xs, ys)]
            rows.append(circuits.thresholds(enc, lives, 13)[13])
            units.extend([[v] for v in rows])
    counts = dict(circuit_clauses=len(enc.clauses), positive_point8_units=72,
                  positive_live13_units=24, new_variables=enc.n-start,
                  appended_clauses=len(enc.clauses)+len(units))
    enc.clauses.extend(units)
    if rank == 18:
        assert enc.n-start == 15984 and len(enc.clauses) == 37680
    return enc, counts


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--control', action='store_true')
    a = p.parse_args()
    enc, counts = build()
    deps = [Path(__file__), Path(circuits.__file__), DATA]
    packet = dict(rank=18, start_var=519709, variables=enc.n, clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(f.relative_to(REPO)): hashlib.sha256(f.read_bytes()).hexdigest()
                                 for f in deps})
    out = Path(a.out)
    out.write_text(json.dumps(packet, separators=(',', ':'))+'\n')
    audit = {k: v for k, v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(out.read_bytes()).hexdigest()
    if a.control:
        from sl3 import GRAM
        terms = json.loads((REPO/'data/D19_F2.json').read_text())['terms']
        ce, _ = build(19, 456)
        for t, term in enumerate(terms):
            bits = term['a'] + term['b'] + [sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2
                                           for i in range(8)]
            ce.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)] for i, bit in enumerate(bits)])
        r = solve_cnf(ce.n, ce.clauses, timeout=30, cpu=12)
        for key in ('model', 'solver_output', 'checker_output'):
            r.pop(key, None)
        assert r['status'] == 'SAT_CNF_VERIFIED', r
        audit['D19_control'] = dict(r, interpretation='Known19 emitter control; universal new theorem is length at most18')
    print(json.dumps(audit), flush=True)


if __name__ == '__main__':
    main()
