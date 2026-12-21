"""Stronger variant of the frozen shared packet; no unreviewed admission."""
import argparse
import hashlib
import json
from pathlib import Path

import shared_capacity18 as original
from ram_cdcl import REPO,solve_cnf


def build(rank=18,start=231829):
    enc,counts = original.build(rank,start)
    data = json.loads(original.pencil.DATA.read_text())
    _,_,table = original.layout(rank,start,data)
    offset = counts['pencil_prefix']+counts['rank6_cluster_clauses']
    xs = [r['x'] for r in json.loads(original.RANK4.read_text())['directions']]
    stronger = [[table[a,x][5],table[b,x][5]] for x in xs for a,b in ((0,1),(0,2),(1,2))]
    assert len(stronger)==counts['rank4_clauses']==147
    enc.clauses[offset:offset+147] = stronger
    live_ids = sorted({v for c in enc.clauses[-24:] for v in c})
    assert len(live_ids)==24 and all(v>start for v in live_ids)
    enc.clauses[-24:] = [[v] for v in live_ids]
    counts = dict(counts,rank4_clause_type='binary threshold5 pairs',
                  plane_clause_type='individual positive threshold11 units')
    return enc,counts


def main():
    p=argparse.ArgumentParser();p.add_argument('--out',required=True);p.add_argument('--control',action='store_true');a=p.parse_args()
    enc,counts=build()
    deps=[Path(__file__),Path(original.__file__),REPO/'proofs/sl3_F_2/cross_mode_rank4_pairs19/README.md',REPO/'proofs/sl3_F_2/plane65_capacity11_19/README.md']
    packet=dict(rank=18,start_var=231829,variables=enc.n,clauses=enc.clauses,status='PREPARED_NOT_ADMITTED',counts=counts,
                original_packet_sha256=hashlib.sha256((REPO/'.work/sl3_F_2/shared_capacity18_packet.json').read_bytes()).hexdigest(),
                source_sha256={str(f.relative_to(REPO)):hashlib.sha256(f.read_bytes()).hexdigest() for f in deps})
    out=Path(a.out);out.write_text(json.dumps(packet,separators=(',',':'))+'\n')
    audit={k:v for k,v in packet.items() if k!='clauses'};audit['packet_sha256']=hashlib.sha256(out.read_bytes()).hexdigest()
    if a.control:
        from sl3 import GRAM
        terms=json.loads((REPO/'data/D19_F2.json').read_text())['terms'];ce,_=build(19,456)
        for t,term in enumerate(terms):
            raw=term['a']+term['b']+[sum(GRAM[i][j]*term['c'][j] for j in range(8))%2 for i in range(8)]
            ce.clauses.extend([[24*t+i+1 if bit else -(24*t+i+1)] for i,bit in enumerate(raw)])
        r=solve_cnf(ce.n,ce.clauses,timeout=30,cpu=31);r.pop('model',None);r.pop('solver_output',None);r.pop('checker_output',None)
        assert r['status']=='SAT_CNF_VERIFIED',r;audit['D19_control']=r
    print(json.dumps(audit),flush=True)


if __name__=='__main__':main()
