"""Exact radical-domain branches of representative8; no solver calls."""
from pathlib import Path
import json,importlib.util
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
BASE_PATH=ROOT/'proofs/sl3_F_2/flag_near5_twelve_first_code18/query.py'
s=importlib.util.spec_from_file_location('first_query',BASE_PATH);B=importlib.util.module_from_spec(s);s.loader.exec_module(B)
s=importlib.util.spec_from_file_location('actual',ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py');G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def dot(a,b):return (a&b).bit_count()&1
def basis(vs):
 piv={}
 for v in vs:
  while v:
   p=v.bit_length()-1
   if p in piv:v^=piv[p]
   else:piv[p]=v;break
 return [piv[p] for p in sorted(piv)]
def span(bs):
 out={0}
 for b in bs:out|={x^b for x in tuple(out)}
 return out
def geometry():
 out=[]
 for v in range(1,16):
  p=B.lin(B.W,v);rows=[sum((sum(G.T[i][j][k]*(p>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
  rad=basis([x for x in range(256) if all(not dot(x,row) for row in rows)])
  out.append({'local':v,'physical':p,'rank':len(basis(rows)),'radical_basis':rad})
 return out
GEOMETRY=geometry()
def branch_domains(first,choice):
 weights={r['local']:sum(dot(q,r['local']) for q in first) for r in GEOMETRY}
 tight=[r for r in GEOMETRY if weights[r['local']]==r['rank']]
 near=[r for r in GEOMETRY if weights[r['local']]==r['rank']+1]
 assert 0<=choice<(1<<len(near))
 U=[[1] for _ in first];V=[[1] for _ in first]
 for r in tight:
  for t,q in enumerate(first):
   if dot(q,r['local']):U[t]+=r['radical_basis'];V[t]+=r['radical_basis']
 for j,r in enumerate(near):
  dest=U if choice>>j&1 else V
  for t,q in enumerate(first):
   if dot(q,r['local']):dest[t]+=r['radical_basis']
 def record(rows):
  cs=basis([r>>1 for r in rows]);allowed=[b for b in range(0,256,2) if all(not dot(b>>1,r) for r in cs)]
  return {'constraint_rows7':cs,'basis_covectors8':basis(allowed)}
 return {'near':[r['local'] for r in near],'tight':[r['local'] for r in tight],'U':[record(r) for r in U],'V':[record(r) for r in V]}
def build(first,choice,target=None,raw=None):
 e=B.build(first,target,raw);domain=branch_domains(first,choice);e['domain_equations']=[];e['domain']=domain;e['choice']=choice
 for mode,name in enumerate(('U','V')):
  rawids=e['raw_u'] if mode==0 else e['raw_v']
  for t,r in enumerate(domain[name]):
   for row in r['constraint_rows7']:
    ls=[rawids[t][i] for i in range(7) if row>>i&1];assert ls
    z=ls[0]
    for a in ls[1:]:
     e['nvars']+=1;b=e['nvars'];e['clauses'] += [[z,a,-b],[-z,-a,-b],[z,-a,b],[-z,a,b]];e['gates'].append(('XOR',z,a,b))
     if raw is not None:e['model'][b]=e['model'][z]!=e['model'][a]
     z=b
    e['clauses'].append([-z]);e['domain_equations'].append((mode,t,row,z))
 return e
def encode_orientation(choice):
 d=json.loads((ROOT/'proofs/sl3_F_2/flag_near5_twelve_first_code18/data.json').read_text())
 return build(d['survivors'][8]['fixed_first'],choice)
def verify_model(e,model):
 result=B.verify_model(e,model)
 for mode,t,row,z in e['domain_equations']:
  vec=(result['second_quotient_covectors'] if mode==0 else result['third_quotient_covectors'])[t]
  assert not dot(vec,row)
 return result
def cnf_sha256(e):return B.cnf_sha256(e)
def genuine_controls():
 _,control=B.controls();out=[]
 for index in (0,1):
  f,u,v=(control['first'],control['u'],control['v']) if index==0 else (control['first'][::-1],control['v'][::-1],control['u'][::-1])
  weights={r['local']:sum(dot(q,r['local']) for q in f) for r in GEOMETRY};near=[r for r in GEOMETRY if weights[r['local']]==r['rank']+1];choice=0
  for j,r in enumerate(near):
   active=[t for t,q in enumerate(f) if dot(q,r['local'])]
   goodu=all(not dot(u[t]<<1,w) for t in active for w in r['radical_basis']);goodv=all(not dot(v[t]<<1,w) for t in active for w in r['radical_basis']);assert goodu or goodv
   if goodu and not goodv:choice|=1<<j
  raw={7*t+i+1:bool(u[t]>>i&1) for t in range(13) for i in range(7)};raw.update({92+7*t+i:bool(v[t]>>i&1) for t in range(13) for i in range(7)})
  e=build(f,choice,raw=raw);verify_model(e,e['model']);out.append((e,{'first':f,'second':u,'third':v,'choice':choice,'near':e['domain']['near'],'nvars':e['nvars'],'clauses':len(e['clauses']),'cnf_sha256':cnf_sha256(e)}))
 return out
if __name__=='__main__':
 print([(e['nvars'],len(e['clauses'])) for e,c in genuine_controls()])
