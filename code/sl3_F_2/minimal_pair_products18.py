"""Prepare shared XOR guards prohibiting equal pairs of term factors."""
import argparse
import hashlib
from itertools import combinations
import json
from pathlib import Path

import pencil_capacity18 as circuits
from ram_cdcl import REPO, solve_cnf


DATA = REPO / 'proofs/sl3_F_2/minimal_pair_products18/data.json'
DATA_SHA = '8d122feea371eeed7664505425fcc61ddd387694b66717719ec28910aed244af'
START = 993469


def build(start=START):
    assert start >= 432
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    data = json.loads(DATA.read_text())
    pairs = list(combinations(range(18), 2))
    assert data['term_pairs'] == [list(p) for p in pairs]
    assert data['mode_pairs'] == [[0, 1], [0, 2], [1, 2]]
    expected_gates = [[24*s+8*m+i+1, 24*t+8*m+i+1, 24*j+8*m+i]
                      for j, (s, t) in enumerate(pairs)
                      for m in range(3) for i in range(8)]
    assert data['xor_gate_raw_ids_and_tail_offsets'] == expected_gates
    offsets = [[24*j+8*m+i for m in modes for i in range(8)]
               for j in range(len(pairs)) for modes in data['mode_pairs']]
    assert data['positive_clause_tail_offsets'] == offsets
    enc = circuits.CNF()
    enc.n = start
    outputs = []
    for left, right, offset in expected_gates:
        output = enc.XOR(left, right)
        assert output == start+offset+1
        outputs.append(output)
    circuit_clauses = len(enc.clauses)
    enc.clauses.extend([[outputs[i] for i in row] for row in offsets])
    assert enc.n-start == 3672 and len(enc.clauses) == 15147
    return enc, dict(shared_xor_variables=3672, circuit_clauses=circuit_clauses,
                     positive_pair_guards=459, new_variables=3672,
                     appended_clauses=15147)


def control():
    """A fixed eighteen-slot subset of a known witness tests all guards."""
    from sl3 import GRAM
    terms = json.loads((REPO / 'data/D19_F2.json').read_text())['terms'][:18]
    rows = [term['a']+term['b']+[
            sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2
            for i in range(8)] for term in terms]
    for left, right in combinations(rows, 2):
        for a, b in combinations(range(3), 2):
            assert left[8*a:8*a+8] != right[8*a:8*a+8] or left[8*b:8*b+8] != right[8*b:8*b+8]
    enc, _ = build(432)
    for t, row in enumerate(rows):
        enc.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)]
                            for i, bit in enumerate(row)])
    result = solve_cnf(enc.n, enc.clauses, timeout=30, cpu=18)
    result.pop('model', None)
    result.pop('solver_output', None)
    assert result['status'] == 'SAT_CNF_VERIFIED', result
    return dict(source='data/D19_F2.json', truncated_to_slots=18,
                verification=result, actual_bracket_witness_claim=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--audit-out', required=True)
    parser.add_argument('--control', action='store_true')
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
    if args.control:
        audit['circuit_control'] = control()
    Path(args.audit_out).write_text(json.dumps(audit, indent=2)+'\n')
    print(json.dumps({k: v for k, v in audit.items() if k != 'circuit_control'}, indent=2))


if __name__ == '__main__':
    main()
