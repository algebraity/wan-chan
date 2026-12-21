"""Self-contained sparse actual input and descending physical original frames."""
from pathlib import Path
from itertools import combinations
import hashlib,importlib.util
ROOT=Path(__file__).resolve().parents[3]
P=ROOT/'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
assert hashlib.sha256(P.read_bytes()).hexdigest()=='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
sp=importlib.util.spec_from_file_location('own_a2_sparse_actual',P);M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M)
def codec(columns):
 piv={};relations=[]
 for i,v in enumerate(columns):
  w=1<<i
  while v:
   k=(v&-v).bit_length()-1
   if k in piv:v^=piv[k][0];w^=piv[k][1]
   else:piv[k]=(v,w);break
  if not v:assert M.lin(columns,w)==0;relations.append(w)
 def solve(v):
  original=v;w=0
  while v:
   k=(v&-v).bit_length()-1;assert k in piv;v^=piv[k][0];w^=piv[k][1]
  assert M.lin(columns,w)==original;return w
 return len(piv),solve,relations
def factor(p):
 b=next(p>>(4*i)&15 for i in range(5)if p>>(4*i)&15);a=sum(bool(p>>(4*i)&15)<<i for i in range(5));assert p==sum(b<<(4*i)for i in range(5)if a>>i&1);return a,b
def contexts():
 T,_=M.actual();x=64;WB=[1,4,64,128];W=M.span(WB);N=M.ann(W);AX=M.ann([x]);D=M.span([1,4,128]);betas=sorted(D-{0},reverse=True);EB=[M.physical_basis({w for w in W if not M.dot(b,w)},[x])for b in betas];BE=[[sum(M.dot(sum(w for i,w in enumerate(WB)if b>>i&1),e)<<j for j,e in enumerate(eb))for b in range(16)]for eb in EB]
 allplanes={tuple(sorted([a,b,a^b]))for a,b in combinations(sorted(AX-{0}),2)};assert len(allplanes)==2667;planes=sorted([s for s in allplanes if len(set(s)&N)==1],reverse=True);assert len(planes)==840
 rows=[]
 for plane in planes:
  Sspace={0,*plane};l=next(iter(Sspace&N-{0}));outside=max(Sspace-N);delta=outside&133;n=outside^delta;n=min(n,n^l);S=[l,delta^n];assert M.span(S)==Sspace
  AS=M.ann(S);ab=M.physical_basis(AS,[x])[1:];physical=M.physical_basis(range(256),[x]+ab);ys=physical[-2:];assert len(ab)==5 and len(physical)==8
  columns=[sum(((T[a][w]>>k)&1)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)];J=list(M.reduced(columns));assert len(J)==7;rk,solve,rel=codec(columns);assert rk==7 and rel==[64];pre=[solve(j)for j in J]
  known=[[[sum(M.dot(T[y][e],v)<<j for j,e in enumerate(eb))for v in pre]for y in ys]for eb in EB]
  inverse={sum(M.dot(v,u)<<i for i,u in enumerate(physical)):v for v in range(256)};assert len(inverse)==256
  ub=M.physical_basis(W&AS,[x])[1:];assert len(ub)==2
  rows.append(dict(S=S,ab=ab,ys=ys,J=J,columns=columns,physical=physical,inverse=inverse,betas=betas,BE=BE,known=known,qs=[ub[0],ub[1],ub[0]^ub[1]]))
 return T,rows
def payload(contexts):
 lines=[str(len(contexts))]
 for c in contexts:
  lines.append(' '.join(map(str,c['S']+c['J'])))
  for beta,be,known in zip(c['betas'],c['BE'],c['known']):lines.append(' '.join(map(str,[beta]+be+known[0]+known[1])))
 return '\n'.join(lines)+'\n'
