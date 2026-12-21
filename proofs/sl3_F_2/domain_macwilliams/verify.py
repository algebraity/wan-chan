"""Exact replay of all 53 single-system full-domain moment certificates."""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import hashlib,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent;CHAIN=ROOT/'proofs/sl3_F_2/multiset_floor_chain'
sys.path.insert(0,str(ROOT/'code/search/packets'))
from verify_floor_chain import IndependentGeometry

def K(n,j,i):return sum((-1)**h*comb(i,h)*comb(n-i,j-h) for h in range(j+1))
def system(ks,n,d):
 eq=[[1]*(n+1)];be=[1<<d];ub=[[-1]+[0]*n];bu=[-1]
 for j in range(1,n+1):
  row=[K(n,j,i) for i in range(n+1)]
  if j==1:eq.append(row);be.append(0)
  else:ub.append([-v for v in row]);bu.append(0)
 for k in range(n+1):ub.append([int(i<=k) for i in range(n+1)]);bu.append(sum(v<=k for v in ks)+1)
 return eq,be,ub,bu,n+1

def main():
 start=time.time();g=IndependentGeometry();chain=json.loads((CHAIN/'replay.json').read_text());ud=json.loads((CHAIN/'u_certificates.json').read_text());data=json.loads((CHAIN/'domain_certificates.json').read_text());assert data['failed']==[]
 certs={s['step']:s for s in data['passed']};assert len(certs)==53
 fl={int(k):v for k,v in chain['initial_fl'].items()};eff=dict(g.rank);verified=[]
 for j,st in enumerate(chain['steps']):
  rule=st['rule']
  if rule in('Q','D'):
   cert=certs[j];assert cert['rule']==rule
   if rule=='Q':
    ks=[max(0,r['bound']-st['L']) for r in ud['instances'][str(j)]];n=17-st['L'];d=6
   else:
    z=min(v for v in g.cls if g.cls[v]==st['class']);w=st['w'];ks=[];n=17-w;d=7
    for W,i in g.orbit_of.items():
     if z in W:
      y,y2=sorted(W-{z});ks.append(max(0,eff[i]-w,(fl[g.cls[y]]+fl[g.cls[y2]]-w+1)//2))
   assert len(ks)==(1<<d)-1
   eq,be,ub,bu,num=system(ks,n,d);lam=list(map(Q,cert['lambda']));mu=list(map(Q,cert['mu']));assert len(lam)==len(ub) and len(mu)==len(eq) and min(lam)>=0
   assert all(sum(q*r[i] for q,r in zip(lam,ub))+sum(q*r[i] for q,r in zip(mu,eq))>=0 for i in range(num))
   margin=sum(q*b for q,b in zip(lam,bu))+sum(q*b for q,b in zip(mu,be));assert margin<0
   full_margin=margin*(1<<(8-d));assert full_margin<0
   verified.append({'step':j,'rule':rule,'length':n,'quotient_dimension':d,'quotient_margin':str(margin),'full_V_margin':str(full_margin)})
  if rule=='D':fl[st['class']]=st['new']
  else:eff[st['orbit']]=st['new']
 files=[CHAIN/'replay.json',CHAIN/'u_certificates.json',CHAIN/'domain_certificates.json']
 report={'status':'EXACT_RATIONAL_VERIFIED','instances':len(verified),'verified':verified,'source_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in files},'seconds':round(time.time()-start,3)};(HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print('EXACT VERIFIED',len(verified),'full-domain certificates',round(time.time()-start,3),'seconds')
if __name__=='__main__':main()
