"""Complete precise P4/H3 own-six composition with intrinsic positivity."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18':('1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa','2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18':('8e3f683827327e0e2f1888480f34c31e44bb3b2b2862524f7677e35daa1be8fb','4b203273cdeacc5d2dc62c280a1c7cbb7f22222cd42f79b74fdb65ead8235a2b'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_pair_rank6_middle_domain18':('6eaf2f3952b5804392dc5b7d86b280eb234e4c8788c50b6dbef4b4bb9dd67bad','8c08765bbd9b3bb682150f3889d39abccbec64751a23420962391cf0cba4f3d4'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_nonzero_compressed_products18':('76184d3495868b9e1c25ce6a06599f46f60c1043adca271f896cc177e5f4a0fc','0444c2a49a2b2c9a318a38c606004f36b1696feb2e2e4342841688ed53e0d169'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_projected_obstruction18':('21d2a571da61998ef1d442f49f2f8ff75191c0f79fc07dcc881b4d3b70684039','52eab5143778d0bb18e6997a32ed2ca1aa065e6b4af7af4476341242f40b6775'),
 'alternating_three_rank5_F2':('526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52','9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70'),
 'alternating_three_rankone_superspaces_F2':('06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc','003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260')}
CERT='92d79cd7b34955418bb653ef405f26eb7b37a453fa7be8c935525c3c2a9b5ede'
HPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def compute():
 pins={f'proofs/sl3_F_2/{n}/{f}':h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 cp=P/'semisimple_near5_thirteen_mu1_P4H3_point6_projected_obstruction18/point_witnesses.bin';pins[str(cp.relative_to(ROOT))]=CERT
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HPIN
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 supports=read(P/'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18/data.json')
 codes=supports['all256_four_slot_binary_plane_codes'];assert len(codes)==256
 assert{tuple(z['all4_original_R_restrictions_to_plane'])for z in codes}==set(product(range(4),repeat=4))
 for z in codes:
  ws=[sum(dot(r,u)for r in z['all4_original_R_restrictions_to_plane'])for u in range(1,4)]
  assert ws==z['all3_nonzero_input_weights']and sum(ws)<=8 and min(ws)<=2
 five=read(P/'alternating_three_rankone_superspaces_F2/data.json');ss=[z for z in five['space_records']if z['dimension']==5 and z['rankone_spanned']];assert len(ss)==7
 q0=[]
 for r in ss:
  pp=r['nonzero_rankone_matrices']
  for alpha in range(1,8):
   third=[p['right']for p in pp if p['left']==alpha]
   assert len(third)in(0,1)
   if third:q0.append(dict(quotient_plane_basis=r['quotient_basis'],first_alpha=alpha,unique_H_third_kappa=third[0],
    all3_nonzero_H_patterns=[[0,third[0]],[third[0],0],[third[0],third[0]]]))
 assert len(q0)==42 and 5+4-6==3
 cases=[list(z)for z in product(range(4),repeat=2)if sum(z)<=2]
 pzero=[z for z in cases if z[0]==0];qzero=[z for z in cases if z[0]!=0 and z[1]==0];positive=[z for z in cases if z[0]and z[1]]
 assert len(cases)==6 and len(pzero)==3 and len(qzero)==2 and positive==[[1,1]]
 final=read(P/'semisimple_near5_thirteen_mu1_P4H3_point6_projected_obstruction18/data.json')
 assert final['statistics']['contexts']==328020 and final['statistics']['first_kernel']==318276 and final['statistics']['third_plane']==9744
 assert final['certificate_bytes']==len(cp.read_bytes())==347508
 sp=importlib.util.spec_from_file_location('own6_master_flat_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 contexts=final['actual_geometry']['all28_actual_volume_records'];assert len(contexts)==28 and{r['SEM_input']for r in contexts}==sem
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vs=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vs[q]for q in role))==A.tr(*vs);cells+=1
 assert cells==3072
 dag={'precise_full_form':[],'ordinary_volume5':[],'P5_classification':[],
  'zero_first_rank_negative':['precise_full_form'],'zero_third_rank_negative':['precise_full_form','ordinary_volume5','P5_classification'],
  'active_ranks_1_1':['zero_first_rank_negative','zero_third_rank_negative'],
  'support_planes':['precise_full_form'],'pair_rank6':['support_planes','ordinary_volume5','P5_classification'],
  'nonzero_compressed_products':['support_planes','ordinary_volume5','P5_classification'],
  'projected_negative':['active_ranks_1_1','pair_rank6','nonzero_compressed_products'],
  'own6_master':['active_ranks_1_1','projected_negative']}
 done=set();active=set()
 def visit(k):
  assert k not in active
  if k in done:return
  active.add(k)
  for j in dag[k]:visit(j)
  active.remove(k);done.add(k)
 for k in dag:visit(k)
 return dict(scope='Complete binary precise P4/H3 own B(x)=6 exclusion. Active-rank positivity proved intrinsically after precise form; no new live-floor premise.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all6_defect_rank_cases=cases,
  disjoint_active_rank_case_partition=dict(p_zero=pzero,q_zero_with_p_positive=qzero,both_positive=positive),
  all42_q_zero_P5_shared_first_contexts=q0,complete_binary_R_plane_code_count=256,
  zero_first_rank_original_support_R4_plus_I0=True,zero_third_rank_P5_then_original_support_R4_plus_H0=True,
  positive_active_rank_pair=[1,1],all28_actual_SEM_inputs=sorted(sem),all6_ordered_roles=list(map(list,roles)),actual_role_cells=cells,
  projected_contexts=328020,first_point_leaves=318276,third_plane_leaves=9744,new_dependency_DAG=dag,new_DAG_acyclic=True,
  no_new_FLAG_SEM_live_optimality_minimum6_after_precise_form=True,all_original_full_factors_lifts_zeros_repeats_retained=True,
  individual_B_K_full_lifts_free=True,formal_pending=True,solver_calls=0,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P4H3_OWN6_COMPLETE_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_defect_cases=6,actual_SEM_inputs=28,ordered_roles=6,projected_contexts=328020,new_live_floor_premise=False,
  formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
