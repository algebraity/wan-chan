"""Generic 13+5 full completion through its forced symmetric residual."""
import importlib.util,json
from pathlib import Path
R=Path(__file__).resolve().parents[2]
p=R/'code/sl3_F_2/centralizer13_compatible.py';s=importlib.util.spec_from_file_location('genericC13',p);C=importlib.util.module_from_spec(s);s.loader.exec_module(C);G=C.G
FREE=C.FREE

def build(target=None):
 target=G.TAU if target is None else target
 e,f,alpha,delta,meta=C.build();P=[[e.var() for i in FREE] for t in range(5)];Cs=[[True]+[e.var() for j in range(1,8)] for t in range(5)]
 def AND(a,b):
  if isinstance(a,bool):return b if a else False
  if isinstance(b,bool):return a if b else False
  if a==b:return a
  if a==-b:return False
  return e.AND(a,b)
 def XOR(a,b):
  if isinstance(a,bool):return (a!=b if isinstance(b,bool) else -b if a else b)
  if isinstance(b,bool):return -a if b else a
  if a==b:return False
  if a==-b:return True
  return e.XOR(a,b)
 def xorAll(vals):
  z=False
  for v in vals:z=XOR(z,v)
  return z
 def unit(vals,rhs):
  z=xorAll(vals)
  if isinstance(z,bool):
   if z!=bool(rhs):e.clauses.append([])
  else:e.clauses.append([z if rhs else -z])
 def lift(v):return [xorAll([v[q] for q,b in enumerate(G.B) if b>>j&1]) for j in range(8)]
 B=[lift(t[1]) for t in f];O=[lift(t[2]) for t in f]
 for vi,i in enumerate(FREE):
  unit([p[vi] for p in P],0)
  for j in range(1,8):unit([AND(P[t][vi],Cs[t][j]) for t in range(5)],G.TAU[0][i][j])
 knownBC={(j,k):[AND(B[t][j],O[t][k]) for t in range(13)] for j in range(1,8) for k in range(j+1,8)}
 addedCC={(j,k):[AND(Cs[t][j],Cs[t][k]) for t in range(5)] for j in range(1,8) for k in range(j+1,8)}
 for vi,i in enumerate(FREE):
  for j in range(1,8):
   for k in range(j+1,8):
    vals=[AND(alpha[vi][t],knownBC[j,k][t]) for t in range(13)]+[AND(P[t][vi],addedCC[j,k][t]) for t in range(5)]
    if G.TAU[0][i][k]:vals.append(delta[j])
    unit(vals,target[i][j][k])
 out=dict(meta,completion_raw_bits=348,added_first_bits=20,added_opposite_bits=35,added_sum_and_contraction_equations=32,added_symmetric_residual_equations=84,variables=e.n,clauses=len(e.clauses),added_P_ids=P,added_C_ids=[r[1:] for r in Cs])
 return e,f,alpha,delta,P,Cs,out

def decode(model,f,alpha,delta,P,Cs):
 terms,A,D=C.decode(model,f,alpha,delta)
 def lift(b):
  v=0
  for q,u in enumerate(G.B):
   if b>>q&1:v^=u
  return v
 out=[]
 for t,(a,b,c) in enumerate(terms):
  raw=sum((a>>q&1)*w for q,w in enumerate(G.W))+sum(A[q][t]<<i for q,i in enumerate(FREE));out.append((raw,lift(b),lift(c)))
 for p,c in zip(P,Cs):
  raw=sum(int(model[v])<<i for i,v in zip(FREE,p));cov=1+sum(int(model[c[j]])<<j for j in range(1,8));out.append((raw,cov^D,cov))
 return out

def verify(terms,target=None):
 target=G.TAU if target is None else target
 return len(terms)==18 and all(target[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))

def positive_control():
 J=json.loads((R/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json').read_text());terms=J['terms'];A=J['first_extensions'];D=J['common_difference'];assert C.verify(terms,A,D)
 def lift(b):
  v=0
  for q,u in enumerate(G.B):
   if b>>q&1:v^=u
  return v
 rawterms=[(sum((a>>q&1)*w for q,w in enumerate(G.W))+sum(A[q][t]<<i for q,i in enumerate(FREE)),lift(b),lift(c)) for t,(a,b,c) in enumerate(terms)]
 prow=[1<<i for i in FREE]+[sum(1<<i for i in FREE)];cr=[1+sum(G.TAU[0][i][j]<<j for j in range(1,8)) for i in FREE]+[1]
 rawterms.extend((p,c^D,c) for p,c in zip(prow,cr));target=[[[sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in rawterms)%2 for k in range(8)] for j in range(8)] for i in range(8)]
 assert all(target[0][i][j]==G.TAU[0][i][j] for i in range(8) for j in range(8));assert all(target[i][j][k]==target[i][k][j] for i in range(8) for j in range(8) for k in range(8));assert all(not target[i][j][j] for i in range(8) for j in range(8))
 e,f,alpha,delta,P,Cs,meta=build(target);raw={}
 for t,(a,b,c) in enumerate(terms):
  for variables,val in zip(f[t],[a,b,c]):
   for j,v in enumerate(variables):raw[v]=bool(val>>j&1)
 for vi,row in enumerate(alpha):
  for t,v in enumerate(row):raw[v]=bool(A[vi][t])
 for j,v in enumerate(delta):
  if j:raw[v]=bool(D>>j&1)
 for t,(p,c) in enumerate(zip(prow,cr)):
  for i,v in zip(FREE,P[t]):raw[v]=bool(p>>i&1)
  for j in range(1,8):raw[Cs[t][j]]=bool(c>>j&1)
 e.clauses.extend([[v if raw[v] else -v] for v in raw]);assert len(raw)==348;assert decode(raw,f,alpha,delta,P,Cs)==rawterms and verify(rawterms,target)
 return e,f,alpha,delta,P,Cs,meta,target,raw
if __name__=='__main__':
 e,*args,meta=build();print(json.dumps(meta));ce,*cargs,cm,T,raw=positive_control();print('control',json.dumps(dict(cm,clauses=len(ce.clauses),raw_units=len(raw))))
