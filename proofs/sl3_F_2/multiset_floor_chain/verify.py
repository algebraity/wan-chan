"""Independently rebuild and exactly replay the multiset floor chain; no optimization.

Each Pmulti proof is regenerated and streamed through Agent1's RAM-only LRAT checker.
The existing 23 rank3 bounds are explicit premises; their own certificate/formalization
status must be audited separately before promoting this conditional result.
"""
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from pathlib import Path
import argparse,hashlib,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'code/search/packets'))
sys.path.insert(0,str(ROOT/'code/sl3_F_2'))
from verify_floor_chain import IndependentGeometry,system_independent
from point_multiset import encode
from ram_cdcl import solve_cnf

def dot(x,y):return (x&y).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={x^v for x in s}
 return frozenset(s-{0})
def u_system(geo,U,fl,eff):
 basis=[]
 for v in sorted(U):
  if v not in span(basis):basis.append(v)
 assert len(basis)==3
 coords={}
 for m in range(1,8):
  v=0
  for j,b in enumerate(basis):
   if m>>j&1:v^=b
  coords[v]=m
 rows=[];rhs=[]
 for v in sorted(U):rows.append([dot(m,coords[v]) for m in range(1,8)]);rhs.append(fl[geo.cls[v]])
 planes=[]
 for a,b in combinations(sorted(U),2):
  if a^b>b:planes.append(frozenset((a,b,a^b)))
 for W in planes:
  a,b,_=sorted(W);rows.append([int(dot(m,coords[a]) or dot(m,coords[b])) for m in range(1,8)]);rhs.append(eff[geo.orbit_of[W]])
 assert len(rows)==14
 return rows,rhs

def quotient_system(ks,n,r,d):
 if r>n or n<0:return None
 def K(j,x):return sum((-1)**h*comb(x,h)*comb(n-x,j-h) for h in range(j+1))
 m=1<<(d-r);eq=[[1]*(n+1),[1]+[0]*n];be=[1<<r,1];ub=[];bu=[]
 for j in range(1,n+1):
  row=[K(j,x) for x in range(n+1)]
  if j==1:eq.append(row);be.append(0)
  else:ub.append([-v for v in row]);bu.append(0)
 for k in range(n+1):ub.append([0]+[m if x<=k else 0 for x in range(1,n+1)]);bu.append(sum(v<=k for v in ks)-m+1)
 return eq,be,ub,bu,n+1

def check_farkas(system,cert):
 eq,be,ub,bu,n=system;lam=list(map(Q,cert['lambda']));mu=list(map(Q,cert['mu']))
 assert len(lam)==len(ub) and len(mu)==len(eq) and all(q>=0 for q in lam)
 assert all(sum(q*row[j] for q,row in zip(lam,ub))+sum(q*row[j] for q,row in zip(mu,eq))>=0 for j in range(n))
 rhs=sum(q*v for q,v in zip(lam,bu))+sum(q*v for q,v in zip(mu,be));assert rhs<0;return str(rhs)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--cpu',type=int,default=10);ap.add_argument('--timeout',type=int,default=600);ap.add_argument('--out',default=str(HERE/'verification.json'));a=ap.parse_args()
 t=time.time();started=datetime.now(timezone.utc).isoformat();chain=json.loads((HERE/'replay.json').read_text());udata=json.loads((HERE/'u_certificates.json').read_text());assert chain['dd']==2
 assert udata['chain_sha256']==hashlib.sha256((HERE/'replay.json').read_bytes()).hexdigest()
 geo=IndependentGeometry();fl={int(k):v for k,v in chain['initial_fl'].items()};assert fl=={K:4 if K==63 else 6 for K in geo.classes};eff=dict(geo.rank);LEN=chain['length'];assert LEN==17 and chain['cert3']
 stats={'F':0,'Q':0,'Pmulti':0,'D':0};pchecks=[];duals=set();cert3used=set();planeinstances=0
 for j,st in enumerate(chain['steps']):
  rule=st['rule'];print('INDEPENDENT',j,rule,st.get('orbit',st.get('class')),flush=True)
  if rule=='F':
   i=st['orbit'];assert st['new']==(sum(fl[geo.cls[z]] for z in geo.orbit_rep[i])+1)//2 and st['new']>eff[i];eff[i]=st['new']
  elif rule=='D':
   K,w=st['class'],st['w'];z=min(v for v in geo.cls if geo.cls[v]==K);assert w==fl[K] and st['new']==w+1
   for r in range(8):
    s=system_independent(geo,z,w,r,LEN,fl,eff,2);cert=st['certs'][str(r)]
    if s is None:assert cert=='r>n' and r>LEN-w
    else:check_farkas(s,cert)
   fl[K]=w+1
  elif rule in('Q','Pmulti'):
   i,L=st['orbit'],st['L'];W=geo.orbit_rep[i];assert L==eff[i] and st['new']==L+1
   Us={span(list(W)+[v]) for v in range(1,256) if v not in W};assert len(Us)==63
   records=udata['instances'][str(j)];assert len(records)==63 and {frozenset(rec['U']) for rec in records}==Us
   pts=sorted(p for p in range(1,256) if all(not dot(p,w) for w in W));assert len(pts)==63
   cons=[];ks=[]
   for rec in records:
    U=frozenset(rec['U']);bound=rec['bound'];assert isinstance(bound,int) and bound>=0
    if rec['method']=='cert3':assert bound<=geo.cert3.get(U,0);cert3used.add(tuple(sorted(U)))
    else:
     assert rec['method']=='dual';sid=rec['certificate'];c=udata['systems'][sid];A,b=u_system(geo,U,fl,eff)
     assert c['rows']==A and c['rhs']==b and c['bound']==bound
     assert sid==hashlib.sha256(json.dumps([A,b],separators=(',',':')).encode()).hexdigest()
     lam=list(map(Q,c['lambda']));assert len(lam)==14 and min(lam)>=0
     assert all(sum(lam[i]*A[i][m] for i in range(14))<=1 for m in range(7));assert sum(q*v for q,v in zip(lam,b))>bound-1;duals.add(sid)
    k=max(0,bound-L);ks.append(k)
    if k:cons.append(([p for p in pts if any(dot(p,u) for u in U)],k))
   cons.sort(key=lambda c:(tuple(c[0]),c[1]));planeinstances+=1
   if rule=='Q':
    assert {str(k):ks.count(k) for k in sorted(set(ks))}==st['kmin_hist']
    for r in range(7):
     s=quotient_system(ks,LEN-L,r,6);cert=st['certs'][str(r)]
     if s is None:assert cert=='r>n'
     else:check_farkas(s,cert)
   else:
    # Encoding order affects the hash: reproduce the recorded generator's increasing extension basis order.
    order=[];seen=set()
    bounds={frozenset(rec['U']):rec['bound'] for rec in records}
    for v in range(1,256):
     if v in W:continue
     U=span(list(W)+[v])
     if U in seen:continue
     seen.add(U);k=bounds[U]-L
     if k>0:order.append(([p for p in pts if any(dot(p,u) for u in U)],k))
    enc,factors,basis=encode(pts,LEN-L,order);assert basis==st['annihilator_basis']
    check=solve_cnf(enc.n,enc.clauses,cpu=a.cpu,timeout=a.timeout);assert check['status']=='UNSAT_VERIFIED',check
    prior=st['verification'];assert check['cnf_sha256']==prior['cnf_sha256'] and check['variables']==prior['variables'] and check['clauses']==prior['clauses'];pchecks.append(dict(step=j,**check))
   eff[i]=L+1
  else:raise ValueError(rule)
  stats[rule]+=1
 assert any(v>LEN for v in eff.values()) or any(v>LEN for v in fl.values())
 assert fl=={int(k):v for k,v in chain['final_fl'].items()} and eff=={int(k):v for k,v in chain['final_eff'].items()}
 assert len(duals)==len(udata['systems']) and planeinstances==len(udata['instances'])
 files=['proofs/sl3_F_2/multiset_floor_chain/replay.json','proofs/sl3_F_2/multiset_floor_chain/u_certificates.json','code/search/packets/pencil_ranks.json','code/search/packets/subspace3_ranks.json','code/sl3_F_2/point_multiset.py','code/sl3_F_2/ram_cdcl.py']
 report={'status':'EXACT_CHAIN_REPLAY_VERIFIED_CONDITIONAL_ON_LISTED_RANK_PREMISES','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),'seconds':round(time.time()-t,3),'steps':stats,'u_dual_certificates':len(duals),'cert3_subspaces_used':len(cert3used),'plane_instances':planeinstances,'sat_refutations':pchecks,'final_fl':fl,'final_eff':eff,'premises':['rank_T>=17','flags_weight>=6_at_length17','elementary_slice_rank_floors','pencil_ranks.json','subspace3_ranks.json'],'source_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in files}}
 Path(a.out).write_text(json.dumps(report,indent=2)+'\n');print('INDEPENDENT EXACT CHAIN VERIFIED',stats,'duals',len(duals),'seconds',round(time.time()-t,3),flush=True)
if __name__=='__main__':main()
