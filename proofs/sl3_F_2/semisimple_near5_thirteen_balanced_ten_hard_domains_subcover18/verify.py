"""Static complete domain DAGs for eighteen additional balanced SEM13 profiles."""
from pathlib import Path
from itertools import product
from functools import lru_cache
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
REPRESENTATIVES=[21,161,168,187]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,ROOT/path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
@lru_cache(maxsize=1)
def load():
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 C=module('hard_domain_generic_DAG','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_odd_subcover18/verify.py')
 H=module('hard_domain_all512','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_hard_domains_subcover18/full512.py')
 G,N,F,D,P,A,V=C.context()
 SM=module('hard_domain_SEM_master','proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py')
 assert SM.compute()==json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json').read_text())
 return d,C,H,G,N,F,D,P,A,V

def geometry():
 d,C,H,G,N,F,D,P,A,V=load();geo=V.geometry();lookup={tuple(f):i for i,f in enumerate(D['selected_profiles309'])}
 maps=[]
 for a in N.load()[0]['actual_automorphisms12']:
  wi=a['W_images_local'];maps.append([lookup[tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in first))]for first in D['selected_profiles309']])
 assert d['representative_profiles']==REPRESENTATIVES;members=[]
 for r in d['profile_transports18']:
  j,rep,aut=r['profile'],r['representative'],r['automorphism_to_representative']
  assert rep in REPRESENTATIVES and 0<=aut<12 and maps[aut][j]==rep;members.append(j)
 assert len(members)==len(set(members))==18 and sorted(members)==d['excluded_profiles18']
 assert Counter(r['representative']for r in d['profile_transports18'])=={21:6,161:6,168:3,187:3}
 old=set(F.load()[0]['excluded_profiles60'])|set(N.load()[0]['excluded_profiles24'])|set(G.load()[0]['excluded_profiles78'])|set(V.load()[0]['excluded_profiles30'])
 old|=set(json.loads((ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18/data.json').read_text())['excluded_profiles63'])
 old|=set(json.loads((ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_profile22_SEM_six18/data.json').read_text())['excluded_profiles6'])
 assert len(old)==261 and not(old&set(members))
 for ix in REPRESENTATIVES:
  assert P.xor(D['selected_profiles309'][ix])==0
  assert sum(P.dot(q,4)for q in D['selected_profiles309'][ix])==10
  for kind,f in C.constraints_for(ix):
   assert kind=='RANK4_SIX'
   y=P.lin(D['W_basis'],f);rad=A.radical(y);assert 64 in rad
   if kind!='NEAR_REGULAR':
    mm=A.mat(y);assert A.rank(A.rows(y))==4
    assert (not any(A.mul(mm,mm)))if f in D['FLAG_locals']else A.mul(mm,mm)==mm
   C.spaces(f)
 return dict(geo,additional_hard_profiles=18,prior_disjoint_profiles=261,all_full_outside_frames=168)

def extra_leaf(profile,da,dc,node,counters):
 d,C,H,G,N,F,D,P,A,V=load();assert node['leaf']=='FULL512_ALL_FRAMES'
 assert len(node['frames'])==168;counters['full512_terminal_domains']+=1
 for frame,cert in enumerate(node['frames']):H.check(profile,frame,da,dc,cert,counters)
 return True

def main():
 started=time.monotonic();d,C,H,G,N,F,D,P,A,V=load();assert sha(HERE/'certificates.json')==d['certificates_sha256'];geo=geometry()
 records=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in records]==REPRESENTATIVES
 counts=Counter();by_profile=[]
 for r in records:
  ix=r['profile'];local=Counter();C.check_dag(ix,*C.initial_domains(ix),r['constraints'],r['nodes'],r['root'],local,extra_leaf_checker=extra_leaf)
  counts.update(local);by_profile.append({'profile':ix,'counters':dict(local)})
  print(json.dumps({'checked_profile':ix,'nodes':len(r['nodes']),'seconds':time.monotonic()-started}),flush=True)
 out={'status':'COMPLETE_HARD18_BALANCED_SEM13_DOMAIN_SUBCOVER_PASS_LEAN_PENDING',
      'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'certificates_sha256':sha(HERE/'certificates.json'),
      'geometry':geo,'additional_profiles_excluded':18,'representative_profiles':REPRESENTATIVES,
      'counters':dict(counts),'by_profile':by_profile,'complete_choice_maps_and_exact_DAG_contexts':True,
      'all_full_lifts_zero_products_repeats_retained':True,'all168_outside_frames_covered':True,
      'SEM13_FLAG14_analytic_live_floors_and_REGinside9_explicit':True,
      'ordinary_field':'F2','solver_calls':0,'formal_pending':True,'whole_balanced_case_or_global_rank_claim':False,'seconds':time.monotonic()-started}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
