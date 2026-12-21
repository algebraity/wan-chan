"""Compact GL8 placement relaxation for the complete two-code selected branch.

This is an independent CNF, not a suffix packet for the full tensor encoding.
Stage0 uses exact low6/low7 placements; stage1 adds proved own plane13; stage2
adds the separately pending selected-family49-radical-live14 consequence.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,sys
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'code/sat'))
import check_centralizer as cc
CODE_PATH=ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
CODES=json.loads(CODE_PATH.read_text())['canonical_codes']
COVER_PATH=ROOT/'proofs/sl3_F_2/triangle_free_code_point_cover18/data.json'
CASES=json.loads(COVER_PATH.read_text())['cases']
RAD_PATH=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
RAD=[r for r in json.loads(RAD_PATH.read_text())['directions'] if r['slice_rank']==4]
SPECIAL_PATH=ROOT/'proofs/sl3_F_2/plane65_capacity13_18/data.json'
SPECIAL=json.loads(SPECIAL_PATH.read_text())
CONTROL_PATH=ROOT/'proofs/sl3_F_2/triangle_free_code_orientation18/controls.json'
def dot(x,y):return (x&y).bit_count()%2
def apply(I,x):
 out=0
 for i,b in enumerate(I):
  if x>>i&1:out^=b
 return out

def inverse(I):
 lookup={apply(I,x):x for x in range(256)};assert len(lookup)==256
 return [lookup[1<<i] for i in range(8)]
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
 def at_least(self,lits,k):
  start=self.n;z=super().at_least(lits,k);v=start
  for i in range(1,len(lits)+1):
   for j in range(1,min(i,k)+1):
    v+=1;self.gates.append(('AT',v,tuple(lits[:i]),j))
  if k>len(lits):v+=1;self.gates.append(('AT',v,tuple(lits),k))
  assert v==self.n;return z
 def flag(self,bits,values):
  z=self.var();values=tuple(sorted(values))
  for u in values:self.clauses.append([-v if u>>i&1 else v for i,v in enumerate(bits)]+[z])
  self.gates.append(('MEM',z,tuple(bits),values));return z

def build(case_index=0,stage=1):
 assert 0<=case_index<12 and stage in (0,1,2)
 case=CASES[case_index];ci=case['code_index'];cols=CODES[ci]['factor_columns']
 weights=[sum(dot(q,y) for q in cols) for y in range(256)]
 low6=[y for y in range(1,256) if weights[y]==6];low7=[y for y in range(1,256) if weights[y]==7]
 e=CNF();M=[[e.var() for _ in range(8)] for _ in range(8)];N=[[e.var() for _ in range(8)] for _ in range(8)]
 for i in range(8):
  for j in range(8):
   p=e.xor_all([e.AND(M[i][k],N[k][j]) for k in range(8)])
   e.clauses.append([p if i==j else -p])
 cache={}
 def image(which,y):
  key=(which,y)
  if key not in cache:
   matrix=M if which=='M' else N
   cache[key]=[cc.evaluation(e,row,y) for row in matrix]
  return cache[key]
 def forbid(bits,bad):
  for y in bad:e.clauses.append([-v if y>>i&1 else v for i,v in enumerate(bits)])
 forbidden6=sorted({r['x'] for r in RAD}|set(SPECIAL['directions']))
 for y in low6:forbid(image('N',y),forbidden6)
 for y in low7:forbid(image('N',y),SPECIAL['directions'])
 x=case['physical_input'];s=case['code_input'];anchor=[]
 for bits,y in ((image('M',x),s),(image('N',s),x)):
  for i,v in enumerate(bits):anchor.append(v if y>>i&1 else -v)
 e.clauses.extend([[v] for v in anchor])
 flagmeta={};radicalmeta=[]
 if stage>=1:
  w8={y for y in range(1,256) if weights[y]==8}
  for x in SPECIAL['directions']:
   bits=image('M',x);flagmeta[x]=e.flag(bits,w8)
  for points in SPECIAL['planes']:
   e.clauses.append([-flagmeta[x] for x in points])
 if stage>=2:
  for rec in RAD:
   live=[]
   for q in cols:
    ev=[cc.evaluation(e,image('M',x),q) for x in rec['radical_basis']]
    v=ev[0]
    for w in ev[1:]:v=-e.AND(-v,-w)
    live.append(v)
   count=e.at_least(live,14);e.clauses.append([count]);radicalmeta.append({'x':rec['x'],'live_literals':live,'threshold14':count})
 meta={'scope':'Pure orientation relaxation of conditional selected-family high-rank4 two-code branch; no opposite factors/tensor equations',
       'case_index':case_index,'code_index':ci,'stage':stage,'anchor_physical_input':case['physical_input'],'anchor_code_input':case['code_input'],
       'raw_M_ids':M,'raw_N_ids':N,'matrix_convention':'M: physical input -> canonical code input; N inverse',
       'anchor_units':anchor,'stage0_low6_excluded_physical_inputs':forbidden6,'stage0_low7_excluded_physical_inputs':SPECIAL['directions'],
       'stage1_own_plane13':stage>=1,'stage2_pending_selected_radical14':stage>=2,'stage2_radical_counts':radicalmeta,
       'variables':e.n,'clauses':len(e.clauses),'cnf_sha256':cnf_sha(e),
       'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
 return e,M,N,meta

def intended_model(e,M,N,I):
 J=inverse(I);model={}
 for A,B in ((M,I),(N,J)):
  model.update({A[j][i]:bool(B[i]>>j&1) for j in range(8) for i in range(8)})
 def lit(v):return model[abs(v)] if v>0 else not model[abs(v)]
 for gate in e.gates:
  op,z,*p=gate
  if op=='AND':model[z]=lit(p[0]) and lit(p[1])
  elif op=='XOR':model[z]=lit(p[0])!=lit(p[1])
  elif op=='AT':model[z]=sum(lit(v) for v in p[0])>=p[1]
  elif op=='MEM':model[z]=sum(lit(v)<<i for i,v in enumerate(p[0])) in p[1]
  else:raise AssertionError(op)
 assert set(model)==set(range(1,e.n+1))
 assert all(any(lit(v) for v in row) for row in e.clauses)
 return model

def decode(model,M,N):
 def cols(A):return [sum(int(bool(model[A[j][i]]))<<j for j in range(8)) for i in range(8)]
 return cols(M),cols(N)
def verify(I,J,case_index=0,stage=1):
 case=CASES[case_index];cols=CODES[case['code_index']]['factor_columns']
 assert J==inverse(I) and I==inverse(J)
 assert apply(I,case['physical_input'])==case['code_input']
 weights=[sum(dot(q,apply(I,x)) for q in cols) for x in range(256)]
 assert all(weights[r['x']]>=7 for r in RAD)
 assert all(weights[x]>=8 for x in SPECIAL['directions'])
 if stage>=1:
  for points in SPECIAL['planes']:
   assert sum(weights[x] for x in points)>=26
 if stage>=2:
  assert all(sum(any(dot(q,apply(I,x)) for x in rec['radical_basis']) for q in cols)>=14 for rec in RAD)
 return {'M_column_images':I,'N_column_images':J,'physical_weights':weights,'actual_factor_columns':[sum(dot(q,I[i])<<i for i in range(8)) for q in cols]}

def positive_control(case_index=2,stage=1):
 controls=json.loads(CONTROL_PATH.read_text())['anchored_controls'];c=next(r for r in controls if r['case_index']==case_index)
 e,M,N,meta=build(case_index,stage);I=c['M_column_images'];J=inverse(I);report=verify(I,J,case_index,stage)
 model=intended_model(e,M,N,I)
 raw={v:model[v] for row in M+N for v in row};e.clauses.extend([[v if b else -v] for v,b in raw.items()])
 meta.update(control_raw_assignments={str(v):int(b) for v,b in raw.items()},control_M_columns=I,control_N_columns=J,
             scope='Genuine actual-geometry orientation control; still no tensor decomposition',variables=e.n,clauses=len(e.clauses),cnf_sha256=cnf_sha(e))
 assert all(any(model[abs(v)]==(v>0) for v in row) for row in e.clauses)
 return e,M,N,meta,raw
