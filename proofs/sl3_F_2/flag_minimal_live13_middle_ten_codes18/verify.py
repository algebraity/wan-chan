"""Complete necessary middle-ten first-code cover; no solver or factor fixing."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter,defaultdict
import ast,re,hashlib,json,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA_SHA='08bd58af9e92bd8232427b3621e82750dbe8d099d2a2ebddbda04ed76cab5861'
W=[1,2,32,64];Q=[2,4,8,16,32,64,128]
MATCH=[(1,7),(3,13),(5,11),(9,15)];BETAS=[2,4,10,12]
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 out=0
 for x in xs:out^=x
 return out
def app(b,x):return xor(v for i,v in enumerate(b) if x>>i&1)
def dot(a,b):return (a&b).bit_count()%2
def pull(h,q):return sum(dot(q,v)<<i for i,v in enumerate(h))
def tau(a,b,c):return G.tau(G.matrix(a),G.matrix(b),G.matrix(c))
def rank(p):return G.rank([sum(tau(p,1<<i,1<<j)<<j for j in range(8)) for i in range(8)])
def weight(m,v):return sum(n*dot(q,v) for q,n in enumerate(m,1))
def first(m):return [q for q,n in enumerate(m,1) for _ in range(n)]
def pins(name):return {'data_sha256':sha(HERE.parent/name/'data.json'),'source_sha256':sha(HERE.parent/name/'verify.py')}
def compute():
 pp=HERE.parent/'pencil_capacity18/data.json';pencils=json.loads(pp.read_text());table={tuple(r['points']):r for r in pencils['pencils']}
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';op=ROOT/'lean/Sl3RankComp/PencilData.lean'
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1))
 orbs=ast.literal_eval(re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',op.read_text()).group(1))
 assert len(aut)==336 and len(orbs)==70
 points=[{'local':v,'physical':app(W,v),'floor':rank(app(W,v))} for v in range(1,16)]
 localplanes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)})
 planes=[];used=set()
 for plane in localplanes:
  physical=sorted(app(W,v) for v in plane);known=table[tuple(physical)]
  oi,ai=divmod(known['witness'],336);a,b,floor,_=orbs[oi]
  assert floor==known['rank'] and sorted((app(aut[ai],a),app(aut[ai],b),app(aut[ai],a^b)))==physical;used.add(ai)
  planes.append({'local_points':list(plane),'physical_points':physical,'floor':floor,'witness':known['witness'],'zero_covectors':[q for q in range(1,16) if all(not dot(q,v) for v in plane)]})
 four=[]
 for physical in ([34,64,98],[35,67,96],[35,66,97],[34,65,99]):
  r=next(r for r in planes if r['physical_points']==physical);assert r['floor']==10;four.append(r)
 assert [[q for q in r['zero_covectors'] if q&1] for r in four]==[list(p) for p in MATCH]
 assert all(q not in (6,14) and dot(q,6) for q in BETAS)
 records=[];hist=Counter();surv=set()
 for t1,t2 in product((2,3),repeat=2):
  totals=[t1,t2,5-t2,5-t1]
  for split in product(*(range(t+1) for t in totals)):
   for even in combinations_with_replacement(BETAS,3):
    m=[0]*15
    for (a,b),n,total in zip(MATCH,split,totals):m[a-1]=n;m[b-1]=total-n
    for q in even:m[q-1]+=1
    assert sum(m)==13 and (weight(m,1),weight(m,6),weight(m,7))==(10,8,8)
    rec={'pair_totals':totals,'pair_first_multiplicities':list(split),'even_columns':list(even),'multiplicities':m}
    for i,p in enumerate(points):
     n=weight(m,p['local'])
     if n<p['floor']:rec['exclusion']={'kind':'POINT','record':i,'actual_weight':n};break
    if 'exclusion' not in rec:
     for i,p in enumerate(planes):
      z=sum(m[q-1] for q in p['zero_covectors'])
      if z>13-p['floor']:rec['exclusion']={'kind':'PENCIL','record':i,'zero_count':z};break
    if 'exclusion' not in rec:
     for v in (2,3,4,5):
      if weight(m,v)==5:rec['exclusion']={'kind':'COMMUTING_FLAG5','local_point':v,'physical_point':app(W,v)};break
    if 'exclusion' in rec:hist[rec['exclusion']['kind']]+=1
    else:surv.add(tuple(m))
    records.append(rec)
 assert len(records)==len({tuple(r['multiplicities']) for r in records})==11520
 survivors=sorted(surv);assert len(survivors)==64
 lookup={m:i for i,m in enumerate(survivors)}
 for r in records:
  if 'exclusion' not in r:r['survivor']=lookup[tuple(r['multiplicities'])]
 # Full actual stabilizer, with inverse and complete full-coordinate actions.
 coords={app(W,v):v for v in range(16)};autlookup={tuple(h):i for i,h in enumerate(aut)}
 stabilizer=[];couplings=0
 for ai,h in enumerate(aut):
  if h[0]!=1:continue
  inv={app(h,v):v for v in range(256)};assert len(inv)==256
  hi=[inv[1<<i] for i in range(8)];ii=autlookup[tuple(hi)]
  local=[coords[app(h,v)] for v in W];action=[sum(dot(q,v)<<i for i,v in enumerate(local)) for q in range(16)]
  stab={'automorphism_index':ai,'basis_images':h,'inverse_automorphism_index':ii,'inverse_basis_images':hi,
        'W_coordinate_images':local,'W_covector_action':action,'quotient_input_images':[app(h,v)>>1 for v in Q],
        'quotient_covector_basis_images':[sum(dot(v,z)<<i for i,z in enumerate(h))>>1 for v in Q]}
  assert len({app(stab['quotient_input_images'],v) for v in range(128)})==128
  for u in range(128):
   p=pull(h,u<<1);assert not(p&1) and app(stab['quotient_covector_basis_images'],u)==p>>1
   assert pull(hi,p)==u<<1
   for q in Q:assert dot(p,q)==dot(u<<1,app(h,q));couplings+=1
  stabilizer.append(stab);used.add(ai)
 assert len(stabilizer)==16
 transformed={}
 for i,m in enumerate(survivors):
  for h in stabilizer:
   out=[0]*15
   for q,n in enumerate(m,1):out[h['W_covector_action'][q]-1]+=n
   assert tuple(out) in lookup;transformed[(i,h['automorphism_index'])]=lookup[tuple(out)]
 remaining=set(range(64));orbits=[]
 while remaining:
  rep=min(remaining);cases=sorted({transformed[(rep,h['automorphism_index'])] for h in stabilizer})
  assert set(cases)<=remaining;remaining-=set(cases);orbits.append({'representative':rep,'cases':cases})
 assert len(orbits)==10 and sorted(len(o['cases']) for o in orbits)==[4]*4+[8]*6
 covers=[]
 for case in range(64):
  rep=next(o['representative'] for o in orbits if case in o['cases'])
  h=next(h for h in stabilizer if transformed[(rep,h['automorphism_index'])]==case)
  source=first(survivors[rep]);target=first(survivors[case]);available=defaultdict(list)
  for t,q in enumerate(source):available[h['W_covector_action'][q]].append(t)
  order=[available[q].pop(0) for q in target];assert sorted(order)==list(range(13))
  covers.append({'case':case,'representative':rep,'automorphism_index':h['automorphism_index'],'inverse_automorphism_index':h['inverse_automorphism_index'],'whole_term_permutation':order})
 flags=sorted(x for x in range(1,256) if G.mul(G.matrix(x),G.matrix(x))==[[0]*3 for _ in range(3)])
 assert [v for v in range(2,16) if app(W,v) in flags]==[2,3,4,5]
 assert all(G.mul(G.matrix(1),G.matrix(app(W,v)))==G.mul(G.matrix(app(W,v)),G.matrix(1)) for v in (2,3,4,5))
 normal=[]
 for x in flags:
  ai=next(i for i,h in enumerate(aut) if h[0]==x);h=aut[ai];used.add(ai)
  normal.append({'x':x,'automorphism_index':ai,'basis_images':h,'radical_coordinate_basis':[app(h,v) for v in W]})
 assert len(normal)==21
 for ai in used:
  h=aut[ai];assert len({app(h,v) for v in range(256)})==256
  assert all(tau(h[i],h[j],h[k])==tau(1<<i,1<<j,1<<k) for i,j,k in product(range(8),repeat=3))
 bp=HERE.parent/'flag_near5_twelve_first_code18/query.py'
 s=importlib.util.spec_from_file_location('generic_free_query',bp);E=importlib.util.module_from_spec(s);s.loader.exec_module(E)
 target=[[[tau(w,a,b) for b in Q] for a in Q] for w in W];assert E.actual_target()==target
 codes=[]
 for i,m in enumerate(survivors):
  f=first(m);e=E.build(f)
  codes.append({'index':i,'multiplicities':list(m),'fixed_first':f,'all_point_weights':[weight(m,v) for v in range(1,16)],
                'base_query_nvars':e['nvars'],'base_query_clauses':len(e['clauses']),'base_query_cnf_sha256':E.cnf_sha256(e)})
 return {'scope':'Complete necessary full18 middle10 first-code cover; no negative query or algorithm classification',
  'dependencies':{name:pins(name) for name in ('flag_minimal_live13_middle_ten18','flag_near5_live_profile18','flag_near5_cross_trigger18','flag_near5_double_ten_residual18')},
  'actual_geometry_source_sha256':sha(GP),'pencil_data_sha256':sha(pp),'actual_aut_data_sha256':sha(ap),'pencil_orbit_source_sha256':sha(op),
  'generic_free_query_source_sha256':sha(bp),'W_basis':W,'opposite_quotient_input_basis':Q,'matching_pairs':[list(p) for p in MATCH],
  'allowed_even_covectors':BETAS,'points':points,'planes':planes,'four_count_pencils':four,'all11520_records':records,
  'exclusion_histogram':dict(hist),'survivors':codes,'all21_FLAG_transports':normal,'stabilizer':stabilizer,'orbits':orbits,
  'all64_case_transports':covers,'actual_aut_cells_checked':512*len(used),'full_opposite_covector_coupling_checks':couplings,'formal_pending':True,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA
 actual=json.loads((HERE/'data.json').read_text());expected=compute();assert actual==expected
 report={'status':'COMPLETE_MIDDLE10_FIRST_CODE11520_TO64_AND_TEN_ACTUAL_ORBITS_PASS','data_sha256':DATA_SHA,'source_sha256':sha(Path(__file__)),
  'complete_source_multisets':11520,'exclusions':actual['exclusion_histogram'],'surviving_first_codes':64,'actual_stabilizer':16,
  'actual_orbits':10,'orbit_representatives':[r['representative'] for r in actual['orbits']],'orbit_sizes':[len(r['cases']) for r in actual['orbits']],
  'whole_term_transports':64,'actual_FLAG_normalizations':21,'actual_aut_cells':actual['actual_aut_cells_checked'],
  'full_opposite_covector_coupling_checks':actual['full_opposite_covector_coupling_checks'],
  'generic_free_factor_query_hashes':64,'all_full_opposite_coordinates_free':True,'query_negative_claim':False,
  'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
