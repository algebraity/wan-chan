"""Frozen fixed-first-factor rank13 FLAG restriction emitter; no solver calls."""
from pathlib import Path
import json,itertools,hashlib,importlib.util
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
W=[1,2,32,64];Q=[2,4,8,16,32,64,128]
SOURCE=ROOT/'results/claude_rank17_20261010/constraints/flag_centralizer_rank13_witness.json'
OLD_COV_BASIS=[128,16,8,4,32,192,2]
def dot(a,b):return (a&b).bit_count()%2
def pack(x):return sum(int(v)<<i for i,v in enumerate(x))
def lin(B,x):
 y=0
 for i,b in enumerate(B):
  if x>>i&1:y^=b
 return y
def actual_target():
 p=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('actual',p);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
 return [[[sum((a>>i&1)*(b>>j&1)*(c>>k&1)*G.T[i][j][k] for i,j,k in itertools.product(range(8),repeat=3))%2 for c in Q] for b in Q] for a in W]
def build(first,target=None,raw=None):
 assert len(first)==13 and all(1<=q<16 for q in first)
 target=actual_target() if target is None else target
 assert len(target)==4 and all(len(row)==7 and all(len(col)==7 for col in row) for row in target)
 u=[[7*t+i+1 for i in range(7)] for t in range(13)];v=[[91+7*t+i+1 for i in range(7)] for t in range(13)];n=182;clauses=[];model={} if raw is None else {i:bool(raw[i]) for i in range(1,183)};gates=[]
 def AND(a,b):
  nonlocal n
  n+=1;z=n;clauses.extend([[-a,-b,z],[a,-z],[b,-z]]);gates.append(('AND',a,b,z))
  if raw is not None:model[z]=model[a] and model[b]
  return z
 def XOR(a,b):
  nonlocal n
  n+=1;z=n;clauses.extend([[a,b,-z],[-a,-b,-z],[a,-b,z],[-a,b,z]]);gates.append(('XOR',a,b,z))
  if raw is not None:model[z]=model[a]!=model[b]
  return z
 cells=[[[AND(u[t][i],v[t][j]) for j in range(7)] for i in range(7)] for t in range(13)];equations=[]
 for k,i,j in itertools.product(range(4),range(7),range(7)):
  terms=[t for t,q in enumerate(first) if q>>k&1];lits=[cells[t][i][j] for t in terms]
  if not lits:
   if target[k][i][j]:clauses.append([])
   equations.append((k,i,j,terms,0));continue
  z=lits[0]
  for a in lits[1:]:z=XOR(z,a)
  clauses.append([z if target[k][i][j] else -z]);equations.append((k,i,j,terms,z))
 return {'nvars':n,'clauses':clauses,'raw_u':u,'raw_v':v,'gates':gates,'equations':equations,'model':model,'fixed_first':first,'target':target}
def cnf_sha256(encoded):
 text=f"p cnf {encoded['nvars']} {len(encoded['clauses'])}\n"+''.join(' '.join(map(str,c))+' 0\n' for c in encoded['clauses'])
 return hashlib.sha256(text.encode()).hexdigest()
def encode_case(index):
 d=json.loads((ROOT/'proofs/sl3_F_2/flag_near5_twelve_first_code18/data.json').read_text());first=d['survivors'][index]['fixed_first']
 return build(first)
def verify_model(encoded,model):
 assert all(any(bool(model[abs(l)])==(l>0) for l in c) for c in encoded['clauses'])
 u=[sum(bool(model[v])<<i for i,v in enumerate(row)) for row in encoded['raw_u']]
 v=[sum(bool(model[z])<<i for i,z in enumerate(row)) for row in encoded['raw_v']]
 assert all(encoded['target'][k][i][j]==sum((q>>k&1)*(b>>i&1)*(c>>j&1) for q,b,c in zip(encoded['fixed_first'],u,v))%2 for k,i,j in itertools.product(range(4),range(7),range(7)))
 return {'fixed_first':encoded['fixed_first'],'second_quotient_covectors':u,'third_quotient_covectors':v,'target_coefficients_checked':196}
def controls():
 d=json.loads(SOURCE.read_text());assert d['centralizer_basis']==W
 first=[pack(a) for a,b,c in d['terms']];u=[lin(OLD_COV_BASIS,pack(b))>>1 for a,b,c in d['terms']];v=[lin(OLD_COV_BASIS,pack(c))>>1 for a,b,c in d['terms']]
 target=actual_target();assert all(target[k][i][j]==sum((q>>k&1)*(b>>i&1)*(c>>j&1) for q,b,c in zip(first,u,v))%2 for k,i,j in itertools.product(range(4),range(7),range(7)))
 raw={7*t+i+1:bool(u[t]>>i&1) for t in range(13) for i in range(7)};raw.update({91+7*t+i+1:bool(v[t]>>i&1) for t in range(13) for i in range(7)})
 e=build(first,target,raw);assert all(any(e['model'][abs(l)]==(l>0) for l in c) for c in e['clauses'])
 return e,{'first':first,'u':u,'v':v,'source_sha256':hashlib.sha256(SOURCE.read_bytes()).hexdigest(),'scope':'Genuine actual196coeff rank13restriction control; nofull18witness'}
if __name__=='__main__':
 e,c=controls();print(json.dumps({'status':'GENUINE_C13_FIXED_FIRST_ENCODER_CONTROL_PASS','nvars':e['nvars'],'clauses':len(e['clauses']),'target_coefficients':196,'raw_factor_bits':182,'source':c['source_sha256']}))
