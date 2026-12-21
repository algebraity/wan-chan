"""Universal precise mu1 common-selected-H-line P5/H3/other8 necessity."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18':('300b6141f4b0bedb8bc1588a8b4d7e682a2c02eb031ac0ae9cf031debb1f57a3','525087b0a7aac5eb281e99fcf1e69747a08eae8debef38e82b17f22e5ecba960'),
 'semisimple_central_hyperplane_lower10_F2':('fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47','c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d'),
 'semisimple_near5_thirteen_mu1_other_point_lower8_18':('2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400','443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52'),
 'semisimple_central_hyperplane_ten_center_profiles_F2':('c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026','939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('common_H_line_graph',gp);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 support=[]
 for p,h in product(range(1,6),range(1,14)):
  c=p+h
  if h<3:why='full_defect_rank2_and_full_H_sum_zero_force_H_at_least3'
  elif h>3:why='original_G_selected_E_terms_13_minus_h_below_actual_ordinary_rank10'
  elif c<8:why='precise_mu1_other_C_point_lower8'
  else:assert(p,h,c)==(5,3,8);why='RETAINED_P5_H3_OTHER_C8_NECESSARY_FORM'
  support.append({'original_P_weight':p,'original_H_weight':h,'original_G_weight':13-h,'original_other_C_point_weight':c,'complete_support_reason':why})
 assert len(support)==65 and sum(r['complete_support_reason'].startswith('RETAINED')for r in support)==1
 prof=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json');sets=[sorted({z['center_weight']for z in r['all_necessary_ten_term_first_profiles']})for r in prof['canonical_profile_classes3']]
 assert sets==[[4,5,6,7,8],[4],[4,5,6]]
 lower=read(P/'semisimple_central_hyperplane_lower10_F2/data.json');lookup={(r['SEM_input'],tuple(r['central_E_points'])):r for r in lower['all196_actual_central_E_records']};assert len(lookup)==196
 spec=importlib.util.spec_from_file_location('common_H_line_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A);cases=[]
 for r in prof['actual196_center_weight_bounds']:
  x=r['SEM_input'];E=span(r['central_E_basis']);W=set(A.radical(x));assert len(E)==8 and x in E and E<=W and(x,tuple(sorted(E)))in lookup
  values=sets[r['canonical_profile_class']];assert max(values)==r['center_weight_upper']
  cases.append(dict(r,all_allowed_original_selected_B_point_weights=values,ordinary_local_rank_lower=10,other_original_C_point_weight=8))
 assert len(cases)==196
 return dict(scope='Necessary form for every precise mu1 common selected H radical line: beta(x)0,H3,P5,C(x)8, fullAHrank2 circuit and selected B center classcaps8/4/6. Not an exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all65_original_P_H_support_cases=support,
  both_common_H_line_point_values=[{'beta_x':1,'outcome':'generic_full_common_H_beta_one_negative'},{'beta_x':0,'outcome':'only_P5_H3_other_C8_survives'}],
  all196_actual_central_space_selected_point_necessary_profiles=cases,all3_exact_possible_selected_center_weight_sets=sets,
  direct_mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  entire_precise_mu1_common_H_line_forces_beta_x_zero=True,original_H_support_exact3=True,original_P_support_exact5=True,original_other_C_point_exact8=True,
  full_original_AH_rank2_with_unique_all_ones_relation=True,selected_original_B_point_upper=8,
  selected_B_point_lower8_not_claimed=True,selected_B_point_weights4_5_6_7_kept_when_class_permits=True,
  precise_mu1_other_C_at_least9_implies_selected_H_radical_rank_at_least2=True,
  all_original_full_factor_lifts_zero_products_and_repeats_retained=True,whole_common_H_line_not_excluded=True,
  solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='PRECISE_MU1_COMMON_H_LINE_FORCES_P5_H3_OTHER_POINT8_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),support_cases=65,actual_centered_spaces=196,
  dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
