"""Necessary first-factor profiles of ten-term central-space algorithms."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('literal_center_ten_actual',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def compositions(n,bounds,prefix=()):
 if len(bounds)==1:
  if n<=bounds[0]:yield prefix+(n,)
  return
 for k in range(min(n,bounds[0])+1):yield from compositions(n-k,bounds[1:],prefix+(k,))
def compute():
 deps={str(ACT.relative_to(R)):APIN}
 exact=P/'semisimple_central_hyperplane_exact10_F2';lower=P/'semisimple_central_hyperplane_lower10_F2';pen=P/'pencil_capacity18'
 for p,h in [(exact/'data.json','a921c4ad9243cc4a7b6c8d4102795b589ab4d6e3e6b0dd677a2fe8985ce5e314'),
             (exact/'verify.py','bd950e5ecd945f9eeafb9d12e98e02b66fa09b9e0d78a913e2ff254ea933f984'),
             (lower/'data.json','fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47'),
             (lower/'verify.py','c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d'),
             (pen/'data.json','478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788')]:
  assert sha(p)==h,(str(p),sha(p));deps[str(p.relative_to(R))]=h
 # The pencil catalogue records source pins; it has no single verify.py.
 pc=json.loads((pen/'data.json').read_text())
 for rel,h in pc['source_sha256'].items():
  q=R/rel;assert sha(q)==h;deps[rel]=h
 pencils={tuple(r['points']):r['rank']for r in pc['pencils']}
 old=json.loads((exact/'data.json').read_text());seeds=old['canonical_algorithms3'];canonical=[]
 for seed in seeds:
  E=seed['E'];x=64;center=next(t for t in range(1,8)if A.lin(E,t)==x)
  point=[rank(A.rows(A.lin(E,t)))for t in range(1,8)]
  pencil=[pencils[tuple(sorted(A.lin(E,t)for t in range(1,8)if not A.dot(q,t)))]for q in range(1,8)]
  bounds=[10-v for v in pencil];profiles=[]
  for ns in compositions(10,bounds):
   weights=[sum(n for q,n in enumerate(ns,1)if A.dot(q,t))for t in range(1,8)]
   if all(a>=b for a,b in zip(weights,point)):
    profiles.append({'first_counts_q1_to7':list(ns),'all7_point_weights':weights,'center_weight':weights[center-1]})
  census=Counter(r['center_weight']for r in profiles)
  canonical.append({'E_basis':E,'center_coordinate':center,'point_rank_floors':point,'pencil_rank_floors_by_normal':pencil,
   'all_necessary_ten_term_first_profiles':profiles,'center_weight_census':[{'weight':k,'profiles':v}for k,v in sorted(census.items())],
   'center_weight_upper':max(census),'profile_count':len(profiles)})
 assert [r['profile_count']for r in canonical]==[281,6,21]
 assert [r['center_weight_upper']for r in canonical]==[8,4,6]
 records=[];census=Counter()
 for r in old['all196_exact_local_rank10_algorithms']:
  E,x,k=r['central_E_basis'],r['SEM_input'],r['seed'];c=canonical[k];assert A.lin(E,c['center_coordinate'])==x
  pts=[rank(A.rows(A.lin(E,t)))for t in range(1,8)]
  pls=[pencils[tuple(sorted(A.lin(E,t)for t in range(1,8)if not A.dot(q,t)))]for q in range(1,8)]
  assert pts==c['point_rank_floors']and pls==c['pencil_rank_floors_by_normal']
  terms=r['ordinary_terms'];ns=[sum(f==q for f,a,b in terms)for q in range(1,8)]
  assert ns in [z['first_counts_q1_to7']for z in c['all_necessary_ten_term_first_profiles']]
  records.append({'SEM_input':x,'central_E_basis':E,'canonical_profile_class':k,'center_coordinate':c['center_coordinate'],
   'center_weight_upper':c['center_weight_upper'],'local_length_at_center_weight5_at_least':11 if k==1 else 10})
  census[c['center_weight_upper']]+=1
 assert census=={8:84,4:84,6:28}
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k];assert all(A.tr(*[v[z]for z in p])==A.tr(*v)for p in permutations(range(3)))
 return {'scope':'Necessary first-factor profiles for ordinary ten-term central SEM E3 restrictions; common-H beta0 G10 support corollary.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'canonical_profile_classes3':canonical,
  'actual196_center_weight_bounds':records,'center_upper_census':[{'upper':u,'spaces':n}for u,n in sorted(census.items())],
  'all_three_selected_modes':True,'all_full_opposite_factors_zero_products_and_repeats_covered':True,
  'profile_constraints_are_necessary_not_sufficient':True,'center_conditioned_local_lower11_spaces':84,
  'common_H_beta_zero_I5_H3_G10_selected_point_upper_by_class':[8,4,6],
  'common_H_beta_zero_center_count_equals_full_selected_point':True,'solver_calls':0,'formal_pending':True,
  'global_rank_claim':None,'global_certified_interval':[18,19],'extension_field_claim':False}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');args=p.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ALL196_TEN_TERM_CENTER_PROFILE_BOUNDS_PASS_LEAN_PENDING','data_sha256':sha(H/'data.json'),
  'verifier_sha256':sha(H/'verify.py'),'canonical_profiles':[281,6,21],'actual_spaces':196,'center_upper_census':d['center_upper_census'],
  'conditioned_lower11_spaces':84,'solver_calls':0,'global_rank_claim':None,'formal_pending':True,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
