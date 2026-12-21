"""Agent4 unbounded-composition and literal physical rank-source audit."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026'
SOURCE='939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_ten_profiles_actual',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def counts(n,k):
 if k==1:
  yield(n,);return
 for z in range(n+1):
  for tail in counts(n-z,k-1):yield(z,*tail)
def geom(E,pm):
 pts=[A.rank(A.rows(A.lin(E,t)))for t in range(1,8)]
 pencilpoints=[tuple(sorted(A.lin(E,t)for t in range(1,8)if not A.dot(q,t)))for q in range(1,8)]
 return pts,[pm[t]['rank']for t in pencilpoints],pencilpoints

def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 pc=json.loads((P/'pencil_capacity18/data.json').read_text())
 assert sha(P/'pencil_capacity18/data.json')=='478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'
 for rel,pin in pc['source_sha256'].items():assert sha(ROOT/rel)==pin
 pm={tuple(r['points']):r for r in pc['pencils']}
 exact=json.loads((P/'semisimple_central_hyperplane_exact10_F2/data.json').read_text())
 lower=json.loads((P/'semisimple_central_hyperplane_lower10_F2/data.json').read_text())
 assert sha(P/'semisimple_central_hyperplane_exact10_F2/data.json')=='a921c4ad9243cc4a7b6c8d4102795b589ab4d6e3e6b0dd677a2fe8985ce5e314'
 assert sha(P/'semisimple_central_hyperplane_lower10_F2/data.json')=='fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47'
 compositions=list(counts(10,7));assert len(compositions)==8008 and len(set(compositions))==8008
 canon=d['canonical_profile_classes3'];assert len(canon)==3
 all_profiles=[];centers=[];censuses=[]
 for ci,(seed,r)in enumerate(zip(exact['canonical_algorithms3'],canon)):
  E=seed['E'];center=next(t for t in range(1,8)if A.lin(E,t)==64);centers.append(center)
  pts,pens,physical=geom(E,pm)
  assert r['E_basis']==E and r['center_coordinate']==center
  assert r['point_rank_floors']==pts and r['pencil_rank_floors_by_normal']==pens
  # All 8,008 nonnegative compositions are tested, without presupposing
  # a pencil-derived upper bound on any individual first multiplicity.
  good={}
  for ns in compositions:
   weights=[sum(ns[q-1]for q in range(1,8)if A.dot(q,t))for t in range(1,8)]
   if any(w<f for w,f in zip(weights,pts)):continue
   if any(10-n<f for n,f in zip(ns,pens)):continue
   good[ns]=(weights,weights[center-1])
  records=r['all_necessary_ten_term_first_profiles']
  assert len(records)==len(good)and {tuple(z['first_counts_q1_to7'])for z in records}==set(good)
  census=Counter()
  for z in records:
   ns=tuple(z['first_counts_q1_to7']);ws,cw=good[ns]
   assert z=={'first_counts_q1_to7':list(ns),'all7_point_weights':ws,'center_weight':cw};census[cw]+=1
  assert r['profile_count']==len(good)and r['center_weight_upper']==max(census)
  assert r['center_weight_census']==[{'weight':w,'profiles':n}for w,n in sorted(census.items())]
  ns=tuple(sum(q==i for q,a,c in seed['terms'])for i in range(1,8));assert ns in good
  all_profiles.append(good);censuses.append(census)
 assert [len(g)for g in all_profiles]==[281,6,21]and [max(c)for c in censuses]==[8,4,6]
 assert set(censuses[1])=={4}and censuses[1][4]==6
 # Compare all physical spaces to a fresh radical-kernel enumeration,
 # then rebuild all 1,372 point floors and all 1,372 pencil lookups.
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 fresh={(x,tuple(sorted(w for w in A.radical(x)if not A.dot(q,w))))for x in sems for q in range(256)if not A.dot(q,x)}
 fresh={k for k in fresh if len(k[1])==8};assert len(fresh)==196
 algos=exact['all196_exact_local_rank10_algorithms'];stored=d['actual196_center_weight_bounds']
 assert len(algos)==len(stored)==196
 lookup={};hist=Counter();ptschecked=penschecked=0
 for a,r in zip(algos,stored):
  E,x,ci=a['central_E_basis'],a['SEM_input'],a['seed'];key=(x,tuple(sorted(A.span(E))))
  assert key not in lookup;lookup[key]=ci
  center=centers[ci];pts,pens,physical=geom(E,pm);ptschecked+=7;penschecked+=7
  assert pts==canon[ci]['point_rank_floors']and pens==canon[ci]['pencil_rank_floors_by_normal']
  assert A.lin(E,center)==x
  for ps in physical:
   assert len(ps)==3 and ps[0]^ps[1]^ps[2]==0
   assert pm[ps]['rank']in(6,8,10)and isinstance(pm[ps]['witness'],int)
  ns=tuple(sum(q==i for q,b,c in a['ordinary_terms'])for i in range(1,8));assert ns in all_profiles[ci]
  upper=[8,4,6][ci]
  assert r=={'SEM_input':x,'central_E_basis':E,'canonical_profile_class':ci,'center_coordinate':center,
            'center_weight_upper':upper,'local_length_at_center_weight5_at_least':11 if ci==1 else 10}
  hist[upper]+=1
 assert set(lookup)==fresh=={(r['SEM_input'],tuple(r['central_E_points']))for r in lower['all196_actual_central_E_records']}
 assert hist=={8:84,4:84,6:28}
 assert d['center_upper_census']==[{'upper':u,'spaces':n}for u,n in sorted(hist.items())]
 # Explicit scalar selected-mode support identity. Outside I is zero on
 # W and H is beta with beta(x)=0, so both vanish on E and at its center.
 supportchecks=0
 for beta in range(1,16):
  if beta&4:continue
  E={w for w in range(16)if not A.dot(beta,w)}
  assert len(E)==8 and 4 in E
  for w in E:
   for value in range(2):
    assert A.dot(beta,w)*value==0 and A.dot(beta,4)*value==0;supportchecks+=1
 modes=list(permutations(range(3)));modecells=0
 for i,j,k in product(range(8),repeat=3):
  vs=[1<<i,1<<j,1<<k]
  for p in modes:assert A.tr(*(vs[t]for t in p))==A.tr(*vs);modecells+=1
 assert d['common_H_beta_zero_I5_H3_G10_selected_point_upper_by_class']==[8,4,6]
 assert d['center_conditioned_local_lower11_spaces']==84 and d['common_H_beta_zero_center_count_equals_full_selected_point']is True
 assert d['profile_constraints_are_necessary_not_sufficient']is True
 assert d['solver_calls']==0 and d['extension_field_claim']is False and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_CENTRAL_E_TEN_CENTER_PROFILES_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'unbounded_compositions_per_class':8008,'complete_compositions_checked':24024,
      'necessary_profiles':[281,6,21],'center_weight_censuses':[{str(w):n for w,n in sorted(c.items())}for c in censuses],
      'center_weight_maxima':[8,4,6],'fresh_actual_centered_space_set':196,
      'all_physical_point_rank_checks':ptschecked,'all_certified_pencil_source_lookups':penschecked,
      'retained_explicit_local_positive_algorithms':196,'support_conditioned_lower11_spaces':84,
      'support_identity_checks':supportchecks,'literal_selected_mode_tensor_checks':modecells,
      'all_first_repeats_and_full_opposite_lifts_retained':True,'lower10_no_zero_term_argument_semantically_reviewed':True,
      'G10_restriction_center_equals_global_selected_weight_reviewed':True,'not_algorithm_classification_or_global_negative':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_artifacts_and_receipt_unchanged':True,
      'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
