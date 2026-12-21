"""Fresh proved point-pair/live11 circuits; admission requires full Lean audit."""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as pencil
from ram_cdcl import REPO, solve_cnf

PLANE_DATA = REPO/'proofs/sl3_F_2/plane65_capacity13_18/data.json'


def build(rank=18, start=373837):
    assert rank in (18, 19)
    data = json.loads(pencil.DATA.read_text())
    enc = pencil.CNF()
    enc.n = start
    evaluations, thresholds = {}, {}
    for mode in range(3):
        for x in range(1, 256):
            lits = [pencil.evaluation(enc, list(range(24*t+8*mode+1, 24*t+8*mode+9)), x)
                    for t in range(rank)]
            evaluations[mode, x] = lits
            thresholds[mode, x] = pencil.thresholds(enc, lits, data['threshold_limits'][x])
    counts = {'direction_circuit_clauses': len(enc.clauses),
              'direction_circuit_variables': enc.n-start}
    for floor, threshold, label in ((4, 5, 'rank4'), (6, 7, 'regular')):
        xs = [x for x in range(1, 256) if data['direction_floors'][x] == floor]
        for x in xs:
            for a, b in ((0, 1), (0, 2), (1, 2)):
                enc.clauses.append([thresholds[a, x][threshold], thresholds[b, x][threshold]])
        counts[label+'_pair_clauses'] = 3*len(xs)
    planes = sorted(tuple(p) for p in json.loads(PLANE_DATA.read_text())['planes'])
    assert len(planes) == 8
    live = []
    before_n, before_c = enc.n, len(enc.clauses)
    for mode in range(3):
        for x, y, z in planes:
            assert x ^ y == z
            lits = [-enc.AND(-a, -b) for a, b in zip(evaluations[mode, x], evaluations[mode, y])]
            live.append(pencil.thresholds(enc, lits, 11)[11])
    counts.update(plane_circuit_clauses=len(enc.clauses)-before_c,
                  plane_circuit_variables=enc.n-before_n, plane_unit_clauses=24)
    enc.clauses.extend([[v] for v in live])
    counts.update(total_new_clauses=len(enc.clauses), total_new_variables=enc.n-start)
    assert counts['rank4_pair_clauses'] == 147 and counts['regular_pair_clauses'] == 618
    if rank == 18:
        assert enc.n-start == 145872 and len(enc.clauses) == 361815
        assert counts['direction_circuit_clauses'] == 353298
        assert counts['plane_circuit_variables'] == 3864 and counts['plane_circuit_clauses'] == 7728
    return enc, counts


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--control', action='store_true')
    a = p.parse_args()
    enc, counts = build()
    dependencies = [Path(__file__), Path(pencil.__file__), pencil.DATA, PLANE_DATA]
    packet = dict(rank=18, start_var=373837, variables=enc.n, clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(f.relative_to(REPO)): hashlib.sha256(f.read_bytes()).hexdigest()
                                 for f in dependencies},
                  mathematical_bounds=dict(rank4_threshold_pair=5, regular_threshold_pair=7,
                                           plane_live_bound=11))
    out = Path(a.out)
    out.write_text(json.dumps(packet, separators=(',', ':'))+'\n')
    audit = {k: v for k, v in packet.items() if k != 'clauses'}
    audit['packet_sha256'] = hashlib.sha256(out.read_bytes()).hexdigest()
    if a.control:
        from sl3 import GRAM
        terms = json.loads((REPO/'data/D19_F2.json').read_text())['terms']
        ce, _ = build(19, 456)
        for t, term in enumerate(terms):
            raw = term['a'] + term['b'] + [sum(GRAM[i][j]*term['c'][j] for j in range(8)) % 2
                                          for i in range(8)]
            ce.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)] for i, bit in enumerate(raw)])
        r = solve_cnf(ce.n, ce.clauses, timeout=30, cpu=30)
        for key in ('model', 'solver_output', 'checker_output'):
            r.pop(key, None)
        assert r['status'] == 'SAT_CNF_VERIFIED', r
        audit['D19_control'] = r
    print(json.dumps(audit), flush=True)


if __name__ == '__main__':
    main()
