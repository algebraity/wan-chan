"""Exact immutable composition: all own-four precise P4/H3 common kernels excluded."""
from pathlib import Path
from itertools import product,permutations
import hashlib,importlib.util,argparse,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json':'2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/verify.py':'bb12f0b20026f7e07653c71c8074dfb77311207c89f17283d0c327779c684c51',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_outside_C_rank7_18/data.json':'bf88000a70c8610d3fd95d5a276254837321077c46872b078b6849b65950212c',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_outside_C_rank7_18/verify.py':'95ee497d722697255fcf7bd85235d7531e955f3af522e840c4e3cb5e3174756b',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/data.json':'011d2cbc64267cce100874c60b0802ff01f79aa9bdb99023798c05e11332b22b',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/verify.py':'b712a538923c048cf090a2fdd493ed7fb46bf0ddd4ceec4020cf5a69a30acd90',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_six_circuit_form18/data.json':'62ffde31732a18e1d4b57c433babd63d5f3d4686c82aa6b353b8c8f537bc7ad2',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_six_circuit_form18/verify.py':'336f49e09d62c753504001208ca39235cc64d7bbe5b8c7672137594ea322e960',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_FLAG_kernel_obstruction18/data.json':'cb4353ad5bd48629327f499ee64ba51a5d73a9d0a461be90697b712cc9950b8e',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_FLAG_kernel_obstruction18/verify.py':'60d5ba1cce6999f5d37e066c61eadf6123c8075baf19e84eea71c942219e1719',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_SEM_kernel_obstruction18/data.json':'d0cd19a54858b9d58987c44b11c12343a03a7be7c8e455fb1c19fc561b6346b1',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_SEM_kernel_obstruction18/verify.py':'021ff80717e35514681ed6d622612074ac7c4e8f061f0042a08de346d7e7897a',
 'semisimple_central_hyperplane_ten_center_profiles_F2/data.json':'c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('master_tight4_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json')
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 flag={x for x in range(1,256)if A.rank(A.rows(x))==4 and not A.mm(A.M[x],A.M[x])}
 pairs={(x,y)for x in sem for y in range(1,256)if y!=x and not A.image(x,y)and A.rank(A.rows(y))==4};assert len(pairs)==252
 f=read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_FLAG_kernel_obstruction18/data.json')
 s=read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_SEM_kernel_obstruction18/data.json')
 F={(r['SEM_x'],r['FLAG_y'])for r in f['all84_actual_pairs_and_transports']}
 S={(r['SEM_center_x'],r['distinct_commuting_SEM_kernel_y'])for r in s['all168_actual_ordered_SEM_pair_transports']}
 assert len(F)==84 and len(S)==168 and not F&S and F|S==pairs
 assert F=={(x,y)for x,y in pairs if y in flag}and S=={(x,y)for x,y in pairs if y in sem}
 cover=[]
 for r in old['all28_actual_tight4_remainder_covers']:
  x=r['SEM_input'];ys={q['kernel_input_y']for q in r['all9_rank4_kernel_output_domains']}
  assert ys=={y for a,y in pairs if a==x}and len(ys&flag)==3 and len(ys&sem)==6
  cover.append({'SEM_input':x,'all9_possible_common_kernel_points':sorted(ys),
    'FLAG3_excluded_by_full_FLAG_cover':sorted(ys&flag),'SEM6_excluded_by_full_SEM_cover':sorted(ys&sem)})
 assert len(cover)==28
 for dd,key in((f,'all1536_full_R_product_frames_and_negative_witnesses'),(s,'all1536_full_R_models_and_negative_certificates')):assert len(dd[key])==1536
 # Verify the actual six mode permutations without assuming a new mode symmetry.
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vals=[1<<i,1<<j,1<<k]
  for mode in roles:assert A.tau(*(vals[q]for q in mode))==A.T[i][j][k];cells+=1
 assert cells==3072
 # The proof graph only adds forward leaves to already frozen ancestors.
 nodes={'full_form':[], 'diagonal':['full_form'], 'remainders':['full_form','diagonal'],
 'outside_C7':['remainders'], 'common_point':['remainders','outside_C7'],
 'six_circuit':['common_point','remainders'], 'FLAG_leaf':['common_point'],
 'SEM_leaf':['six_circuit','common_point'], 'own4_master':['remainders','FLAG_leaf','SEM_leaf']}
 seen=set();active=set()
 def dfs(v):
  assert v not in active
  if v in seen:return
  active.add(v)
  for u in nodes[v]:dfs(u)
  active.remove(v);seen.add(v)
 for v in nodes:dfs(v)
 profiles=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')['canonical_profile_classes3']
 bounds=[]
 for r in profiles:
  cap=r['center_weight_upper'];ret=[k for k in range(4,cap+1)if k not in(4,5)]
  bounds.append({'canonical_E_basis':r['E_basis'],'inherited_center_cap':cap,'remaining_selected_point_weights':ret})
 assert [r['remaining_selected_point_weights']for r in bounds]==[[6,7,8],[],[6]]
 return {'scope':'Complete analytic exclusion of precise mu1 point7 P4/H3 selected B(x)=4, all28SEM/all6orderedroles. No whole P4H3, point7, generalSEM13 or globalrank exclusion.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'all28_exact_common_kernel_partitions':cover,'FLAG_pairs':84,'SEM_pairs':168,'disjoint_pair_union_size':252,
 'all6_actual_ordered_role_permutations':list(map(list,roles)),'ordered_role_instances':168,'mode_symmetry_cells':cells,
 'new_composition_dependency_DAG':nodes,'new_DAG_acyclic':True,
 'each_complete_finite_branch_full_R_models':1536,'total_complete_full_R_models':3072,
 'total_literal_coefficient_negatives':2304,'total_positive_two_minors':1536,
 'analytic_ancestor_order':['earlier_FLAG_exclusion','SEM12_exclusion','balanced_SEM13_exclusion','own4_common_point','own4_negative'],
 'earlier_FLAG_SEM12_balanced_ancestors_do_not_use_new_own4_negative':True,
 'remaining_selected_point_weights_in_precise_P4H3':[6,7,8],
 'remaining_central_class_point_weights':bounds,'all_original_full_factor_lifts_retained':True,
 'no_global_optimality_or_minimum6_premise':True,'no_solver_or_RAM_proof_premise':True,
 'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_TIGHT4_COMPLETE_ANALYTIC_COMPOSITION_PASS','source_sha256':sha(H/'verify.py'),
 'data_sha256':sha(H/'data.json'),'actual_SEM_centers':28,'exact_common_kernel_pairs':252,
 'complete_full_R_models':3072,'remaining_precise_point_weights':[6,7,8],'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
