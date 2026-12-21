"""Regenerate generic-TC 3D restriction refutations with RAM-only verification.

Use only with the matching Lean tables and their symmetry, radical, map and
transport checks. The old catalog CNF hashes belong to a different encoder;
this runner records the new exact DIMACS hashes rather than trusting old pins.
"""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import sys
import threading
from ram_cdcl import REPO,solve_cnf,utc
sys.path.insert(0,str(REPO/'code/search/packets'))
sys.path.insert(0,str(REPO/'code/sat'))
import subspace3_rank_lib as sub3
import check_centralizer as cc


def main():
    p=argparse.ArgumentParser();p.add_argument('--indices',default=','.join(str(i) for i in range(23) if i!=13))
    p.add_argument('--cpus',default='28,29,30,31,32,33,34,35');p.add_argument('--timeout',type=int,default=600);p.add_argument('--out',required=True)
    a=p.parse_args();out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    source=REPO/'code/search/packets/subspace3_ranks.json';records=json.loads(source.read_text())['orbits'];jobs=[]
    for i in map(int,a.indices.split(',')):
        rec=records[i];S=sub3.restricted(rec['basis']);old=cc.TERMS
        try:cc.TERMS=rec['rank']-1;enc=cc.encode(S)
        finally:cc.TERMS=old
        jobs.append((i,rec,S,enc))
    lock=threading.Lock();cpus=list(map(int,a.cpus.split(',')))
    status={'status':'RUNNING','started_utc':utc(),'jobs':len(jobs),'completed':0,'input_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),
            'encoder':'code/sat/check_centralizer.py (generic TC)','scope':'3D restriction certificate replay; global rank implication requires Lean transport and chain audit'}
    (out/'status.json').write_text(json.dumps(status,indent=2)+'\n');print(json.dumps(status),flush=True)
    def work(job):
        i,rec,S,enc=job
        with lock:cpu=cpus.pop()
        try:
            def started(r):
                r.update(record=i,rank=rec['rank'],basis=rec['basis'],status='RUNNING')
                (out/f'record{i:02}.json').write_text(json.dumps(r,indent=2)+'\n')
            r=solve_cnf(enc.n,enc.clauses,timeout=a.timeout,cpu=cpu,on_started=started)
            r.pop('model',None);r.update(record=i,rank_lower_bound=rec['rank'],basis=rec['basis'],shape=[3,len(S[0]),len(S[0][0])],
                                       table=[[sum(b<<k for k,b in enumerate(row)) for row in M] for M in S])
            (out/f'record{i:02}.json').write_text(json.dumps(r,indent=2)+'\n')
            with lock:
                status['completed']+=1;(out/'status.json').write_text(json.dumps(status,indent=2)+'\n')
                print(json.dumps({k:v for k,v in r.items() if k not in ('table','solver_output','checker_output')}),flush=True)
            return r
        finally:
            with lock:cpus.append(cpu)
    with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:results=list(pool.map(work,jobs))
    status.update(status='ALL_UNSAT_VERIFIED' if all(r['status']=='UNSAT_VERIFIED' for r in results) else 'INCOMPLETE',stopped_utc=utc())
    (out/'status.json').write_text(json.dumps(status,indent=2)+'\n');print(json.dumps(status),flush=True)

if __name__=='__main__':main()
