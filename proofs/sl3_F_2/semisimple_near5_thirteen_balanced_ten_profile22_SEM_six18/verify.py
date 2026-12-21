"""Complete SEM6 upper-line subcover for the six-profile orbit of profile22."""
from pathlib import Path
from itertools import product
from collections import Counter
from functools import lru_cache
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(n,p):
 s=importlib.util.spec_from_file_location(n,ROOT/p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
@lru_cache(None)
def load():
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 G=module('profile22_rank4six_domains','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/verify.py')
 _,N,F,D,P,A=G.load()
 return d,G,N,F,D,P,A
def geometry():
 d,G,N,F,D,P,A=load();geo=G.geometry();W=D['W_basis'];first=D['selected_profiles309'][22]
 coords={P.lin(W,v):v for v in range(16)};lookup={tuple(f):i for i,f in enumerate(D['selected_profiles309'])}
 maps=[]
 for aut in N.load()[0]['actual_automorphisms12']:
  wi=aut['W_images_local'];assert wi==[coords[P.lin(aut['images'],w)]for w in W]
  maps.append([lookup[tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in f))]for f in D['selected_profiles309']])
 orbit={j for mp in maps for j in range(309)if mp[j]==22}
 supplied=d['profile_transports6'];assert len(supplied)==6 and {r['profile']for r in supplied}==orbit
 for r in supplied:assert r['representative']==22 and 0<=r['automorphism_to_representative']<12 and maps[r['automorphism_to_representative']][r['profile']]==22
 assert sorted(orbit)==d['excluded_profiles6']
 flags=G.flag_points(22)
 points=flags+[v for v in range(1,16)if v not in flags and D['point_floors15'][v-1]==4 and sum(P.dot(q,v)for q in first)==6]
 assert points==d['all_rank4_weight6_point_order']==[2,9,12,13,14]
 for r,v in zip(d['physical_rank4_six_records'],points):
  x=P.lin(W,v);assert A.rank(A.rows(x))==4 and 64 in A.radical(x)
  isflag=not any(A.mul(A.mat(x),A.mat(x)))
  assert r=={'local':v,'physical':x,'FLAG':isflag,'SEM':not isflag,'contraction_rank':4,'selected_weight':6}
  ann,reps=N.near_spaces(v);assert len(ann)==16 and len(reps)==7
  uppers=[ann|{c^a for c in ann}for a in reps]
  assert all(len(up)==32 and all(not P.dot(c,64)for c in up)for up in uppers)
  assert set().union(*uppers)=={c for c in range(256)if not P.dot(c,64)}
 old=d['old_disjoint_profiles192'];assert len(old)==len(set(old))==192 and not set(old)&orbit
 return dict(geo,additional_profile22_SEM6_profiles=6,old_disjoint_profiles=192,combined_profiles=198,remaining_profiles=111)
def check(da,dc,node,stage,counters):
 d,G,N,F,D,P,A=load();points=d['all_rank4_weight6_point_order']
 if'split_rank4_six_point'in node:
  assert stage<len(points)and node['split_rank4_six_point']==points[stage]and len(node['children'])==49
  counters['tree_nodes']+=1;counters['complete_forty_nine_way_splits']+=1
  for child,(la,lc)in zip(node['children'],product(range(7),repeat=2)):
   check(*G.refine(22,da,dc,points[stage],la,lc),child,stage+1,counters)
  return
 assert node['leaf']in('LINEAR_TARGET','MINOR_CONSTANT_ONE')and'split_point'not in node
 N.check_tree(22,da,dc,node,0,counters)
def main():
 st=time.monotonic();d,G,N,F,D,P,A=load();keep={n:sha(HERE/n)for n in ['data.json','certificates.json']}
 assert sha(HERE/'certificates.json')==d['certificates_sha256'];geo=geometry()
 cert=json.loads((HERE/'certificates.json').read_text());assert cert['profile']==22 and cert['all_rank4_weight6_point_order']==d['all_rank4_weight6_point_order']
 _,_,ds,_,_=F.system(22);counts=Counter();check(ds,ds,cert['root'],0,counts)
 assert counts=={'tree_nodes':1471,'complete_forty_nine_way_splits':30,'MINOR_CONSTANT_ONE':1441}
 for p,h in keep.items():assert sha(HERE/p)==h
 out={'status':'PROFILE22_SIX_BALANCED_SEM13_PROFILES_STATIC_SEM6_SUBCOVER_PASS_LEAN_PENDING','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'certificates_sha256':sha(HERE/'certificates.json'),'geometry':geo,'additional_profiles_excluded':6,'exact_profile_orbit':d['excluded_profiles6'],'counters':dict(counts),'uses_analytic_SEM12_exclusion_for_universal_SEM_live13':True,'retains_all_full_factor_lifts_zeros_repeats':True,'all_outside_frames_covered_without_fixing_frame':168,'uses_H63_or_full_output_or_inside9':False,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
