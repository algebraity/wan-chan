"""Hold checked generic-TC LRAT certificates in RAM until explicit Lean release."""
import argparse,concurrent.futures,json,os,sys,threading,time
from pathlib import Path
from ram_cdcl import REPO,utc
from ram_capture import solve_cnf_capture
sys.path.insert(0,str(REPO/'code/search/packets'));sys.path.insert(0,str(REPO/'code/sat'))
import subspace3_rank_lib as sub3
import check_centralizer as cc

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',required=True);p.add_argument('--release',required=True)
    p.add_argument('--cpus',default='28,29,30,31');p.add_argument('--timeout',type=int,default=600);p.add_argument('--indices',default=','.join(str(i) for i in range(23) if i!=13));a=p.parse_args()
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True);release=Path(a.release);assert not release.exists()
    records=json.loads((REPO/'code/search/packets/subspace3_ranks.json').read_text())['orbits'];jobs=[]
    for i in map(int,a.indices.split(',')):
        rec=records[i];S=sub3.restricted(rec['basis']);old=cc.TERMS
        try:cc.TERMS=rec['rank']-1;enc=cc.encode(S)
        finally:cc.TERMS=old
        jobs.append((i,rec,enc))
    cpus=list(map(int,a.cpus.split(',')));lock=threading.Lock();held=[]
    state={'status':'RUNNING','holder_pid':os.getpid(),'started_utc':utc(),'jobs':len(jobs),'completed':0,'release_file':str(release),'proof_storage':'transient anonymous memfds; no disk histories'}
    def save():(out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
    save();print(json.dumps(state),flush=True)
    def work(job):
        i,rec,enc=job
        with lock:cpu=cpus.pop()
        try:
            r=solve_cnf_capture(enc.n,enc.clauses,timeout=a.timeout,cpu=cpu);r.update(record=i,basis=rec['basis'],rank_lower_bound=rec['rank'])
            (out/f'record{i:02}.json').write_text(json.dumps(r,indent=2)+'\n')
            with lock:
                if 'proof_fd' in r:held.append(r['proof_fd'])
                state['completed']+=1;state['observed_utc']=utc();save();print(json.dumps({k:v for k,v in r.items() if k not in ('solver_output','checker_output')}),flush=True)
            return r
        finally:
            with lock:cpus.append(cpu)
    try:
        with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:results=list(pool.map(work,jobs))
        state.update(status='RAM_CERTIFICATES_READY' if all(r['status']=='UNSAT_VERIFIED' for r in results) else 'INCOMPLETE_RAM_CERTIFICATES',proof_bytes=sum(r.get('proof_bytes',0) for r in results));save();print(json.dumps(state),flush=True)
        while not release.exists():time.sleep(1)
        state.update(status='RELEASED_AFTER_LEAN_REVIEW',stopped_utc=utc());save();print(json.dumps(state),flush=True)
    finally:
        for fd in held:os.close(fd)

if __name__=='__main__':main()
