"""Two exact35-bit normalized lift completeness queries; parent owns solving."""
from pathlib import Path
import hashlib,itertools,json,sys
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'code/sat'))
import check_centralizer as cc
RES_PATH=ROOT/'proofs/sl3_F_2/triangle_free_min6_residual18/data.json'
LIFT_PATH=ROOT/'proofs/sl3_F_2/triangle_free_min6_lifts18/data.json'
RES=json.loads(RES_PATH.read_text())['residual_codes'];LIFTS=json.loads(LIFT_PATH.read_text())['code_cases']
def dot(x,y):return (x&y).bit_count()%2
def word(G,x):
 v=0
 for i,g in enumerate(G):
  if x>>i&1:v^=g
 return v

def cnf_sha(e):
 h=hashlib.sha256(f'p cnf {e.n} {len(e.clauses)}\n'.encode())
 for row in e.clauses:h.update((' '.join(map(str,row))+' 0\n').encode())
 return h.hexdigest()
class CNF(cc.CNF):
 def __init__(self):super().__init__();self.gates=[]
 def AND(self,x,y):
  z=super().AND(x,y);self.gates.append(('AND',z,x,y));return z
 def XOR(self,x,y):
  z=super().XOR(x,y);self.gates.append(('XOR',z,x,y));return z
 def exactly(self,bits,k):
  z=self.var()
  for mask in range(1<<len(bits)):
   clause=[-v if mask>>i&1 else v for i,v in enumerate(bits)]
   self.clauses.append(clause+[z if mask.bit_count()==k else -z])
  self.gates.append(('EQ',z,tuple(bits),k));return z

def build(residual_type=0,blocked=True,control_index=None):
 assert residual_type in (0,1)
 e=CNF();forms=[[e.var() for i in range(7)] for t in range(5)]
 truth=e.var();e.clauses.append([truth]);e.gates.append(('TRUE',truth))
 for row in forms:e.clauses.append(row)
 for a,b in zip(forms,forms[1:]):
  e.lex_le(list(reversed(a)),list(reversed(b)))
  e.clauses.append([e.XOR(x,y) for x,y in zip(a,b)])
 G=RES[residual_type]['generator_rows'];rw=[word(G,x).bit_count() for x in range(128)]
 assert rw[0]==0 and min(rw[1:])==4
 ev={}
 def evaluations(x):
  if x not in ev:ev[x]=[cc.evaluation(e,row,x) for row in forms]
  return ev[x]
 flags=[-truth]*256;flags[1]=truth
 for x in range(1,128):
  if rw[x]==4:
   bits=evaluations(x)
   for mask in range(32):
    if mask.bit_count() not in (2,3,4):e.clauses.append([-v if mask>>i&1 else v for i,v in enumerate(bits)])
   flags[2*x]=e.exactly(bits,2);flags[2*x+1]=e.exactly(bits,4)
  elif rw[x]==6:flags[2*x]=e.exactly(evaluations(x),0)
 for x in range(1,256):
  if flags[x]==-truth:continue
  for y in range(x+1,256):
   z=x^y
   if z<=y or flags[y]==-truth or flags[z]==-truth:continue
   e.clauses.append([-flags[x],-flags[y],-flags[z]])
 # Both residual codes are even, so oddness of the full code is this7-bit OR.
 assert all(g.bit_count()%2==0 for g in G)
 e.clauses.append([e.xor_all([forms[t][i] for t in range(5)]) for i in range(7)])
 before_blocks=len(e.clauses);cases=[r for r in LIFTS if r['residual_type']==residual_type];assert len(cases)==168
 if blocked:
  for r in cases:e.clauses.append([-forms[t][i] if r['ordered_forms'][t]>>i&1 else forms[t][i] for t in range(5) for i in range(7)])
 if control_index is not None:
  assert not blocked and 0<=control_index<168
  values=cases[control_index]['ordered_forms']
  e.clauses.extend([[forms[t][i] if values[t]>>i&1 else -forms[t][i]] for t in range(5) for i in range(7)])
 meta={'scope':'Normalized trianglefree min6 lift completeness only; no physicalGL8 orientation','residual_type':residual_type,
       'raw_lift_ids':forms,'raw_bits':35,'sixth_lift_form_fixed_zero':True,'strict_numeric_ordered_nonzero_forms':True,
       'odd_guard':True,'blocked_all168':blocked,'listed_lifts':168,'clauses_before_blocks':before_blocks,
       'variables':e.n,'clauses':len(e.clauses),'cnf_sha256':cnf_sha(e),'control_index':control_index}
 return e,forms,meta

def intended_model(e,forms,values):
 model={forms[t][i]:bool(values[t]>>i&1) for t in range(5) for i in range(7)}
 def lit(v):return model[abs(v)] if v>0 else not model[abs(v)]
 for gate in e.gates:
  op,z,*q=gate
  if op=='TRUE':model[z]=True
  elif op=='AND':model[z]=lit(q[0]) and lit(q[1])
  elif op=='XOR':model[z]=lit(q[0])!=lit(q[1])
  elif op=='EQ':model[z]=sum(lit(v) for v in q[0])==q[1]
  else:raise AssertionError(op)
 assert set(model)==set(range(1,e.n+1))
 return model

def decode(model,forms):return [sum(int(bool(model[v]))<<i for i,v in enumerate(row)) for row in forms]
def verify(values,residual_type=0):
 assert len(values)==5 and values==sorted(set(values)) and min(values)>0 and max(values)<128
 G=RES[residual_type]['generator_rows'];full=[63]+[sum((v>>i&1)<<t for t,v in enumerate(values))|(g<<6) for i,g in enumerate(G)]
 words=[word(full,x) for x in range(256)];assert len(set(words))==256 and min(v.bit_count() for v in words[1:])>=6
 assert any(v.bit_count()%2 for v in words)
 low={x for x in range(1,256) if words[x].bit_count()==6}
 assert not any(x^y in low for x,y in itertools.combinations(low,2))
 return {'ordered_forms':values,'generator_rows':full,'A6':len(low)}
