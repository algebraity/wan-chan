"""Necessary R-adapted plane13 query with proved color normal forms."""
import hashlib,itertools,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'code/sat'));from check_centralizer import CNF
sys.path.insert(0,str(ROOT/'code/verification'));from sl3 import TAU,GRAM,contraction,pack,rank2
D=json.loads((ROOT/'proofs/sl3_F_2/plane65_capacity13_18/data.json').read_text());PLANES=D['planes']
CASES=sorted(set(itertools.permutations((3,5,5)))|set(itertools.permutations((4,4,5))))
def dot(a,b):return (a&b).bit_count()%2
def span(B):
 s={0}
 for b in B:s|={x^b for x in s}
 return s
def basis_for(plane):
 out=PLANES[plane][:2]
 for x in [1<<i for i in range(8)]:
  if x not in span(out):out.append(x)
 assert len(out)==8;return out

def build(plane=0,counts=(4,4,5),length=18,normalized=True,target=None):
 counts=tuple(counts);colors=[u for u,n in enumerate(counts,1) for _ in range(n)]+[0]*(length-sum(counts));basis=basis_for(plane)
 if normalized:assert length==18 and counts in CASES
 if target is None:
  target=[]
  for x in basis[:2]:
   M=[pack(r) for r in contraction(TAU,0,x)]
   target.append([[dot(v,sum(dot(r,w)<<i for i,r in enumerate(M))) for w in basis] for v in basis])
 assert all(not target[i][j][k] for i in range(2) for j in range(8) for k in range(8) if j<2 or k<2)
 if normalized:assert all(target[i][j][k]==target[i][k][j] for i in range(2) for j in range(8) for k in range(8))
 e=CNF();fixed={}
 if normalized:
  if sorted(counts)==[3,5,5]:
   h=counts.index(3)+1;a,b=[u for u in range(1,4) if u!=h]
   fixed={1:{h:0,a:1,b:2},2:{h:0,a:1,b:2}}
  else:
   h=counts.index(5)+1;a,b=[u for u in range(1,4) if u!=h]
   fixed={1:{a:0,b:1,h:2},2:{a:1,b:0,h:2}}
 factors=[]
 for u in colors:
  term=[]
  for m in (1,2):
   c=fixed.get(m,{}).get(u,None)
   if c is None:rv=[e.var(),e.var()]
   elif c==0:rv=[False,False]
   else:amp=e.var();rv=[amp if c>>j&1 else False for j in range(2)]
   term.append(rv+[e.var() for j in range(6)])
  factors.append(term)
 raw=e.n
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
 def neg(a):return not a if isinstance(a,bool) else -a
 def OR(a,b):return neg(AND(neg(a),neg(b)))
 def unit(lits):
  if any(v is True for v in lits):return
  row=list(dict.fromkeys(v for v in lits if v is not False))
  if any(-v in row for v in row):return
  e.clauses.append(row)
 def parity(lits):
  z=False
  for a in lits:z=XOR(z,a)
  return z
 def threshold(lits,k):
  k-=sum(v is True for v in lits);vs=[v for v in lits if not isinstance(v,bool)]
  return True if k<=0 else False if len(vs)<k else e.at_least(vs,k)
 bc=[[[AND(b[j],c[k]) for k in range(8)] for j in range(8)] for b,c in factors[:sum(counts)]]
 for i in range(2):
  for j in range(8):
   for k in range(8):
    p=parity([bc[t][j][k] for t,u in enumerate(colors[:sum(counts)]) if u>>i&1]);unit([p if target[i][j][k] else neg(p)])
 ev={}
 for x in range(1,4):
  ev[0,x]=[bool(dot(u,x)) for u in colors]
  for m in (1,2):ev[m,x]=[parity([t[m-1][i] for i in range(2) if x>>i&1]) for t in factors]
 for m in (1,2):
  for x in range(1,4):unit([threshold(ev[m,x],8)])
  unit([threshold([OR(a,b) for a,b in zip(ev[m,1],ev[m,2])],13)])
 def choose(options,guard,m,x):
  qs=[e.var() for o in options];unit(qs)
  for a,b in itertools.combinations(qs,2):unit([-a,-b])
  for q,(h,y) in zip(qs,options):
   for ac,op in zip(ev[m,x],ev[h,y]):unit([guard,-q,neg(ac),neg(op)])
 for m in (1,2):
  other=[h for h in range(3) if h!=m]
  for x in range(1,4):
   t9=threshold(ev[m,x],9);t10=threshold(ev[m,x],10)
   for h in other:choose([(h,y) for y in range(1,4)],t9,m,x)
   choose([(h,y) for h in other for y in range(1,4)],t10,m,x)
 for t in range(length-1):
  if colors[t]!=colors[t+1]:continue
  eq=True;xx=sum(factors[t],[]);yy=sum(factors[t+1],[])
  for i,(a,b) in enumerate(zip(xx,yy)):
   unit([neg(eq),neg(a),b])
   if i+1<len(xx):eq=AND(eq,neg(XOR(a,b)))
 meta={'scope':'Necessary colored plane13 query; not a full decomposition','plane_index':plane,'plane':PLANES[plane],'physical_basis':basis,'counts':counts,'length':length,'normalized':normalized,'raw_factor_variables':raw,'restricted_tensor_equations':128,'variables':e.n,'clauses':len(e.clauses),'formal_coverage_status':'PENDING'}
 return e,factors,colors,target,meta

def decode(model,factors):
 def val(v):return v if isinstance(v,bool) else bool(model[v])
 return [[sum(int(val(v))<<j for j,v in enumerate(f)) for f in t] for t in factors]
def verify(terms,colors,target):
 assert all(sum(((colors[t]>>i)&1)*((b>>j)&1)*((c>>k)&1) for t,(b,c) in enumerate(terms))%2==target[i][j][k] for i in range(2) for j in range(8) for k in range(8))
 for m in (0,1,2):
  vals=colors if m==0 else [t[m-1]&3 for t in terms]
  assert sum(bool(v) for v in vals)>=13
  for x in range(1,4):
   active=[t for t,v in enumerate(vals) if dot(v,x)];w=len(active);assert w>=8
   if w in (8,9):
    ranks=[rank2([colors[t] if h==0 else terms[t][h-1]&3 for t in active]) for h in range(3) if h!=m]
    assert min(ranks)>=1 and sum(ranks)<=w-6
 return True

def positive_control(plane=0):
 basis=basis_for(plane);gram=lambda c:sum((sum(GRAM[i][j] for j in range(8) if c>>j&1)%2)<<i for i in range(8))
 J=json.loads((ROOT/'data/D19_F2.json').read_text());terms=[]
 for t in J['terms']:
  a,b,c=[sum(int(q)<<i for i,q in enumerate(t[k])) for k in ('a','b','c')];c=gram(c)
  u=dot(a,basis[0])+2*dot(a,basis[1]);vv=[sum(dot(v,w)<<i for i,w in enumerate(basis)) for v in (b,c)];terms.append((u,*vv))
 terms.sort(key=lambda t:(t[0] if t[0] else 4,tuple((v>>j)&1 for v in t[1:] for j in range(8))))
 counts=tuple(sum(u==q for u,b,c in terms) for q in range(1,4));e,f,colors,T,meta=build(plane,counts,19,False)
 raw={v:bool(a>>j&1) for t,term in zip(f,terms) for vs,a in zip(t,term[1:]) for j,v in enumerate(vs)}
 e.clauses.extend([[v if bit else -v] for v,bit in raw.items()]);assert verify(decode(raw,f),colors,T)
 return e,f,colors,T,meta,raw

def normalized_control():
 counts=(4,4,5);e,f,colors,T,meta=build(0,counts,target=[[[0]*8 for _ in range(8)] for _ in range(2)])
 terms=[(0,1)]*4+[(1,0)]*4+[(2,2)]*4+[(0,0)]+[(3,3)]*4+[(2,2)]
 terms=sum([sorted(terms[lo:hi],key=lambda t:tuple((v>>j)&1 for v in t for j in range(8))) for lo,hi in ((0,4),(4,8),(8,13),(13,18))],[])
 raw={}
 for t,term in zip(f,terms):
  for vs,a in zip(t,term):
   for j,v in enumerate(vs):
    bit=bool(a>>j&1)
    if isinstance(v,bool):assert v==bit
    else:raw[v]=bit
 e.clauses.extend([[v if b else -v] for v,b in raw.items()]);assert verify(decode(raw,f),colors,T)
 return e,f,colors,T,meta,raw

if __name__=='__main__':
 for counts in CASES:
  e,f,c,T,m=build(0,counts);print(json.dumps(m))
 for p in range(8):
  e,f,c,T,m,r=positive_control(p);print('CONTROL',json.dumps(m))
 e,f,c,T,m,r=normalized_control();print('SYNTHETIC_NORMALIZED_CONTROL',json.dumps(m))
