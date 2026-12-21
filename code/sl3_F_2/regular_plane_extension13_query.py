"""Necessary regular-plane extension13 query; no new bound without coverage."""
import importlib.util,json,sys,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
p=ROOT/'code/sl3_F_2/plane65_colored_live13_query.py'
if not p.exists():p=ROOT/'.work/analytic/plane65_colored_live13_query.py'
s=importlib.util.spec_from_file_location('Q',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
CASES=Q.CASES;EXTENSIONS=[1,5,6,38]
def build(extension=0,counts=(4,4,5),length=18,plane=0,v=None):
 v=EXTENSIONS[extension] if v is None else v;basis=Q.basis_for(plane)
 e,f,colors,T,meta=Q.build(plane,counts,length,False);live=sum(counts)
 # Q.build imposes the opposite-family orientation guards. The first
 # family's evaluations are constants, so impose its triggered guards here.
 first_orientation_choices=0
 def ev(t,h,y):
  z=f[t][h-1]
  return z[0] if y==1 else z[1] if y==2 else e.XOR(z[0],z[1])
 def choose(active,options):
  nonlocal first_orientation_choices
  qs=[e.var() for _ in options];first_orientation_choices+=len(qs)
  e.clauses.append(qs)
  for q,(h,y) in zip(qs,options):
   for t in active:e.clauses.append([-q,-ev(t,h,y)])
 for x in range(1,4):
  active=[t for t,u in enumerate(colors) if Q.dot(u,x)]
  if len(active)==8:
   for h in (1,2):choose(active,[(h,y) for y in range(1,4)])
  elif len(active)==9:choose(active,[(h,y) for h in (1,2) for y in range(1,4)])
 alpha=[e.var() for t in range(live)]
 M=[Q.pack(row) for row in Q.contraction(Q.TAU,0,v)]
 target=[[Q.dot(w,sum(Q.dot(row,z)<<i for i,row in enumerate(M))) for z in basis] for w in basis]
 for j in range(8):
  for k in range(8):
   prods=[e.AND(alpha[t],e.AND(f[t][0][j],f[t][1][k])) for t in range(live)]
   out=prods[0]
   for a in prods[1:]:out=e.XOR(out,a)
   e.clauses.append([out if target[j][k] else -out])
 meta=dict(meta,extension_index=extension,extension_vector=v,first_extension_ids=alpha,total_raw_factor_bits=meta['raw_factor_variables']+live,first_orientation_choice_variables=first_orientation_choices,restricted_tensor_equations=192,variables=e.n,clauses=len(e.clauses),scope='Necessary actual3D extension restriction; not a full tensor decomposition')
 return e,f,colors,T+[target],alpha,meta

def decode(model,f,alpha):return Q.decode(model,f),[int(model[v]) for v in alpha]
def verify(terms,colors,extension_bits,target):
 assert Q.verify(terms,colors,target[:2])
 assert all(sum(extension_bits[t]*(b>>j&1)*(c>>k&1) for t,(b,c) in enumerate(terms[:len(extension_bits)]))%2==target[2][j][k] for j in range(8) for k in range(8))
 return True

def positive_control():
 basis=Q.basis_for(0);gram=lambda c:sum((sum(Q.GRAM[i][j] for j in range(8) if c>>j&1)%2)<<i for i in range(8))
 J=json.loads((ROOT/'data/D19_F2.json').read_text());rawterms=[]
 for t in J['terms']:
  a,b,c=[sum(int(q)<<i for i,q in enumerate(t[k])) for k in ('a','b','c')];c=gram(c)
  u=Q.dot(a,basis[0])+2*Q.dot(a,basis[1]);vv=[sum(Q.dot(z,w)<<i for i,w in enumerate(basis)) for z in (b,c)];rawterms.append((u,a,*vv))
 outside=[a for u,a,b,c in rawterms if not u]
 v=next(v for v in range(1,256) if v not in Q.span(basis[:2]) and all(not Q.dot(a,v) for a in outside))
 rawterms.sort(key=lambda t:(t[0] if t[0] else 4,tuple((z>>j)&1 for z in t[2:] for j in range(8))))
 counts=tuple(sum(u==q for u,a,b,c in rawterms) for q in range(1,4));e,f,colors,T,alpha,meta=build(0,counts,19,v=v);raw={}
 for vs,term in zip(f,rawterms):
  for row,z in zip(vs,term[2:]):
   for j,a in enumerate(row):raw[a]=bool(z>>j&1)
 for a,term in zip(alpha,rawterms):raw[a]=bool(Q.dot(term[1],v))
 e.clauses.extend([[a if q else -a] for a,q in raw.items()]);terms,bits=decode(raw,f,alpha);assert verify(terms,colors,bits,T)
 return e,f,colors,T,alpha,meta,raw
if __name__=='__main__':
 for u in range(4):
  e,f,c,T,a,m=build(u);print(json.dumps(m))
 e,f,c,T,a,m,r=positive_control();print('ACTUAL19_CONTROL',json.dumps(m))
