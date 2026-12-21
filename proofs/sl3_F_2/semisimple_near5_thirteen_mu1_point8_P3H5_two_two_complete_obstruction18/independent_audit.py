"""Separate exact-original-factor composition of the complete precise active22 branch."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='923a7178be72666ce1fa9f090dd6beaf0ce91daae24648d8b819e04bb8703bdf';DATA='2589f1d382d71163774e4a5874d36985628bffb083bb9e76be2c15ff401a3e27'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(vs):
 s={0}
 for v in vs:s.update(v^w for w in tuple(s))
 return s
def main():
 st=time.monotonic();files=('verify.py','data.json','verification.json','dependency_graph.py');before={p:sha(H/p)for p in files};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';pins,dag=load('whole22_separate_BFS',gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 reviewed={};bindings=0
 for path,h in d['ancillary_completed_independent_source_and_receipt_pins'].items():
  assert sha(ROOT/path)==h
  if path.endswith('.json'):
   p=ROOT/path;a=read(p);assert a['audit_source_sha256']==sha(p.with_suffix('.py'))and a['subject_source_sha256']==sha(p.parent/'verify.py')and a['subject_data_sha256']==sha(p.parent/'data.json')and a['status'].endswith('PASS')and a['global_rank_claim']is None;reviewed[p.parent.name]=a;bindings+=1
 assert bindings==4
 assert reviewed[PRE+'G7_middle_active_obstruction18']['audit_source_sha256']=='619832626179084ab7f370617b90b4d564f9dd794a9762ec9686eaedc102c2f0'
 assert reviewed[PRE+'G8_all_middle_active_obstruction18']['audit_source_sha256']=='deb87eb2b11836feb0b0bb2c956689700a29a8fe4b50bace6a1b57d9143cc6dc'
 lower=read(P/(PRE+'own_point9_obstruction18')/'data.json');form=read(P/(PRE+'high_selected_point_form18')/'data.json');g7=read(P/(PRE+'G7_middle_active_obstruction18')/'data.json');g8=read(P/(PRE+'G8_all_middle_active_obstruction18')/'data.json')
 assert lower['selected_B_point_range']==form['selected_B_point_range']==[10,12]and lower['all_selected_B9_original_supports_excluded']and form['all_original_G_middle_point_weight6_cases_excluded']
 for g,key in((g7,'generic_original_G7_seven_middle_active_excluded'),(g8,'generic_original_G8_all_middle_active_excluded')):
  assert g[key]and g['no_selected_B_point_or_Hcount_premise']and g['all32_original_full_third_N_bits_independent']and g['all23_effective_zero_product_orientations_retained']and g['all_full_first_S_shifts_and_full_middle_N_parameter_lifts_retained']and not g['whole_P3H5_branch_excluded']
 contexts={r['prior_fullcross_physical_geometry_index']:r for r in form['all1152_complete_original_S_c_contexts']};matches={}
 for label,g in(('G7',g7),('G8',g8)):
  gs={r['prior_fullcross_physical_geometry_index']:r for r in g['all1152_complete_original_physical_contexts']};assert set(gs)==set(contexts)and len(gs)==1152
  for gi,r in gs.items():
   f=contexts[gi];assert span(r['full_original_AH_S_basis'])==span(f['full_original_AH_S_basis'])and r['actual_odd_c_W_coordinates']==f['original_c_W_coordinates']and span([64]+r['physical_first_AnnS_mod_x_basis'])==span([64]+f['physical_AnnS_mod_x_basis'])and span(r['physical_T_basis'])==span(f['physical_T_basis'])
   matches[label,gi]=dict(generic_original_factor_theorem=label,prior_fullcross_physical_geometry_index=gi,full_original_S_and_actual_c_match=True,physical_first_and_third_coordinate_spaces_match=True)
 assert {(r['generic_original_factor_theorem'],r['prior_fullcross_physical_geometry_index']):r for r in d['all2304_exact_original_physical_context_scope_matches']}==matches
 supports={tuple(r['original_active_slots']):r for r in form['all377_complete_original_selected_B10_to12_supports']};closed={tuple(r['original_active_slots']):r for r in d['all377_complete_original_high_point_support_compositions']};apps={tuple(r['original_active_slots']):r for r in d['all145_exact_original_G7_G8_support_applications']}
 expected={s for n in(10,11,12)for s in combinations(range(5,18),n)};assert set(supports)==set(closed)==expected and len(apps)==145
 rmap={r['original_R_slot']:r for r in g7['all8_exact_original_single_R_slot_permutations']};assert set(rmap)==set(range(8));cc=Counter();pc=Counter();expectedapps=set()
 for slots in expected:
  s=supports[slots];r=closed[slots];hs=sorted(set(slots)&set(range(5,10)));K=sorted(set(slots)&set(range(10,18)));R=sorted(set(range(10,18))-set(K));b=len(slots)
  assert r['selected_B_point']==b and r['prior_complete_support_reason']==s['reason']and r['every_original_support_case_closed']
  if len(hs)==5:
   assert s['reason']=='excluded_original_H_relation_code_point_weight'and r['completed_original_factor_leaf']=='completed_original_H_relation_code_obstruction';cc['prior_H_code_cases']+=1;continue
  if len(K)==6:
   assert s['reason']=='all_original_G_weight6_cases_excluded'and r['completed_original_factor_leaf']=='completed_all_original_G6_restriction_cases';cc['prior_G6_cases']+=1;continue
  assert len(K)in(7,8)and s['reason']=='remaining_original_G7_or_G8_full_lift_form';expectedapps.add(slots);a=apps[slots];lk=[j-10 for j in K];lr=[j-10 for j in R]
  assert (a['selected_B_point'],a['original_active_H_slots'],a['original_active_G_K_slots'],a['original_inactive_G_R_slots'],a['local_original_K_indices'],a['local_original_R_indices'])==(b,hs,K,R,lk,lr)
  if len(K)==7:
   assert len(lr)==1 and rmap[lr[0]]['original_K_slots']==lk;perm=lk+lr;leaf='generic_original_G7_seven_middle_active_full_lift_obstruction';cc['new_original_G7_cases']+=1
  else:assert not lr;perm=list(range(8));leaf='generic_original_G8_all_middle_active_full_lift_obstruction';cc['new_original_G8_cases']+=1
  assert a['same_original_simultaneous_G_slot_permutation']==perm and a['completed_original_factor_leaf']==r['completed_original_factor_leaf']==leaf and a['every_original_factor_and_invisible_lift_preserved'];pc[f'B{b}_G{len(K)}']+=1
 assert set(apps)==expectedapps and cc==d['complete_original_support_leaf_census']=={'prior_H_code_cases':92,'prior_G6_cases':140,'new_original_G7_cases':120,'new_original_G8_cases':25}and pc==d['complete_original_selected_point_G_application_census']=={'B10_G7':80,'B10_G8':10,'B11_G7':40,'B11_G8':10,'B12_G8':5}
 ranked={(tuple(r['original_active_slots']),r['active_first_W_rank'],r['active_third_W_rank']):r for r in form['all155_remaining_original_active_W_rank_cases']};current={(tuple(r['original_active_slots']),r['active_first_W_rank'],r['active_third_W_rank']):r for r in d['all155_complete_original_active_rank_compositions']};assert set(ranked)==set(current)and len(current)==155
 for key,r in current.items():assert r['selected_B_point']==len(key[0])and key[0]in apps and r['completed_original_factor_leaf']==apps[key[0]]['completed_original_factor_leaf']
 values={r['original_selected_B_point_value']:r for r in d['all19_complete_original_selected_point_values']};assert set(values)==set(range(19))
 for b,r in values.items():assert r['completed_leaf']==('complete_original_high_point_support_composition'if b in(10,11,12)else'completed_precise_selected_point_interval')and r['every_original_case_closed']
 for flag in('all_original_full_first_middle_third_lifts_zero_products_and_repetitions_retained','no_G_only_AnnS_V_V_identity_assumed','no_full_image_inference_from_unrelated_restrictions','no_point5_maximum_guard_selected_lower_bound_inference','complete_precise_P3H5_active22_otherC8_excluded'):assert d[flag]
 assert not d['whole_general_P3H5_family_excluded']and not d['whole_general_SEM13_excluded']and d['global_rank_claim']is None and d['formal_pending']and not d['production_admitted']
 assert before=={p:sha(H/p)for p in files}
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_P3H5_ACTIVE22_OTHER_C8_COMPOSITION_REVIEW_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),completed_separate_prerequisite_review_bindings=bindings,all_selected_point_values=19,complete_original_high_supports=377,exact_original_G7_support_applications=120,exact_original_G8_support_applications=25,remaining_active_rank_compositions=155,same_original_physical_context_scope_matches=2304,all_zero_orientations_full_lifts_and_repeated_products_retained=True,new_master_composition_only=True,reviewer_authored_G7_G8_primary_leaves=True,both_leaf_mathematical_and_finite_reviews_by_other_agents_authenticated=True,subject_verifier_or_exporter_not_imported=True,primary_bytes_preserved=True,complete_precise_P3H5_active22_otherC8_excluded=True,whole_general_P3H5_family_excluded=False,whole_general_SEM13_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
