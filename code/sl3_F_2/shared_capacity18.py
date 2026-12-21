"""Frozen shared-counter packet preparation; no admission before Lean audit."""
import argparse
import hashlib
import json
from pathlib import Path

import pencil_capacity18 as pencil
from ram_cdcl import REPO, solve_cnf

CLUSTERS = REPO/'proofs/sl3_F_2/centralizer_tight_clusters18/clusters.json'
RANK4 = REPO/'proofs/sl3_F_2/cross_mode_rank4_18/directions.json'
MIXED = REPO/'proofs/sl3_F_2/mixed_centralizer_tight18/data.json'


def layout(rank, start, data):
    """Locate existing evaluation literals and every final-row threshold."""
    n = start
    evaluations, thresholds = {}, {}
    for mode in range(3):
        for x in range(1, 256):
            width = x.bit_count()-1
            if width:
                evaluations[mode,x] = [n+(t+1)*width for t in range(rank)]
            else:
                i = (x & -x).bit_length()-1
                evaluations[mode,x] = [24*t+8*mode+i+1 for t in range(rank)]
            n += rank*width
            k = data['threshold_limits'][x]
            n += sum(min(i,k) for i in range(1,rank+1))
            thresholds[mode,x] = {j:n-k+j for j in range(1,k+1)}
    return n, evaluations, thresholds


def build(rank=18, start=231829):
    assert rank in (18,19)
    data = json.loads(pencil.DATA.read_text())
    clusters = json.loads(CLUSTERS.read_text())
    mixed = json.loads(MIXED.read_text())
    enc = pencil.build(rank,start,data)
    n, evaluations, table = layout(rank,start,data)
    assert n == enc.n
    counts = {'pencil_prefix':len(enc.clauses)}
    pairs = clusters['forbidden_tight_position_pairs']
    assert len(pairs) == 1128
    for (m,x),(mode,y) in pairs:
        assert data['direction_floors'][x] == data['direction_floors'][y] == 6
        enc.clauses.append([table[m,x][7],table[mode,y][7]])
    counts['rank6_cluster_clauses'] = len(pairs)
    xs = [r['x'] for r in json.loads(RANK4.read_text())['directions']]
    assert sorted(xs) == [x for x in range(1,256) if data['direction_floors'][x] == 4]
    for x in xs:
        for high in range(3):
            enc.clauses.append([table[m,x][6 if m==high else 5] for m in range(3)])
    counts['rank4_clauses'] = 3*len(xs)
    pairs = mixed['forbidden_mixed_tight_pairs']
    assert len(pairs) == 588
    for (m,x),(mode,y) in pairs:
        assert data['direction_floors'][x] == 4 and data['direction_floors'][y] == 6
        enc.clauses.append([table[m,x][5],table[mode,y][7]])
    counts['mixed_clauses'] = len(pairs)
    before_n, before_c = enc.n,len(enc.clauses)
    planes = clusters['plane65_pair_clusters']
    assert len(planes) == 8
    live = {}
    for mode in range(3):
        for i,item in enumerate(planes):
            x,y,z = item['plane']
            assert x^y == z and item['pencil_orbit'] == 65
            lits = [-enc.AND(-a,-b) for a,b in zip(evaluations[mode,x],evaluations[mode,y])]
            live[mode,i] = pencil.thresholds(enc,lits,11)[11]
    counts['plane_live_gates_and_counters'] = len(enc.clauses)-before_c
    counts['plane_live_new_variables'] = enc.n-before_n
    for i in range(8):
        for a,b in ((0,1),(0,2),(1,2)):
            enc.clauses.append([live[a,i],live[b,i]])
    counts['plane_pair_clauses'] = 24
    counts['total_new_variables'] = enc.n-start
    counts['total_new_clauses'] = len(enc.clauses)
    if rank == 18:
        assert enc.n == 377701 and len(enc.clauses) == 549561
        assert counts['plane_live_new_variables'] == 3864
    return enc,counts


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--control', action='store_true')
    a = p.parse_args()
    enc,counts = build()
    dependencies = [Path(__file__),Path(pencil.__file__),pencil.DATA,CLUSTERS,RANK4,MIXED]
    packet = dict(rank=18,start_var=231829,variables=enc.n,clauses=enc.clauses,
                  status='PREPARED_NOT_ADMITTED',counts=counts,
                  source_sha256={str(f.relative_to(REPO)):hashlib.sha256(f.read_bytes()).hexdigest()
                                 for f in dependencies})
    out = Path(a.out)
    out.write_text(json.dumps(packet,separators=(',',':'))+'\n')
    audit = {k:v for k,v in packet.items() if k!='clauses'}
    audit['packet_sha256'] = hashlib.sha256(out.read_bytes()).hexdigest()
    if a.control:
        from sl3 import GRAM
        terms = json.loads((REPO/'data/D19_F2.json').read_text())['terms']
        ce,ccounts = build(19,24*19)
        for t,term in enumerate(terms):
            raw = term['a']+term['b']+[sum(GRAM[i][j]*term['c'][j] for j in range(8))%2 for i in range(8)]
            ce.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)] for i,bit in enumerate(raw)])
        r = solve_cnf(ce.n,ce.clauses,timeout=30,cpu=31)
        r.pop('model',None);r.pop('solver_output',None);r.pop('checker_output',None)
        assert r['status'] == 'SAT_CNF_VERIFIED',r
        audit['D19_control'] = dict(r,interpretation='Actual19-term factor coordinates test circuit emission; mixed cut theorem is for18')
    print(json.dumps(audit),flush=True)


if __name__ == '__main__':
    main()
