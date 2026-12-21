"""Static complete FLAG-six line-domain trees for78 additional SEM13 profiles."""
from pathlib import Path
from itertools import product
from functools import lru_cache
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REPRESENTATIVES=[10,11,13,27,29,35,46]


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


@lru_cache(maxsize=1)
def load():
 d=json.loads((HERE/'data.json').read_text())
 assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 source=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_near_subcover18/verify.py'
 spec=importlib.util.spec_from_file_location('frozen_binary_near_domains',source)
 N=importlib.util.module_from_spec(spec);spec.loader.exec_module(N)
 _,F,D,P,A=N.load()
 return d,N,F,D,P,A


def geometry():
 d,N,F,D,P,A=load();geo=N.geometry()
 lookup={tuple(f):i for i,f in enumerate(D['selected_profiles309'])};maps=[]
 for record in N.load()[0]['actual_automorphisms12']:
  wi=record['W_images_local']
  maps.append([lookup[tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in first))]for first in D['selected_profiles309']])
 assert d['representative_profiles']==REPRESENTATIVES
 members=[]
 for r in d['profile_transports78']:
  j,rep,aut=r['profile'],r['representative'],r['automorphism_to_representative']
  assert rep in REPRESENTATIVES and 0<=aut<12 and maps[aut][j]==rep
  members.append(j)
 assert len(members)==len(set(members))==78 and sorted(members)==d['excluded_profiles78']
 previous60=F.load()[0]['excluded_profiles60'];previous24=N.load()[0]['excluded_profiles24']
 assert not(set(members)&(set(previous60)|set(previous24)))
 for ix in REPRESENTATIVES:
  for f in flag_points(ix):
   physical=P.lin(D['W_basis'],f)
   assert not any(A.mul(A.mat(physical),A.mat(physical)))and A.rank(A.rows(physical))==4
   assert 64 in A.radical(physical)
 return dict(geo,additional_FLAG_six_profiles=78,prior_disjoint_profiles=84)


def flag_points(ix):
 d,N,F,D,P,A=load();first=D['selected_profiles309'][ix]
 return [f for f in D['FLAG_locals']if sum(P.dot(q,f)for q in first)==6]


def refine(ix,da,dc,f,la,lc):
 d,N,F,D,P,A=load();assert 0<=la<7 and 0<=lc<7
 ann,reps=N.near_spaces(f)
 aupper=ann|{c^reps[la]for c in ann};cupper=ann|{c^reps[lc]for c in ann}
 aa=list(da);cc=list(dc)
 for t,q in enumerate(D['selected_profiles309'][ix]):
  if P.dot(q,f):aa[t]=F.basis(P.span(aa[t])&aupper);cc[t]=F.basis(P.span(cc[t])&cupper)
 return aa,cc


def build_tree(ix,da,dc,stage):
 d,N,F,D,P,A=load();cert=N.certificate(ix,da,dc)
 if cert is not None:return cert
 flags=flag_points(ix);assert stage<len(flags),('open',ix,stage)
 f=flags[stage]
 return {'split_FLAG_point':f,'children':[build_tree(ix,*refine(ix,da,dc,f,la,lc),stage+1)for la,lc in product(range(7),repeat=2)]}


def check_tree(ix,da,dc,node,stage,counters):
 d,N,F,D,P,A=load()
 if 'split_FLAG_point'in node:
  flags=flag_points(ix);assert stage<len(flags)and node['split_FLAG_point']==flags[stage]
  assert len(node['children'])==49;counters['tree_nodes']+=1;counters['complete_forty_nine_way_splits']+=1
  for child,(la,lc)in zip(node['children'],product(range(7),repeat=2)):
   check_tree(ix,*refine(ix,da,dc,flags[stage],la,lc),child,stage+1,counters)
  return
 assert 'split_point'not in node
 N.check_tree(ix,da,dc,node,0,counters)


def main():
 p=argparse.ArgumentParser();p.add_argument('--generate',action='store_true');args=p.parse_args()
 st=time.monotonic();d,N,F,D,P,A=load();geo=geometry()
 if args.generate:
  assert not(HERE/'certificates.json').exists();records=[]
  for ix in REPRESENTATIVES:
   _,_,ds,_,_=F.system(ix)
   records.append({'profile':ix,'FLAG_six_points':flag_points(ix),'root':build_tree(ix,ds,ds,0)})
   print(json.dumps({'generated_profile':ix,'seconds':time.monotonic()-st}),flush=True)
  (HERE/'certificates.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
 records=json.loads((HERE/'certificates.json').read_text())
 assert args.generate or sha(HERE/'certificates.json')==d['certificates_sha256']
 assert [r['profile']for r in records]==REPRESENTATIVES
 counts=Counter()
 for r in records:
  ix=r['profile'];assert r['FLAG_six_points']==flag_points(ix)
  _,_,ds,_,_=F.system(ix);check_tree(ix,ds,ds,r['root'],0,counts)
 out={'status':'COMPLETE_FLAG_SIX_LINE_TREES78_BALANCED_SEM13_PROFILES_PASS_LEAN_PENDING',
      'geometry':geo,'representative_profiles':REPRESENTATIVES,'additional_profiles_excluded':78,
      'all_disjoint_profiles_excluded':162,'remaining_profiles_open':147,
      'additional_full_frame_cases_excluded':78*168,'counters':dict(counts),
      'all_full_factor_lifts_and_zero_products_retained':True,'exact_affine_preimage_converses':True,
      'uses_existing_FLAG_six_line_theorem':True,'uses_new_global_minimum_six':False,
      'solver_calls':0,'formal_pending':True,'complete_balanced_case_excluded':False,'global_rank_claim':None,
      'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
      'certificates_sha256':sha(HERE/'certificates.json'),'seconds':time.monotonic()-st}
 if not args.generate:(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))


if __name__=='__main__':main()
