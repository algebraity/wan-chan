"""Prepare the eight exceptional-plane live-count constraints for length18.

The packet is only admitted after the matching Lean proof and clause-composition
review. Each constraint counts slots whose trace covector is nonzero on a plane,
using exact XOR gates, OR=-AND(-x,-y), and the inherited one-direction counter.
"""
import argparse,hashlib,json,sys
from pathlib import Path
from ram_cdcl import REPO,solve_cnf
sys.path.insert(0,str(REPO/'code/search'))
sys.path.insert(0,str(REPO/'code/search/packets'))
sys.path.insert(0,str(REPO/'code/sat'))
from pencil_weights17 import all_pencils
from check_centralizer import CNF,evaluation


def build(rank,start_var,floor=10):
    assert start_var>=24*rank
    planes=sorted((sorted(W) for W,R in all_pencils().items() if R==9))
    assert len(planes)==8
    enc=CNF();enc.n=start_var
    for mode in range(3):
        for x,y,_ in planes:
            live=[]
            for t in range(rank):
                f=list(range(24*t+8*mode+1,24*t+8*mode+9))
                a=evaluation(enc,f,x);b=evaluation(enc,f,y)
                live.append(-enc.AND(-a,-b))
            enc.clauses.append([enc.at_least(live,floor)])
    return enc,planes


def main():
    p=argparse.ArgumentParser();p.add_argument('--start-var',type=int,default=225133);p.add_argument('--out');p.add_argument('--positive-controls',action='store_true');a=p.parse_args()
    if a.positive_controls:
        sys.path.insert(0,str(REPO/'code/verification'));from sl3 import GRAM
        for name in ('D19_F2.json','D20_F2.json'):
            ts=json.loads((REPO/'data'/name).read_text())['terms'];enc,_=build(len(ts),24*len(ts),9)
            for t,d in enumerate(ts):
                c=d['c'];gc=[sum(GRAM[k][l]*c[l] for l in range(8))%2 for k in range(8)]
                for i,bit in enumerate(d['a']+d['b']+gc):enc.clauses.append([24*t+i+1 if bit else -(24*t+i+1)])
            r=solve_cnf(enc.n,enc.clauses,cpu=27,timeout=30);assert r['status']=='SAT_CNF_VERIFIED',r
            print(name,'positive pencil circuit control passed',enc.n,len(enc.clauses),flush=True)
        return
    assert a.out
    enc,planes=build(18,a.start_var)
    packet={'rank':18,'floor':10,'start_var':a.start_var,'variables':enc.n,'clauses':enc.clauses,'planes':planes,
            'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'status':'PREPARED_NOT_ADMITTED'}
    out=Path(a.out);out.write_text(json.dumps(packet,separators=(',',':'))+'\n')
    print(json.dumps({'status':packet['status'],'new_variables':enc.n-a.start_var,'new_clauses':len(enc.clauses),'packet_sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'out':str(out)}),flush=True)

if __name__=='__main__':main()
