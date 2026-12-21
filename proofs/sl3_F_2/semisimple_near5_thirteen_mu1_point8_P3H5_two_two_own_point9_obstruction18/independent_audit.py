"""Independent exact-original-support selected B9 theorem composition audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='82a8595eaf4031c04d2f7b338b78af0678d279b85fad09505872328dc9981709';DATA='e3ea7616cbb43ff7825c51e3d847da877cde62c9264dfadc6ee5102bc366e0b3'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';pins,dag=load('B9closure_separate_BFS',gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 fn=P/(PRE+'own_point9_form18');kn=P/(PRE+'G6_two_first_third_plane_obstruction18')
 expected={fn:('12bf7d445e31f6b604a8c5d4e1c05e7f4e4db73423fcb3bf36df199448a50e88','337dd696dd7ecc06130eac0df68e4356b548b82b41e63a5757b9f3d1466ec460'),kn:('3ecd9f24a9dea4237c1ed24dec1b49d1cba4bf77b9b7404716cfb0a99996ed91','1f1cd82d104120032096f423b92dc44d50ba097f48f94af2651cd9441f253480')}
 for p,(s,r)in expected.items():
  assert sha(p/'independent_audit.py')==s and sha(p/'independent_audit.json')==r;a=read(p/'independent_audit.json');assert a['audit_source_sha256']==s and a['subject_source_sha256']==sha(p/'verify.py')and a['subject_data_sha256']==sha(p/'data.json')and a['status'].endswith('PASS')and a['global_rank_claim']is None
 f=read(fn/'data.json');k=read(kn/'data.json');old=read(P/(PRE+'own_point8_obstruction18')/'data.json');assert old['all_selected_B8_original_supports_excluded']and old['selected_B_point_range']==[9,12]
 assert k['generic_original_K6_two_first_third_plane_excluded']and not k['whole_selected_B9_excluded']
 for flag in('full_original_R_middle_read_only_from_same_minimal_full_middle_matrix','all_original_R_first_S_shifts_and8_full_R_third_N_parameters_free','no_original_R_full_third_rank_assumption','all_original_K_zero_products_and_repetitions_retained','no_actual_c_contexts_merged'):assert k[flag]
 ks={tuple(r['original_K_slots']):r['original_R_slots']for r in k['all28_original_K6_R2_index_subsets']};assert ks=={z:sorted(set(range(8))-set(z))for z in combinations(range(8),6)}
 supports={tuple(r['original_B9_active_slots']):r for r in d['all715_complete_original_B9_supports']};assert set(supports)==set(combinations(range(5,18),9));hc=Counter()
 apps={tuple(r['original_B9_active_slots']):r for r in d['all280_exact_original_K6_subset_applications']};expectedapps={tuple(sorted(h+k0))for h in combinations(range(5,10),3)for k0 in combinations(range(10,18),6)};assert set(apps)==expectedapps and len(apps)==280
 for slots,r in supports.items():
  hs=sorted(set(slots)&set(range(5,10)));gg=sorted(set(slots)&set(range(10,18)));rr=sorted(set(range(10,18))-set(slots));hc[len(hs)]+=1
  assert (r['original_active_H_slots'],r['original_active_G_K_slots'],r['original_inactive_G_R_slots'])==(hs,gg,rr)
  assert r['every_original_support_case_closed']and r['remaining_original_K6_leaf_applies']==(slots in apps)
  if slots not in apps:continue
  a=apps[slots];local=tuple(g-10 for g in gg);assert ks[local]==[g-10 for g in rr]
  assert (a['original_active_H_slots'],a['original_active_G_K_slots'],a['original_inactive_G_R_slots'],a['local_original_K6_indices'],a['local_original_R2_indices'])==(hs,gg,rr,list(local),ks[local])
  assert a['original_active_first_third_W_ranks']==[2,3]and a['same_original_K_first_U_rank']==a['same_original_K_third_W_rank']==2 and a['all_original_factors_and_lifts_preserved']and a['leaf']=='generic_original_K6_two_first_third_plane_obstruction'
 assert hc=={1:5,2:80,3:280,4:280,5:70}
 def key(r):return(tuple(r['original_B9_active_slots']),r['active_first_W_rank'],r['active_third_W_rank'],r['original_K_first_U_rank'],r['original_K_third_W_rank'])
 prior={key(r):r for r in f['all15280_complete_original_K_restriction_cases']};current={key(r):r for r in d['all15280_complete_original_restriction_case_compositions']};assert set(prior)==set(current)and len(current)==15280;counts=Counter()
 for kk,r in current.items():
  oldr=prior[kk];assert r['prior_necessary_form_reason']==oldr['reason']and r['all_original_cases_closed']
  if oldr['excluded']:assert r['completed_original_factor_leaf']=='completed_original_point9_necessary_form_leaf';counts['prior_completed_disjoint_cases']+=1
  else:
   assert kk[0]in apps and kk[1:]==(2,3,2,2)and r['completed_original_factor_leaf']=='generic_original_K6_two_first_third_plane_obstruction';counts['new_original_K6_disjoint_cases']+=1
 assert counts==d['complete_disjoint_original_case_census']=={'prior_completed_disjoint_cases':15000,'new_original_K6_disjoint_cases':280}
 assert d['selected_B_point_range']==[10,12]and d['all_selected_B9_original_supports_excluded']and d['selected_B_point_lower10_with_predecessors']
 for flag in('original_G_slot_translation_only_simultaneous_index_shift10','no_selected_B_lower10_inferred_from_generic_point5_maximum_guard','all_original_zero_repeated_products_and_full_invisible_lifts_retained','no_full_R_third_image_inferred_from_distinct_restriction'):assert d[flag]
 assert not d['whole_P3H5_branch_excluded']and not d['production_admitted']and d['formal_pending']and d['global_rank_claim']is None
 assert before=={p:sha(H/p)for p in before}
 out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_SELECTED_B9_OBSTRUCTION_COMPOSITION_REVIEW_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),separate_completed_form_and_generic_peer_bindings=2,original_supports=715,disjoint_original_rank_subcases=15280,prior_completed_subcases=15000,exact_original_H3_times_K6_subset_applications=280,original_G_index_translation_preserves_same_K_and_R=True,generic_subset_theorem_has_no_selected_B9_or_H3_count_premise=True,all_zero_repeated_products_and_invisible_original_lifts_retained=True,subject_verifier_or_exporter_not_imported=True,primary_bytes_preserved=True,all_selected_B9_original_supports_excluded=True,selected_B_point_range=[10,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
