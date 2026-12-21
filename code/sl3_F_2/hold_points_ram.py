"""Hold the26 checked multiset point refutations in RAM for Lean review."""
import argparse,concurrent.futures,hashlib,json,os,sys,threading,time
from pathlib import Path
from ram_cdcl import REPO,utc
from ram_capture import solve_cnf_capture
from point_multiset import encode
sys.path.insert(0,str(REPO/'code/search/packets'))
from verify_floor_chain import IndependentGeometry

def dot(a,b):return (a&b).bit_count()&1
def span(vs):
    s={0}
    for v in vs:s|={x^v for x in s}
    return frozenset(s-{0})

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',required=True);p.add_argument('--release',required=True);p.add_argument('--cpus',default='32,33,34,35');p.add_argument('--timeout',type=int,default=600);a=p.parse_args()
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True);release=Path(a.release);assert not release.exists()
    source=REPO/'proofs/sl3_F_2/multiset_floor_chain';chain=json.loads((source/'replay.json').read_text());u=json.loads((source/'u_certificates.json').read_text());geo=IndependentGeometry();jobs=[]
    assert u['chain_sha256']==hashlib.sha256((source/'replay.json').read_bytes()).hexdigest()
    for step,st in enumerate(chain['steps']):
        if st['rule']!='Pmulti':continue
        W=geo.orbit_rep[st['orbit']];pts=sorted(p for p in range(1,256) if all(not dot(p,w) for w in W));bounds={frozenset(r['U']):r['bound'] for r in u['instances'][str(step)]};cons=[];seen=set()
        for v in range(1,256):
            if v in W:continue
            U=span(list(W)+[v])
            if U in seen:continue
            seen.add(U);k=bounds[U]-st['L']
            if k>0:cons.append(([p for p in pts if any(dot(p,x) for x in U)],k))
        enc,columns,basis=encode(pts,chain['length']-st['L'],cons)
        masks=[{'mask':sum(int(b in cover)<<i for i,b in enumerate(basis)),'floor':k} for cover,k in cons]
        jobs.append((len(jobs),step,st,enc,basis,masks))
    cpus=list(map(int,a.cpus.split(',')));lock=threading.Lock();held=[]
    state={'status':'RUNNING','holder_pid':os.getpid(),'started_utc':utc(),'jobs':len(jobs),'completed':0,'release_file':str(release),'proof_storage':'transient anonymous memfds; no disk histories','chain_sha256':hashlib.sha256((source/'replay.json').read_bytes()).hexdigest()}
    def save():(out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
    save();print(json.dumps(state),flush=True)
    def work(job):
        i,step,st,enc,basis,masks=job
        with lock:cpu=cpus.pop()
        try:
            r=solve_cnf_capture(enc.n,enc.clauses,timeout=a.timeout,cpu=cpu)
            assert r['cnf_sha256']==st['verification']['cnf_sha256']
            r.update(record=i,step=step,orbit=st['orbit'],live_candidate=st['L'],count=chain['length']-st['L'],basis=basis,cover_masks=masks)
            (out/f'record{i:02}.json').write_text(json.dumps(r,indent=2)+'\n')
            with lock:
                if 'proof_fd' in r:held.append(r['proof_fd'])
                state['completed']+=1;state['observed_utc']=utc();save();print(json.dumps({k:v for k,v in r.items() if k not in ('solver_output','checker_output','cover_masks')}),flush=True)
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
