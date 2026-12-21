"""Prepare fresh positive flag guards; never admit an unverified packet.

At length18, flag weight>=6 forces both opposite radical-live counts>=14.
A tight weight4 forces every slot outside its active set live in both
opposite restrictions. Counting inactive inputs keeps all guard thresholds
positive despite the inherited one-direction counter semantics.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf

DATA = REPO/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
START = 552517


def flags():
    records = [r for r in json.loads(DATA.read_text())['directions']
               if r['type'] == 'flag']
    assert len(records) == 21
    assert [r['x'] for r in records] == sorted(r['x'] for r in records)
    assert all(r['slice_rank'] == 4 and r['restriction_rank_lower'] == 13
               and len(r['radical_basis']) == 4 for r in records)
    return records


def build(rank=18, start=START, guards=True):
    assert rank in (18, 19)
    assert rank == 18 or not guards
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        rows = []
        for rec in flags():
            active, live = [], []
            for t in range(rank):
                raw = list(range(24*t+8*mode+1, 24*t+8*mode+9))
                active.append(circuits.evaluation(enc, raw, rec['x']))
                values = [circuits.evaluation(enc, raw, z)
                          for z in rec['radical_basis']]
                value = values[0]
                for other in values[1:]:
                    value = -enc.AND(-value, -other)
                live.append(value)
            weight5 = circuits.thresholds(enc, active, 5)[5]
            inactive13 = circuits.thresholds(enc, [-v for v in active], 13)[13]
            live14 = circuits.thresholds(enc, live, 14)[14]
            rows.append(dict(active=active, live=live, weight5=weight5,
                             inactive13=inactive13, live14=live14))
        tables.append(rows)
    circuit_clauses = len(enc.clauses)
    high_guards, tight_guards = [], []
    if guards:
        for mode in range(3):
            for i in range(21):
                own = tables[mode][i]
                for opposite in range(3):
                    if opposite == mode:
                        continue
                    other = tables[opposite][i]
                    high_guards.append([own['inactive13'], other['live14']])
                    for t in range(rank):
                        tight_guards.append([own['weight5'], own['active'][t],
                                             other['live'][t]])
        assert len(high_guards) == 126 and len(tight_guards) == 2268
    enc.clauses.extend(high_guards)
    enc.clauses.extend(tight_guards)
    counts = dict(circuit_clauses=circuit_clauses,
                  positive_high_weight_guards=len(high_guards),
                  tight4_slot_guards=len(tight_guards),
                  new_variables=enc.n-start, appended_clauses=len(enc.clauses))
    return enc, counts


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--audit-out', required=True)
    parser.add_argument('--control', action='store_true')
    args = parser.parse_args()
    enc, counts = build()
    sources = [Path(__file__), Path(circuits.__file__), DATA]
    packet = dict(rank=18, start_var=START, variables=enc.n,
                  clauses=enc.clauses, status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet, separators=(',', ':'))+'\n')
    audit = {k:v for k,v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(output.read_bytes()).hexdigest()
    if args.control:
        from sl3 import GRAM
        terms = json.loads((REPO/'data/D19_F2.json').read_text())['terms']
        control, _ = build(19, 456, guards=False)
        for t, term in enumerate(terms):
            bits = term['a']+term['b']+[
                sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2 for i in range(8)]
            control.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                                    for i, bit in enumerate(bits)])
        result = solve_cnf(control.n, control.clauses, timeout=30, cpu=26)
        result.pop('model', None)
        assert result['status'] == 'SAT_CNF_VERIFIED', result
        result['interpretation'] = 'Actual19 circuit-only control; all18-specific guards omitted'
        audit['D19_circuit_control'] = result
    Path(args.audit_out).write_text(json.dumps(audit, indent=2)+'\n')
    print(json.dumps(audit))


if __name__ == '__main__':
    main()
