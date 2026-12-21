"""Small constructive extension ansatz. UNSAT is only an ansatz refutation."""
import hashlib,json,sys
from pathlib import Path
R=Path(__file__).resolve().parents[2];sys.path.insert(0,str(R/'code/sat'));from check_centralizer import CNF
sys.path.insert(0,str(R/'code/search/packets'));import subspace3_rank_lib as S
sys.path.insert(0,str(R/'code/verification'));from sl3 import TAU,GRAM
SOURCE=R/'results/claude_rank17_20261010/constraints/flag_centralizer_rank13_witness.json'
J=json.loads(SOURCE.read_text());W=J['centralizer_basis'];assert W==[1,2,32,64]
sl=[S.slice_rows(w) for w in W];rawrows=[S.pack(row) for M in sl for row in M];B=[];piv={}
for row in rawrows:
 v=row
 for h in sorted(piv,reverse=True):
  if v>>h&1:v^=piv[h]
 if v:piv[v.bit_length()-1]=v;B.append(row)
assert B==[128,16,8,4,32,192,2]
Q=S.restricted(W);assert all(Q[i][j][k]==sum(a[i]*b[j]*c[k] for a,b,c in J['terms'])%2 for i in range(4) for j in range(7) for k in range(7))
def lift(v):
 x=0
 for q,b in zip(v,B):
  if q:x^=b
 return [bool(x>>i&1) for i in range(8)]
KNOWN=[]
for a,b,c in J['terms']:
 A={w.bit_length()-1:bool(q) for w,q in zip(W,a)};KNOWN.append((A,lift(b),lift(c)))
assert all(TAU[i][j][k]==sum(int(a[i])*int(b[j])*int(c[k]) for a,b,c in KNOWN)%2 for i in(0,1,5,6) for j in range(8) for k in range(8))

def build(target=None,extra=5):
 T=TAU if target is None else target;e=CNF();f=[]
 for a,b,c in KNOWN:f.append([[a[i] if i in a else e.var() for i in range(8)],b[:],c[:]])
 for t in range(extra):f.append([[False if i in(0,1,5,6) else e.var() for i in range(8)],[True if i==0 else e.var() for i in range(8)],[True if i==0 else e.var() for i in range(8)]])
 rawvars=e.n
 def AND(a,b):
  if isinstance(a,bool):return b if a else False
  if isinstance(b,bool):return a if b else False
  if a==b:return a
  if a==-b:return False
  return e.AND(a,b)
 def XOR(a,b):
  if isinstance(a,bool):
   if isinstance(b,bool):return a!=b
   return -b if a else b
  if isinstance(b,bool):return -a if b else a
  if a==b:return False
  if a==-b:return True
  return e.XOR(a,b)
 bc=[[[AND(t[1][j],t[2][k]) for k in range(8)] for j in range(8)] for t in f];constant_true=0
 for i in range(8):
  for j in range(8):
   for k in range(8):
    parity=False
    for t,term in enumerate(f):parity=XOR(parity,AND(term[0][i],bc[t][j][k]))
    if isinstance(parity,bool):
     if parity!=bool(T[i][j][k]):e.clauses.append([])
     else:constant_true+=1
    else:e.clauses.append([parity if T[i][j][k] else -parity])
 return e,f,{'raw_factor_variables':rawvars,'known_terms':13,'added_terms':extra,'constant_tensor_equations_verified':constant_true,'source_sha256':hashlib.sha256(SOURCE.read_bytes()).hexdigest(),'quotient_basis':B}

def decode(model,f):
 def val(x):return x if isinstance(x,bool) else model[abs(x)]==(x>0)
 terms=[tuple(sum(int(val(x))<<i for i,x in enumerate(a)) for a in t) for t in f]
 return terms

def verify(terms,target=TAU):return all(target[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))

def bracket_terms(terms):
 def gram(c):return sum((sum(GRAM[i][j] for j in range(8) if c>>j&1)%2)<<i for i in range(8))
 return [(a,b,gram(c)) for a,b,c in terms]

def positive_control(seed=42):
 import random
 e,f,meta=build();rng=random.Random(seed);raw={v:bool(rng.randrange(2)) for v in range(1,meta['raw_factor_variables']+1)};terms=decode(raw,f)
 target=[[[sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for k in range(8)] for j in range(8)] for i in range(8)]
 c,cf,cm=build(target);assert cm['raw_factor_variables']==meta['raw_factor_variables'];c.clauses.extend([[v if raw[v] else -v] for v in raw]);assert verify(terms,target)
 return c,cf,cm,target,raw

if __name__=='__main__':
 e,f,meta=build();print(json.dumps(dict(meta,variables=e.n,clauses=len(e.clauses),status='UPPER_ANSATZ_PREPARED'))) 
