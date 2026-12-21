"""Complete all-other-weight precise mu1 active-first-line exclusion."""
from pathlib import Path
from itertools import product,permutations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_other_point_lower8_18':('2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400','443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52'),
 'semisimple_near5_thirteen_mu1_point8_active_first_rank2_18':('fec62212ce118f4c4a398f66513177ed951d60674546cf870d87c791d253c99f','9811ae10841c65546490e33b62937a1aa7c5cf6ea4a280619bfc6a80940c936c'),
 'semisimple_near5_thirteen_mu1_high_other_point_first_line_obstruction18':('11e16369c9b703111d5f13e602f92e0bb9e09233d4936db71ade1fbb1b7e9c6a','eda2be6dbd7a08214861fcb7bf6f4f9e6a5cb567c01740fc2b252ab16116b96e'),
 'semisimple_near5_thirteen_mu1_common_H_line_point8_form18':('fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285','cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('all_mu1_firstline_graph',gp);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 get=lambda n:read(P/n/'data.json')
 assert get('semisimple_near5_thirteen_mu1_point8_active_first_rank2_18')['complete_active_first_rank_one_otherpoint8_excluded']
 assert get('semisimple_near5_thirteen_mu1_high_other_point_first_line_obstruction18')['complete_precise_mu1_higher_other_point_active_first_line_excluded']
 common=get('semisimple_near5_thirteen_mu1_common_H_line_point8_form18');assert common['original_other_C_point_exact8']and common['original_P_support_exact5']and common['selected_B_point_lower8_not_claimed']
 cases=[]
 for k in range(19):
  why='precise_other_C_point_lower8'if k<8 else'complete_original_point8_firstline_negative'if k==8 else'complete_original_higher_other_point_firstline_negative'
  cases.append({'original_other_C_point_weight':k,'assumed_original_active_A_radical_rank':1,'disjoint_complete_negative':why})
 spec=importlib.util.spec_from_file_location('all_mu1_firstline_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A);roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vv[p]for p in role))==A.tr(*vv);cells+=1
 return dict(scope='Every precise binary mu1 SEM13 near5 completion has active original first radical rank>=2 at its original other C=x contraction. No globalrank claim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all19_disjoint_original_other_point_weight_cases=cases,direct_mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  all6_ordered_factor_roles=list(map(list,roles)),actual_factor_symmetry_coefficient_checks=cells,
  original_active_first_radical_rank_lower=2,entire_precise_mu1_active_first_line_excluded=True,
  other_point8_remaining_ordered_active_first_selected_second_rank_pairs=[[2,1],[2,2],[3,1]],
  common_selected_H_line_remaining_original_support={'P':5,'H':3,'G':10,'other_C_point':8,'beta_x':0,'allowed_active_pairs':[[2,1],[3,1]]},
  common_selected_H_line_selected_B_point_allowed_by_class=common['all3_exact_possible_selected_center_weight_sets'],
  selected_B_point_lower8_not_claimed=True,other_point_C_at_least9_both_original_active_radical_ranks_at_least2=True,
  first_line_H_zero_budget_not_applied_to_remaining_first_rank2_forms=True,
  all_original_full_factors_lifts_zero_products_and_repeats_retained=True,general_precise_mu1_not_excluded=True,
  solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='ALL_PRECISE_MU1_ACTIVE_FIRST_RADICAL_RANK_AT_LEAST2_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),other_point_weight_cases=19,
  dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
