"""Support-pair cover and complete binary unital two-dimensional kernels."""
from pathlib import Path
from itertools import product,combinations
import json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];DATA='e89d273485d171a2f3389c311ba0a640c6fbe7ccf116fe62508db3d52f2bf914'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in s}
 return s
def compute():
 patterns=[]
 for a,c in product(range(4,7),repeat=2):
  if 4 in(a,c):
   assert a+c>6;kind='TIGHT4_DISJOINT_SUPPORT_IMPOSSIBLE'
  elif (a,c)==(6,6):kind='BOTH6_UNITAL_KERNEL_ZERO'
  else:kind='FIVE_TRIGGER_OLD_RANKONE_LEMMA'
  patterns.append({'A_point_weight':a,'C_point_weight':c,'kind':kind})
 kernels={tuple(sorted(span([a,b]))) for a,b in combinations(range(1,64),2) if len(span([a,b]))==4 and 63 in span([a,b])}
 records=[];checks=0
 for p in range(1,32):
  K=span([63,p]);assert len(K)==4
  products=[]
  for a,c in product(sorted(K),repeat=2):
   assert a&c in K;products.append([a,c,a&c]);checks+=1
  records.append({'basis6':[63,p],'kernel6':sorted(K),'all16_coordinate_product_identities':products})
 assert {tuple(r['kernel6']) for r in records}==kernels and len(kernels)==31 and checks==496
 deps={}
 for name,pin in [('semisimple_near5_outside_double_restriction18/data.json','35be5648e66f3b8a7e049b432c697d1c09cb2931bbeb752eec9964b6fa12ac08'),
  ('semisimple_near5_outside_double_restriction18/verify.py','6641048a0fd79fcd6bef02c9b86ee99ddb6da23c0ae4c93b72ea8017ad41a8b1'),
  ('minimal_restriction_live18/data.json','d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482')]:
  p=HERE.parent/name;assert sha(p)==pin;deps[str(p.relative_to(ROOT))]=pin
 return {'scope':'AnyselectedSEMminimal12inlengthatmost18hasoutsideblockrankatmost1; noexclusion',
  'selected_W_live':12,'term_limit':18,'outside_slots_after_zero_padding':6,'matrix_slice_rank':4,
  'all9_point_weight_pair_tests':patterns,'all31_unital_binary_kernel_planes':records,
  'coordinate_product_identities':checks,'outside_rank_upper':1,'both_opposite_point_weights6_forces_outside_zero':True,
  'dependencies':deps,'uses_F2_coordinate_idempotence':True,'extension_field_claim':False,
  'near5_premise_used':False,'new_noFLAG5_or_allFLAGlive14_used':False,'global_min6_used':False,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;assert compute()==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM_MINIMAL12_UNIVERSAL_OUTSIDE_RANKONE_DATA_PASS','data_sha256':DATA,'verifier_sha256':sha(Path(__file__)),
  'point_weight_pair_cases':9,'remaining_weight_pairs':[[5,5],[5,6],[6,5],[6,6]],'unital_binary_kernel_planes':31,
  'coordinate_product_identities':496,'outside_block_rank_upper':1,'both6_outside_block_zero':True,
  'uses_F2_coordinate_idempotence':True,'near5_premise_used':False,'new_noFLAG5_or_allFLAGlive14_used':False,
  'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
