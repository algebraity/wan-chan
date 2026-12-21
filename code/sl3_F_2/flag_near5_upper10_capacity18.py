"""Prepare the near-five remaining-weight bound ten for actual rank18.

The FLAG minimal-live13 regular-pair theorem supplies the new upper bound.
Production admission requires its actual Lean theorem and full CNF audit.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from flag_near5_live_profile18 import flags
from ram_cdcl import REPO, solve_cnf


START = 1033420
DATA = REPO / 'proofs/sl3_F_2/flag_minimal_live13_middle_ten18/data.json'


def build(start=START):
    assert start >= 432
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        rows = []
        for x in flags():
            active = [circuits.evaluation(enc,
                      list(range(24 * t + 8 * mode + 1, 24 * t + 8 * mode + 9)), x)
                      for t in range(18)]
            high = circuits.thresholds(enc, active, 6)
            low = circuits.thresholds(enc, [-v for v in active], 14)
            rows.append(dict(low4=low[14], high6=high[6], inactive8=low[8]))
        tables.append(rows)
    circuit_clauses = len(enc.clauses)
    for i in range(21):
        for mode in range(3):
            others = [m for m in range(3) if m != mode]
            enc.clauses.append([tables[m][i][key] for m in others
                                for key in ('low4', 'high6')]
                               + [tables[mode][i]['inactive8']])
    assert len(enc.clauses) - circuit_clauses == 63
    return enc, dict(circuit_clauses=circuit_clauses, positive_upper10_guards=63,
                     new_variables=enc.n - start, appended_clauses=len(enc.clauses),
                     flag_inputs=21, maximum_remaining_weight=10)


def controls():
    """Fixed arrays verify the coupled and uncoupled positive circuits."""
    results = []
    for weights in [(10, 5, 5), (6, 7, 8)]:
        rows = [[int(i == 0 and t < weights[m]) for m in range(3) for i in range(8)]
                for t in range(18)]
        for x in flags():
            actual = [sum(sum(row[8 * m + i] for i in range(8) if x >> i & 1) % 2
                          for row in rows) for m in range(3)]
            for mode in range(3):
                others = [m for m in range(3) if m != mode]
                assert any(actual[m] != 5 for m in others) or actual[mode] <= 10
        enc, _ = build(432)
        for t, row in enumerate(rows):
            enc.clauses.extend([[24 * t + i + 1 if bit else -(24 * t + i + 1)]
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
    assert DATA.is_file()
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == "ef958372f5c7c78f8abb2e3ee78687cf3d4da003c669570087acd60b621a21c9"
    enc, counts = build()
    assert counts['new_variables'] == 18108 and counts['appended_clauses'] == 38223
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
    if args.controls:
        audit['circuit_controls'] = controls()
    Path(args.audit_out).write_text(json.dumps(audit, indent=2) + '\n')
    print(json.dumps({k: v for k, v in audit.items() if k != 'circuit_controls'}, indent=2))


if __name__ == '__main__':
    main()
