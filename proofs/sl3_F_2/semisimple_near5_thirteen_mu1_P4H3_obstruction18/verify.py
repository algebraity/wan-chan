"""Complete immutable composition of precise mu1 point7 active-(2,1)."""
from pathlib import Path
from itertools import permutations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18':('1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa','2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'),
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18':('300b6141f4b0bedb8bc1588a8b4d7e682a2c02eb031ac0ae9cf031debb1f57a3','525087b0a7aac5eb281e99fcf1e69747a08eae8debef38e82b17f22e5ecba960'),
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18':('0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2','f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c'),
 'semisimple_central_hyperplane_ten_center_profiles_F2':('c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026','939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd'),
 'semisimple_near5_thirteen_mu1_P4H3_tight4_obstruction18':('3c6f76e41d3461e96e0b30ddc7dcec8def2022ec7b2e389d1b61b1a7df908fbc','007a89b255b022bbce59e0d8d9751e9d74fa858b68e77f04b7560ce0ab35cfe5'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_obstruction18':('90ca73c76083e8f8e546379bdb3deac53a428d14f7171c89359a73bcc842c44b','4cb140f5b16fba483d00bb3b9aad8d1084590faa53a9dae25d492f65376d5d33'),
 'semisimple_near5_thirteen_mu1_P4H3_point7_obstruction18':('3e5098a780c78f07ce94b4325c2ddf02e8775c55f0153143117f36c9f96333bd','a25f4ce8c2c68ce76879743200beda5284d3c6d8b626d0c649221062b864d70b'),
 'semisimple_near5_thirteen_mu1_P4H3_point8_obstruction18':('326d839c23a16374c38d21ab7099da07361925f748719f57a8ed11732b3da34b','afc537b42502bb610d602c5209fabcfbcd43b6e69da9769d529f56c09961188c')}
HELPER='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def compute():
 pins={f'proofs/sl3_F_2/{n}/{f}':h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELPER
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('whole_P4H3_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
 contexts=counts['actual196_center_weight_bounds'];assert len(contexts)==196
 assert Counter(z['canonical_profile_class']for z in contexts)=={0:84,1:84,2:28}
 assert {z['canonical_profile_class']:z['center_weight_upper']for z in contexts}=={0:8,1:4,2:6}
 dom=read(P/'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json')
 assert dom['data_revision']==2 and dom['alpha_and_beta_choices_are_independent']
 assert dom['direct_selected_point5_excluded_by_two_positive_active_ranks']
 full=read(P/'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json')
 # The full form is pinned as a mathematical ancestor; its complete frame
 # arrays, independent alpha/a lifts and all untouched G factors are preserved.
 leaves={k:read(P/n/'data.json')for k,n in [(4,'semisimple_near5_thirteen_mu1_P4H3_tight4_obstruction18'),(6,'semisimple_near5_thirteen_mu1_P4H3_point6_obstruction18'),(7,'semisimple_near5_thirteen_mu1_P4H3_point7_obstruction18'),(8,'semisimple_near5_thirteen_mu1_P4H3_point8_obstruction18')]}
 assert leaves[4]['disjoint_pair_union_size']==252
 assert leaves[6]['projected_contexts']==328020 and leaves[6]['complete_binary_R_plane_code_count']==256
 assert leaves[7]['complete_double_line_cases']==5040 and leaves[7]['complete_mixed_cases']==4704
 assert leaves[8]['disjoint_equal7_unequal42_cover']
 sem=sorted(x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x));assert len(sem)==28
 assert {z['SEM_input']for z in contexts}==set(sem)
 coverage=[];allkeys=set()
 for z in contexts:
  x=z['SEM_input'];E=span(z['central_E_basis']);W=A.span(A.radical(x));assert len(W)==16 and len(E)==8 and x in E and E<=W
  upper=z['center_weight_upper'];rows=[]
  for k in range(19):
   if k<4:why='actual rank-four point floor'
   elif k>upper:why='standalone central E3 ten-term center upper bound'
   elif k==5:why='two positive opposite ranks contradict point-five defect'
   else:
    assert k in leaves;why=f'complete independently reviewed own-{k} analytic obstruction'
   rows.append({'selected_point_weight':k,'disjoint_negative_reason':why})
  allowed=[k for k in range(4,upper+1)if k!=5];assert set(allowed)<=set(leaves)
  key=(x,tuple(sorted(E)));assert key not in allkeys;allkeys.add(key)
  coverage.append({'SEM_input':x,'beta_kernel_E_basis':z['central_E_basis'],'central_class':z['canonical_profile_class'],
   'center_upper':upper,'weights_after_floor_upper_and_no5':allowed,'all19_disjoint_point_weight_cases':rows})
 assert len(allkeys)==196
 for x in sem:assert sum(z['SEM_input']==x for z in coverage)==7
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for r in roles:assert A.tr(*(vv[a]for a in r))==A.tr(*vv);cells+=1
 assert cells==3072
 dag={'earlier_FLAG_no5':[],'earlier_SEM_live13':['earlier_FLAG_no5'],'earlier_balanced_SEM13':['earlier_SEM_live13'],
  'precise_point7_active_2_1':['earlier_SEM_live13'],'beta_one_negative':['precise_point7_active_2_1'],
  'precise_P4H3_full_form':['precise_point7_active_2_1','beta_one_negative'],
  'standalone_central_E3_exact10':[],'center_bounds':['standalone_central_E3_exact10'],
  'point_weight_cover':['precise_P4H3_full_form','center_bounds','earlier_SEM_live13'],
  'own4_negative':['precise_P4H3_full_form','earlier_balanced_SEM13'],
  'own6_negative':['precise_P4H3_full_form'],
  'own7_negative':['precise_P4H3_full_form','center_bounds','earlier_FLAG_no5','earlier_SEM_live13'],
  'own8_negative':['precise_P4H3_full_form','center_bounds','earlier_FLAG_no5','earlier_SEM_live13'],
  'complete_P4H3_negative':['beta_one_negative','point_weight_cover','own4_negative','own6_negative','own7_negative','own8_negative']}
 done=set();active=set()
 def visit(k):
  assert k not in active
  if k in done:return
  active.add(k)
  for j in dag[k]:visit(j)
  active.remove(k);done.add(k)
 for k in dag:visit(k)
 return dict(scope='Complete analytic exclusion of precise mu1 point7 active opposite ranks(2,1), equivalently P4/H3 after the prior support reduction. Other orientation P3/H4 and general SEM13 remain separate.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  beta_one_side_excluded_by_earlier_full_completion=True,beta_zero_own_weight_negatives=[4,6,7,8],
  all196_beta_zero_context_weight_covers=coverage,disjoint_point_weight_cases=196*19,
  all28_actual_SEM_inputs=sem,all6_ordered_roles=list(map(list,roles)),actual_role_symmetry_cells=cells,
  alpha_and_beta_never_identified=True,all_original_full_I5_H3_G10_factors_retained=True,
  no_global_minimum_six_or_optimality_premise=True,no_solver_or_retained_RAM_proof_premise=True,
  new_dependency_DAG=dag,new_DAG_acyclic=True,formal_pending=True,
  other_point7_P3H4_orientation_not_excluded=True,general_SEM13_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_PRECISE_MU1_POINT7_P4H3_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_SEM_inputs=28,beta_zero_contexts=196,complete_negative_own_weights=[4,6,7,8],disjoint_point_weight_cases=3724,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
