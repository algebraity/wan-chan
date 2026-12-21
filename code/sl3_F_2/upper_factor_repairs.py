"""Constructive rank18 search with fixed families repaired from rank19 witnesses.

This is an upper-bound ansatz. Solver-negative outcomes have no unrestricted
rank implication. Every positive model must satisfy the entire encoded CNF and
all512 bracket coefficients before its decomposition is retained.
"""
import argparse
import collections
import concurrent.futures
import hashlib
import json
import os
from pathlib import Path
import subprocess
import threading
import time
import upper_fixed_family as f
from ram_cdcl import utc


def main():
    p=argparse.ArgumentParser();p.add_argument('candidates');p.add_argument('--max-jobs',type=int,default=64)
    p.add_argument('--seconds',type=float,default=120);p.add_argument('--cpus',default='16,17,18,19');p.add_argument('--out',required=True)
    a=p.parse_args();d=json.loads(Path(a.candidates).read_text());jobs=d['candidates'][:a.max_jobs]
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    cpus=collections.deque(map(int,a.cpus.split(',')));lock=threading.Lock()
    state={'status':'RUNNING','controller_pid':os.getpid(),'started_utc':utc(),'jobs':len(jobs),'completed':0,
           'input_sha256':hashlib.sha256(Path(a.candidates).read_bytes()).hexdigest(),'input':a.candidates,
           'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'scope':'constructive upper ansatz; negative outcomes do not prove rank bounds'}
    def write_state():(out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
    write_state();print(json.dumps(state),flush=True)
    def run(item):
        idx,candidate=item
        with lock:cpu=cpus.popleft()
        try:
            A=candidate['factors'];target,order=f.target_permute(candidate['mode']);assert len(A)==18 and all(0<v<256 for v in A)
            assert all(sum((x&p).bit_count()%2 for p in A)>=rank for x,rank in f.u.contraction_ranks(target,(8,8,8),0))
            cn,b,c=f.encode_fixed(A,target);text=f'p cnf {cn.n} {len(cn.clauses)}\n'+''.join(' '.join(map(str,q))+' 0\n' for q in cn.clauses)
            path=out/f'job{idx:04}.cnf';path.write_text(text);started=utc();t=time.monotonic()
            try:
                res=subprocess.run(['taskset','-c',str(cpu),str(f.u.CADICAL),'-q',f'--seed={idx}',str(path)],capture_output=True,text=True,timeout=a.seconds)
                status={10:'SAT',20:'ANSATZ_UNSAT_UNVERIFIED'}.get(res.returncode,'UNKNOWN_EXIT')
            except subprocess.TimeoutExpired:status='UNKNOWN_TIMEOUT';res=None
            r={'job':idx,'status':status,'started_utc':started,'stopped_utc':utc(),'elapsed_s':round(time.monotonic()-t,3),
               'mode':candidate['mode'],'factors':A,'variables':cn.n,'clauses':len(cn.clauses),'cnf_sha256':hashlib.sha256(text.encode()).hexdigest()}
            if status=='SAT':
                model={abs(int(v)):int(v)>0 for line in res.stdout.splitlines() if line.startswith('v ') for v in line.split()[1:] if v!='0'}
                assert all(any(model[abs(v)]==(v>0) for v in q) for q in cn.clauses)
                terms=[]
                for s,av in enumerate(A):
                    vals=[av,sum(int(model[v])<<j for j,v in enumerate(b[s])),sum(int(model[v])<<k for k,v in enumerate(c[s]))]
                    term=[0]*3
                    for m,v in zip(order,vals):term[m]=v
                    if all(term):terms.append(tuple(term))
                assert f.u.fullcheck(terms)
                name=f'FOUND_r{len(terms)}_job{idx}.json';(out/name).write_text(json.dumps({'rank':len(terms),'terms':[f.u.unpack(t) for t in terms]},indent=2)+'\n')
                r.update(status='SAT_BRACKET_VERIFIED',rank=len(terms),witness=name)
            path.unlink()
            with lock:
                with (out/'results.jsonl').open('a') as file:file.write(json.dumps(r)+'\n')
                state['completed']+=1;state['observed_utc']=utc();write_state()
                print(json.dumps({k:v for k,v in r.items() if k!='factors'}),flush=True)
        finally:
            with lock:cpus.append(cpu)
    with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:list(pool.map(run,enumerate(jobs)))
    state.update(status='COMPLETED',stopped_utc=utc());write_state();print(json.dumps(state),flush=True)

if __name__=='__main__':main()
