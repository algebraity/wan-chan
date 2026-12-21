"""Prepare shared-counter pencil inequalities; never admit an unchecked packet.

For each plane, wt(x)+wt(y)+wt(x+y)>=2*R. Only the elementary
contraction ranks 4/6 are used as component floors. Gates and counters mirror
the existing Lean builders, and all final-row threshold literals are shared.
"""
import argparse
import ast
import hashlib
import json
import re
import sys
from pathlib import Path

from ram_cdcl import REPO, solve_cnf
sys.path.insert(0, str(REPO/'code/search'))
sys.path.insert(0, str(REPO/'code/search/packets'))
sys.path.insert(0, str(REPO/'code/sat'))
from check_centralizer import CNF, evaluation
from pencil_weights17 import RANKS, apply_aut
import symmetry
from sl3 import GRAM, TAU, contraction, pack, rank2

DATA = REPO/'proofs/sl3_F_2/pencil_capacity18/data.json'


def make_data():
    orbits = json.loads(RANKS.read_text())['orbits']
    auts = symmetry.automorphisms()
    # The witness indices must refer to exactly the Lean automorphism order.
    lean = (REPO/'lean/Sl3RankComp/AutData.lean').read_text()
    match = re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])', lean)
    assert match is not None
    assert ast.literal_eval(match.group(1)) == [list(a) for a in auts]
    assert len(auts) == 336
    lean_pencils = (REPO/'lean/Sl3RankComp/PencilData.lean').read_text()
    match = re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])', lean_pencils)
    assert match is not None
    assert [(r['rep'][0],r['rep'][1],r['rank']) for r in orbits] == [r[:3] for r in ast.literal_eval(match.group(1))]
    planes = {}
    for i, rec in enumerate(orbits):
        for j, aut in enumerate(auts):
            x, y = (apply_aut(aut, a) for a in rec['rep'][:2])
            points = tuple(sorted((x, y, x ^ y)))
            item = dict(points=list(points), rank=rec['rank'], witness=i*336+j)
            if points in planes:
                assert planes[points]['rank'] == item['rank']
            else:
                planes[points] = item
    assert len(planes) == 10795
    floors = [0]+[rank2([pack(r) for r in contraction(TAU, 0, z)]) for z in range(1,256)]
    assert set(floors[1:]) == {4,6}
    limits = [0]*256
    for item in planes.values():
        k = 2*item['rank']-sum(floors[z] for z in item['points'])
        if k > 0:
            for z in item['points']:
                limits[z] = max(limits[z], floors[z]+k)
    assert all(0 < k <= 18 for k in limits[1:])
    dependencies = [RANKS, RANKS.with_name('pencil_weights17.py'), REPO/'code/sat/check_centralizer.py',
                    REPO/'code/search/symmetry.py', REPO/'code/verification/sl3.py',
                    REPO/'lean/Sl3RankComp/AutData.lean', REPO/'lean/Sl3RankComp/PencilData.lean']
    return dict(direction_floors=floors, threshold_limits=limits,
                pencils=[planes[p] for p in sorted(planes)],
                source_sha256={str(p.relative_to(REPO)):hashlib.sha256(p.read_bytes()).hexdigest()
                               for p in dependencies})


def thresholds(enc, lits, k):
    """Expose the whole final row of the inherited one-direction counter."""
    prev = {}
    for i, lit in enumerate(lits, 1):
        cur = {}
        for j in range(1, min(i,k)+1):
            v = enc.var()
            cur[j] = v
            keep = [prev[j]] if j in prev else []
            enc.clauses.append([-v]+keep+[lit])
            if j > 1:
                enc.clauses.append([-v]+keep+[prev[j-1]])
        prev = cur
    assert k <= len(lits)
    return prev


def build(rank, start_var, data=None):
    assert rank >= 10 and start_var >= 24*rank
    data = json.loads(DATA.read_text()) if data is None else data
    enc = CNF()
    enc.n = start_var
    floors, limits = data['direction_floors'], data['threshold_limits']
    for mode in range(3):
        table = {}
        for z in range(1,256):
            lits = [evaluation(enc, list(range(24*t+8*mode+1,24*t+8*mode+9)), z)
                    for t in range(rank)]
            table[z] = thresholds(enc, lits, limits[z])
        for item in data['pencils']:
            x,y,z = item['points']
            k = 2*item['rank']-floors[x]-floors[y]-floors[z]
            for jx in range(max(0,k)):
                for jy in range(k-jx):
                    jz = k-1-jx-jy
                    enc.clauses.append([table[x][floors[x]+jx+1],
                                        table[y][floors[y]+jy+1],
                                        table[z][floors[z]+jz+1]])
    return enc


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--write-data', action='store_true')
    parser.add_argument('--positive-controls', action='store_true')
    parser.add_argument('--start-var', type=int, default=231829)
    parser.add_argument('--out')
    args = parser.parse_args()
    if args.write_data:
        DATA.parent.mkdir(parents=True, exist_ok=True)
        DATA.write_text(json.dumps(make_data(), separators=(',',':'))+'\n')
        print('Wrote 10795 pencil records with Lean-indexed witnesses', flush=True)
        return
    if args.positive_controls:
        for name in ('D19_F2.json', 'D20_F2.json'):
            terms = json.loads((REPO/'data'/name).read_text())['terms']
            enc = build(len(terms), 24*len(terms))
            for t, term in enumerate(terms):
                c = term['c']
                gc = [sum(GRAM[k][j]*c[j] for j in range(8)) % 2 for k in range(8)]
                for i, bit in enumerate(term['a']+term['b']+gc):
                    enc.clauses.append([24*t+i+1 if bit else -(24*t+i+1)])
            result = solve_cnf(enc.n,enc.clauses,timeout=30,cpu=26)
            result.pop('model',None)
            assert result['status'] == 'SAT_CNF_VERIFIED', result
            print(json.dumps({'control':name,**result}),flush=True)
        return
    assert args.out
    enc = build(18,args.start_var)
    packet = dict(rank=18,start_var=args.start_var,variables=enc.n,clauses=enc.clauses,
                  data_sha256=hashlib.sha256(DATA.read_bytes()).hexdigest(),
                  source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  status='PREPARED_NOT_ADMITTED')
    out = Path(args.out)
    out.write_text(json.dumps(packet,separators=(',',':'))+'\n')
    print(json.dumps(dict(status=packet['status'],new_variables=enc.n-args.start_var,
                         new_clauses=len(enc.clauses),packet_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),
                         out=str(out))),flush=True)


if __name__ == '__main__':
    main()
