"""Agent4 independent complete cover and free-factor polynomial circuit audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import ast,re,json,hashlib,importlib.util,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2]
DATA='9da98fdb591429acd06104a90e9bf578762b63a160f70b27f328f0f1709a6b49'
QUERY='128462473b23aa580734af6c9fccee5130d0d21053360e0142c037b2413be0dc'
VERIFY='012b9345d8a03da962a35121cc3e29237772190af2bd4b71a7719b3d3b517cba'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
G=load('independent_actual',P.parent/'rank4_segre_geometry_F2/verify.py')
W=[1,2,32,64];Q=[2,4,8,16,32,64,128];PAIRS=[(1,7),(3,13),(5,11),(9,15)]
def dot(a,b):return (a&b).bit_count()%2
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def app(b,x):return xor(v for i,v in enumerate(b) if x>>i&1)
def tau(a,b,c):return G.tau(G.matrix(a),G.matrix(b),G.matrix(c))
def weight(m,v):return sum(n*dot(q,v) for q,n in enumerate(m,1))
def cnfhash(e):
 t=f"p cnf {e['nvars']} {len(e['clauses'])}\n"+''.join(' '.join(map(str,c))+' 0\n' for c in e['clauses'])
 return hashlib.sha256(t.encode()).hexdigest()
def circuit(e,target):
 f=e['fixed_first'];u=e['raw_u'];v=e['raw_v']
 assert u==[list(range(1+7*t,8+7*t)) for t in range(13)]
 assert v==[list(range(92+7*t,99+7*t)) for t in range(13)]
 assert e['target']==target
 # Each polynomial is a set of raw U/V monomials; XOR is symmetric difference.
 polys={};expected=[];andpairs=[];truth_checks=0
 for index,(op,a,b,z) in enumerate(e['gates'],183):
  assert z==index and 0<a<z and 0<b<z
  if op=='AND':
   assert 1<=a<=91 and 92<=b<=182
   polys[z]=frozenset({(a,b)});andpairs.append((a,b))
   clauses=[[-a,-b,z],[a,-z],[b,-z]]
  else:
   assert op=='XOR' and a in polys and b in polys
   polys[z]=polys[a]^polys[b]
   clauses=[[a,b,-z],[-a,-b,-z],[a,-b,z],[-a,b,z]]
  for av,bv,zv in product((False,True),repeat=3):
   val={a:av,b:bv,z:zv}
   ok=all(any(val[abs(l)]==(l>0) for l in c) for c in clauses)
   assert ok==(zv==((av and bv) if op=='AND' else (av!=bv)));truth_checks+=1
  expected.extend(clauses)
 assert len(andpairs)==len(set(andpairs))==637
 assert set(andpairs)=={(u[t][i],v[t][j]) for t,i,j in product(range(13),range(7),range(7))}
 assert len(e['equations'])==196
 for record,(k,i,j) in zip(e['equations'],product(range(4),range(7),range(7))):
  terms=[t for t in range(13) if f[t]>>k&1];wanted=frozenset((u[t][i],v[t][j]) for t in terms)
  kk,ii,jj,tt,z=record;assert (kk,ii,jj,tt)==(k,i,j,terms)
  if wanted:assert polys[z]==wanted;expected.append([z if target[k][i][j] else -z])
  else:
   assert z==0
   if target[k][i][j]:expected.append([])
 assert e['nvars']==182+len(e['gates'])
 assert Counter(map(tuple,expected))==Counter(map(tuple,e['clauses']))
 assert all(0<abs(l)<=e['nvars'] for c in e['clauses'] for l in c)
 return len(e['clauses']),truth_checks
def control(e,uu,vv):
 vals={7*t+i+1:bool(uu[t]>>i&1) for t,i in product(range(13),range(7))}
 vals.update({92+7*t+i:bool(vv[t]>>i&1) for t,i in product(range(13),range(7))})
 for op,a,b,z in e['gates']:vals[z]=(vals[a] and vals[b]) if op=='AND' else (vals[a]!=vals[b])
 assert all(any(vals[abs(l)]==(l>0) for l in c) for c in e['clauses'])
 target=[[[sum((q>>k&1)*(a>>i&1)*(b>>j&1) for q,a,b in zip(e['fixed_first'],uu,vv))%2 for j in range(7)] for i in range(7)] for k in range(4)]
 assert target==e['target'];return len(e['clauses'])
def main():
 st=time.monotonic();assert (sha(P/'data.json'),sha(P/'query.py'),sha(P/'verify.py'))==(DATA,QUERY,VERIFY)
 d=json.loads((P/'data.json').read_text());E=load('reviewed_query',P/'query.py')
 for name,pins in d['dependencies'].items():
  assert pins=={'data_sha256':sha(P.parent/name/'data.json'),'source_sha256':sha(P.parent/name/'verify.py')}
 assert d['W_basis']==W and d['opposite_quotient_input_basis']==Q
 # The raw seven coordinates cover every full covector annihilating x, exactly.
 assert {q<<1 for q in range(128)}=={q for q in range(256) if not dot(q,1)}
 assert all([dot(q<<1,v) for v in Q]==[q>>i&1 for i in range(7)] for q in range(128))
 assert all(tau(w,1,v)==tau(w,v,1)==0 for w,v in product(W,range(256)))
 points={v:G.rank([sum(tau(app(W,v),1<<i,1<<j)<<j for j in range(8)) for i in range(8)]) for v in range(1,16)}
 assert [(r['local'],r['physical'],r['floor']) for r in d['points']]==[(v,app(W,v),points[v]) for v in range(1,16)]
 pencil=json.loads((P.parent/'pencil_capacity18/data.json').read_text());assert sha(P.parent/'pencil_capacity18/data.json')==d['pencil_data_sha256']
 table={tuple(r['points']):r for r in pencil['pencils']}
 planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)})
 assert len(planes)==35 and [tuple(r['local_points']) for r in d['planes']]==planes
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';pp=ROOT/'lean/Sl3RankComp/PencilData.lean'
 assert sha(ap)==d['aut_data_sha256'] and sha(pp)==d['pencil_orbit_source_sha256']
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1))
 orbits=ast.literal_eval(re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',pp.read_text()).group(1))
 used=set();capacities=[]
 for r,plane in zip(d['planes'],planes):
  physical=sorted(app(W,p) for p in plane);known=table[tuple(physical)]
  zeros=[q for q in range(1,16) if all(not dot(q,v) for v in plane)]
  assert r['physical_points']==physical and r['zero_covectors']==zeros
  assert r['floor']==known['rank'] and r['witness']==known['witness']
  oi,ai=divmod(known['witness'],336);a,b,floor,_=orbits[oi]
  assert floor==known['rank'] and sorted((app(aut[ai],a),app(aut[ai],b),app(aut[ai],a^b)))==physical
  used.add(ai);capacities.append((zeros,13-floor))
 incidence=Counter()
 for r,pair in zip(d['four_count_pencils'],PAIRS):
  local=tuple(sorted(r['local_points']));canonical=d['planes'][planes.index(local)]
  assert r['points']==canonical['physical_points'] and r['zero_covectors']==canonical['zero_covectors']
  assert r['witness']==canonical['witness'] and r['rank']==canonical['floor']==10
  assert [q for q in r['zero_covectors'] if q&1]==list(pair);incidence.update(r['zero_covectors'])
 assert [incidence[q] for q in range(1,16)]==[1,0,1,0,1,2,1,0,1,0,1,0,1,2,1]
 betas=[q for q in range(2,16,2) if q not in (6,14)]
 assert betas==[2,4,8,10,12] and [q for q in betas if dot(q,6)]==[2,4,10,12]
 assert [v for v in range(2,16) if G.mul(G.matrix(app(W,v)),G.matrix(app(W,v)))==[[0]*3 for _ in range(3)]]==[2,3,4,5]
 # Rebuild all candidates and choose the mathematical exclusion independently.
 records={(tuple(r['split']),r['beta']):r for r in d['all1024_records']}
 assert len(records)==len(d['all1024_records'])==1024
 expectedkeys=set(product(product(range(4),repeat=4),(2,4,10,12)));assert set(records)==expectedkeys
 hist=Counter();survivors=set()
 for split,beta in sorted(expectedkeys):
  m=[0]*15
  for (a,b),n in zip(PAIRS,split):m[a-1]=n;m[b-1]=3-n
  m[beta-1]=1;r=records[(split,beta)];assert r['multiplicities']==m and sum(m)==13 and weight(m,1)==12
  assert weight(m,6)==weight(m,7)==7
  pf=[v for v in range(1,16) if weight(m,v)<points[v]]
  qf=[i for i,(zs,cap) in enumerate(capacities) if sum(m[q-1] for q in zs)>cap]
  cf=[v for v in (2,3,4,5) if weight(m,v)==5 and weight(m,v^1)!=7]
  kind='POINT' if pf else 'PENCIL' if qf else 'CROSS_TRIGGER' if cf else None
  if kind:
   hist[kind]+=1;f=r['exclusion'];assert f['kind']==kind
   if kind=='POINT':assert d['points'][f['record']]['local'] in pf
   elif kind=='PENCIL':assert f['record'] in qf
   else:assert f['local_point'] in cf and f['paired_weight']==weight(m,f['local_point']^1)
  else:
   s=d['survivors'][r['survivor']];assert s['multiplicities']==m
   assert s['fixed_first']==sorted(q for q,n in enumerate(m,1) for _ in range(n))
   assert s['all_point_weights']==[weight(m,v) for v in range(1,16)];survivors.add(tuple(m))
 assert dict(hist)=={'POINT':876,'PENCIL':104,'CROSS_TRIGGER':24} and len(survivors)==20
 assert len(d['survivors'])==20 and {tuple(s['multiplicities']) for s in d['survivors']}==survivors
 assert sorted(s['index'] for s in d['survivors'])==list(range(20))
 no5=sum(all(weight(list(m),v)!=5 for v in (2,3,4,5)) for m in survivors);assert no5==4
 # Every physical FLAG and every pencil witness is an actual tensor transport.
 flagkeys=[r['x'] for r in d['all_FLAG_transports']]
 flags={p for p in range(1,256) if G.mul(G.matrix(p),G.matrix(p))==[[0]*3 for _ in range(3)]}
 assert len(flagkeys)==len(set(flagkeys))==21 and set(flagkeys)==flags
 for r in d['all_FLAG_transports']:
  ai=r['automorphism_index'];h=aut[ai];assert h==r['basis_images'] and h[0]==r['x']
  assert G.rank(h)==8 and r['radical_coordinate_basis']==[app(h,v) for v in W];used.add(ai)
 for ai in used:
  h=aut[ai]
  assert all(tau(h[i],h[j],h[k])==tau(1<<i,1<<j,1<<k) for i,j,k in product(range(8),repeat=3))
 target=[[[tau(w,a,b) for b in Q] for a in Q] for w in W]
 assert target==d['actual_target196']==E.actual_target()
 actual=synthetic=genuine=truth=0
 for s in d['survivors']:
  e=E.encode_case(s['index']);assert e['fixed_first']==s['fixed_first']
  assert cnfhash(e)==s['cnf_sha256'] and (e['nvars'],len(e['clauses']))==(s['nvars'],s['clauses'])
  c,t=circuit(e,target);actual+=c;truth+=t
  ctrl=s['synthetic_control'];ce=E.build(s['fixed_first'],ctrl['target'])
  assert cnfhash(ce)==ctrl['cnf_sha256'];c,t=circuit(ce,ctrl['target']);truth+=t
  synthetic+=control(ce,ctrl['second'],ctrl['third'])
 cp=ROOT/d['genuine_control_source_path'];assert sha(cp)==d['genuine_control_source_sha256']
 orig=json.loads(cp.read_text());old=[128,16,8,4,32,192,2]
 first=[sum(a[i]<<i for i in range(4)) for a,b,c in orig['terms']]
 uu=[app(old,sum(b[i]<<i for i in range(7)))>>1 for a,b,c in orig['terms']]
 vv=[app(old,sum(c[i]<<i for i in range(7)))>>1 for a,b,c in orig['terms']]
 for index,c in enumerate(d['genuine_controls']):
  f,a,b=(first,uu,vv) if index==0 else (first[::-1],vv[::-1],uu[::-1])
  assert c['first']==f and c['u']==a and c['v']==b
  e=E.build(f);assert cnfhash(e)==c['cnf_sha256'];cc,t=circuit(e,target);truth+=t;genuine+=control(e,a,b)
  # Independently recover all256 W×V×V cells, including omitted x rows/columns.
  assert all(tau(w,1<<i,1<<j)==sum(dot(q,1<<k)*dot(u<<1,1<<i)*dot(v<<1,1<<j) for q,u,v in zip(f,a,b))%2 for k,w in enumerate(W) for i,j in product(range(8),repeat=2))
 report={'status':'INDEPENDENT_MIDDLE12_COVER_AND_EXACT_FREE_FACTOR_ENCODER_PASS','data_sha256':DATA,'encoder_sha256':QUERY,'primary_verifier_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
   'source_multisets':1024,'exclusions':dict(hist),'surviving_codes':20,'survivors_without_other_FLAG5':no5,
   'opposite_full_covectors_per_factor':128,'raw_factor_bits':182,'symbolic_actual_queries':20,'actual_clause_checks':actual,
   'synthetic_controls':20,'synthetic_clause_checks':synthetic,'genuine_actual_C13_controls':2,'genuine_clause_checks':genuine,
   'genuine_full_WVV_cells':512,'gate_truth_assignments':truth,'actual_aut_cells':512*len(used),
   'all_affine_opposite_extensions_covered':True,'query_NEGATIVE_claim':False,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
