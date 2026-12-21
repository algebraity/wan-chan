"""Static SEM-six line covers with explicit analytic SEM12-closure dependency."""
from pathlib import Path
from itertools import product
from functools import lru_cache
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
REPRESENTATIVES=[12,18,19,33,146,151]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,ROOT/path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
@lru_cache(maxsize=1)
def load():
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 K=module('SEM_six_full_output','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_full_output_subcover18/verify.py')
 _,G,N,F,D,P,A,Q=K.load()
 SM=module('SEM_six_analytic_master','proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py')
 assert SM.compute()==json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json').read_text())
 return d,K,G,N,F,D,P,A

def geometry():
 d,K,G,N,F,D,P,A=load();geo=K.geometry();lookup={tuple(f):i for i,f in enumerate(D['selected_profiles309'])};maps=[]
 for a in N.load()[0]['actual_automorphisms12']:
  wi=a['W_images_local'];maps.append([lookup[tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in first))]for first in D['selected_profiles309']])
 assert d['representative_profiles']==REPRESENTATIVES;members=[]
 for r in d['profile_transports63']:
  j,rep,aut=r['profile'],r['representative'],r['automorphism_to_representative']
  assert rep in REPRESENTATIVES and 0<=aut<12 and maps[aut][j]==rep;members.append(j)
 assert len(members)==len(set(members))==63 and sorted(members)==d['excluded_profiles63']
 old=set(F.load()[0]['excluded_profiles60'])|set(N.load()[0]['excluded_profiles24'])|set(G.load()[0]['excluded_profiles78'])|set(K.load()[0]['excluded_profiles30'])
 assert len(old)==192 and not(old&set(members))
 for ix in REPRESENTATIVES:
  first=D['selected_profiles309'][ix]
  for f in d['SEM_six_point_orders'][str(ix)]:
   v=P.lin(D['W_basis'],f)
   assert f not in D['FLAG_locals']and sum(P.dot(q,f)for q in first)==6
   assert A.mul(A.mat(v),A.mat(v))==A.mat(v)and A.rank(A.rows(v))==4 and 64 in A.radical(v)
 return dict(geo,new_SEM_six_profiles=63,prior_disjoint_profiles=192,uses_analytic_SEM12_closure=True)

def try_full(ix,da,dc):
 d,K,G,N,F,D,P,A=load()
 try:return K.full_certificate(ix,0,da,dc)
 except AssertionError as error:
  assert error.args and isinstance(error.args[0],tuple)and error.args[0][0]=='unresolved full output',error
  return None

def build_tree(ix,da,dc,stage):
 d,K,G,N,F,D,P,A=load();cert=N.certificate(ix,da,dc)
 if cert is not None:return cert
 full=try_full(ix,da,dc)
 if full is not None:return {'leaf':'FRAME_INDEPENDENT_FULL_OUTPUT','certificate':full}
 points=d['SEM_six_point_orders'][str(ix)];assert stage<len(points),('open',ix,stage)
 f=points[stage]
 return {'split_SEM_point':f,'children':[build_tree(ix,*G.refine(ix,da,dc,f,la,lc),stage+1)for la,lc in product(range(7),repeat=2)]}

def check_tree(ix,da,dc,node,stage,counters):
 d,K,G,N,F,D,P,A=load()
 if 'split_SEM_point'in node:
  points=d['SEM_six_point_orders'][str(ix)];assert stage<len(points)and node['split_SEM_point']==points[stage]and len(node['children'])==49
  counters['tree_nodes']+=1;counters['complete_SEM_forty_nine_way_splits']+=1
  for child,(la,lc)in zip(node['children'],product(range(7),repeat=2)):
   check_tree(ix,*G.refine(ix,da,dc,points[stage],la,lc),child,stage+1,counters)
  return
 if node['leaf']=='FRAME_INDEPENDENT_FULL_OUTPUT':
  counters['tree_nodes']+=1;counters['full_output_terminal_domains']+=1
  K.check_full(ix,0,da,dc,node['certificate'],counters);return
 assert 'split_point'not in node and 'split_FLAG_point'not in node
 N.check_tree(ix,da,dc,node,0,counters)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--generate',action='store_true');args=ap.parse_args()
 st=time.monotonic();d,K,G,N,F,D,P,A=load();geo=geometry()
 if args.generate:
  assert not(HERE/'certificates.json').exists();records=[]
  for ix in REPRESENTATIVES:
   _,_,ds,_,_=F.system(ix);records.append({'profile':ix,'root':build_tree(ix,ds,ds,0)})
   print(json.dumps({'generated_profile':ix,'seconds':time.monotonic()-st}),flush=True)
  (HERE/'certificates.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
 assert args.generate or sha(HERE/'certificates.json')==d['certificates_sha256']
 records=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in records]==REPRESENTATIVES;counters=Counter()
 for r in records:
  _,_,ds,_,_=F.system(r['profile']);check_tree(r['profile'],ds,ds,r['root'],0,counters)
 out={'status':'STATIC_SEM_SIX_SUBCOVER63_BALANCED_PROFILES_PASS_LEAN_PENDING','geometry':geo,
      'additional_profiles_excluded':63,'representative_profiles':REPRESENTATIVES,'counters':dict(counters),
      'all_full_outside_frames_retained':168,'uses_analytic_SEM12_master':True,
      'SEM12_master_depends_on_SEM13':False,'full_lifts_zero_products_repeats_retained':True,
      'exact_affine_preimage_converses':True,'solver_calls':0,'formal_pending':True,
      'complete_balanced_case_excluded':False,'global_rank_claim':None,'data_sha256':sha(HERE/'data.json'),
      'verifier_sha256':sha(Path(__file__)),'certificates_sha256':sha(HERE/'certificates.json'),'seconds':time.monotonic()-st}
 if not args.generate:(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
