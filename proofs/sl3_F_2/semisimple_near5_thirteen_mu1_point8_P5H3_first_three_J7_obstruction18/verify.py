"""Complete1785-plane original common-H-line first-rank-three obstruction.

All original bases are reconstructed before any optional support cut.
Every one fails a directly certified full-middle-N linear superspace.
"""
from pathlib import Path
from collections import Counter
import argparse,hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
R10='semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2'
LINE='semisimple_near5_thirteen_mu1_common_H_line_point8_form18'
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
PACKAGES={
 R10:('4465067a68110632ef7a1665a9e9d91576b0ed45fc66a9ab7ef064ba9e807e87','b86701638373939efc7cc0f21705f7fd781b6330f0cdc009566786f40b18f54c'),
 LINE:('fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285','cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2'),
 REF:('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
}
PEERS={
 R10:('4f22e575a3650491399f7f1afdace2788b0b28469c90c5e32ec26d2aa3b7ee45','eb6e39afc4ba1ae077786f3a37611a9654c8b1d610db2055b7aa3fd40d05bc45'),
 LINE:('b62283f07e2f8501022dc031e5e75d088ce081aa178cff87a3844c976c87a48d','41cf47d3c06da7e49c01691b046d396901c1aef5036d2ebffa41e9499b52df5f'),
 REF:('fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d','5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),
}
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py';AH='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
FILES={'actual_frame.py': 'bbd3ef1f22bcdb0a07644723da12419d9ec7b46d427541e8bda53431fe579106', 'original_bases.py': '24ee75b7ab02f65d102e0078d2e138ffad0e6683ed62c67d45e6521452804107', 'quotient_cover.cpp': '12b30f045dc83f85722399308e778f0899dd7f126e371bf5245b034f8849c977', 'first_lift_cover.cpp': '76c5115a795dbf09647e7f9927ae323e7294b77404f99fb0c9f73d7daad4ce88', 'dependency_graph.py': '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def kernel(exe,payload,limit=None):
 args=[str(exe)]+([]if limit is None else[str(limit)]);r=subprocess.run(args,input=payload,text=True,capture_output=True,check=True);out=[json.loads(x)for x in r.stdout.splitlines()if x.strip()]
 for row in out:row.pop('elapsed_seconds',None)
 return out
def compute(preflight=False):
 assert all('PENDING'not in h for h in FILES.values())
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 peers={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peers);pins[ACTUAL]=AH
 pins.update({str((H/f).relative_to(ROOT)):h for f,h in FILES.items()})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 assert ds[R10]['all1785_restricted_tensor_ranks_at_least10']and ds[R10]['all1785_actual_third_images_have_rank7']and ds[R10]['domain_is_all_disjoint_N_S2_not_contained_D_not_a_J_rank_filter']
 assert ds[LINE]['original_H_support_exact3']and ds[LINE]['original_P_support_exact5']and ds[LINE]['full_original_AH_rank2_with_unique_all_ones_relation']and ds[LINE]['entire_precise_mu1_common_H_line_forces_beta_x_zero']
 assert ds[REF]['full_defect_rank_interval']==[2,4]
 pins[str((P/R10/'README.md').relative_to(ROOT))]=ds[R10]['mathematical_specification_sha256'];assert sha(P/R10/'README.md')==ds[R10]['mathematical_specification_sha256']
 for n in PACKAGES:
  r=read(P/n/'independent_audit.json')
  if n==REF:assert r['independent_source_sha256']==PEERS[n][0]and r['data_sha256']==PACKAGES[n][0]and r['primary_source_sha256']==PACKAGES[n][1]
  else:assert r['audit_source_sha256']==PEERS[n][0]and r['subject_data_sha256']==PACKAGES[n][0]and r['subject_source_sha256']==PACKAGES[n][1]
  assert r['status'].endswith('PASS')
 F=load('a3_clean_actual_frame',H/'actual_frame.py');B=load('a3_clean_original_bases',H/'original_bases.py');A=load('a3_clean_pinned_actual',ROOT/ACTUAL)
 contexts,geometry,cal,im=F.frame(A,ds[R10])
 assert {tuple(sorted(F.span(c['full_original_AH_S_basis'])))for c in contexts}=={tuple(sorted(F.span(c['full_S_basis'])))for c in ds[R10]['all1785_complete_actual_restrictions_and_quotient_covers']}
 with tempfile.TemporaryDirectory(prefix='sl3_P5H3_a3_finite_')as td:
  td=Path(td);qexe=td/'quotient_cover';fexe=td/'first_lift_cover'
  for src,exe in [('quotient_cover.cpp',qexe),('first_lift_cover.cpp',fexe)]:subprocess.run(['g++','-O3','-std=c++17',str(H/src),'-o',str(exe)],capture_output=True,text=True,check=True)
  catalog=kernel(qexe,F.quotient_input(contexts,geometry),1 if preflight else None);used=contexts[:len(catalog)]
  first=kernel(fexe,F.first_input(used,geometry,catalog))
 if preflight:return dict(status='UNFROZEN_COMPLETE_FIRST_CONTEXT_PREFLIGHT_PASS',P10_spaces=sum(r['rank10_generated_extensions']for r in catalog),retained_original_F_map_pairs=sum(len(r['all_retained_original_F_map_pairs'])for r in first))
 assert len(catalog)==len(first)==1785
 qtot=Counter();ftot=Counter()
 for c,q,f in zip(contexts,catalog,first):
  assert c['full_original_AH_S_basis']==q['S_basis']==f['S_basis']
  for k in('quotient3_candidates','cardinality_failures','positive_rank_functional_failures','positive_functional_pairings','rank10_generated_extensions'):qtot[k]+=q[k]
  for k in('P10_spaces','P10_beta_cases','original_middle_E_live_rank_failures','individual_first_shift_failures','joint_first_shift_failures','retained_P10_beta_cases','all_F_parameter_tests','mask_pair_checks','positive_mask_rank_functionals','positive_mask_functional_pairings'):ftot[k]+=f[k]
  assert len(q['all_extension_R1_points'])==q['rank10_generated_extensions']==f['P10_spaces']
 assert qtot['quotient3_candidates']==14013943902 and qtot['cardinality_failures']==13904654164 and qtot['positive_rank_functional_failures']==109279433 and qtot['rank10_generated_extensions']==10305
 assert ftot['P10_beta_cases']==72135 and ftot['original_middle_E_live_rank_failures']==18816 and ftot['individual_first_shift_failures']==52977 and ftot['joint_first_shift_failures']==312 and ftot['retained_P10_beta_cases']==30
 assert qtot['positive_functional_pairings']==1166973720
 assert ftot['all_F_parameter_tests']==54598656 and ftot['positive_mask_rank_functionals']==450685 and ftot['positive_mask_functional_pairings']==4847369
 assert sum(len(r['all_retained_original_F_map_pairs'])for r in first)==30
 final=B.compute(F,contexts,geometry,cal,catalog,first,im)
 graph=load('a3_common_H_complete_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise mu1 common-selected-H-line active-first-rank3 original-factor obstruction on1785 disjoint-N non-D planes; P5H3 otherC8 active31 with actual first restriction J7. No whole point8 or global rank claim.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_independent_artifacts=peers,actual_geometry=geometry,all1785_original_full_S_and_actual_frame_contexts=contexts,complete_actual_original_frame_calibrations=cal,all1785_complete_rankone_quotient3_covers=catalog,complete_rankone_quotient3_census=dict(qtot),all1785_complete_original_first_lift_covers=first,complete_original_first_lift_census=dict(ftot),complete_original_basis_obstruction=final,all_C_and_A_original_full_lifts_reconstructed_from_same_original_basis=True,all_full_middle_N_lifts_retained_in_broad_superspace=True,all_original_projected_zero_or_repeated_products_excluded_only_by_actual_restriction_lower10=True,no_full_image_inference_between_unrelated_blocks=True,no_own_selected_point_or_zero_mu_transfer_used=True,no_extra_P5_or_self_word_paired_slack_used=True,complete_precise_common_H_line_active_first_three_J7_exclusion=True,whole_common_H_line_excluded=False,whole_precise_otherC8_excluded=False,whole_general_SEM13_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out)),'Complete payload must be JSON normalized';return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight-one',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute(a.preflight_one)
 if a.preflight_one:d['seconds']=time.monotonic()-st;print(json.dumps(d,indent=2));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_PRECISE_COMMON_H_LINE_ACTIVE_FIRST_THREE_J7_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),actual_S_contexts=1785,complete_quotient3_cases=14013943902,provided_P10_spaces=10305,complete_P10_beta_cases=72135,complete_original_F_pairs=30,complete_original_ten_subsets=7260,original_G10_bases=2682,positive_original_full_middle_N_XOR_obstructions=2682,complete_precise_common_H_line_active_first_three_J7_exclusion=True,whole_precise_otherC8_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
