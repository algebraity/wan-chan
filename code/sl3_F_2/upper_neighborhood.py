"""Exact-coordinate upper-bound heuristic; UNSAT/timeout are not rank results."""
import argparse,collections,concurrent.futures,datetime,hashlib,itertools,json,os,random,subprocess,sys,tempfile,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'code/verification'))
from sl3 import TENSOR
CADICAL=ROOT/'code/sat/cadical/build/cadical'
def bits(v,d):return [(v>>i)&1 for i in range(d)]
def unpack(t):return {m:bits(t[i],8) for i,m in enumerate('abc')}
def rank(vs):
 p={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in p:v^=p[k]
   else:p[k]=v;break
 return len(p)
def basis_coords(vs):
 basis=[];cs={0:0}
 for v in vs:
  if v not in cs:
   old=list(cs.items());q=1<<len(basis);basis.append(v)
   cs.update({x^v:c|q for x,c in old})
 return basis,[cs[v] for v in vs]
def packed_tensor(terms,dims):
 a,b,c=dims;out=[0]*(a*b)
 for x,y,z in terms:
  for i in range(a):
   if x>>i&1:
    for j in range(b):
     if y>>j&1:out[i*b+j]^=z
 return out
def fullcheck(terms):return packed_tensor(terms,(8,8,8))==[sum(TENSOR[i][j][k]<<k for k in range(8)) for i in range(8) for j in range(8)]
def lift(terms,bases):
 def lin(v,bs):
  z=0
  for i,b in enumerate(bs):
   if v>>i&1:z^=b
  return z
 return [tuple(lin(v,bs) for v,bs in zip(t,bases)) for t in terms]
def compress(terms):
 bases=[];fs=[]
 for m in range(3):
  bs,cs=basis_coords([t[m] for t in terms]);bases.append(bs);fs.append(cs)
 return list(zip(*fs)),bases
class CNF:
 def __init__(self):self.n=0;self.clauses=[]
 def var(self):self.n+=1;return self.n
 def AND(self,x,y):
  z=self.var();self.clauses.extend([[-x,-y,z],[x,-z],[y,-z]]);return z
 def XOR(self,x,y):
  z=self.var();self.clauses.extend([[x,y,-z],[x,-y,z],[-x,y,z],[-x,-y,-z]]);return z
 def dot(self,vs,mask):
  selected=[v for i,v in enumerate(vs) if mask>>i&1];z=selected[0]
  for v in selected[1:]:z=self.XOR(z,v)
  return z
 def atleast(self,vs,k):
  for subset in itertools.combinations(vs,len(vs)-k+1):self.clauses.append(list(subset))
def contraction_ranks(target,dims,mode):
 ds=dims[mode];p,q=[m for m in range(3) if m!=mode];dp,dq=dims[p],dims[q]
 def coeff(coords):return target[coords[0]*dims[1]+coords[1]]>>coords[2]&1
 out=[]
 for x in range(1,1<<ds):
  rows=[]
  for ip in range(dp):
   v=0
   for iq in range(dq):
    z=0;coords=[0,0,0];coords[p]=ip;coords[q]=iq
    for s in range(ds):
     if x>>s&1:coords[mode]=s;z^=coeff(coords)
    v|=z<<iq
   rows.append(v)
  out.append((x,rank(rows)))
 return out
def encode(target,dims,r,block=None,floors=True):
 cn=CNF();a,b,c=dims;f=[[[cn.var() for _ in range(d)] for d in dims] for s in range(r)]
 ab=[[[cn.AND(t[0][i],t[1][j]) for j in range(b)] for i in range(a)] for t in f]
 for i,j,k in itertools.product(range(a),range(b),range(c)):
  ls=[cn.AND(ab[s][i][j],f[s][2][k]) for s in range(r)];z=ls[0]
  for x in ls[1:]:z=cn.XOR(z,x)
  cn.clauses.append([z] if target[i*b+j]>>k&1 else [-z])
 # Lexicographic bit ordering removes term permutation only.
 for s in range(r-1):
  x=sum(f[s],[]);y=sum(f[s+1],[]);eq=None
  for i in range(len(x)):
   cn.clauses.append([-x[i],y[i]] if eq is None else [-eq,-x[i],y[i]])
   if i<len(x)-1:
    same=-cn.XOR(x[i],y[i]);eq=same if eq is None else cn.AND(eq,same)
 if block is not None:
  block=sorted(block,key=lambda t:sum((bits(t[m],dims[m]) for m in range(3)),[]))
  bb=[q for t in block for m in range(3) for q in bits(t[m],dims[m])]
  vv=[q for t in f for fm in t for q in fm];cn.clauses.append([-v if b else v for v,b in zip(vv,bb)])
 if floors:
  for m in range(3):
   for x,k in contraction_ranks(target,dims,m):
    if k:
     if k>r:cn.clauses.append([])
     else:cn.atleast([cn.dot(t[m],x) for t in f],k)
 return cn,f
def solve(terms,r,cpu,seed,timeout,out,tag,block=None):
 comp,bases=compress(terms);dims=tuple(map(len,bases));target=packed_tensor(comp,dims)
 cn,f=encode(target,dims,r,block=comp if block else None)
 cnf=out/(tag+'.cnf');log=out/(tag+'.solver.log');t0=time.time()
 with open(cnf,'w') as fh:
  fh.write(f'p cnf {cn.n} {len(cn.clauses)}\n');fh.writelines(' '.join(map(str,c))+' 0\n' for c in cn.clauses)
 try:
  with open(log,'w') as fh:
   p=subprocess.run(['taskset','-c',str(cpu),str(CADICAL),'-q',f'--seed={seed}',str(cnf)],stdout=fh,stderr=subprocess.STDOUT,timeout=timeout)
  status={10:'SAT',20:'unverified_UNSAT'}.get(p.returncode,'ERROR')
 except subprocess.TimeoutExpired:status='timeout'
 ans=None
 if status=='SAT':
  model={abs(int(x)):int(x)>0 for line in log.read_text().splitlines() if line.startswith('v') for x in line.split()[1:] if x!='0'}
  ans=lift([tuple(sum(int(model[v])<<i for i,v in enumerate(vs)) for vs in t) for t in f],bases)
  if packed_tensor(ans,(8,8,8))!=packed_tensor(terms,(8,8,8)):raise ValueError('wrong SAT witness')
 return ans,dict(status=status,seconds=round(time.time()-t0,3),dims=dims,r=r,variables=cn.n,clauses=len(cn.clauses),tag=tag,cnf_sha256=hashlib.sha256(cnf.read_bytes()).hexdigest())
def load(path):
 if path.suffix=='.txt':return [tuple(map(int,line.split())) for line in path.read_text().splitlines() if line.strip()]
 return [tuple(sum(t[m][i]<<i for i in range(8)) for m in 'abc') for t in json.loads(path.read_text())['terms']]
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--seconds',type=int,default=120);ap.add_argument('--cpus',default='16,17,18,19');ap.add_argument('--max-jobs',type=int,default=80);ap.add_argument('--min-k',type=int,default=5);ap.add_argument('--max-k',type=int,default=10);ap.add_argument('--walk',action='store_true');ap.add_argument('--out',required=True);args=ap.parse_args();out=Path(args.out);out.mkdir(parents=True,exist_ok=True)
 starts=[ROOT/'data/D19_F2.json']+list((ROOT/'results/claude_upper_20261010/flip').glob('best*_r19.txt'))
 jobs=[]
 for path in starts:
  D=load(path);assert fullcheck(D)
  for k in range(args.min_k,args.max_k+1):
   selected=[]
   for inds in itertools.combinations(range(len(D)),k):
    S=[D[i] for i in inds];ds=tuple(rank([t[m] for t in S]) for m in range(3))
    if max(ds)<k:
     selected.append((max(ds),sum(ds),ds,inds))
   selected.sort();seen=set();n=0
   for _,__,ds,inds in selected:
    S=[D[i] for i in inds];comp,bs=compress(S);key=(ds,tuple(packed_tensor(comp,ds)))
    if key in seen:continue
    seen.add(key);jobs.append((path.name,D,k,ds,inds));n+=1
    if n>=8:break
 jobs.sort(key=lambda j:(max(j[3]),sum(j[3]),j[2],j[0]));jobs=jobs[:args.max_jobs]
 (out/'jobs.json').write_text(json.dumps([{'start':p,'k':k,'dims':ds,'indices':inds} for p,D,k,ds,inds in jobs],indent=2)+'\n')
 print('jobs',len(jobs),flush=True)
 cpus=list(map(int,args.cpus.split(',')));free=collections.deque(cpus);import threading;lock=threading.Lock()
 def worker(z):
  idx,(path,D,k,ds,inds)=z
  with lock:cpu=free.popleft()
  try:
   S=[D[i] for i in inds];ans,e=solve(S,k-1,cpu,idx, args.seconds,out,f'job{idx:03}_reduce');e.update(start=path,k=k,indices=inds)
   if ans is not None:
    new=[t for i,t in enumerate(D) if i not in inds]+ans;new=[t for t in new if all(t)];assert fullcheck(new)
    (out/f'candidate_r{len(new)}_job{idx}.json').write_text(json.dumps({'field':2,'shape':[8,8,8],'rank':len(new),'terms':[unpack(t) for t in new]},indent=2)+'\n');e['global_rank']=len(new)
   if args.walk and ans is None:
    other,we=solve(S,k,cpu,idx+991,args.seconds,out,f'job{idx:03}_walk',block=True)
    e['walk']=we
    if other is not None:
     new=[t for i,t in enumerate(D) if i not in inds]+other;new=[t for t in new if all(t)];assert fullcheck(new)
     (out/f'walk_r{len(new)}_job{idx}.json').write_text(json.dumps({'field':2,'shape':[8,8,8],'rank':len(new),'terms':[unpack(t) for t in new]},indent=2)+'\n')
   with lock:
    with open(out/'results.jsonl','a') as fh:fh.write(json.dumps(e)+'\n')
    print(json.dumps(e),flush=True)
  finally:
   with lock:free.append(cpu)
 with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:list(pool.map(worker,enumerate(jobs)))
if __name__=='__main__':main()
