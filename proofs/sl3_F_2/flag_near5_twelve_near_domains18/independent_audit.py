"""Agent4: actual domains, static leaves, all free-coordinate circuit tails."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2];BASE=P.parent/'flag_near5_twelve_first_code18'
DATA='f0d21cd043927df13572a573745006a0b324f0ea48b424974f6edd04a428561f'
QUERY='db862971a3b427331f31ab898494a4d91ae32b214f7dc3157128ff64275d9d4b'
VERIFY='c32107a6be6d2776a0d622add042334b50c10812348c2413b691a5374da4a5ce'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
GP=P.parent/'rank4_segre_geometry_F2/verify.py';G=load('independent_actual',GP)
def span(xs):
 out={0}
 for x in xs:out.update({v^x for v in tuple(out)})
 return out
def xor(xs):
 out=0
 for x in xs:out^=x
 return out
def dot(a,b):return (a&b).bit_count()%2
def app(b,x):return xor(v for i,v in enumerate(b) if x>>i&1)
def tau(a,b,c):return G.tau(G.matrix(a),G.matrix(b),G.matrix(c))
def tensor(q,u,v):
 matrix=sum((v if u>>i&1 else 0)<<(7*i) for i in range(7))
 return sum((matrix if q>>k&1 else 0)<<(49*k) for k in range(4))
def raw_domains(first,choice,geometry):
 near=[v for v in range(1,16) if sum(dot(q,v) for q in first)==geometry[v]['rank']+1]
 tight=[v for v in range(1,16) if sum(dot(q,v) for q in first)==geometry[v]['rank']]
 assert 0<=choice<1<<len(near)
 domains={name:[set(range(0,256,2)) for _ in first] for name in ('U','V')}
 for v in tight:
  for name in ('U','V'):
   for t,q in enumerate(first):
    if dot(q,v):domains[name][t]&=geometry[v]['image']
 for bit,v in enumerate(near):
  name='U' if choice>>bit&1 else 'V'
  for t,q in enumerate(first):
   if dot(q,v):domains[name][t]&=geometry[v]['image']
 return near,tight,domains
def domain_check(record,wanted):
 checks=0
 for name in ('U','V'):
  assert len(record[name])==13
  for d,expected in zip(record[name],wanted[name]):
   b,c=d['basis_covectors8'],d['constraint_rows7']
   assert all(0<v<256 and not(v&1) for v in b) and len(span(b))==1<<len(b)
   assert all(0<v<128 for v in c) and len(span(c))==1<<len(c)
   assert len(b)+len(c)==7 and span(b)==expected
   for v in range(128):assert (all(not dot(v,r) for r in c))==((v<<1) in expected);checks+=1
 return checks
def tail_check(e,b):
 assert e['fixed_first']==b['fixed_first'] and e['raw_u']==b['raw_u'] and e['raw_v']==b['raw_v']
 assert e['target']==b['target'] and e['equations']==b['equations']
 assert e['clauses'][:len(b['clauses'])]==b['clauses'] and e['gates'][:len(b['gates'])]==b['gates']
 polys={i:frozenset({i}) for i in range(1,183)};expected=[];n=b['nvars'];truth=0
 for op,a,c,z in e['gates'][len(b['gates']):]:
  n+=1;assert op=='XOR' and z==n and a in polys and c in polys
  polys[z]=polys[a]^polys[c];clauses=[[a,c,-z],[-a,-c,-z],[a,-c,z],[-a,c,z]];expected.extend(clauses)
  for av,cv,zv in product((False,True),repeat=3):
   val={a:av,c:cv,z:zv};assert all(any(val[abs(l)]==(l>0) for l in cl) for cl in clauses)==(zv==(av!=cv));truth+=1
 equations=[]
 for mode,name in enumerate(('U','V')):
  ids=e['raw_u'] if mode==0 else e['raw_v']
  for t,d in enumerate(e['domain'][name]):
   for row in d['constraint_rows7']:equations.append((mode,t,row,frozenset(ids[t][i] for i in range(7) if row>>i&1)))
 assert len(equations)==len(e['domain_equations'])
 for (mode,t,row,poly),r in zip(equations,e['domain_equations']):
  assert tuple(r[:3])==(mode,t,row);z=r[3];assert polys[z]==poly;expected.append([-z])
 assert n==e['nvars'] and Counter(map(tuple,expected))==Counter(map(tuple,e['clauses'][len(b['clauses']):]))
 return truth
def model_check(e,u,v):
 val={7*t+i+1:bool(u[t]>>i&1) for t,i in product(range(13),range(7))}
 val.update({92+7*t+i:bool(v[t]>>i&1) for t,i in product(range(13),range(7))})
 for op,a,b,z in e['gates']:val[z]=(val[a] and val[b]) if op=='AND' else (val[a]!=val[b])
 assert all(any(val[abs(l)]==(l>0) for l in cl) for cl in e['clauses'])
 assert xor(tensor(q,a,b) for q,a,b in zip(e['fixed_first'],u,v))==sum(e['target'][k][i][j]<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 for mode,t,r,z in e['domain_equations']:assert not dot((u if mode==0 else v)[t],r)
 return len(e['clauses'])
def main():
 st=time.monotonic();assert (sha(P/'data.json'),sha(P/'query.py'),sha(P/'verify.py'))==(DATA,QUERY,VERIFY)
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());c=json.loads((BASE/'data.json').read_text());dep=d['dependencies']
 paths={'first_cover_data_sha256':BASE/'data.json','first_cover_verifier_sha256':BASE/'verify.py','first_query_source_sha256':BASE/'query.py',
 'three_orbit_data_sha256':P.parent/'flag_near5_twelve_code_symmetry18/data.json','three_orbit_verifier_sha256':P.parent/'flag_near5_twelve_code_symmetry18/verify.py','actual_helper_sha256':P.parent/'cross_mode_rank4_18/verify.py'}
 assert all(sha(p)==dep[key] for key,p in paths.items())
 E=load('reviewed_near_encoder',P/'query.py');first=c['survivors'][8]['fixed_first'];assert first==d['fixed_first'] and d['case']==8
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];geometry={}
 for record in d['actual_geometry']:
  v=record['local'];p=app(W,v);rows=[sum(tau(p,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
  image=span(rows);rad={u for u in range(256) if all(not dot(u,r) for r in rows)}
  assert p==record['physical'] and span(record['radical_basis'])==rad and len(rad)*len(image)==256
  assert len(image)==1<<record['rank'] and image=={u for u in range(256) if all(not dot(u,r) for r in rad)}
  geometry[v]={'rank':record['rank'],'image':image}
 assert set(geometry)==set(range(1,16))
 target=[[[tau(w,a,b) for b in Q] for a in Q] for w in W];assert target==d['actual_target196']
 T=sum(target[k][i][j]<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 records=d['all64_orientations'];assert [r['choice'] for r in records]==list(range(64))
 negative=positive=domainchecks=pairings=clauses=synthetic=truth=0;remaining=[]
 for rec in records:
  choice=rec['choice'];near,tight,wanted=raw_domains(first,choice,geometry)
  assert near==d['near_local_inputs']==[6,7,8,9,12,13] and not tight
  assert rec['domain']['near']==near and rec['domain']['tight']==tight;domainchecks+=domain_check(rec['domain'],wanted)
  generators=[tensor(q,u>>1,v>>1) for q,us,vs in zip(first,rec['domain']['U'],rec['domain']['V']) for u,v in product(us['basis_covectors8'],vs['basis_covectors8'])]
  assert len(generators)==rec['slot_matrix_generators'];leaf=rec['linear_leaf']
  if leaf['kind']=='STATIC_SEPARATING_FUNCTIONAL':
   h=leaf['separator196'];assert 0<h<1<<196 and dot(h,T)==1 and all(not dot(h,g) for g in generators);negative+=1;pairings+=len(generators)+1
  else:
   assert leaf['kind']=='RELAXED_LINEAR_TARGET_PREIMAGE';m=leaf['generator_mask'];assert 0<=m<1<<len(generators)
   assert xor(g for i,g in enumerate(generators) if m>>i&1)==T;positive+=1;remaining.append(choice)
  e=E.encode_orientation(choice);b=E.B.build(first)
  assert e['domain']==rec['domain'] and E.cnf_sha256(e)==rec['cnf_sha256'] and (e['nvars'],len(e['clauses']))==(rec['nvars'],rec['clauses'])
  truth+=tail_check(e,b);clauses+=len(e['clauses'])
  if 'synthetic_product_control' in rec:
   ctrl=rec['synthetic_product_control'];ce=E.build(first,choice,ctrl['target']);assert E.cnf_sha256(ce)==ctrl['cnf_sha256']
   truth+=tail_check(ce,E.B.build(first,ctrl['target']));synthetic+=model_check(ce,ctrl['second'],ctrl['third'])
 assert (negative,positive)==(56,8) and remaining==d['remaining_choices']==[21,22,25,26,37,38,41,42]
 assert d['four_swap_representatives']==[21,22,25,26] and d['swap_pairs']==[[21,42],[22,41],[25,38],[26,37]]
 assert {x for pair in d['swap_pairs'] for x in pair}==set(remaining)
 for a,b in d['swap_pairs']:assert a^b==63 and records[a]['domain']['U']==records[b]['domain']['V'] and records[a]['domain']['V']==records[b]['domain']['U']
 assert all(target[k][i][j]==target[k][j][i] for k,i,j in product(range(4),range(7),range(7)))
 genuine=0
 controls=E.genuine_controls();assert len(controls)==2
 for (e,ctrl),expected in zip(controls,d['genuine_actual_C13_controls']):
  assert ctrl==expected
  near,tight,wanted=raw_domains(ctrl['first'],ctrl['choice'],geometry)
  assert e['domain']['near']==near and e['domain']['tight']==tight;domainchecks+=domain_check(e['domain'],wanted)
  truth+=tail_check(e,E.B.build(ctrl['first']));genuine+=model_check(e,ctrl['second'],ctrl['third'])
 report={'status':'INDEPENDENT_COMPLETE_REP8_NEAR_DOMAIN_AND_EXACT_CIRCUIT_PASS','data_sha256':DATA,'encoder_sha256':QUERY,'primary_verifier_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
  'complete_orientations':64,'static_separators':56,'explicit_slot_matrix_preimages':8,'surviving_swap_representatives':[21,22,25,26],
  'domain_truth_checks_including_genuine_controls':domainchecks,'static_pairings':pairings,'branch_clauses_checked':clauses,
  'synthetic_product_controls':8,'synthetic_clauses_checked':synthetic,'genuine_actual_controls':2,'genuine_clauses_checked':genuine,
  'tail_gate_truth_assignments':truth,'all182_raw_factor_bits_retained':True,'full_affine_domain_spaces_retained':True,
  'primary_verifier_imported':False,'query_negative_claim':False,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
