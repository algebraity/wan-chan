"""Prepare the three positive low-direction clauses; never admit them.

Every actual eighteen-term factor family must have a rank-four input of
weight at most six. Formal actual-model composition is required before
this packet can enter the append-only production manifest.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf


DATA = REPO / 'proofs/sl3_F_2/rank4_low_direction18/data.json'
START = 966289


def directions():
    data = json.loads(DATA.read_text())
    points = data['rank4_directions']
    assert points == sorted(set(points)) and len(points) == 49
    assert data['padded_length'] == 18 and data['threshold_inactive'] == 12
    return points


def build(start=START):
    enc = circuits.CNF()
    enc.n = start
    tables = []
    for mode in range(3):
        table = []
        for x in directions():
            active = [circuits.evaluation(enc,
                      list(range(24*t+8*mode+1, 24*t+8*mode+9)), x)
                      for t in range(18)]
            table.append(circuits.thresholds(enc, [-v for v in active], 12)[12])
        tables.append(table)
    circuit_clauses = len(enc.clauses)
    enc.clauses.extend(tables)
    return enc, dict(circuit_clauses=circuit_clauses, positive_mode_clauses=3,
                     new_variables=enc.n-start, appended_clauses=len(enc.clauses),
                     rank4_inputs=49, inactive_threshold=12)


def controls():
    """SAT clause checks on fixed eighteen-slot arrays with known low inputs.

These arrays are truncations of known witnesses. They are circuit controls,
not asserted decompositions of the bracket.
"""
    from sl3 import GRAM
    results = []
    for name in ('D19_F2.json', 'D20_F2.json'):
        terms = json.loads((REPO / 'data' / name).read_text())['terms'][:18]
        assert len(terms) == 18
        rows = [term['a']+term['b']+[
                sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2
                for i in range(8)] for term in terms]
        witnesses = []
        for mode in range(3):
            weights = [(sum(sum(row[8*mode+i] for i in range(8) if x >> i & 1) % 2
                            for row in rows), x) for x in directions()]
            weight, x = min(weights)
            assert weight <= 6
            witnesses.append(dict(mode=mode, input=x, active_weight=weight))
        enc, _ = build(432)
        for t, row in enumerate(rows):
            enc.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                                for i, bit in enumerate(row)])
        result = solve_cnf(enc.n, enc.clauses, timeout=30, cpu=18)
        result.pop('model', None)
        result.pop('solver_output', None)
        assert result['status'] == 'SAT_CNF_VERIFIED', result
        results.append(dict(source=name, truncated_to_slots=18,
                            low_input_witnesses=witnesses, verification=result,
                            actual_bracket_witness_claim=False))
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
