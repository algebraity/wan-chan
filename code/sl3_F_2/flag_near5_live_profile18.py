"""Prepare positive point-weight guards for the FLAG near-five profile.

At eighteen slots the three weights have zero or two entries equal to five.
If two are five, the third is at most thirteen. The frozen mathematical
proof requires formal actual-model and byte audits before admission.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf


DATA = REPO / 'proofs/sl3_F_2/flag_near5_live_profile18/data.json'
DATA_SHA = 'cddf743cd135e897bd610af81cd663e3592e7b3752138de8395f3915275d2b50'
START = 997141


def flags():
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    points = [r['x'] for r in json.loads(DATA.read_text())['flag_records']]
    assert points == sorted(set(points)) and len(points) == 21
    return points


def build(start=START):
    assert start >= 432
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        rows = []
        for x in flags():
            active = [circuits.evaluation(enc,
                      list(range(24*t+8*mode+1, 24*t+8*mode+9)), x)
                      for t in range(18)]
            high = circuits.thresholds(enc, active, 6)
            low = circuits.thresholds(enc, [-v for v in active], 14)
            rows.append(dict(low4=low[14], high6=high[6],
                             exact5=enc.AND(high[5], low[13]), inactive5=low[5]))
        tables.append(rows)
    circuit_clauses = len(enc.clauses)
    for i in range(21):
        for mode in range(3):
            others = [m for m in range(3) if m != mode]
            own = tables[mode][i]
            enc.clauses.append([own['low4'], own['high6'],
                                tables[others[0]][i]['exact5'],
                                tables[others[1]][i]['exact5']])
        enc.clauses.append([tables[m][i][key] for m in range(3)
                            for key in ('low4', 'high6')])
        for mode in range(3):
            others = [m for m in range(3) if m != mode]
            enc.clauses.append([tables[m][i][key] for m in others
                                for key in ('low4', 'high6')]
                               + [tables[mode][i]['inactive5']])
    assert len(enc.clauses)-circuit_clauses == 147
    return enc, dict(circuit_clauses=circuit_clauses, positive_profile_guards=147,
                     new_variables=enc.n-start, appended_clauses=len(enc.clauses),
                     flag_inputs=21, zero_or_two_fives_guards=84,
                     remaining_weight_upper13_guards=63)


def controls():
    """Two synthetic fixed arrays test both admissible profile patterns."""
    results = []
    for weights in [(4, 5, 5), (6, 7, 8)]:
        rows = [[int(i == 0 and t < weights[m]) for m in range(3) for i in range(8)]
                for t in range(18)]
        for x in flags():
            actual = [sum(sum(row[8*m+i] for i in range(8) if x >> i & 1) % 2
                          for row in rows) for m in range(3)]
            five = [m for m in range(3) if actual[m] == 5]
            assert len(five) in (0, 2)
            if five:
                assert actual[next(m for m in range(3) if m not in five)] <= 13
        enc, _ = build(432)
        for t, row in enumerate(rows):
            enc.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                                for i, bit in enumerate(row)])
        result = solve_cnf(enc.n, enc.clauses, timeout=30, cpu=18)
        result.pop('model', None)
        result.pop('solver_output', None)
        assert result['status'] == 'SAT_CNF_VERIFIED', result
        results.append(dict(point1_weights=list(weights), checked_FLAG_inputs=21,
                            verification=result, actual_bracket_witness_claim=False))
    return results


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--audit-out', required=True)
    parser.add_argument('--controls', action='store_true')
    args = parser.parse_args()
    enc, counts = build()
    sources = [Path(__file__), Path(circuits.__file__), DATA]
    packet = dict(rank=18, start_var=START, variables=enc.n, clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet, separators=(',', ':'))+'\n')
    audit = {k: v for k, v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(output.read_bytes()).hexdigest()
    if args.controls:
        audit['circuit_controls'] = controls()
    Path(args.audit_out).write_text(json.dumps(audit, indent=2)+'\n')
    print(json.dumps({k: v for k, v in audit.items() if k != 'circuit_controls'}, indent=2))


if __name__ == '__main__':
    main()
