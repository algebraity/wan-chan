"""All C13 algorithms with necessary 13-plus-5 diagonal compatibility.
A negative remains conditional until the composition is formally proved.
"""
import importlib.util,json,random,sys,threading
from pathlib import Path
R=Path(__file__).resolve().parents[2];sys.path.insert(0,str(R/'code/sat'));import check_centralizer as cc
sp=importlib.util.spec_from_file_location('glue',R/'code/sl3_F_2/centralizer_glue18.py');G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);LOCK=threading.Lock()
FREE=[2,3,4,7];MON=[(j,j) for j in range(1,8)]+[(j,k) for j in range(1,8) for k in range(j+1,8)]
def add_compat(e,f,rights_override=None):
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
 def xorAll(lits):
  v=False
  for lit in lits:v=XOR(v,lit)
  return v
 def lift(v):return [xorAll([v[q] for q,b in enumerate(G.B) if b>>j&1]) for j in range(8)]
 alpha=[[e.var() for t in range(13)] for i in FREE];delta=[False]+[e.var() for j in range(1,8)]
 B=[lift(t[1]) for t in f];C=[lift(t[2]) for t in f];Q=[]
 for t in range(13):Q.append([AND(B[t][j],C[t][j]) if j==k else XOR(AND(B[t][j],C[t][k]),AND(B[t][k],C[t][j])) for j,k in MON])
 for vi,i in enumerate(FREE):
  for mi,(j,k) in enumerate(MON):
   vals=[AND(alpha[vi][t],Q[t][mi]) for t in range(13)]
   if G.TAU[0][i][j]:vals.append(delta[k])
   if j!=k and G.TAU[0][i][k]:vals.append(delta[j])
   z=xorAll(vals);rhs=G.TAU[0][i][j] if j==k else 0
   if rights_override is not None:rhs=rights_override[vi][mi]
   if isinstance(z,bool):
    if z!=bool(rhs):e.clauses.append([])
   else:e.clauses.append([z if rhs else -z])
 return alpha,delta

def build(rights_override=None):
 with LOCK:
  previous=cc.TERMS
  try:cc.TERMS=13;e=cc.encode(G.Q)
  finally:cc.TERMS=previous
 f=[[[18*t+j+1 for j in range(4)],[18*t+5+j for j in range(7)],[18*t+12+j for j in range(7)]] for t in range(13)]
 alpha,delta=add_compat(e,f,rights_override)
 return e,f,alpha,delta,{'shape':[4,7,7],'terms':13,'extra_first_extensions':52,'common_difference_bits':7,'diagonal_compatibility_equations':112,'variables':e.n,'clauses':len(e.clauses),'centralizer_basis':G.W,'quotient_basis':G.B,'original_raw_factor_ids':[1,234],'alpha_extension_ids':alpha,'delta_ids':delta[1:],'restriction_on_first_flag_weight':None}

def decode(model,f,alpha,delta):
 terms=[tuple(sum(int(model[v])<<j for j,v in enumerate(a)) for a in t) for t in f]
 A=[[int(model[v]) for v in row] for row in alpha];D=sum(int(model[v])<<j for j,v in enumerate(delta) if j)
 return terms,A,D

def verify(terms,A,D,rights_override=None):
 assert len(terms)==13 and len(A)==4 and not(D&1)
 if not all(G.Q[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(4) for j in range(7) for k in range(7)):return False
 def lift(b):
  v=0
  for q,u in enumerate(G.B):
   if b>>q&1:v^=u
  return v
 K=[(lift(b),lift(c)) for a,b,c in terms]
 for vi,i in enumerate(FREE):
  for mi,(j,k) in enumerate(MON):
   q=sum(A[vi][t]*((b>>j&1)*(c>>j&1) if j==k else ((b>>j&1)*(c>>k&1))^((b>>k&1)*(c>>j&1))) for t,(b,c) in enumerate(K))%2
   q^=G.TAU[0][i][j]*(D>>k&1)
   if j!=k:q^=G.TAU[0][i][k]*(D>>j&1)
   rhs=G.TAU[0][i][j] if j==k else 0
   if rights_override is not None:rhs=rights_override[vi][mi]
   if q!=rhs:return False
 return True

def positive_control(seed=31415):
 rng=random.Random(seed)
 pack=lambda v:sum(int(q)<<i for i,q in enumerate(v))
 terms=sorted([tuple(pack(v) for v in t) for t in G.J['terms']],key=lambda t:tuple((v>>j)&1 for v,n in zip(t,[4,7,7]) for j in range(n)))
 A=[[rng.randrange(2) for _ in range(13)] for _ in FREE];D=2*rng.randrange(128)
 def lift(b):
  v=0
  for q,u in enumerate(G.B):
   if b>>q&1:v^=u
  return v
 K=[(lift(b),lift(c)) for a,b,c in terms];rights=[]
 for vi,i in enumerate(FREE):
  row=[]
  for j,k in MON:
   q=sum(A[vi][t]*((b>>j&1)*(c>>j&1) if j==k else ((b>>j&1)*(c>>k&1))^((b>>k&1)*(c>>j&1))) for t,(b,c) in enumerate(K))%2
   q^=G.TAU[0][i][j]*(D>>k&1)
   if j!=k:q^=G.TAU[0][i][k]*(D>>j&1)
   row.append(q)
  rights.append(row)
 e,f,alpha,delta,meta=build(rights);raw={}
 for t,(a,b,c) in enumerate(terms):
  for variables,val in zip(f[t],[a,b,c]):
   for j,v in enumerate(variables):raw[v]=bool(val>>j&1)
 for vi,row in enumerate(alpha):
  for t,v in enumerate(row):raw[v]=bool(A[vi][t])
 for j,v in enumerate(delta):
  if j:raw[v]=bool(D>>j&1)
 e.clauses.extend([[v if raw[v] else -v] for v in raw]);assert verify(terms,A,D,rights)
 return e,f,alpha,delta,meta,rights,raw
if __name__=='__main__':
 e,f,a,d,m=build();print(json.dumps(m));ce,cf,ca,cd,cm,r,raw=positive_control();print('control',json.dumps(dict(cm,clauses=len(ce.clauses),raw_fixed_bits=len(raw))))
