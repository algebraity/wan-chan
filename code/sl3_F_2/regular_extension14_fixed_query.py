"""Orbit14 extension: finite first-family patterns and tight-radical parameters."""
import hashlib,importlib.util,itertools,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
p=ROOT/'code/sl3_F_2/regular_plane_extension13_query.py'
if not p.exists():p=ROOT/'.work/analytic/regular_plane_extension13_query.py'
s=importlib.util.spec_from_file_location('E',p);E=importlib.util.module_from_spec(s);s.loader.exec_module(E)
Q=E.Q;BASIS=Q.basis_for(0);V=5;OUTSIDE=[V^z for z in (0,*Q.PLANES[0])]
PATTERNS=[]
for counts in Q.CASES:
 for ones in itertools.product(*(range(n+1) for n in counts)):
  weights=[sum(ones[i] if not Q.dot(i+1,r) else counts[i]-ones[i] for i in range(3)) for r in range(4)]
  if min(weights)>=6:
   assert sorted(weights)==([6,6,6,8] if sorted(counts)==[3,5,5] else [6,6,7,7])
   PATTERNS.append({'counts':list(counts),'alpha_ones_by_color':list(ones),'outside_weights':weights})
assert len(PATTERNS)==18
def greedy(vectors):
 out=[]
 for x in sorted(vectors):
  if x not in Q.span(out):out.append(x)
 return out
def contraction(x):return [Q.pack(r) for r in Q.contraction(Q.TAU,0,x)]
def radical(x):
 M=contraction(x);return greedy(z for z in range(256) if all(not Q.dot(z,r) for r in M))
RADICALS=[radical(x) for x in OUTSIDE]
assert all(Q.rank2(contraction(x))==6 and len(RADICALS[i])==2 for i,x in enumerate(OUTSIDE))
def adapted(p):return sum(Q.dot(p,z)<<i for i,z in enumerate(BASIS))
TARGET=[]
for x in (*BASIS[:2],V):
 M=contraction(x)
 TARGET.append([[Q.dot(w,sum(Q.dot(r,z)<<i for i,r in enumerate(M))) for z in BASIS] for w in BASIS])

def build(case=0,counts=None,ones=None,length=18):
 if counts is None:counts=PATTERNS[case]['counts'];ones=PATTERNS[case]['alpha_ones_by_color']
 counts=list(counts);ones=list(ones);live=sum(counts)
 colors=[];alpha=[]
 for c,(n,k) in enumerate(zip(counts,ones),1):colors+=[c]*n;alpha+=[0]*(n-k)+[1]*k
 colors+=[0]*(length-live);alpha+=[0]*(length-live)
 outside_ev=[[bool(alpha[t]^Q.dot(colors[t],r)) for t in range(length)] for r in range(4)]
 weights=[sum(ev) for ev in outside_ev]
 e=Q.CNF()
 def AND(a,b):
  if isinstance(a,bool):return b if a else False
  if isinstance(b,bool):return a if b else False
  if a==b:return a
  if a==-b:return False
  return e.AND(a,b)
 def XOR(a,b):
  if isinstance(a,bool):return a!=b if isinstance(b,bool) else -b if a else b
  if isinstance(b,bool):return -a if b else a
  if a==b:return False
  if a==-b:return True
  return e.XOR(a,b)
 def neg(a):return not a if isinstance(a,bool) else -a
 def OR(a,b):return neg(AND(neg(a),neg(b)))
 def parity(vs):
  z=False
  for v in vs:z=XOR(z,v)
  return z
 def unit(vs):
  if any(v is True for v in vs):return
  row=list(dict.fromkeys(v for v in vs if v is not False))
  if any(-v in row for v in row):return
  e.clauses.append(row)
 def threshold(vs,k):
  k-=sum(v is True for v in vs);vs=[v for v in vs if not isinstance(v,bool)]
  return True if k<=0 else False if len(vs)<k else e.at_least(vs,k)
 factors=[];params=[];domains=[]
 for t in range(length):
  tight=[i for i,w in enumerate(weights) if w==6 and outside_ev[i][t]]
  constraints=[z for i in tight for z in RADICALS[i]]
  domain=greedy(p for p in range(256) if all(not Q.dot(p,z) for z in constraints))
  domain=[adapted(p) for p in domain];domains.append(domain)
  term=[];pars=[]
  for m in range(2):
   pv=[e.var() for d in domain];pars.append(pv)
   term.append([parity([pv[i] for i,d in enumerate(domain) if d>>j&1]) for j in range(8)])
  params.append(pars);factors.append(term)
 raw_ids=[v for term in params for row in term for v in row]
 bc=[[[AND(b[j],c[k]) for k in range(8)] for j in range(8)] for b,c in factors[:live]]
 for i in range(3):
  active=[t for t in range(live) if ((colors[t]>>i)&1 if i<2 else alpha[t])]
  for j in range(8):
   for k in range(8):
    out=parity([bc[t][j][k] for t in active]);unit([out if TARGET[i][j][k] else neg(out)])
 ev={}
 for x in range(1,4):
  ev[0,x]=[bool(Q.dot(u,x)) for u in colors]
  for m in (1,2):ev[m,x]=[parity([row[m-1][i] for i in range(2) if x>>i&1]) for row in factors]
 for m in (1,2):
  for x in range(1,4):unit([threshold(ev[m,x],8)])
  unit([threshold([OR(a,b) for a,b in zip(ev[m,1],ev[m,2])],13)])
 def choose(options,guard,m,x):
  if guard is True:return
  qs=[e.var() for o in options];unit(qs)
  for q,(h,y) in zip(qs,options):
   for ac,op in zip(ev[m,x],ev[h,y]):unit([guard,-q,neg(ac),neg(op)])
 for m in range(3):
  other=[h for h in range(3) if h!=m]
  for x in range(1,4):
   t9=threshold(ev[m,x],9);t10=threshold(ev[m,x],10)
   for h in other:choose([(h,y) for y in range(1,4)],t9,m,x)
   choose([(h,y) for h in other for y in range(1,4)],t10,m,x)
 # A rank6 contraction with seven active terms forces one whole opposite
 # active family to annihilate its actual two-dimensional radical.
 near_choices=[]
 for i,w in enumerate(weights):
  if w!=7:continue
  q=e.var();near_choices.append({'outside_index':i,'choice_id':q})
  for t in range(length):
   if not outside_ev[i][t]:continue
   for z in RADICALS[i]:
    # Expand the physical vector z in the fixed input basis.
    coord=next(c for c in range(256) if _apply(BASIS,c)==z)
    for m in range(2):
     value=parity([factors[t][m][j] for j in range(8) if coord>>j&1])
     unit([-q if m==0 else q,neg(value)])
 # Whole terms can be permuted within identical complete U restrictions.
 for t in range(length-1):
  if (colors[t],alpha[t])!=(colors[t+1],alpha[t+1]):continue
  eq=True;xx=sum(factors[t],[]);yy=sum(factors[t+1],[])
  for j,(a,b) in enumerate(zip(xx,yy)):
   unit([neg(eq),neg(a),b])
   if j+1<len(xx):eq=AND(eq,neg(XOR(a,b)))
 meta={'scope':'Necessary orbit14 fixed first-U family restriction; not full bracket',
       'case_index':case,'counts':counts,'alpha_ones_by_color':ones,'length':length,
       'plane':Q.PLANES[0],'extension_vector':V,'physical_basis':BASIS,
       'outside_directions':OUTSIDE,'outside_weights':weights,'actual_radical_bases':RADICALS,
       'fixed_R_colors':colors,'fixed_extension_bits':alpha,
       'adapted_factor_domain_bases':domains,'raw_parameter_ids':params,
       'raw_parameter_variables':len(raw_ids),'near_choices':near_choices,
       'variables':e.n,'clauses':len(e.clauses),'restricted_tensor_equations':192,
       'normalized':False,'formal_coverage_status':'PENDING'}
 return e,factors,colors,TARGET,params,meta

def _apply(img,x):
 out=0
 for i,a in enumerate(img):
  if x>>i&1:out^=a
 return out
def decode(model,factors):
 def val(a):return a if isinstance(a,bool) else bool(model[a]) if a>0 else not bool(model[-a])
 return [[sum(int(val(a))<<j for j,a in enumerate(row)) for row in term] for term in factors]
def verify(terms,colors,alpha,target):
 return E.verify(terms,colors,alpha[:sum(bool(u) for u in colors)],target)

def positive_control():
 # Find an actual19 family whose outside-R factors also annihilate an
 # all-rank6 extension, then pull back one actual automorphism to this U.
 import ast
 line=next(x for x in (ROOT/'lean/Sl3RankComp/AutData.lean').read_text().splitlines() if x.startswith('def autImgs '))
 auts=ast.literal_eval(line.split(':=',1)[1]);J=json.loads((ROOT/'data/D19_F2.json').read_text())
 def gram(c):return sum((sum(Q.GRAM[i][j] for j in range(8) if c>>j&1)%2)<<i for i in range(8))
 orig=[]
 for term in J['terms']:
  a,b,c=[sum(int(q)<<i for i,q in enumerate(term[m])) for m in ('a','b','c')];orig.append([a,b,gram(c)])
 chosen=None
 for i,img in enumerate(auts):
  rows=[[sum(Q.dot(a,z)<<j for j,z in enumerate(img)) for a in term] for term in orig]
  if all(Q.dot(a,V)==0 for a,b,c in rows if all(Q.dot(a,z)==0 for z in Q.PLANES[0])):
   chosen=(i,rows);break
 assert chosen is not None
 ai,rows=chosen
 rows.sort(key=lambda term:(sum(Q.dot(term[0],BASIS[j])<<j for j in range(2)) or 4,Q.dot(term[0],V),tuple(Q.dot(z,w) for z in term[1:] for w in BASIS)))
 colors=[sum(Q.dot(a,BASIS[j])<<j for j in range(2)) for a,b,c in rows]
 alpha=[Q.dot(a,V) for a,b,c in rows]
 counts=[colors.count(u) for u in range(1,4)];ones=[sum(q for q,u in zip(alpha,colors) if u==c) for c in range(1,4)]
 e,f,c,T,params,m=build(-1,counts,ones,19);raw={};terms=[]
 for t,(a,b,z) in enumerate(rows):
  pair=[adapted(b),adapted(z)];terms.append(pair)
  D=m['adapted_factor_domain_bases'][t]
  for pv,w in zip(params[t],pair):
   q=next(q for q in range(1<<len(D)) if _apply(D,q)==w)
   for j,v in enumerate(pv):raw[v]=bool(q>>j&1)
 assert colors==c and alpha==m['fixed_extension_bits'] and verify(terms,c,alpha,T)
 e.clauses.extend([[v if b else -v] for v,b in raw.items()])
 m=dict(m,variables=e.n,clauses=len(e.clauses),actual19_transport_aut_index=ai,control_terms=terms,control_raw_assignments={str(k):int(v) for k,v in raw.items()},control_units=len(raw))
 return e,f,c,T,params,m,raw

if __name__=='__main__':
 for i in range(18):
  e,f,c,T,p,m=build(i);print(json.dumps({k:m[k] for k in ('case_index','counts','alpha_ones_by_color','outside_weights','raw_parameter_variables','variables','clauses')}),flush=True)
 e,f,c,T,p,m,r=positive_control();print('ACTUAL19_CONTROL',json.dumps({k:m[k] for k in ('counts','alpha_ones_by_color','outside_weights','raw_parameter_variables','variables','clauses','actual19_transport_aut_index')}),flush=True)
