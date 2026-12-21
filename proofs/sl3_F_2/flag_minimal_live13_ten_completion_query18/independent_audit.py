"""Agent4 complete scalar/counter/free-coordinate and affine-orbit audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent;BASE=P.parent/'flag_near5_twelve_first_code18'
DATA='9949d9c9d04a60d7961dae1f36388eb84bade03161f8e0ecf8ee1a7d05bf7275'
QUERY='2198f222fa9b5e0bba4696a0d518cf839f82f027179c03ba646929ffbc4d90af'
VERIFY='6ebf26b7eb475b36c03b5ead33e8288ba5bee929b8a0a212b41298c5e18475e0'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
GP=P.parent/'rank4_segre_geometry_F2/verify.py';G=load('independent_actual',GP)
def xor(xs):
 out=0
 for x in xs:out^=x
 return out
def dot(a,b):return (a&b).bit_count()%2
def app(b,x):return xor(v for i,v in enumerate(b) if x>>i&1)
def pull(h,q):return sum(dot(q,v)<<i for i,v in enumerate(h))
def tau(a,b,c):return G.tau(G.matrix(a),G.matrix(b),G.matrix(c))
def clauses(g):
 op,*a=g
 if op=='XOR':x,y,z=a;return [[x,y,-z],[-x,-y,-z],[x,-y,z],[-x,y,z]]
 if op=='AND':x,y,z=a;return [[-x,-y,z],[x,-z],[y,-z]]
 if op=='OR':x,y,z=a;return [[-x,z],[-y,z],[x,y,-z]]
 if op=='OR3':x,y,w,z=a;return [[-x,z],[-y,z],[-w,z],[x,y,w,-z]]
 assert op=='THRESH';a,b,x,z=a;return [[-a,z],[-x,-b,z],[-z,a,x],[-z,a,b]]
def gate_value(g,v):
 op,*a=g
 if op=='XOR':return v[a[0]]!=v[a[1]]
 if op=='AND':return v[a[0]] and v[a[1]]
 if op=='OR':return v[a[0]] or v[a[1]]
 if op=='OR3':return any(v[i] for i in a[:3])
 assert op=='THRESH';return v[a[0]] or(v[a[1]] and v[a[2]])
def counter_all_assignment_proof():
 # Bit-parallel truth tables check every prefix/threshold on all8192 inputs.
 masks=[sum(((v>>j)&1)<<v for v in range(8192)) for j in range(13)];checks=0
 for cap in (7,11):
  prev={1:masks[0]}
  for i,x in enumerate(masks[1:],2):
   nxt={}
   for j in range(1,min(i,cap)+1):
    q=prev[1]|x if j==1 else prev[j-1]&x if j==i else prev[j]|(prev[j-1]&x)
    actual=sum(int((v&((1<<i)-1)).bit_count()>=j)<<v for v in range(8192))
    assert q==actual;nxt[j]=q;checks+=8192
   prev=nxt
 return checks
def scalar_check(values,ell,ranks,enforce=True):
 codes=[sum((v>>i&1)<<a for a,i in enumerate((0,4,5))) for v in values]
 counts=[sum(dot(c,v) for c in codes) for v in range(1,8)];live=sum(c!=0 for c in codes)
 if enforce:
  assert live>=11
  for v in range(1,8):
   for t in (0,1):
    actual=counts[v-1]+5*(dot(ell,v)^t)
    assert actual>= (6 if v in (1,2) else ranks[v,t]+1)
 return counts,live
def tail_check(e,base):
 assert e['base_nvars']==base['nvars'] and e['base_clauses']==len(base['clauses'])
 assert e['raw_u']==base['raw_u'] and e['raw_v']==base['raw_v'] and e['target']==base['target']
 assert e['equations']==base['equations'] and e['fixed_first']==base['fixed_first']
 assert e['clauses'][:len(base['clauses'])]==base['clauses'] and e['gates'][:len(base['gates'])]==base['gates']
 line=[z for row in e['line_bits'] for z in row];tail=e['gates'][len(base['gates']):]
 assert len(e['line_bits'])==2 and all(len(r)==3 for r in e['line_bits']) and len(set(line))==6
 outputs=[g[-1] for g in tail];assert len(outputs)==len(set(outputs)) and not set(line)&set(outputs)
 assert set(line+outputs)==set(range(base['nvars']+1,e['nvars']+1))
 linear={i:frozenset({i}) for i in range(1,183)};linear.update({z:frozenset({z}) for z in line});nonlinear={}
 for g in tail:
  assert all(0<a<g[-1] for a in g[1:-1])
  if g[0]=='XOR':
   _,a,b,z=g;assert a in linear and b in linear;linear[z]=linear[a]^linear[b]
  else:nonlinear[g[-1]]=tuple(g)
 records=e['counter_records'];assert len(records)==16;allsteps=[];stepids=[]
 for rec in records:
  xs=rec['inputs'];cap=rec['maxk'];assert len(xs)==len(set(xs))==13 and cap in (7,11)
  prev={1:xs[0]};pos=0
  for i,x in enumerate(xs[1:],2):
   nxt={}
   for j in range(1,min(i,cap)+1):
    ii,jj,g=rec['steps'][pos];pos+=1;g=tuple(g);z=g[-1]
    wanted=('OR',prev[1],x,z) if j==1 else ('AND',prev[j-1],x,z) if j==i else ('THRESH',prev[j],prev[j-1],x,z)
    assert (ii,jj,g)==(i,j,wanted) and nonlinear[z]==wanted
    nxt[j]=z;allsteps.append((i,j,g));stepids.append(z)
   prev=nxt
  assert pos==len(rec['steps']) and rec['outputs']==prev
 assert len(stepids)==len(set(stepids)) and allsteps==[(i,j,tuple(g)) for i,j,g in e['counter_steps']]
 required=[];ri=0;liveids=[]
 for mode in range(2):
  ids=e['raw_u'] if mode==0 else e['raw_v'];ell=e['line_bits'][mode]
  for v in range(1,8):
   le=e['line_evaluations'][mode][v-1];assert linear[le]==frozenset(ell[i] for i in range(3) if v>>i&1)
   xs=e['inside_evaluations'][mode][v-1]
   assert len(xs)==13
   for t,z in enumerate(xs):assert linear[z]==frozenset(ids[t][i] for a,i in enumerate((0,4,5)) if v>>a&1)
   rec=records[ri];ri+=1;assert rec['inputs']==xs and rec['maxk']==7 and rec['outputs']==e['thresholds'][mode][v-1]
   floor=6 if v in (1,2) else 7 if v==3 else 5;required.append([rec['outputs'][floor]])
   if v in (4,5,6):required.append([-le,rec['outputs'][7]])
   elif v==7:required.append([le,rec['outputs'][7]])
  rec=records[ri];ri+=1;assert rec['maxk']==11 and rec['outputs']==e['live_thresholds'][mode]
  for t,z in enumerate(rec['inputs']):assert nonlinear[z]==('OR3',*[ids[t][i] for i in (0,4,5)],z);liveids.append(z)
  required.append([rec['outputs'][11]])
 assert ri==16 and len(liveids)==len(set(liveids))==26
 assert set(nonlinear)==set(stepids+liveids) and e['guard_clauses']==required and len(required)==24
 expected=[c for g in tail for c in clauses(g)]+(required if e['enforce_completion_guards'] else [])
 assert Counter(map(tuple,expected))==Counter(map(tuple,e['clauses'][len(base['clauses']):]))
 return len(records),len(expected)
def model_check(e,c,ranks):
 u,v=c['second'],c['third'];val={7*t+i+1:bool(u[t]>>i&1) for t,i in product(range(13),range(7))}
 val.update({92+7*t+i:bool(v[t]>>i&1) for t,i in product(range(13),range(7))})
 for row,ell in zip(e['line_bits'],c['lines']):
  for i,z in enumerate(row):val[z]=bool(ell>>i&1)
 for g in e['gates']:val[g[-1]]=gate_value(g,val)
 assert all(any(val[abs(l)]==(l>0) for l in cl) for cl in e['clauses'])
 assert all(e['target'][k][i][j]==sum((q>>k&1)*(a>>i&1)*(b>>j&1) for q,a,b in zip(e['fixed_first'],u,v))%2 for k,i,j in product(range(4),range(7),range(7)))
 for mode,values in enumerate((u,v)):
  counts,live=scalar_check(values,c['lines'][mode],ranks,e['enforce_completion_guards'])
  for index,out in enumerate(e['thresholds'][mode]):assert all(val[z]==(counts[index]>=j) for j,z in out.items())
  assert all(val[z]==(live>=j) for j,z in e['live_thresholds'][mode].items())
 return len(e['clauses'])
def main():
 st=time.monotonic();assert (sha(P/'data.json'),sha(P/'query.py'),sha(P/'verify.py'))==(DATA,QUERY,VERIFY)
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text())
 for name,pins in d['dependencies'].items():assert pins=={'data_sha256':sha(P.parent/name/'data.json'),'source_sha256':sha(P.parent/name/'verify.py')}
 assert sha(BASE/'query.py')==d['base_query_source_sha256']
 cover=json.loads((P.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());E=load('reviewed_completion_encoder',P/'query.py')
 bp=BASE/'independent_audit.py';assert sha(bp)=='18775dedaa42b386275edf1f5e4d0859e01142e262bbe44bd6c5aa73458c5f57';BA=load('reviewed_independent_base_audit',bp)
 W=[1,2,32,64];U=[2,32,64];Q=[2,4,8,16,32,64,128]
 target=[[[tau(w,a,b) for b in Q] for a in Q] for w in W];assert target==d['actual_target196']==E.B.actual_target()
 ranks={(v,t):G.rank([sum(tau(app(U,v)^t,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]) for v,t in product(range(1,8),range(2))}
 assert d['actual_rank_pairs']==[[ranks[v,0],ranks[v,1]] for v in range(1,8)]
 assert d['inside_unconditional_lower']==[6,6,7,5,5,5,5] and d['inside_live_lower']==11
 scalar=0
 for v,ell,j in product(range(1,8),range(2),range(14)):
  full=[j+5*ell,j+5*(1-ell)]
  literal=all(full[t]>=(6 if v in (1,2) else ranks[v,t]+1) for t in range(2))
  encoded=j>=d['inside_unconditional_lower'][v-1] and(v not in (4,5,6) or not ell or j>=7) and(v!=7 or ell or j>=7)
  assert literal==encoded;scalar+=1
 truth=0
 for g in [('XOR',1,2,3),('AND',1,2,3),('OR',1,2,3),('OR3',1,2,3,4),('THRESH',1,2,3,4)]:
  for bits in product((False,True),repeat=g[-1]):
   val={i+1:b for i,b in enumerate(bits)};assert all(any(val[abs(l)]==(l>0) for l in cl) for cl in clauses(g))==(val[g[-1]]==gate_value(g,val));truth+=1
 counterchecks=counter_all_assignment_proof()
 # Full covector pullback includes the affine constant in the three line bits.
 actions=d['stabilizer_commonline_affine_actions'];assert len(actions)==16
 linechecks=0;actionlookup={}
 for action,h in zip(actions,cover['stabilizer']):
  ai=h['automorphism_index'];assert action['automorphism_index']==ai and action['W_coordinate_images']==h['W_coordinate_images']
  images=[h['W_covector_action'][1|(ell<<1)]>>1 for ell in range(8)]
  assert action['all8_line_images']==images and set(images)==set(range(8));actionlookup[ai]=images
  for ell,w in product(range(8),range(16)):
   assert dot(1|(images[ell]<<1),w)==dot(1|(ell<<1),app(h['W_coordinate_images'],w));linechecks+=1
  for w in range(2,16):
   v=app(h['W_coordinate_images'],w);assert v in range(2,16)
   floor=lambda p:6 if p in (2,3,4,5) else G.rank([sum(tau(app(W,p),1<<i,1<<j)<<j for j in range(8)) for i in range(8)])+1
   assert floor(w)==floor(v)
 reps=[r['representative'] for r in cover['orbits']];assert d['orbit_representatives']==reps
 queries=d['all64_cases'];assert [r['index'] for r in queries]==list(range(64))
 actual=synthetic=records=baseclauses=0
 for r,cov in zip(queries,cover['survivors']):
  e=E.encode_case(r['index']);assert e['fixed_first']==cov['fixed_first']==r['fixed_first'] and e['target']==target and e['enforce_completion_guards'] is True
  assert (e['nvars'],len(e['clauses']),E.cnf_sha256(e))==(r['nvars'],r['clauses'],r['cnf_sha256'])
  base=E.B.build(e['fixed_first']);bc,_=BA.circuit(base,target);baseclauses+=bc
  nr,_=tail_check(e,base);records+=nr;actual+=len(e['clauses'])
  c=r['synthetic_control'];ce=E.build(r['fixed_first'],c['target']);assert ce['enforce_completion_guards'] and E.cnf_sha256(ce)==c['cnf_sha256']
  tail_check(ce,E.B.build(r['fixed_first'],c['target']));synthetic+=model_check(ce,c,ranks)
 # Recheck stronger orbit transports on every full-guard synthetic control.
 lookup={h['automorphism_index']:h for h in cover['stabilizer']};transportcells=0
 coeff=lambda f,u,v,a,b,c:sum(dot(q,a)*dot(x,b)*dot(y,c) for q,x,y in zip(f,u,v))%2
 for rec in cover['all64_case_transports']:
  source=queries[rec['representative']]['synthetic_control'];h=lookup[rec['automorphism_index']];order=rec['whole_term_permutation'];targetfirst=queries[rec['case']]['fixed_first']
  pu=[pull(h['basis_images'],a<<1)>>1 for a in source['second']];pv=[pull(h['basis_images'],b<<1)>>1 for b in source['third']]
  tu=[pu[t] for t in order];tv=[pv[t] for t in order];ells=[actionlookup[h['automorphism_index']][ell] for ell in source['lines']]
  scalar_check(tu,ells[0],ranks);scalar_check(tv,ells[1],ranks)
  for k,i,j in product(range(4),range(7),range(7)):
   lhs=coeff(targetfirst,tu,tv,1<<k,1<<i,1<<j)
   rhs=coeff(source['first'],source['second'],source['third'],h['W_coordinate_images'][k],h['quotient_input_images'][i],h['quotient_input_images'][j])
   assert lhs==rhs;transportcells+=1
 genuine=E.genuine_controls();assert len(genuine)==2;genuineclauses=0
 original=json.loads((BASE/'data.json').read_text())['genuine_controls']
 for index,((e,c),record) in enumerate(zip(genuine,d['actual_genuine_gadget_controls'])):
  assert c['first']==original[index]['first'] and c['second']==original[index]['u'] and c['third']==original[index]['v']
  assert all(record[k]==v for k,v in c.items()) and record['completion_guards_enforced'] is False and e['enforce_completion_guards'] is False
  assert e['target']==target and (e['nvars'],len(e['clauses']),E.cnf_sha256(e))==(record['nvars'],record['clauses'],record['cnf_sha256'])
  tail_check(e,E.B.build(c['first']));genuineclauses+=model_check(e,c,ranks)
 report={'status':'INDEPENDENT_MIDDLE10_FULL_COORDINATE_COUNTER_AND_AFFINE_ORBIT_PASS','data_sha256':DATA,'encoder_sha256':QUERY,'primary_verifier_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
  'actual_query_cases':64,'actual_orbits':10,'free_raw_opposite_bits':182,'free_raw_commonline_bits':6,'actual_queries_completion_guards_enabled':True,
  'base_symbolic_clauses_checked':baseclauses,'actual_query_clauses_checked':actual,'threshold_records_checked':records,
  'gate_equivalence_truth_cases':truth,'counter_prefix_threshold_truth_assignments':counterchecks,'scalar_floor_equivalence_cases':scalar,
  'commonline_full_W_identities':linechecks,'transported_full_guard_synthetic_coefficients':transportcells,
  'full_guard_synthetic_controls':64,'synthetic_clauses_checked':synthetic,'genuine_actual_gadget_controls':2,'genuine_guard_clauses_disabled_explicitly':True,
  'genuine_gadget_clauses_checked':genuineclauses,'primary_verifier_imported':False,'all_full_factor_extensions_retained':True,
  'query_negative_claim':False,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
