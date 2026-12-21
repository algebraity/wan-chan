"""Exact independent replay of the nonzero-only regular-nilpotent floor8 certificates."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib,json,sys,time
ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'code/search'))
sys.path.insert(0,str(ROOT/'code/verification'))
import symmetry
from sl3 import TAU,bits,vector_to_matrix,mat_mul,rank2,pack
HERE=Path(__file__).resolve().parent

def ap(imgs,z):
 a=0
 for i in range(8):
  if z>>i&1:a^=imgs[i]
 return a

def rankmat(X):return rank2([pack(row) for row in X])
def zero(X):return all(v==0 for row in X for v in row)
def slice_rank(z):
 return rank2([sum((sum(TAU[i][j][k] for i in range(8) if z>>i&1)%2)<<k for k in range(8)) for j in range(8)])
def K(n,j,i):return sum((-1)**h*comb(i,h)*comb(n-i,j-h) for h in range(j+1))

def main():
 t0=time.time();recs=json.loads((HERE/'certificates.json').read_text());assert len(recs)==2
 regular=[];flags=[];fl={}
 for z in range(1,256):
  X=vector_to_matrix(bits(z));X2=mat_mul(X,X);nil=zero(mat_mul(X2,X))
  if nil and rankmat(X)==1:flags.append(z)
  if nil and rankmat(X)==2:regular.append(z)
  fl[z]=6 if z in flags else slice_rank(z)
 assert len(regular)==42 and len(flags)==21
 assert sum(v==4 for v in fl.values())==28 and sum(v==6 for v in fl.values())==227
 data=json.loads((ROOT/'code/search/packets/pencil_ranks.json').read_text());pens={};auts=symmetry.automorphisms()
 for rec in data['orbits']:
  x,y=rec['rep'][:2]
  for imgs in auts:
   a,b=ap(imgs,x),ap(imgs,y);W=frozenset((a,b,a^b))
   assert pens.get(W,rec['rank'])==rec['rank'];pens[W]=rec['rank']
 assert len(pens)==10795
 verified=[]
 for z in regular:
  local=[(W,R) for W,R in pens.items() if z in W];assert len(local)==127 and min(R for W,R in local)>=8
  for rec in recs:
   w=rec['weight'];assert w in(6,7) and rec['dual_distance']==2 and rec['class']==6
   n=17-w;eq=[[1]*n,[K(n,1,i) for i in range(1,n+1)]];be=[127,-n];ub=[];bu=[]
   for j in range(2,n+1):ub.append([-K(n,j,i) for i in range(1,n+1)]);bu.append(K(n,j,0))
   kmins=[]
   for W,R in local:
    a,b=sorted(W-{z});kmins.append(max(R-w,(fl[a]+fl[b]-w+1)//2,1))
   for k in range(1,n+1):ub.append([int(i<=k) for i in range(1,n+1)]);bu.append(sum(v<=k for v in kmins))
   lam=list(map(Q,rec['lambda']));mu=list(map(Q,rec['mu']));assert len(lam)==len(ub) and len(mu)==2 and min(lam)>=0
   lhs=[sum(lam[i]*ub[i][j] for i in range(len(ub)))+sum(mu[i]*eq[i][j] for i in range(2)) for j in range(n)]
   rhs=sum(lam[i]*bu[i] for i in range(len(ub)))+sum(mu[i]*be[i] for i in range(2))
   assert min(lhs)>=0 and rhs<0,(z,w,lhs,rhs)
   verified.append({'z':z,'weight':w,'margin':str(rhs),'smallest_coefficient':str(min(lhs))})
 files=['code/search/packets/pencil_ranks.json','code/search/symmetry.py','code/verification/sl3.py','proofs/sl3_F_2/floor8_nonzero17/certificates.json']
 report={'status':'EXACT_ARITHMETIC_VERIFIED','instances':len(verified),'regular_directions':regular,'flags':flags,'verified':verified,'source_sha256':{p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in files},'seconds':round(time.time()-t0,3)}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print('EXACT VERIFIED:',len(verified),'instances;',len(regular),'directions;',round(time.time()-t0,3),'seconds')
if __name__=='__main__':main()
