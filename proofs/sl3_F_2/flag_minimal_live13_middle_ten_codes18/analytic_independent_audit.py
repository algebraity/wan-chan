"""Independent direct parameter-set/actual transport replay, no primary imports."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
import json,hashlib,re,ast,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='08bd58af9e92bd8232427b3621e82750dbe8d099d2a2ebddbda04ed76cab5861';SOURCE='79c68c9cdd351d5fc7559545fbfd938a95f5f66f285f980d2db84dc3f76a1dc9'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(B,x):
 r=0
 for i,b in enumerate(B):
  if x>>i&1:r^=b
 return r
def dot(a,b):return (a&b).bit_count()&1
def span(B):
 s={0}
 for b in B:s|={x^b for x in tuple(s)}
 return s
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(x,y,z):
 a,b,c=(app(MAT,v) for v in (x,y,z));m=mul(a,mul(b,c)^mul(c,b));return (m^(m>>4)^(m>>8))&1
def weight(m,v):return sum(n*dot(q,v) for q,n in enumerate(m,1))
def first(m):return [q for q,n in enumerate(m,1) for _ in range(n)]
def pull(H,q):return sum(dot(q,v)<<i for i,v in enumerate(H))
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE;D=json.loads((HERE/'data.json').read_text())
 for name,pins in D['dependencies'].items():
  assert sha(HERE.parent/name/'data.json')==pins['data_sha256'] and sha(HERE.parent/name/'verify.py')==pins['source_sha256']
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';op=ROOT/'lean/Sl3RankComp/PencilData.lean';assert sha(ap)==D['actual_aut_data_sha256'] and sha(op)==D['pencil_orbit_source_sha256']
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1));orbs=ast.literal_eval(re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',op.read_text()).group(1))
 pp=HERE.parent/'pencil_capacity18/data.json';assert sha(pp)==D['pencil_data_sha256'];table={tuple(r['points']):r for r in json.loads(pp.read_text())['pencils']}
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];match=[(1,7),(3,13),(5,11),(9,15)];assert D['W_basis']==W and D['opposite_quotient_input_basis']==Q and D['matching_pairs']==[list(p) for p in match]
 points=D['points'];assert [r['local'] for r in points]==list(range(1,16));basis=[1<<i for i in range(8)];used=set()
 for r in points:
  p=app(W,r['local']);rows=[sum(tau(p,a,b)<<i for i,b in enumerate(basis)) for a in basis];assert p==r['physical'] and len(span(rows))==1<<r['floor']
 planes=D['planes'];expectedplanes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)});assert [tuple(r['local_points']) for r in planes]==expectedplanes and len(planes)==35
 for r in planes:
  physical=sorted(app(W,v) for v in r['local_points']);p=table[tuple(physical)];assert r['physical_points']==physical and (r['floor'],r['witness'])==(p['rank'],p['witness'])
  oi,ai=divmod(r['witness'],336);x,y,k,_=orbs[oi];assert k==r['floor'] and sorted((app(aut[ai],x),app(aut[ai],y),app(aut[ai],x^y)))==physical;used.add(ai)
  assert r['zero_covectors']==[q for q in range(1,16) if all(not dot(q,v) for v in r['local_points'])]
 assert D['allowed_even_covectors']==[2,4,10,12]==[q for q in range(2,16,2) if dot(q,6)]
 keys=set()
 for t1,t2 in product((2,3),repeat=2):
  totals=(t1,t2,5-t2,5-t1)
  for split in product(*(range(n+1) for n in totals)):
   for even in combinations_with_replacement((2,4,10,12),3):keys.add((totals,split,even))
 records=D['all11520_records'];assert len(records)==len(keys)==11520
 assert {(tuple(r['pair_totals']),tuple(r['pair_first_multiplicities']),tuple(r['even_columns'])) for r in records}==keys
 hist=Counter();kept=[];ms=[]
 for r in records:
  m=[0]*15
  for (a,b),n,total in zip(match,r['pair_first_multiplicities'],r['pair_totals']):m[a-1]=n;m[b-1]=total-n
  for q in r['even_columns']:m[q-1]+=1
  assert m==r['multiplicities'] and sum(m)==13 and [weight(m,v) for v in (1,6,7)]==[10,8,8];ms.append(tuple(m))
  if 'exclusion' in r:
   f=r['exclusion'];hist[f['kind']]+=1
   if f['kind']=='POINT':
    p=points[f['record']];assert weight(m,p['local'])==f['actual_weight']<p['floor']
   elif f['kind']=='PENCIL':
    p=planes[f['record']];assert sum(m[q-1] for q in p['zero_covectors'])==f['zero_count']>13-p['floor']
   else:
    v=f['local_point'];assert f['kind']=='COMMUTING_FLAG5' and v in (2,3,4,5) and app(W,v)==f['physical_point'] and weight(m,v)==5
  else:
   s=D['survivors'][r['survivor']];assert tuple(m)==tuple(s['multiplicities']);kept.append(r['survivor'])
   assert all(weight(m,p['local'])>=p['floor'] for p in points)
   assert all(sum(m[q-1] for q in p['zero_covectors'])<=13-p['floor'] for p in planes)
   assert all(weight(m,v)!=5 for v in (2,3,4,5))
 assert len(set(ms))==11520 and sorted(kept)==list(range(64));assert dict(hist)==D['exclusion_histogram']=={'POINT':10172,'PENCIL':1196,'COMMUTING_FLAG5':88}
 codes=D['survivors'];assert [r['multiplicities'] for r in codes]==sorted(r['multiplicities'] for r in codes)
 for i,r in enumerate(codes):assert r['index']==i and r['fixed_first']==first(r['multiplicities']) and r['all_point_weights']==[weight(r['multiplicities'],v) for v in range(1,16)]
 flags={x for x in range(1,256) if mul(app(MAT,x),app(MAT,x))==0};assert len(flags)==21 and [v for v in range(2,16) if app(W,v) in flags]==[2,3,4,5]
 normal=D['all21_FLAG_transports'];assert {r['x'] for r in normal}==flags and len(normal)==21
 for r in normal:
  ai=r['automorphism_index'];h=aut[ai];assert h==r['basis_images'] and h[0]==r['x'];assert [app(h,v) for v in W]==r['radical_coordinate_basis'];used.add(ai)
 stab=D['stabilizer'];assert len(stab)==16 and {r['automorphism_index'] for r in stab}=={i for i,h in enumerate(aut) if h[0]==1};coords={app(W,v):v for v in range(16)};couplings=0
 lookup={r['automorphism_index']:r for r in stab}
 for r in stab:
  ai=r['automorphism_index'];h=aut[ai];hi=aut[r['inverse_automorphism_index']];assert h==r['basis_images'] and hi==r['inverse_basis_images'];used.add(ai)
  assert all(app(h,app(hi,v))==app(hi,app(h,v))==v for v in range(256))
  local=[coords[app(h,v)] for v in W];assert local==r['W_coordinate_images']
  assert r['W_covector_action']==[sum(dot(q,v)<<i for i,v in enumerate(local)) for q in range(16)]
  assert r['quotient_input_images']==[app(h,q)>>1 for q in Q] and r['quotient_covector_basis_images']==[pull(h,q)>>1 for q in Q]
  for b in range(128):
   pulled=pull(h,b<<1);assert not pulled&1 and pull(hi,pulled)==b<<1 and app(r['quotient_covector_basis_images'],b)==pulled>>1
   for q in Q:assert dot(pulled,q)==dot(b<<1,app(h,q));couplings+=1
 mapfirst={tuple(r['fixed_first']):r['index'] for r in codes};assert len(mapfirst)==64
 orbits=D['orbits'];assert [r['representative'] for r in orbits]==[0,1,2,3,4,5,10,14,26,27]
 for r in orbits:
  source=codes[r['representative']]['fixed_first'];actual={mapfirst[tuple(sorted(h['W_covector_action'][q] for q in source))] for h in stab};assert actual==set(r['cases'])
 assert sorted(c for o in orbits for c in o['cases'])==list(range(64))
 covers=D['all64_case_transports'];assert [r['case'] for r in covers]==list(range(64))
 for r in covers:
  h=lookup[r['automorphism_index']];assert h['inverse_automorphism_index']==r['inverse_automorphism_index'];order=r['whole_term_permutation'];assert sorted(order)==list(range(13))
  source=codes[r['representative']]['fixed_first'];assert [h['W_covector_action'][source[t]] for t in order]==codes[r['case']]['fixed_first']
 for ai in used:
  h=aut[ai];assert len({app(h,v) for v in range(256)})==256
  for i,j,k in product(range(8),repeat=3):assert tau(h[i],h[j],h[k])==tau(basis[i],basis[j],basis[k])
 qp=HERE.parent/'flag_near5_twelve_first_code18/query.py';assert sha(qp)==D['generic_free_query_source_sha256'];s=importlib.util.spec_from_file_location('free_factor_query',qp);B=importlib.util.module_from_spec(s);s.loader.exec_module(B)
 for r in codes:
  e=B.build(r['fixed_first']);assert (e['nvars'],len(e['clauses']),B.cnf_sha256(e))==(r['base_query_nvars'],r['base_query_clauses'],r['base_query_cnf_sha256'])
 report={'status':'ANALYTIC_INDEPENDENT_COMPLETE_MIDDLE10_COVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'complete_parameter_keys':11520,'unique_source_multisets':11520,'exclusions':dict(hist),'surviving_first_codes':64,'actual_orbits':10,'whole_term_transports':64,'actual_FLAG_normalizations':21,'actual_tensor_transport_cells':512*len(used),'full_Annx_coupling_identities':couplings,'generic_free_factor_query_hashes':64,'semantic_no_commuting_FLAG5_reviewed':True,'solver_calls':0,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
