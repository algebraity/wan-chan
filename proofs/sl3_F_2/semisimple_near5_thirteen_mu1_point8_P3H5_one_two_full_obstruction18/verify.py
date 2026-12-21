"""Complete full-original point8 P3/H5 active-(1,2) analytic composition."""
from pathlib import Path
from itertools import permutations,product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_H_rank2_obstruction18':('bdbf53655e7a928a7379fa9f7f715026e70a013348b42f08e7b0dc106bf41093','2be9fabf117ffbf2e503c953a32c705f3da41859f5c9023c9a88b352e2363431'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18':('a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3','936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18':('5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271','987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18':('ea77ebe3cb43ea07064aee37e38a9cd164bbccbef93739cd9ed4c2fd2753d15c','d5c11c6b76ec53a7d8781f1cc12d5d96f29881b4d55243b1e52bca0d4f6c93b3'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_one_tight4_obstruction18':('7febcaf5cb49a7c976436ab49b5fc853e77bbf6691c78660bb2c52ef8634b9f4','cd38e72e8147f9b5149bc8a0f7dbec95ebeea86c4efd8f21ddc7ec5794bc8bb0'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_c_zero_necessity18':('774d3cab109e6c9006b77b721df83358bc535bb2017bc5460c32fada5c60750e','844adb58f2ceb3d5ea47aa042d559023b904a112ddc1e9649853df49ef0b8ff5'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_one_five_c_zero18':('1fb95008a632c41b35381ea4cbcf37ccecd84537cf82b4db8ba15fdedcf64635','6d2e69ef89c113a23403930d7d877d7c795da0ffbd74637545d1d33dad0d8881'),
 'flag_near5_exclusion18':('a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d','7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 gp=H/'dependency_graph.py';pins[str(gp.relative_to(ROOT))]='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79';assert sha(gp)==pins[str(gp.relative_to(ROOT))]
 spec=importlib.util.spec_from_file_location('P3H5_complete_dependency_graph',gp);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
 graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 dag=graph['full_dag'];allpins=graph['allpins'];formats=graph['formats']
 leaf=lambda n:read(P/n/'data.json')
 app=leaf('semisimple_near5_thirteen_mu1_point8_P3H5_H_rank2_obstruction18');assert app['P3H5_full_AH_rank2_excluded']
 assert app['remaining_P3H5_active_1_2_full_AH_rank_exact3']
 assert leaf('semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18')['entire_remaining_P3H5_Hrank3_offsetzero_excluded']
 assert leaf('semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_one_tight4_obstruction18')['entire_offset_one_weight4_excluded']
 assert leaf('semisimple_near5_thirteen_mu1_point8_P3H5_rank3_c_zero_necessity18')['original_full_c_at_unique_IH_kernel_t_is_zero']
 assert leaf('semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_one_five_c_zero18')['entire_offsetone_point5_old_c_t_zero_excluded']
 m0=leaf('semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18');profiles=m0['all2548_original_G8_P5_multiplicity_code_contexts']
 cases=[];witnesses=0
 for pi,r in enumerate(profiles):
  m=r['offset_m'];aa=[a for a,n in zip([a for a in range(1,8)if a!=m],r['ordered_six_point_multiplicities'])for _ in range(n)];z=r['original_zero_product_slots'];assert len(aa)+z==8
  for t in range(1,8):
   if not dot(m,t):continue
   for bits in range(1<<z):
    K=sum(dot(a,t)<<j for j,a in enumerate(aa))|(bits<<len(aa));outside=[]
    for word in r['all_three_original_full_middle_relation_words']:
     assert word&~K;j=next(j for j in range(8)if word>>j&1 and not(K>>j&1));outside.append(j);witnesses+=1
    cases.append({'original_profile_index':pi,'quotient_t':t,'zero_product_original_A_t_word':bits,'full_original_active_K_word':K,
     'positive_original_outside_K_indices_for_three_nonzero_full_relations':outside})
 assert len(cases)==16660 and witnesses==49980
 kernel=leaf('semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18');cover=[]
 for r in kernel['all392_actual_commuting_other_point_calibrations']:
  if r['actual_matrix_rank']!=4:continue
  x,t=r['SEM_center_x'],r['physical_commuting_t'];flag=not any_actual_square(t,hp)
  rows=[]
  for m,k in product(range(2),range(19)):
   if k>8:reason='only_eight_original_G_slots'
   elif k<4:reason='actual_rank4_point_floor'
   elif not m:reason='complete_original_H5_G8_offsetzero_negative'
   elif k>5:reason='independent_full_BK_forces_all_CK_in_Nt_exceeding_radical_zero_budget'
   elif k==4:reason='complete_original_offsetone_tight4_negative'
   elif flag:reason='FLAG_original_A_point5_excluded_before_any_SEM_point5_transfer'
   else:assert k==5;reason='full_c_t_zero_necessity_then_complete_SEM_point5_c_zero_negative'
   rec={'offset_at_commonpoint':m,'original_A_t_weight':k,'disjoint_negative_reason':reason}
   if m==1 and k==5 and not flag:rec['both_original_c_t_cases']=[{'c_t':0,'negative':'complete_SEM_point5_c_zero_negative'},{'c_t':1,'negative':'full_shared_d_physical_kernel_c_zero_necessity'}]
   rows.append(rec)
  cover.append({'SEM_center_x':x,'actual_original_IH_common_first_t':t,'t_type':'FLAG'if flag else'SEM','all38_disjoint_offset_weight_cases':rows})
 assert len(cover)==252 and sum(r['t_type']=='FLAG'for r in cover)==84
 spec=importlib.util.spec_from_file_location('P3H5_master_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A);roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vv[p]for p in role))==A.tr(*vv);cells+=1
 return dict(scope='Complete analytic exclusion of precise mu1 otherpoint8 originalP3/H5 activeopposite(1,2). Otherpoint8forms/globalrank remain separate.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all6_full_original_H_rank_cases=app['all6_P3H5_active_1_2_full_H_rank_cases'],
  all16660_offsetone_G8_profiles_with_all_original_zero_product_point_bits=cases,positive_original_code_coordinates_outside_active_set=witnesses,
  all252_actual_commonpoint_disjoint_weight_covers=cover,disjoint_offset_point_weight_cases=9576,
  actual_immutable_data_dependency_DAG=dag,actual_dependency_hash_map_formats=formats,actual_dependency_JSON_payload_nodes=len(dag),actual_dependency_edges=sum(map(len,dag.values())),
  all_transitive_immutable_file_pins=allpins,actual_dependency_DAG_acyclic=True,full_schema_resolved_dependency_graph=graph,
  graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,direct_mathematical_predecessor_packages=list(PACKAGES),
  ancillary_results_and_work_provenance_files=[p for p in allpins if p.startswith(('results/','.work/'))],
  named_alias_nested_path_and_paired_source_ancestry_all_resolved=True,
  all6_ordered_factor_roles=list(map(list,roles)),actual_factor_symmetry_coefficient_checks=cells,
  full_AH_rank2_and_rank3_cases_exhaustive_and_excluded=True,entire_rank3_P3H5_case_excluded=True,
  explicit_FLAG_A_t5_cut_precedes_SEM_selected_C13_point5_transfer=True,
  both_offset_values_and_all_original_pointweights_and_c_t_values_excluded=True,
  complete_precise_P3H5_active_one_two_point8_excluded=True,
  all_original_full_I5_H5_G8_factors_projected_zeros_repeats_and_lifts_retained=True,
  other_point8_supports_and_active_orientations_not_excluded=True,general_SEM13_not_excluded=True,
  uses_completion_level_SEM_live13_not_intrinsic_restriction_lower13=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
_actual_cache=None
def any_actual_square(t,hp):
 global _actual_cache
 if _actual_cache is None:
  spec=importlib.util.spec_from_file_location('P3H5_master_square_actual',hp);_actual_cache=importlib.util.module_from_spec(spec);spec.loader.exec_module(_actual_cache)
 return any(_actual_cache.mul(_actual_cache.mat(t),_actual_cache.mat(t)))
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_PRECISE_MU1_POINT8_P3H5_ACTIVE_ONE_TWO_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_commonpoint_pairs=252,offset_weight_cases=9576,all_original_profile_point_bit_cases=16660,actual_dependency_JSON_payload_nodes=d['actual_dependency_JSON_payload_nodes'],actual_dependency_edges=d['actual_dependency_edges'],
  transitive_file_pins=len(d['all_transitive_immutable_file_pins']),seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
