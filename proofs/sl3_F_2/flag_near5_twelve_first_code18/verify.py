"""Replay the complete1024-code cover and exact free-factor196-cell circuits."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,json,ast,re,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='9da98fdb591429acd06104a90e9bf578762b63a160f70b27f328f0f1709a6b49'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def app(B,x):return xor(b for i,b in enumerate(B) if x>>i&1)
def dot(a,b):return (a&b).bit_count()&1
def span(B):
 s={0}
 for x in B:s|={y^x for y in tuple(s)}
 return s
def rank(B):return len(span(B)).bit_length()-1
def mm(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def trace(a):return (a^(a>>4)^(a>>8))&1
def tau(x,y,z):
 a,b,c=(app(MAT,p) for p in (x,y,z));return trace(mm(a,mm(b,c)^mm(c,b)))
def weight(m,v):return sum(n*dot(q,v) for q,n in enumerate(m,1))
def cnfhash(e):
 s=f"p cnf {e['nvars']} {len(e['clauses'])}\n"+''.join(' '.join(map(str,c))+' 0\n' for c in e['clauses'])
 return hashlib.sha256(s.encode()).hexdigest()
def check_circuit(e,target):
 # Explicitly reconstruct every gate, clause and coefficient support.
 first=e['fixed_first'];assert len(first)==13 and all(0<q<16 for q in first)
 u=[[7*t+i+1 for i in range(7)] for t in range(13)];v=[[92+7*t+i for i in range(7)] for t in range(13)]
 assert e['raw_u']==u and e['raw_v']==v and e['target']==target
 gates=e['gates'];polys={};out=[];n=182
 for t,i,j in product(range(13),range(7),range(7)):
  n+=1;a,b=u[t][i],v[t][j];assert list(gates[n-183])==['AND',a,b,n]
  out.extend([[-a,-b,n],[a,-n],[b,-n]]);polys[n]=1<<(49*t+7*i+j)
 remaining=gates[637:];pos=0;eqs=[]
 for k,i,j in product(range(4),range(7),range(7)):
  terms=[t for t,q in enumerate(first) if q>>k&1]
  cells=[183+49*t+7*i+j for t in terms]
  if not cells:
   if target[k][i][j]:out.append([])
   eqs.append((k,i,j,terms,0));continue
  z=cells[0]
  for a in cells[1:]:
   n+=1;assert list(remaining[pos])==['XOR',z,a,n];pos+=1
   out.extend([[z,a,-n],[-z,-a,-n],[z,-a,n],[-z,a,n]])
   polys[n]=polys[z]^polys[a];z=n
  assert polys[z]==xor(1<<(49*t+7*i+j) for t in terms)
  out.append([z if target[k][i][j] else -z]);eqs.append((k,i,j,terms,z))
 assert pos==len(remaining) and n==e['nvars'] and out==e['clauses'] and eqs==e['equations']
 return len(out)
def modelcheck(e,u,v):
 vals={7*t+i+1:bool(u[t]>>i&1) for t in range(13) for i in range(7)};vals.update({92+7*t+i:bool(v[t]>>i&1) for t in range(13) for i in range(7)})
 for op,a,b,z in e['gates']:vals[z]=(vals[a] and vals[b]) if op=='AND' else (vals[a]!=vals[b])
 assert all(any(vals[abs(l)]==(l>0) for l in c) for c in e['clauses'])
 assert all(e['target'][k][i][j]==sum((q>>k&1)*(b>>i&1)*(c>>j&1) for q,b,c in zip(e['fixed_first'],u,v))%2 for k,i,j in product(range(4),range(7),range(7)))
 return len(e['clauses'])
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;d=json.loads((HERE/'data.json').read_text())
 assert sha(HERE/'query.py')==d['encoder_source_sha256']
 for name,pins in d['dependencies'].items():
  for key,f in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert sha(HERE.parent/name/f)==pins[key]
 assert sha(HERE.parent/'pencil_capacity18/data.json')==d['pencil_data_sha256']
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';pp=ROOT/'lean/Sl3RankComp/PencilData.lean'
 assert sha(ap)==d['aut_data_sha256'] and sha(pp)==d['pencil_orbit_source_sha256']
 assert sha(HERE.parent/'cross_mode_rank4_18/verify.py')==d['actual_helper_sha256']
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1))
 orbits=ast.literal_eval(re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',pp.read_text()).group(1))
 assert len(aut)==336 and len(orbits)==70
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];assert d['W_basis']==W and d['opposite_quotient_input_basis']==Q and rank(W)==4
 basis=[1<<i for i in range(8)];M=[sum(tau(1,a,b)<<i for i,b in enumerate(basis)) for a in basis]
 assert rank(M)==4 and span(W)=={p for p in range(256) if all(not dot(row,p) for row in M)}
 pens=json.loads((HERE.parent/'pencil_capacity18/data.json').read_text());table={tuple(r['points']):r for r in pens['pencils']}
 points=d['points'];assert [r['local'] for r in points]==list(range(1,16))
 for r in points:
  p=app(W,r['local']);assert p==r['physical'];rows=[sum(tau(p,a,b)<<i for i,b in enumerate(basis)) for a in basis]
  assert r['floor']==rank(rows)==pens['direction_floors'][p]
 planes=d['planes'];expected=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)})
 assert [tuple(r['local_points']) for r in planes]==expected and len(planes)==35
 used=set()
 for r in planes:
  physical=sorted(app(W,p) for p in r['local_points']);assert physical==r['physical_points']
  p=table[tuple(physical)];assert r['floor']==p['rank'] and r['witness']==p['witness']
  assert r['zero_covectors']==[q for q in range(1,16) if all(not dot(q,x) for x in r['local_points'])]
  oi,ai=divmod(r['witness'],336);x,y,f,_=orbits[oi];assert f==r['floor'] and sorted((app(aut[ai],x),app(aut[ai],y),app(aut[ai],x^y)))==physical;used.add(ai)
 matching=[(1,7),(3,13),(5,11),(9,15)];assert d['four_matching_pairs']==[list(p) for p in matching]
 assert sorted(q for pair in matching for q in pair)==list(range(1,16,2))
 for r,pair in zip(d['four_count_pencils'],matching):
  assert r['rank']==10 and table[tuple(r['points'])]['witness']==r['witness']
  assert r['zero_covectors']==[q for q in range(1,16) if all(not dot(q,x) for x in r['local_points'])]
  assert [q for q in r['zero_covectors'] if q&1]==list(pair)
 incidence=[sum(q in r['zero_covectors'] for r in d['four_count_pencils']) for q in range(1,16)]
 assert incidence==[1,0,1,0,1,2,1,0,1,0,1,0,1,2,1]
 # One nonzero even column remains; regular-pair not(6,6) forces beta dot6=1.
 assert [q for q in range(2,16,2) if q not in (6,14) and dot(q,6)]==d['allowed_single_even_covectors']==[2,4,10,12]
 flagrec=d['all_FLAG_transports'];flags={p for p in range(1,256) if mm(app(MAT,p),app(MAT,p))==0}
 assert {r['x'] for r in flagrec}==flags and len(flagrec)==21
 for r in flagrec:
  ai=r['automorphism_index'];h=aut[ai];assert h==r['basis_images'] and app(h,1)==r['x'] and rank(h)==8
  assert [app(h,p) for p in W]==r['radical_coordinate_basis'];used.add(ai)
 for ai in used:
  h=aut[ai]
  for i,j,k in product(range(8),repeat=3):assert tau(h[i],h[j],h[k])==tau(basis[i],basis[j],basis[k])
 sources=d['all1024_records'];assert len(sources)==1024
 expectedkeys=set(product(product(range(4),repeat=4),(2,4,10,12)))
 assert {(tuple(r['split']),r['beta']) for r in sources}==expectedkeys
 hist=Counter();surv=[];basic=0
 for r in sources:
  m=[0]*15
  for pair,n in zip(matching,r['split']):m[pair[0]-1]=n;m[pair[1]-1]=3-n
  m[r['beta']-1]=1;assert m==r['multiplicities'] and sum(m)==13 and weight(m,1)==12
  assert weight(m,6)==weight(m,7)==7
  f=r.get('exclusion')
  if f:
   hist[f['kind']]+=1
   if f['kind']=='POINT':
    p=points[f['record']];assert weight(m,p['local'])==f['actual_weight']<p['floor']
   elif f['kind']=='PENCIL':
    p=planes[f['record']];assert sum(m[q-1] for q in p['zero_covectors'])==f['zero_count']>13-p['floor']
   else:assert f['kind']=='CROSS_TRIGGER' and f['local_point'] in (2,3,4,5) and weight(m,f['local_point'])==5 and weight(m,f['local_point']^1)==f['paired_weight']!=7;basic+=1
  else:
   s=d['survivors'][r['survivor']];assert s['multiplicities']==m and s['fixed_first']==[q for q,n in enumerate(m,1) for _ in range(n)]
   assert s['all_point_weights']==[weight(m,p) for p in range(1,16)]
   assert all(weight(m,p['local'])>=p['floor'] for p in points)
   assert all(sum(m[q-1] for q in p['zero_covectors'])<=13-p['floor'] for p in planes)
   assert all(weight(m,p)!=5 or weight(m,p^1)==7 for p in (2,3,4,5));surv.append(r['survivor']);basic+=1
 assert sorted(surv)==list(range(20)) and len({tuple(s['multiplicities']) for s in d['survivors']})==20
 assert dict(hist)==d['exclusion_histogram']=={'POINT':876,'PENCIL':104,'CROSS_TRIGGER':24} and basic==44
 spec=importlib.util.spec_from_file_location('frozen_query',HERE/'query.py');E=importlib.util.module_from_spec(spec);spec.loader.exec_module(E)
 target=[[[tau(a,b,c) for c in Q] for b in Q] for a in W];assert target==d['actual_target196']==E.actual_target()
 actual_clauses=synthetic_clauses=0
 for s in d['survivors']:
  e=E.encode_case(s['index']);assert e['fixed_first']==s['fixed_first'] and (e['nvars'],len(e['clauses']))==(s['nvars'],s['clauses']) and cnfhash(e)==s['cnf_sha256'];actual_clauses+=check_circuit(e,target)
  c=s['synthetic_control'];assert c['target']==[[[sum((q>>k&1)*(b>>i&1)*(z>>j&1) for q,b,z in zip(s['fixed_first'],c['second'],c['third']))%2 for j in range(7)] for i in range(7)] for k in range(4)]
  ce=E.build(s['fixed_first'],c['target']);assert cnfhash(ce)==c['cnf_sha256'];check_circuit(ce,c['target']);synthetic_clauses+=modelcheck(ce,c['second'],c['third'])
 controlpath=ROOT/d['genuine_control_source_path'];assert sha(controlpath)==d['genuine_control_source_sha256'];orig=json.loads(controlpath.read_text())
 first=[sum(a[i]<<i for i in range(4)) for a,b,c in orig['terms']]
 cov=[128,16,8,4,32,192,2]
 u=[app(cov,sum(b[i]<<i for i in range(7)))>>1 for a,b,c in orig['terms']]
 v=[app(cov,sum(c[i]<<i for i in range(7)))>>1 for a,b,c in orig['terms']]
 genuine_clauses=0
 for index,c in enumerate(d['genuine_controls']):
  f,uu,vv=(first,u,v) if index==0 else (first[::-1],v[::-1],u[::-1])
  assert c['first']==f and c['u']==uu and c['v']==vv and c['source_sha256']==sha(controlpath)
  ce=E.build(f);assert cnfhash(ce)==c['cnf_sha256'] and (ce['nvars'],len(ce['clauses']))==(c['nvars'],c['clauses']);check_circuit(ce,target);genuine_clauses+=modelcheck(ce,uu,vv)
 report={'status':'COMPLETE_MIDDLE12_FIRST_CODE_AND196_CELL_EMITTER_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),'encoder_source_sha256':d['encoder_source_sha256'],'complete_sources':1024,'point_exclusions':hist['POINT'],'pencil_exclusions':hist['PENCIL'],'cross_trigger_exclusions':hist['CROSS_TRIGGER'],'necessary_surviving_first_codes':20,'actual_queries_symbolically_checked':20,'actual_query_clauses':actual_clauses,'synthetic_controls_checked':20,'synthetic_control_clauses':synthetic_clauses,'genuine_actual_C13_controls':2,'genuine_control_clauses':genuine_clauses,'quotient_raw_factor_bits':182,'target_coefficients_per_query':196,'actual_aut_cells_checked':len(used)*512,'solver_calls':0,'universal_C13_negative_claim':False,'global_rank19_claim':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
