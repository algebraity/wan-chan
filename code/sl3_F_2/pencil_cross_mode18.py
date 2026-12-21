"""Prepare, without admitting, pencil bounds plus cross-mode weight cuts.

The frozen pencil emitter is unchanged. Its existing final threshold literals
are located from the exact allocation counts; the cross-mode cuts allocate no
new variables. The appended packet needs a complete Lean semantic theorem.
"""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as pencil
from ram_cdcl import REPO, solve_cnf

DIRECTIONS = REPO / 'proofs/sl3_F_2/cross_mode_directions18/directions.json'


def threshold_seven_ids(start_var, data):
    """Mirror only allocation sizes of the existing XOR/counter builders."""
    nxt = start_var
    tables = []
    for mode in range(3):
        table = {}
        for z in range(1, 256):
            nxt += 18 * (z.bit_count() - 1)
            k = data['threshold_limits'][z]
            nxt += sum(min(i, k) for i in range(1, 19))
            if k >= 7:
                table[z] = nxt - k + 7
        tables.append(table)
    return nxt, tables


def build(start_var=231829):
    data = json.loads(pencil.DATA.read_text())
    enc = pencil.build(18, start_var, data)
    end_var, tables = threshold_seven_ids(start_var, data)
    assert end_var == enc.n
    directions = json.loads(DIRECTIONS.read_text())['witnesses']
    assert len(directions) == 206
    xs = [w['x'] for w in directions]
    assert xs == sorted(set(xs))
    assert set(xs) == {x for x in range(1, 256) if data['direction_floors'][x] == 6}
    prefix_count = len(enc.clauses)
    for x in xs:
        for a, b in ((0, 1), (0, 2), (1, 2)):
            enc.clauses.append([tables[a][x], tables[b][x]])
    assert len(enc.clauses) - prefix_count == 618
    return enc, prefix_count


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--pencil-packet', required=True)
    p.add_argument('--synthetic-control')
    a = p.parse_args()
    enc, prefix_count = build()
    frozen_path = Path(a.pencil_packet)
    frozen = json.loads(frozen_path.read_text())
    assert frozen['variables'] == enc.n
    assert frozen['start_var'] == 231829
    assert frozen['clauses'] == enc.clauses[:prefix_count]
    packet = dict(rank=18, start_var=231829, variables=enc.n,
                  clauses=enc.clauses, status='PREPARED_NOT_ADMITTED',
                  scope='Requires exact pencil and cross-mode Lean semantics',
                  pencil_prefix_clauses=prefix_count, cross_mode_clauses=618,
                  pencil_packet_sha256=hashlib.sha256(frozen_path.read_bytes()).hexdigest(),
                  pencil_emitter_sha256=hashlib.sha256(Path(pencil.__file__).read_bytes()).hexdigest(),
                  pencil_data_sha256=hashlib.sha256(pencil.DATA.read_bytes()).hexdigest(),
                  directions_sha256=hashlib.sha256(DIRECTIONS.read_bytes()).hexdigest(),
                  source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    out = Path(a.out)
    out.write_text(json.dumps(packet, separators=(',', ':')) + '\n')
    audit = {k: v for k, v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(out.read_bytes()).hexdigest()
    audit['new_variables'] = enc.n - packet['start_var']
    audit['new_clauses'] = len(enc.clauses)
    if a.synthetic_control:
        source = json.loads(Path(a.synthetic_control).read_text())
        family = source['lex_ordered_trace_A']
        assert len(family) == 18
        for t, cov in enumerate(family):
            for mode in range(3):
                for j in range(8):
                    lit = 24 * t + 8 * mode + j + 1
                    enc.clauses.append([lit if (cov >> j) & 1 else -lit])
        control = solve_cnf(enc.n, enc.clauses, timeout=30, cpu=30)
        control.pop('model', None)
        control.pop('solver_output', None)
        control.pop('checker_output', None)
        assert control['status'] == 'SAT_CNF_VERIFIED', control
        audit['synthetic_control'] = dict(
            **control, source=str(a.synthetic_control),
            source_sha256=hashlib.sha256(Path(a.synthetic_control).read_bytes()).hexdigest(),
            interpretation='Circuit control only: repeated family in all modes; no tensor equations')
    print(json.dumps(audit), flush=True)


if __name__ == '__main__':
    main()
