"""Complete twelve-way physical/code point symmetry split of the frozen GL8 query."""
from pathlib import Path
import importlib.util,json,random
ROOT=Path(__file__).resolve().parents[2]
p=ROOT/'code/sl3_F_2/triangle_free_code_gl8_query.py'
if not p.exists():p=ROOT/'.work/analytic/triangle_free_code_gl8_query.py'
s=importlib.util.spec_from_file_location('BaseCodeGL8',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
COVER=ROOT/'proofs/sl3_F_2/triangle_free_code_point_cover18/data.json'
CASES=json.loads(COVER.read_text())['cases']
def _base(ci,x,target=None,branch=True,packets=None):
 old=Q.cc.evaluation;captured={}
 def record(e,row,y):
  lit=old(e,row,y)
  if y==x and len(row)==8:
   t=(row[0]-1)//24
   if 0<=t<18 and row==[24*t+i+1 for i in range(8)]:captured.setdefault(t,lit)
  return lit
 try:
  Q.cc.evaluation=record
  e,g,m=Q.build(ci,target,branch,packets)
 finally:Q.cc.evaluation=old
 assert set(captured)==set(range(18))
 return e,g,m,captured

def _anchor(e,g,ci,x,point,captured):
 units=[]
 for j in range(8):
  z=Q.cc.evaluation(e,g[j],x);units.append(z if point>>j&1 else -z)
 for t,q in enumerate(Q.CODES[ci]['factor_columns']):
  z=captured[t];units.append(z if Q.dot(q,point) else -z)
 e.clauses.extend([[v] for v in units]);return units

def build(case_index=0,packets=None):
 case=CASES[case_index];ci=case['code_index'];x=case['physical_input'];point=case['code_input']
 e,g,m,captured=_base(ci,x,packets=packets)
 units=_anchor(e,g,ci,x,point,captured)
 m.update(scope='Complete conditional selected-family high-rank4 symmetry branch, not unrestricted rank18',
          anchor_case=case_index,anchor_physical_input=x,anchor_code_input=point,
          anchor_and_implied_point_units=units,variables=e.n,clauses=len(e.clauses),cnf_sha256=Q.cnf_sha(e))
 return e,g,m

def _basis(first):
 B=[first]
 for z in (1,2,4,8,16,32,64,128):
  if z not in {Q.apply(B,x) for x in range(1<<len(B))}:B.append(z)
 assert len(B)==8;return B

def positive_control(case_index=0):
 case=CASES[case_index];ci=case['code_index'];x=case['physical_input'];point=case['code_input']
 X=_basis(x);Y=_basis(point);coords={Q.apply(X,z):z for z in range(256)}
 I=[Q.apply(Y,coords[1<<i]) for i in range(8)]
 M=[[I[i]>>j&1 for i in range(8)] for j in range(8)]
 assert Q.apply(I,x)==point and Q.rank2(I)==8
 cols=[sum(Q.dot(q,I[i])<<i for i in range(8)) for q in Q.CODES[ci]['factor_columns']]
 rng=random.Random(2026101400+case_index)
 while True:
  b=[rng.randrange(1,256) for _ in range(18)]
  pairs=[sum((a>>i&1)*(z>>j&1)<<(8*i+j) for i in range(8) for j in range(8)) for a,z in zip(cols,b)]
  squares=[sum((z>>i&1)*(z>>j&1)<<(8*i+j) for i in range(8) for j in range(8)) for z in b]
  if Q.rank2(b)==8 and Q.rank2(pairs)==Q.rank2(squares)==18:break
 terms=[[a,z,z] for a,z in zip(cols,b)]
 T=[[[sum((a>>i&1)*(z>>j&1)*(z>>k&1) for a,z,z2 in terms)%2 for k in range(8)] for j in range(8)] for i in range(8)]
 e,g,m,captured=_base(ci,x,T,False)
 anchor=_anchor(e,g,ci,x,point,captured)
 raw={24*t+8*mode+i+1:bool(v>>i&1) for t,term in enumerate(terms) for mode,v in enumerate(term) for i in range(8)}
 raw.update({g[j][i]:bool(M[j][i]) for j in range(8) for i in range(8)})
 e.clauses.extend([[v if bit else -v] for v,bit in sorted(raw.items())])
 assert Q.verify(terms,M,ci,T,False)
 m.update(scope='Synthetic full512/code/anchor control; physical rank4 guards and actual packets omitted',
          anchor_case=case_index,anchor_physical_input=x,anchor_code_input=point,
          anchor_and_implied_point_units=anchor,control_target=T,control_terms=terms,control_M=M,
          control_raw_assignments={str(v):int(b) for v,b in raw.items()},raw_control_units=len(raw),
          variables=e.n,clauses=len(e.clauses),cnf_sha256=Q.cnf_sha(e))
 return e,g,m,raw

def decode(model,g):return Q.decode(model,g)
def verify(terms,M,case_index=0,target=None,branch=True):
 case=CASES[case_index];target=Q.TAU if target is None else target
 assert Q.verify(terms,M,case['code_index'],target,branch)
 code_input=sum(Q.dot(Q.pack(row),case['physical_input'])<<j for j,row in enumerate(M))
 assert code_input==case['code_input']
 return True
