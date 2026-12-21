"""Prepare the live13/weight8 variant; admission still requires Lean proofs."""
import argparse
import hashlib
import json
from pathlib import Path

import shared_capacity18_stronger as stronger
from ram_cdcl import REPO, solve_cnf

DATA = REPO / 'proofs/sl3_F_2/plane65_capacity13_18/data.json'


def build(rank=18, start=231829):
    original = stronger.original
    enc, counts = stronger.build(rank, start)
    pencil_data = json.loads(original.pencil.DATA.read_text())
    data = json.loads(DATA.read_text())
    prefix_end, evaluations, table = original.layout(rank, start, pencil_data)
    planes = json.loads(original.CLUSTERS.read_text())['plane65_pair_clusters']
    assert sorted(tuple(p['plane']) for p in planes) == sorted(tuple(p) for p in data['planes'])
    directions = sorted(x for p in planes for x in p['plane'])
    assert directions == data['directions'] and len(set(directions)) == 24
    assert data['term_limit'] == 18 and data['live_lower_bound'] == 13
    assert data['point_weight_lower_bound'] == 8

    # Retain the frozen pencil, cluster, rank4-pair and mixed clauses exactly.
    tail = counts['plane_live_gates_and_counters'] + counts['plane_pair_clauses']
    del enc.clauses[-tail:]
    enc.n = prefix_end
    before_c = len(enc.clauses)
    live = []
    for mode in range(3):
        for item in planes:
            x, y, z = item['plane']
            assert x ^ y == z
            lits = [-enc.AND(-a, -b) for a, b in zip(evaluations[mode, x], evaluations[mode, y])]
            live.append(original.pencil.thresholds(enc, lits, 13)[13])
    gates = len(enc.clauses) - before_c
    enc.clauses.extend([[v] for v in live])
    point_units = [[table[mode, x][8]] for mode in range(3) for x in directions]
    assert len(live) == 24 and len(point_units) == 72
    enc.clauses.extend(point_units)
    counts = dict(counts)
    counts.pop('plane_pair_clauses')
    counts.update(plane_live_gates_and_counters=gates,
                  plane_live_new_variables=enc.n-prefix_end,
                  plane_live_unit_clauses=24, plane_point_unit_clauses=72,
                  plane_clause_type='positive threshold13 live and threshold8 point units',
                  total_new_variables=enc.n-start, total_new_clauses=len(enc.clauses))
    if rank == 18:
        assert enc.n == 378013 and len(enc.clauses) == 550257
        assert gates == 8352 and enc.n-prefix_end == 4176
    return enc, counts


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--control', action='store_true')
    a = p.parse_args()
    enc, counts = build()
    original = stronger.original
    dependencies = [Path(__file__), Path(stronger.__file__), Path(original.__file__),
                    Path(original.pencil.__file__), original.pencil.DATA,
                    original.CLUSTERS, original.RANK4, original.MIXED, DATA,
                    DATA.with_name('README.md')]
    packet = dict(rank=18, start_var=231829, variables=enc.n, clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED', counts=counts,
                  source_sha256={str(f.relative_to(REPO)): hashlib.sha256(f.read_bytes()).hexdigest()
                                 for f in dependencies})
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
        r = solve_cnf(ce.n, ce.clauses, timeout=30, cpu=31)
        for key in ('model', 'solver_output', 'checker_output'):
            r.pop(key, None)
        assert r['status'] == 'SAT_CNF_VERIFIED', r
        audit['D19_control'] = dict(r, interpretation='Known19 coordinates check emission; new theorem is for at most18')
    print(json.dumps(audit), flush=True)


if __name__ == '__main__':
    main()
