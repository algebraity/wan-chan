"""Fresh positive guards for the proved two-eights implication.

Preparation only: admission requires the complete actual Lean model and an
exact full-formula audit. No previously admitted auxiliary literal is reused.
"""
import argparse
import hashlib
import itertools
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf

DATA = REPO/'proofs/sl3_F_2/plane65_capacity13_18/data.json'
START = 535693


def build(rank=18, start=START):
    assert rank in (18, 19)
    data = json.loads(DATA.read_text())
    planes = sorted(tuple(p) for p in data['planes'])
    assert len(planes) == 8 and all(x ^ y == z for x, y, z in planes)
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        mode_tables = []
        for x, y, z in planes:
            xs, ys, zs = [], [], []
            for t in range(rank):
                raw = list(range(24*t+8*mode+1, 24*t+8*mode+9))
                a = circuits.evaluation(enc, raw, x)
                b = circuits.evaluation(enc, raw, y)
                xs.append(a)
                ys.append(b)
                zs.append(enc.XOR(a, b))
            weights = [circuits.thresholds(enc, values, 9)[9] for values in (xs, ys, zs)]
            lives = [-enc.AND(-a, -b) for a, b in zip(xs, ys)]
            live14 = circuits.thresholds(enc, lives, 14)[14]
            mode_tables.append(dict(weight9=weights, live14=live14))
        tables.append(mode_tables)
    circuit_clauses = len(enc.clauses)
    live_guards = []
    point_guards = []
    for mode in range(3):
        for plane_index in range(8):
            own = tables[mode][plane_index]
            for x, y in itertools.combinations(range(3), 2):
                prefix = [own['live14'], own['weight9'][x], own['weight9'][y]]
                for opposite_mode in range(3):
                    if opposite_mode == mode:
                        continue
                    other = tables[opposite_mode][plane_index]
                    live_guards.append(prefix+[other['live14']])
                    point_guards.extend(prefix+[point] for point in other['weight9'])
    assert len(live_guards) == 144 and len(point_guards) == 432
    # Emit every live guard first, then every point guard, after all circuits.
    enc.clauses.extend(live_guards)
    enc.clauses.extend(point_guards)
    counts = dict(circuit_clauses=circuit_clauses, positive_live14_guards=144,
                  positive_point9_guards=432, new_variables=enc.n-start,
                  appended_clauses=len(enc.clauses))
    return enc, counts


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--audit-out', required=True)
    parser.add_argument('--control', action='store_true')
    args = parser.parse_args()
    enc, counts = build()
    sources = [Path(__file__), Path(circuits.__file__), DATA,
               REPO/'proofs/sl3_F_2/regular_two_eights18/README.md']
    packet = dict(rank=18, start_var=START, variables=enc.n, clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet, separators=(',', ':'))+'\n')
    audit = {k:v for k,v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(output.read_bytes()).hexdigest()
    if args.control:
        from sl3 import GRAM
        terms = json.loads((REPO/'data/D19_F2.json').read_text())['terms']
        control, _ = build(19, 456)
        for t, term in enumerate(terms):
            bits = term['a']+term['b']+[
                sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2 for i in range(8)]
            control.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                                    for i, bit in enumerate(bits)])
        result = solve_cnf(control.n, control.clauses, timeout=30, cpu=12)
        for key in ('model', 'solver_output', 'checker_output'):
            result.pop(key, None)
        assert result['status'] == 'SAT_CNF_VERIFIED', result
        audit['D19_control'] = dict(result,
            interpretation='Actual19 circuit control; universal implication has at-most18 scope')
    Path(args.audit_out).write_text(json.dumps(audit, indent=2)+'\n')
    print(json.dumps({k:v for k,v in audit.items() if k not in ('source_sha256',)}))


if __name__ == '__main__':
    main()
