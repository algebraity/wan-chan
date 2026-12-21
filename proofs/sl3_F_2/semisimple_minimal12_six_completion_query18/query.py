"""Full512-cell SEM12 own-six completion queries; all original lifts retained."""
from pathlib import Path
from itertools import product
import json,hashlib
from functools import lru_cache
HERE=Path(__file__).resolve().parent

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def tensor_bits(terms):
 z=0
 for a,b,c in terms:
  for i,j,k in product(range(8),repeat=3):
   if a>>i&1 and b>>j&1 and c>>k&1:z^=1<<(64*i+8*j+k)
 return z

@lru_cache(maxsize=1)
def load_input():
 d=json.loads((HERE/'input.json').read_text())
 assert d['query_source_sha256']==sha(Path(__file__))
 return d

class CNF:
 def __init__(self):
  self.nvars=1;self.clauses=[(1,)];self.gates=[];self.coefficient_variables=[]
 def var(self):self.nvars+=1;return self.nvars
 def free(self):
  v=self.var();self.coefficient_variables.append(v);return v
 def xor(self,a,b):
  if a==-1:return b
  if b==-1:return a
  if a==1:return -b
  if b==1:return -a
  if a==b:return -1
  if a==-b:return 1
  v=self.var();self.clauses.extend([(a,b,-v),(-a,-b,-v),(a,-b,v),(-a,b,v)]);self.gates.append(('XOR',v,a,b));return v
 def AND(self,a,b):
  if a==-1 or b==-1:return -1
  if a==1:return b
  if b==1:return a
  if a==b:return a
  if a==-b:return -1
  v=self.var();self.clauses.extend([(-a,-b,v),(a,-v),(b,-v)]);self.gates.append(('AND',v,a,b));return v
 def parity(self,ls):
  z=-1
  for v in ls:z=self.xor(z,v)
  return z
 def vector(self,basis,offset=0):
  ids=[self.free()for _ in basis]
  raw=[self.parity(([1]if offset>>i&1 else[])+[v for b,v in zip(basis,ids)if b>>i&1])for i in range(8)]
  return raw,ids
 def intended_model(self,coefficient_bits):
  if isinstance(coefficient_bits,int):vs=[bool(coefficient_bits>>i&1)for i in range(len(self.coefficient_variables))]
  else:vs=list(coefficient_bits)
  assert len(vs)==len(self.coefficient_variables)
  model={1:True};model.update(zip(self.coefficient_variables,vs))
  def val(l):return model[abs(l)]==(l>0)
  for kind,v,a,b in self.gates:model[v]=val(a)^val(b)if kind=='XOR'else val(a)and val(b)
  assert len(model)==self.nvars
  return model
 def dimacs_lines(self):
  yield f'p cnf {self.nvars} {len(self.clauses)}\n'
  for cs in self.clauses:yield ' '.join(map(str,cs))+' 0\n'
 def cnf_hash(self):
  h=hashlib.sha256()
  for s in self.dimacs_lines():h.update(s.encode())
  return h.hexdigest()

class Query(CNF):
 def __init__(self):super().__init__();self.factor_layout=[];self.raw_literals=[];self.params=None;self.target=None;self.output_literals=[];self.equation_clause_start=None

def add_tensor_equations(q,target):
 q.target=target
 pairs=[[q.AND(t[0][i],t[2][k])for i,k in product(range(8),repeat=2)]for t in q.raw_literals]
 outputs=[]
 for i,j,k in product(range(8),repeat=3):outputs.append(q.parity([q.AND(pairs[t][8*i+k],raw[1][j])for t,raw in enumerate(q.raw_literals)]))
 q.output_literals=outputs;q.equation_clause_start=len(q.clauses)
 q.clauses.extend([(v if target>>i&1 else -v,)for i,v in enumerate(outputs)])
 return q

def factor_layout(rep,source_A_line,y_A,source_C_line,y_C,data=None):
 d=load_input()if data is None else data;reps=d['representatives40'];assert isinstance(rep,int)and 0<=rep<len(reps)
 pairs={(r['line_W4'],r['y']):r for r in d['coupled_line_opposite_span_choices27']};assert(source_A_line,y_A)in pairs and(source_C_line,y_C)in pairs
 first=reps[rep]['first_W12'];W=d['W_basis'];N=d['AnnW_basis'];domains={r['y']:r['basis']for r in d['exact_remainder_spans9']};ann={r['y']:r['basis']for r in d['full_annihilator_bases9']}
 # W consists of coordinate unit vectors in this canonical input basis.
 extend=lambda v:sum(((v>>j)&1)*w for j,w in enumerate(W))
 active_A=N+[extend(source_A_line)];active_C=N+[extend(source_C_line)]
 records=[]
 for t in range(18):
  if t<12:
   active=bool(first[t]&4);bases=[active_A if active else domains[y_C],N,active_C if active else domains[y_A]];offsets=[0,extend(first[t]),0]
  else:bases=[ann[y_A],N,ann[y_C]];offsets=[0,0,0]
  records.append([{'basis':list(bs),'offset8':off}for bs,off in zip(bases,offsets)])
 assert sum(len(s['basis'])for t in records for s in t)==276
 return records

def encode_case(rep,source_A_line,y_A,source_C_line,y_C,*,target=None):
 """Actual full18 tensor by default; target override is for labelled synthetic controls."""
 d=load_input();q=Query();q.params={'rep':rep,'source_A_line':source_A_line,'y_A':y_A,'source_C_line':source_C_line,'y_C':y_C};layout=factor_layout(rep,source_A_line,y_A,source_C_line,y_C,d)
 for t in layout:
  raw=[];lr=[]
  for f in t:
   bits,ids=q.vector(f['basis'],f['offset8']);raw.append(bits);lr.append(dict(f,variables=ids))
  q.raw_literals.append(raw);q.factor_layout.append(lr)
 assert len(q.coefficient_variables)==276
 q.input_sha256=sha(HERE/'input.json');q.query_source_sha256=d['query_source_sha256'];q.target_is_actual=target is None
 return add_tensor_equations(q,d['actual_tau512']if target is None else target)

def terms_from_coefficients(layout,bits):
 z=[];at=0
 for t in layout:
  rr=[]
  for f in t:
   n=len(f['basis']);mask=(bits>>at)&((1<<n)-1);rr.append(f['offset8']^lin(f['basis'],mask));at+=n
  z.append(tuple(rr))
 assert at==276
 return z

def verify_model(q,model,*,check_clauses=True,include_hash=True):
 """Validate a complete signed-literal model and all full physical512 cells."""
 if not isinstance(model,dict):model={abs(v):v>0 for v in model if v}
 assert set(range(1,q.nvars+1))<=set(model)and model[1]
 val=lambda l:bool(model[abs(l)])==(l>0)
 if check_clauses:assert all(any(val(v)for v in cs)for cs in q.clauses)
 terms=[tuple(sum(val(v)<<i for i,v in enumerate(raw))for raw in t)for t in q.raw_literals]
 assert tensor_bits(terms)==q.target
 for t,layout in zip(terms,q.factor_layout):
  for actual,f in zip(t,layout):assert actual==f['offset8']^lin(f['basis'],sum(bool(model[v])<<i for i,v in enumerate(f['variables'])))
 if q.params is not None:
  d=load_input();W=d['W_basis'];first=d['representatives40'][q.params['rep']]['first_W12']
  assert [sum(dot(b,w)<<i for i,w in enumerate(W))for a,b,c in terms[:12]]==first
  assert all(not any(dot(b,w)for w in W)for a,b,c in terms[12:])
  assert sum(dot(b,64)for a,b,c in terms)==6
  assert all(not dot(a,64)and not dot(c,64)for a,b,c in terms[:12])
  assert all(not dot(a,q.params['y_A'])and not dot(c,q.params['y_C'])for a,b,c in terms[12:])
 return {'status':'MODEL_FULL512_PASS','terms':terms,'cnf_sha256':q.cnf_hash()if include_hash else None,'variables':q.nvars,'clauses':len(q.clauses),'factor_coordinates':len(q.coefficient_variables),'target_is_actual':q.target_is_actual}

def retarget(q,target):
 """Clone a query changing only its512 labelled coefficient units for controls."""
 import copy
 z=copy.copy(q);z.clauses=q.clauses[:q.equation_clause_start]+[(v if target>>i&1 else -v,)for i,v in enumerate(q.output_literals)];z.target=target;z.target_is_actual=False;return z

def generic_tau19_control():
 """Generic unrestricted456-bit gadget control; no SEM12 branch claim."""
 d=load_input();q=Query();q.target_is_actual=True
 for _ in range(19):
  raw=[];layout=[]
  for _ in range(3):
   bs=[1<<i for i in range(8)];r,vs=q.vector(bs);raw.append(r);layout.append({'basis':bs,'offset8':0,'variables':vs})
  q.raw_literals.append(raw);q.factor_layout.append(layout)
 add_tensor_equations(q,d['actual_tau512']);terms=d['actual_tau19_terms'];bits=sum(((t[m]>>i)&1)<<(24*j+8*m+i)for j,t in enumerate(terms)for m,i in product(range(3),range(8)))
 return q,q.intended_model(bits)

def CNFhash(q):
 return q.cnf_hash()
