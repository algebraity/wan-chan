"""Prepare the reviewed double-ten coupling cut; no production admission."""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from flag_near5_live_profile18 import flags
from ram_cdcl import REPO, solve_cnf


START = 1033420
DATA = REPO / 'proofs/sl3_F_2/flag_near5_double_ten_residual18/data.json'
DATA_SHA = 'baf71943c0eba81b3018d3b7eeb87e8e1993a0ff7902fe22e03b155c6cf4ff31'


def pairs():
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    records = json.loads(DATA.read_text())['all_ordered_actual_pair_transports']
    result = sorted((r['x'], r['y']) for r in records)
    assert len(result) == len(set(result)) == 84
    assert all(x != y and x in flags() and y in flags() for x, y in result)
    return result


def build(start=START):
    assert start >= 432
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        points = {}
        for x in flags():
            active = [circuits.evaluation(enc,
                      list(range(24 * t + 8 * mode + 1, 24 * t + 8 * mode + 9)), x)
                      for t in range(18)]
            high = circuits.thresholds(enc, active, 11)
            inactive = circuits.thresholds(enc, [-v for v in active], 14)
            points[x] = dict(low4=inactive[14], high6=high[6],
                             low9=inactive[9], high11=high[11])
        tables.append(points)
    circuit_clauses = len(enc.clauses)
    for x, y in pairs():
        for mode in range(3):
            for other in range(3):
                if other == mode:
                    continue
                enc.clauses.append([tables[mode][p][key] for p in (x, y)
                                    for key in ('low4', 'high6')]
                                   + [tables[other][x][key] for key in ('low9', 'high11')])
    assert len(enc.clauses) - circuit_clauses == 504
    return enc, dict(circuit_clauses=circuit_clauses, positive_double_ten_guards=504,
                     new_variables=enc.n - start, appended_clauses=len(enc.clauses),
                     flag_inputs=21, ordered_commuting_pairs=84)


def controls():
    """Positive controls exercise allowed repeated fives and isolated tens."""
    results = []
    for weights in [(5, 11, 6), (6, 10, 6)]:
        rows = [[int(i == 0 and t < weights[m]) for m in range(3) for i in range(8)]
                for t in range(18)]
        point_weights = {
            (m, x): sum(sum(row[8 * m + i] for i in range(8) if x >> i & 1) % 2
                        for row in rows)
            for m in range(3) for x in flags()}
        for x, y in pairs():
            for mode in range(3):
                for other in range(3):
                    if other != mode:
                        assert (point_weights[mode, x] != 5 or point_weights[mode, y] != 5
                                or point_weights[other, x] != 10)
        enc, _ = build(432)
        for t, row in enumerate(rows):
            enc.clauses.extend([[24 * t + i + 1 if bit else -(24 * t + i + 1)]
                               for i, bit in enumerate(row)])
        result = solve_cnf(enc.n, enc.clauses, timeout=30, cpu=18)
        result.pop('model', None)
        result.pop('solver_output', None)
        assert result['status'] == 'SAT_CNF_VERIFIED', result
        results.append(dict(point1_weights=list(weights), checked_guards=504,
                            verification=result, actual_bracket_witness_claim=False))
    return results


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--audit-out', required=True)
    parser.add_argument('--controls', action='store_true')
    args = parser.parse_args()
    enc, counts = build()
    sources = [Path(__file__), Path(circuits.__file__),
               REPO / 'code/sl3_F_2/flag_near5_live_profile18.py', DATA]
    packet = dict(rank=18, start_var=START, variables=enc.n, clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(p.relative_to(REPO)): hashlib.sha256(p.read_bytes()).hexdigest()
                                 for p in sources})
    output = Path(args.out)
    output.write_text(json.dumps(packet, separators=(',', ':')) + '\n')
    audit = {k: v for k, v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(output.read_bytes()).hexdigest()
    audit['actual_Lean_bridge_pending'] = True
    audit['exact_full_CNF_Lean_bridge_pending'] = True
    if args.controls:
        audit['circuit_controls'] = controls()
    Path(args.audit_out).write_text(json.dumps(audit, indent=2) + '\n')
    print(json.dumps({k: v for k, v in audit.items() if k != 'circuit_controls'}, indent=2))


if __name__ == '__main__':
    main()
