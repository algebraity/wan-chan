"""Frozen full-factor/common-line scalar completion relaxation; no solver."""
from pathlib import Path
from itertools import product
import importlib.util,json
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in [HERE]+list(HERE.parents) if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
p=ROOT/'proofs/sl3_F_2/flag_near5_twelve_first_code18/query.py';s=importlib.util.spec_from_file_location('first_query',p);B=importlib.util.module_from_spec(s);s.loader.exec_module(B)
def dot(a,b):return (a&b).bit_count()&1
def build(first,target=None,raw=None,lines=None,enforce=True):
 e=B.build(first,target,raw);base_n=e['nvars'];base_clauses=len(e['clauses']);e['line_bits']=[];e['line_evaluations']=[];e['inside_evaluations']=[];e['thresholds']=[];e['live_thresholds']=[];e['counter_steps']=[];e['counter_records']=[];e['guard_clauses']=[]
 def allocate():e['nvars']+=1;return e['nvars']
 def XOR(a,b):
  z=allocate();e['clauses'] += [[a,b,-z],[-a,-b,-z],[a,-b,z],[-a,b,z]];e['gates'].append(('XOR',a,b,z))
  if raw is not None:e['model'][z]=e['model'][a]!=e['model'][b]
  return z
 def xor_many(vs):
  assert vs;z=vs[0]
  for v in vs[1:]:z=XOR(z,v)
  return z
 def threshold(xs,maxk):
  start=len(e['counter_steps'])
  prev={1:xs[0]}
  for i,x in enumerate(xs[1:],2):
   nxt={}
   for j in range(1,min(i,maxk)+1):
    z=allocate()
    if j==1:
     a=prev[1];e['clauses'] += [[-a,z],[-x,z],[a,x,-z]];step=('OR',a,x,z)
    elif j==i:
     a=prev[j-1];e['clauses'] += [[-a,-x,z],[a,-z],[x,-z]];step=('AND',a,x,z)
    else:
     a,b=prev[j],prev[j-1];e['clauses'] += [[-a,z],[-x,-b,z],[-z,a,x],[-z,a,b]];step=('THRESH',a,b,x,z)
    if raw is not None:
     if step[0]=='OR':e['model'][z]=e['model'][a] or e['model'][x]
     elif step[0]=='AND':e['model'][z]=e['model'][a] and e['model'][x]
     else:e['model'][z]=e['model'][a] or(e['model'][b] and e['model'][x])
    e['gates'].append(step);e['counter_steps'].append((i,j,step));nxt[j]=z
   prev=nxt
  e['counter_records'].append({'inputs':xs,'maxk':maxk,'steps':e['counter_steps'][start:],'outputs':prev})
  return prev
 def guard(c):
  e['guard_clauses'].append(c)
  if enforce:e['clauses'].append(c)
 # Independent common I5 covectors have value1 atx, three arbitrary otherbits.
 for mode in range(2):
  ell=[allocate() for _ in range(3)];e['line_bits'].append(ell)
  if raw is not None:
   assert lines is not None
   for i,z in enumerate(ell):e['model'][z]=bool(lines[mode]>>i&1)
  evalell=[xor_many([ell[i] for i in range(3) if v>>i&1]) for v in range(1,8)];e['line_evaluations'].append(evalell)
  ids=e['raw_u'] if mode==0 else e['raw_v'];evals=[];outs=[]
  # U=[physical2,32,64], occupying Q coordinates0,4,5.
  for v in range(1,8):
   ev=[xor_many([ids[t][i] for a,i in enumerate((0,4,5)) if v>>a&1]) for t in range(13)];evals.append(ev);out=threshold(ev,7);outs.append(out)
   lower=6 if v in (1,2) else 7 if v==3 else 5;guard([out[lower]])
   if v in (4,5,6):guard([-evalell[v-1],out[7]])
   elif v==7:guard([evalell[v-1],out[7]])
  live=[]
  for t in range(13):
   a,b,c=[ids[t][i] for i in (0,4,5)];z=allocate();e['clauses'] += [[-a,z],[-b,z],[-c,z],[a,b,c,-z]];e['gates'].append(('OR3',a,b,c,z));live.append(z)
   if raw is not None:e['model'][z]=e['model'][a] or e['model'][b] or e['model'][c]
  lt=threshold(live,11);guard([lt[11]]);e['inside_evaluations'].append(evals);e['thresholds'].append(outs);e['live_thresholds'].append(lt)
 e['base_nvars']=base_n;e['base_clauses']=base_clauses;e['enforce_completion_guards']=enforce
 return e
def verify_model(e,model):
 result=B.verify_model(e,model);uv=[result['second_quotient_covectors'],result['third_quotient_covectors']]
 for mode,values in enumerate(uv):
  codes=[sum((q>>i&1)<<a for a,i in enumerate((0,4,5))) for q in values]
  ell=sum(bool(model[z])<<i for i,z in enumerate(e['line_bits'][mode]))
  for v in range(1,8):
   count=sum(dot(q,v) for q in codes);out=e['thresholds'][mode][v-1]
   assert all(bool(model[z])==(count>=j) for j,z in out.items())
   if e['enforce_completion_guards']:
    assert count >= (6 if v in (1,2) else 7 if v==3 else 5)
    assert v not in (4,5,6) or not dot(ell,v) or count>=7
    assert v!=7 or dot(ell,v) or count>=7
  live=sum(q!=0 for q in codes);assert all(bool(model[z])==(live>=j) for j,z in e['live_thresholds'][mode].items())
  if e['enforce_completion_guards']:assert live>=11
 return result
def encode_case(index):
 d=json.loads((ROOT/'proofs/sl3_F_2/flag_minimal_live13_middle_ten_codes18/data.json').read_text())
 return build(d['survivors'][index]['fixed_first'])
def cnf_sha256(e):return B.cnf_sha256(e)
def raw_values(u,v):
 d={7*t+i+1:bool(u[t]>>i&1) for t in range(13) for i in range(7)}
 d.update({92+7*t+i:bool(v[t]>>i&1) for t in range(13) for i in range(7)})
 return d
def synthetic_control(index):
 d=json.loads((ROOT/'proofs/sl3_F_2/flag_minimal_live13_middle_ten_codes18/data.json').read_text());first=d['survivors'][index]['fixed_first']
 counts=[1,1,0,1,3,3,2];codes=[q for q,n in enumerate(counts,1) for _ in range(n)]+[0,0]
 u=[];v=[]
 for t in range(13):
  cu=codes[(t+index)%13];cv=codes[(12-t+index)%13]
  u.append(sum((cu>>a&1)<<i for a,i in enumerate((0,4,5)))^sum((((t*13+index)&15)>>a&1)<<i for a,i in enumerate((1,2,3,6))))
  v.append(sum((cv>>a&1)<<i for a,i in enumerate((0,4,5)))^sum((((t*7+3*index)&15)>>a&1)<<i for a,i in enumerate((1,2,3,6))))
 target=[[[sum((q>>k&1)*(b>>i&1)*(c>>j&1) for q,b,c in zip(first,u,v))%2 for j in range(7)] for i in range(7)] for k in range(4)]
 e=build(first,target,raw_values(u,v),lines=[7,7]);verify_model(e,e['model'])
 return e,{'first':first,'second':u,'third':v,'lines':[7,7],'target':target,'scope':'Synthetic inducedtarget with ALL completionguards enforced;not actual18algorithm.'}
def genuine_controls():
 _,c=B.controls();out=[]
 for index in (0,1):
  f,u,v=(c['first'],c['u'],c['v']) if index==0 else(c['first'][::-1],c['v'][::-1],c['u'][::-1])
  e=build(f,raw=raw_values(u,v),lines=[0,0],enforce=False);verify_model(e,e['model'])
  out.append((e,{'first':f,'second':u,'third':v,'lines':[0,0],'source_sha256':c['source_sha256'],'completion_guards_enforced':False,'scope':'Genuine actual C13 target and all countergadgets;completion-only guards DISABLED explicitly.'}))
 return out
if __name__=='__main__':
 e,c=synthetic_control(0)
 print(json.dumps({'status':'SYNTHETIC_FULL_SCALAR_GUARDS_CONTROL_PASS','nvars':e['nvars'],'clauses':len(e['clauses']),'raw_factor_bits':182,'raw_line_bits':6,'target_coefficients':196,'scope':c['scope']}))
 print([(e['nvars'],len(e['clauses'])) for e,c in genuine_controls()])
