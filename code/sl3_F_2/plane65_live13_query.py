"""Necessary plane65 live13 query, with explicit six profile cases."""
import hashlib,itertools,json,sys
from pathlib import Path
R=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(R/'code/sat'))
from check_centralizer import CNF,evaluation
sys.path.insert(0,str(R/'code/verification'))
from sl3 import TAU,GRAM,contraction,pack,rank2
SOURCE=R/'proofs/sl3_F_2/plane65_capacity13_18/data.json'
DATA=json.loads(SOURCE.read_text());PLANES=DATA['planes']
CASES=sorted(set(itertools.permutations((3,5,5)))|set(itertools.permutations((4,4,5))))

def build(plane=0,counts=(4,4,5),length=18,point_floors=False):
 rr=PLANES[plane];x,y=rr[:2];assert x^y==rr[2];counts=tuple(counts);live=sum(counts);assert live<=length
 enc=CNF();f=[[[enc.var() for _ in range(8)] for m in range(2)] for t in range(length)]
 colors=[u for u,n in enumerate(counts,1) for _ in range(n)]+[0]*(length-live)
 raw=enc.n
 bc=[[[enc.AND(f[t][0][j],f[t][1][k]) for k in range(8)] for j in range(8)] for t in range(live)]
 target=[contraction(TAU,0,w) for w in (x,y)]
 for i in range(2):
  for j in range(8):
   for k in range(8):
    vals=[bc[t][j][k] for t,u in enumerate(colors[:live]) if u>>i&1]
    z=enc.xor_all(vals);enc.clauses.append([z if target[i][j][k] else -z])
 ev={}
 for m in range(2):
  for w in rr:
   ev[m,w]=[evaluation(enc,t[m],w) for t in f]
   enc.clauses.append([enc.at_least(ev[m,w],8)])
  lives=[-enc.AND(-a,-b) for a,b in zip(ev[m,x],ev[m,y])]
  enc.clauses.append([enc.at_least(lives,13)])
 if point_floors:
  for m in range(2):
   for w in range(1,256):
    if w in rr:continue
    floor=max(rank2([pack(z) for z in contraction(TAU,0,w)]),8 if w in DATA['directions'] else 0)
    vs=[evaluation(enc,t[m],w) for t in f]
    enc.clauses.append([enc.at_least(vs,floor)])
 for t in range(length-1):
  if colors[t]==colors[t+1]:enc.lex_le(f[t][0]+f[t][1],f[t+1][0]+f[t+1][1])
 meta={'scope':'Necessary plane65 live13 restrictions; no full tensor decomposition asserted',
       'plane_index':plane,'plane':rr,'basis':[x,y],'counts':counts,'length':length,
       'inside_live':live,'outside_live':length-live,'raw_factor_variables':raw,
       'restricted_tensor_equations':128,'all_mode_point_floors_added':point_floors,
       'source_sha256':hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
       'variables':enc.n,'clauses':len(enc.clauses),'formal_coverage_status':'PENDING'}
 return enc,f,colors,target,meta

def decode(model,f):
 return [[sum(int(model[v])<<j for j,v in enumerate(vs)) for vs in term] for term in f]

def verify(terms,colors,target,plane=0,point_floors=False):
 dot=lambda a,b:(a&b).bit_count()%2
 assert len(terms)==len(colors)
 assert all(sum(((colors[t]>>i)&1)*((b>>j)&1)*((c>>k)&1) for t,(b,c) in enumerate(terms))%2==target[i][j][k]
            for i in range(2) for j in range(8) for k in range(8))
 for m in range(2):
  assert all(sum(dot(term[m],w) for term in terms)>=8 for w in PLANES[plane])
  assert sum(any(dot(term[m],w) for w in PLANES[plane]) for term in terms)>=13
  if point_floors:
   assert all(sum(dot(term[m],w) for term in terms)>=max(rank2([pack(z) for z in contraction(TAU,0,w)]),8 if w in DATA['directions'] else 0) for w in range(1,256))
 return True

def positive_control(plane=0,point_floors=False):
 J=json.loads((R/'data/D19_F2.json').read_text());rr=PLANES[plane]
 dot=lambda a,b:(a&b).bit_count()%2
 gram=lambda c:sum((sum(GRAM[i][j] for j in range(8) if c>>j&1)%2)<<i for i in range(8))
 terms=[]
 for t in J['terms']:
  a,b,c=[sum(int(q)<<i for i,q in enumerate(t[key])) for key in ('a','b','c')]
  u=dot(a,rr[0])+2*dot(a,rr[1]);terms.append((u,b,gram(c)))
 terms.sort(key=lambda t: (t[0] if t[0] else 4,tuple((v>>j)&1 for v in t[1:] for j in range(8))))
 counts=tuple(sum(u==q for u,b,c in terms) for q in range(1,4))
 enc,f,colors,T,meta=build(plane,counts,19,point_floors)
 assert colors==[u for u,b,c in terms]
 raw={}
 for vs,term in zip(f,terms):
  for row,val in zip(vs,term[1:]):
   for j,v in enumerate(row):raw[v]=bool(val>>j&1)
 enc.clauses.extend([[v if q else -v] for v,q in raw.items()]);verify(decode(raw,f),colors,T,plane,point_floors)
 return enc,f,colors,T,meta,raw

if __name__=='__main__':
 print(json.dumps({'cases':CASES,'planes':PLANES,'encoder_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}))
 for counts in CASES:
  e,f,a,T,m=build(0,counts);print(json.dumps(m))
 for plane in range(8):
  e,f,a,T,m,raw=positive_control(plane);print('CONTROL',json.dumps(dict(m,raw_units=len(raw))))
