"""Exact scalar/common-line/gate/counter coverage and controls; no solver."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,importlib.util,time
HERE=Path(__file__).resolve().parent;BASE=HERE.parent/'flag_near5_twelve_first_code18'
DATA='9949d9c9d04a60d7961dae1f36388eb84bade03161f8e0ecf8ee1a7d05bf7275'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def clauses(g):
 op,*a=g
 if op=='XOR':
  x,y,z=a;return [[x,y,-z],[-x,-y,-z],[x,-y,z],[-x,y,z]]
 if op=='AND':
  x,y,z=a;return [[-x,-y,z],[x,-z],[y,-z]]
 if op=='OR':
  x,y,z=a;return [[-x,z],[-y,z],[x,y,-z]]
 if op=='OR3':
  a,b,c,z=a;return [[-a,z],[-b,z],[-c,z],[a,b,c,-z]]
 assert op=='THRESH';a,b,x,z=a;return [[-a,z],[-x,-b,z],[-z,a,x],[-z,a,b]]
def truth_gate(g,values):
 op,*a=g
 if op=='XOR':return values[a[0]]!=values[a[1]]
 if op=='AND':return values[a[0]] and values[a[1]]
 if op=='OR':return values[a[0]] or values[a[1]]
 if op=='OR3':return any(values[v] for v in a[:3])
 assert op=='THRESH';return values[a[0]] or(values[a[1]] and values[a[2]])
def check_tail(e,Q):
 base=Q.B.build(e['fixed_first'],e['target']);assert e['base_nvars']==base['nvars'] and e['base_clauses']==len(base['clauses'])
 assert e['clauses'][:len(base['clauses'])]==base['clauses'] and e['gates'][:len(base['gates'])]==base['gates']
 assert e['raw_u']==base['raw_u'] and e['raw_v']==base['raw_v']
 tail=e['gates'][len(base['gates']):];linebits=[x for row in e['line_bits'] for x in row];assert len(linebits)==len(set(linebits))==6
 outputs=[g[-1] for g in tail];assert len(outputs)==len(set(outputs)) and not set(outputs)&set(linebits)
 assert set(outputs+linebits)==set(range(base['nvars']+1,e['nvars']+1))
 linear={i:1<<i for i in range(1,183)};linear.update({i:1<<i for i in linebits});nonlinear={}
 for g in tail:
  if g[0]=='XOR':_,a,b,z=g;assert a in linear and b in linear;linear[z]=linear[a]^linear[b]
  else:nonlinear[g[-1]]=tuple(g)
 # Full unary recurrence: each output means at least j among its i inputs.
 assert len(e['counter_records'])==16;counter_outs=set()
 for rec in e['counter_records']:
  xs=rec['inputs'];assert len(xs)==13 and len(set(xs))==13 and rec['maxk'] in (7,11)
  prev={1:xs[0]};steps=rec['steps'];pos=0
  for i,x in enumerate(xs[1:],2):
   nxt={}
   for j in range(1,min(i,rec['maxk'])+1):
    ii,jj,g=steps[pos];pos+=1;g=tuple(g);z=g[-1];assert ii==i and jj==j
    want=('OR',prev[1],x,z) if j==1 else ('AND',prev[j-1],x,z) if j==i else ('THRESH',prev[j],prev[j-1],x,z)
    assert g==want and nonlinear[z]==g;counter_outs.add(z);nxt[j]=z
   prev=nxt
  assert pos==len(steps) and prev==rec['outputs']
 assert len(counter_outs)==len(set(counter_outs))
 expectedguards=[];counterindex=0;live_or_outputs=set()
 for mode in range(2):
  ids=e['raw_u'] if mode==0 else e['raw_v'];ell=e['line_bits'][mode]
  for v in range(1,8):
   ellid=e['line_evaluations'][mode][v-1];assert linear[ellid]==sum(1<<ell[i] for i in range(3) if v>>i&1)
   ev=e['inside_evaluations'][mode][v-1]
   for t,z in enumerate(ev):assert linear[z]==sum(1<<ids[t][i] for a,i in enumerate((0,4,5)) if v>>a&1)
   rec=e['counter_records'][counterindex];counterindex+=1;assert rec['inputs']==ev and rec['maxk']==7 and rec['outputs']==e['thresholds'][mode][v-1]
   threshold=rec['outputs'];low=6 if v in (1,2) else 7 if v==3 else 5;expectedguards.append([threshold[low]])
   if v in (4,5,6):expectedguards.append([-ellid,threshold[7]])
   elif v==7:expectedguards.append([ellid,threshold[7]])
  live=e['counter_records'][counterindex];counterindex+=1;assert live['maxk']==11 and live['outputs']==e['live_thresholds'][mode]
  for t,z in enumerate(live['inputs']):
   assert nonlinear[z]==('OR3',*[ids[t][i] for i in (0,4,5)],z);live_or_outputs.add(z)
  expectedguards.append([live['outputs'][11]])
 assert counterindex==16 and set(nonlinear)==counter_outs|live_or_outputs and len(live_or_outputs)==26
 assert e['guard_clauses']==expectedguards and len(expectedguards)==24
 wanted=[c for g in tail for c in clauses(g)]
 if e['enforce_completion_guards']:wanted+=expectedguards
 assert Counter(map(tuple,wanted))==Counter(map(tuple,e['clauses'][len(base['clauses']):]))
 return len(tail),len(wanted)
def modelcheck(e,c,Q):
 vals=Q.raw_values(c['second'],c['third'])
 for row,line in zip(e['line_bits'],c['lines']):
  for i,z in enumerate(row):vals[z]=bool(line>>i&1)
 for g in e['gates']:vals[g[-1]]=truth_gate(g,vals)
 Q.verify_model(e,vals);return len(e['clauses'])
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;D=json.loads((HERE/'data.json').read_text())
 for name,pins in D['dependencies'].items():
  assert sha(HERE.parent/name/'data.json')==pins['data_sha256'] and sha(HERE.parent/name/'verify.py')==pins['source_sha256']
 assert sha(BASE/'query.py')==D['base_query_source_sha256'] and sha(HERE/'query.py')==D['encoder_source_sha256']
 s=importlib.util.spec_from_file_location('completion_query',HERE/'query.py');Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
 C=json.loads((HERE.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());assert D['orbit_representatives']==[r['representative'] for r in C['orbits']]
 assert D['actual_target196']==Q.B.actual_target() and D['inside_unconditional_lower']==[6,6,7,5,5,5,5] and D['inside_live_lower']==11
 assert D['raw_factor_bits']==182 and D['raw_commonline_bits']==6 and D['W_quotient3_raw_coordinate_indices']==[0,4,5]
 # Generic gate equivalence on every assignment, including the three-input
 #threshold recurrence rather than a one-direction counter implication.
 gatetypes=[('XOR',1,2,3),('AND',1,2,3),('OR',1,2,3),('OR3',1,2,3,4),('THRESH',1,2,3,4)];truths=0
 for g in gatetypes:
  for bits in product((False,True),repeat=g[-1]):
   vals={i+1:b for i,b in enumerate(bits)};sat=all(any(vals[abs(v)]==(v>0) for v in c) for c in clauses(g));assert sat==(vals[g[-1]]==truth_gate(g,vals));truths+=1
 # Reconstruct the literal matrix ranks directly from the196 actual cells.
 def matrix_rank(local):
  piv={}
  for i in range(7):
   row=sum((sum((local>>k&1)*D['actual_target196'][k][i][j] for k in range(4))%2)<<j for j in range(7))
   while row:
    p=row.bit_length()-1
    if p in piv:row^=piv[p]
    else:piv[p]=row;break
  return len(piv)
 assert D['actual_rank_pairs']==[[matrix_rank(2*v),matrix_rank((2*v)^1)] for v in range(1,8)]
 # The common I5 covectors transform AFFINELY on their three free bits;
 #the full four-bit covector always has value1 atx. This preserves ten orbits.
 def app(B,x):
  r=0
  for i,b in enumerate(B):
   if x>>i&1:r^=b
  return r
 def dot(a,b):return (a&b).bit_count()&1
 actions=D['stabilizer_commonline_affine_actions'];assert len(actions)==16
 for action,h in zip(actions,C['stabilizer']):
  assert action['automorphism_index']==h['automorphism_index'] and action['W_coordinate_images']==h['W_coordinate_images']
  images=action['all8_line_images'];assert len(set(images))==8
  assert images==[h['W_covector_action'][1|(ell<<1)]>>1 for ell in range(8)]
  for ell in range(8):
   for p in range(16):assert dot(1|(images[ell]<<1),p)==dot(1|(ell<<1),app(h['W_coordinate_images'],p))
  for p in range(2,16):
   transformed=app(h['W_coordinate_images'],p);assert transformed in range(2,16)
   floor=lambda q:6 if q in (2,3,4,5) else matrix_rank(q)+1
   assert floor(p)==floor(transformed)
 # Literal rank-pair/commonline scalar conditions are equivalent for all j.
 scalarchecks=0;ranks=D['actual_rank_pairs']
 for v,(r0,r1) in enumerate(ranks,1):
  for ell,j in product(range(2),range(14)):
   full=[j+5*ell,j+5*(1-ell)];expected=(min(full)>=6) if v in (1,2) else (full[0]>r0 and full[1]>r1)
   encoded=j>=D['inside_unconditional_lower'][v-1] and (v not in (4,5,6) or not ell or j>=7) and (v!=7 or ell or j>=7)
   assert expected==encoded;scalarchecks+=1
 actualclauses=synclauses=counterrecords=0;queries=D['all64_cases'];assert [r['index'] for r in queries]==list(range(64))
 for r,cov in zip(queries,C['survivors']):
  i=r['index'];assert r['fixed_first']==cov['fixed_first'];e=Q.encode_case(i);assert e['enforce_completion_guards'] and e['target']==D['actual_target196']
  assert (e['nvars'],len(e['clauses']),Q.cnf_sha256(e))==(r['nvars'],r['clauses'],r['cnf_sha256']);check_tail(e,Q);actualclauses+=len(e['clauses']);counterrecords+=len(e['counter_records'])
  control=r['synthetic_control'];ce=Q.build(r['fixed_first'],control['target']);assert ce['enforce_completion_guards'] and Q.cnf_sha256(ce)==control['cnf_sha256'];check_tail(ce,Q);synclauses+=modelcheck(ce,control,Q)
 genuine=Q.genuine_controls();assert len(genuine)==2;genuineclauses=0
 for (e,c),record in zip(genuine,D['actual_genuine_gadget_controls']):
  assert all(record[k]==v for k,v in c.items());assert record['completion_guards_enforced'] is False and not e['enforce_completion_guards']
  assert (e['nvars'],len(e['clauses']),Q.cnf_sha256(e))==(record['nvars'],record['clauses'],record['cnf_sha256']);check_tail(e,Q);genuineclauses+=modelcheck(e,c,Q)
 report={'status':'MIDDLE10_COMPLETION_SCALAR_COMMONLINE196_QUERY_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),'encoder_source_sha256':D['encoder_source_sha256'],'actual_cases':64,'actual_orbit_representatives':D['orbit_representatives'],'free_factor_bits':182,'free_commonline_bits':6,'target_coefficients_per_case':196,'threshold_records_checked':counterrecords,'generic_gate_truth_assignments':truths,'literal_rank_pair_scalar_cases':scalarchecks,'actual_query_clauses':actualclauses,'full_guard_synthetic_controls':64,'synthetic_control_clauses':synclauses,'genuine_actual_C13_gadget_controls':2,'genuine_controls_completion_guards_disabled':True,'genuine_gadget_control_clauses':genuineclauses,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
