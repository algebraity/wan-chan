"""Upper-bound ansatz: one fixed factor family, other two entirely free."""
import argparse,collections,concurrent.futures,datetime,hashlib,itertools,json,os,subprocess,sys,threading,time
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import upper_neighborhood as u
ROOT=u.ROOT
TARGET=u.packed_tensor([(1<<i,1<<j,sum(u.TENSOR[i][j][k]<<k for k in range(8))) for i in range(8) for j in range(8)],(8,8,8))
def target_permute(mode):
 order=[mode]+[m for m in range(3) if m!=mode];out=[0]*64
 for i,j,k in itertools.product(range(8),repeat=3):
  old=[0]*3
  for m,v in zip(order,[i,j,k]):old[m]=v
  out[i*8+j]|=((TARGET[old[0]*8+old[1]]>>old[2])&1)<<k
 return out,order
def encode_fixed(A,target,fixedB=None):
 cn=u.CNF();r=len(A);b=[[cn.var() for _ in range(8)] for s in range(r)];c=[[cn.var() for _ in range(8)] for s in range(r)]
 if fixedB is not None:
  for s in range(r):
   for j in range(8):cn.clauses.append([b[s][j]] if fixedB[s]>>j&1 else [-b[s][j]])
 bc=[[[cn.AND(b[s][j],c[s][k]) for k in range(8)] for j in range(8)] for s in range(r)]
 for i,j,k in itertools.product(range(8),repeat=3):
  vs=[bc[s][j][k] for s in range(r) if A[s]>>i&1];value=target[i*8+j]>>k&1
  if not vs:
   if value:cn.clauses.append([])
   continue
  z=vs[0]
  for v in vs[1:]:z=cn.XOR(z,v)
  cn.clauses.append([z] if value else [-z])
 return cn,b,c
def run(job,cpu,timeout,out):
 idx,p,D,mode,deleted=job;target,order=target_permute(mode);A=[t[mode] for i,t in enumerate(D) if i!=deleted]
 # Exact necessary floor on the fixed mode; no solver result is needed for rejection.
 bad=[(x,rank,sum((x&a).bit_count()%2 for a in A)) for x,rank in u.contraction_ranks(target,(8,8,8),0) if sum((x&a).bit_count()%2 for a in A)<rank]
 if bad:return dict(job=idx,status='fixed_family_slice_floor_reject',bad=bad,start=p.name,mode=mode,deleted=deleted)
 cn,b,c=encode_fixed(A,target);cnf=out/f'job{idx:03}.cnf';log=out/f'job{idx:03}.solver.log'
 with open(cnf,'w') as fh:
  fh.write(f'p cnf {cn.n} {len(cn.clauses)}\n');fh.writelines(' '.join(map(str,q))+' 0\n' for q in cn.clauses)
 t0=time.time()
 try:
  with open(log,'w') as fh:pr=subprocess.run(['taskset','-c',str(cpu),str(u.CADICAL),'-q',f'--seed={idx}',str(cnf)],stdout=fh,stderr=subprocess.STDOUT,timeout=timeout)
  status={10:'SAT',20:'unverified_UNSAT'}.get(pr.returncode,'ERROR')
 except subprocess.TimeoutExpired:status='timeout'
 e=dict(job=idx,status=status,start=p.name,mode=mode,deleted=deleted,variables=cn.n,clauses=len(cn.clauses),seconds=round(time.time()-t0,3),cnf_sha256=hashlib.sha256(cnf.read_bytes()).hexdigest())
 if status=='SAT':
  model={abs(int(x)):int(x)>0 for line in log.read_text().splitlines() if line.startswith('v') for x in line.split()[1:] if x!='0'}
  ans=[]
  for s,a in enumerate(A):
   vals=[a,sum(int(model[v])<<j for j,v in enumerate(b[s])),sum(int(model[v])<<k for k,v in enumerate(c[s]))];old=[0]*3
   for m,v in zip(order,vals):old[m]=v
   if all(old):ans.append(tuple(old))
  assert u.fullcheck(ans)
  (out/f'candidate_r{len(ans)}_job{idx}.json').write_text(json.dumps({'field':2,'shape':[8,8,8],'rank':len(ans),'terms':[u.unpack(t) for t in ans]},indent=2)+'\n');e['rank']=len(ans)
 return e
def controls(out):
 D=u.load(ROOT/'data/D19_F2.json');target,order=target_permute(0);cn,b,c=encode_fixed([t[0] for t in D],target,[t[1] for t in D])
 path=out/'control.cnf'
 with open(path,'w') as fh:
  fh.write(f'p cnf {cn.n} {len(cn.clauses)}\n');fh.writelines(' '.join(map(str,q))+' 0\n' for q in cn.clauses)
 res=subprocess.run([str(u.CADICAL),'-q',str(path)],capture_output=True,text=True,timeout=20)
 assert res.returncode==10,res.stdout
 model={abs(int(x)):int(x)>0 for line in res.stdout.splitlines() if line.startswith('v') for x in line.split()[1:] if x!='0'}
 ans=[(D[s][0],D[s][1],sum(int(model[v])<<k for k,v in enumerate(c[s]))) for s in range(19)];assert u.fullcheck(ans)
 print('fixed19 known B control SAT and512 coefficients verified',flush=True)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--out',required=True);ap.add_argument('--seconds',type=int,default=180);ap.add_argument('--cpus',default='16,17,18,19');ap.add_argument('--max-jobs',type=int,default=171);ap.add_argument('--start',action='append',default=[]);args=ap.parse_args();out=Path(args.out);out.mkdir(parents=True,exist_ok=True);controls(out)
 paths=([Path(p) for p in args.start] if args.start else [ROOT/'data/D19_F2.json']+list((ROOT/'results/claude_upper_20261010/flip').glob('best*_r19.txt')));jobs=[]
 for p in paths:
  D=u.load(p);assert u.fullcheck(D)
  for mode in range(3):
   for deleted in range(len(D)):jobs.append((len(jobs),p,D,mode,deleted))
 jobs=jobs[:args.max_jobs];(out/'status.json').write_text(json.dumps({'state':'running','pid':os.getpid(),'started_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'jobs':len(jobs),'cpus':args.cpus,'timeout_seconds':args.seconds,'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'starts':[{"path":str(p),"sha256":hashlib.sha256(p.read_bytes()).hexdigest()} for p in paths]},indent=2)+'\n');free=collections.deque(map(int,args.cpus.split(',')));lock=threading.Lock()
 def worker(job):
  with lock:cpu=free.popleft()
  try:
   e=run(job,cpu,args.seconds,out)
   with lock:
    with open(out/'results.jsonl','a') as fh:fh.write(json.dumps(e)+'\n')
    print(json.dumps(e),flush=True)
  finally:
   with lock:free.append(cpu)
 with concurrent.futures.ThreadPoolExecutor(len(free)) as pool:list(pool.map(worker,jobs))
 state=json.loads((out/'status.json').read_text());state.update(state='completed',stopped_utc=datetime.datetime.now(datetime.timezone.utc).isoformat());(out/'status.json').write_text(json.dumps(state,indent=2)+'\n')
if __name__=='__main__':main()
