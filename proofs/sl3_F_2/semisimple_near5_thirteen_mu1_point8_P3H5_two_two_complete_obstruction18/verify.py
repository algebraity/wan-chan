"""Complete precise other-C8 P3/H5 active-(2,2) original-support composition."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point9_obstruction18':('e3ea7616cbb43ff7825c51e3d847da877cde62c9264dfadc6ee5102bc366e0b3','82a8595eaf4031c04d2f7b338b78af0678d279b85fad09505872328dc9981709'),
 PRE+'high_selected_point_form18':('2d673dc1478d411ef63fa8116a8f06894703e9cca9f99115edf2956a3b18b9c8','aaf7d127267fb285b62aa52d016510fe9c811b17bdfb7644422e012d18c626dc'),
 PRE+'G7_middle_active_obstruction18':('4da0b6c7206931c3c196564e269c6faf394299b08b79cebf8c88f0daecbcdbcf','0ce55d0611d7e177c90daddc930afda2222762b1f98ef48c6101bba4273a85f2'),
 PRE+'G8_all_middle_active_obstruction18':('4fb88767cdc1c3c8bfbc093c37d4b3e3acd327dc64e0ae560c11cff209c6ab3c','9d912d355899263dcf46267b4a680aaa3e68291f1005e705b595a124ce01b972')}
PEERS={
 PRE+'own_point9_obstruction18':('62a89518058d226d631fc9d012eea46d20979289affd1b72f96bb6fd99eaf053','c2442ed5705e5b18612d843c3aabe429b1a11ebd51b6bed2930163f0b5af637e'),
 PRE+'high_selected_point_form18':('45208b5eae974122a4217b1676f142d0ca79ad34902e09769031399031378da6','1170ac229e6cbaa702a883b2cd11a3acc2beb6da3993df69c466c0df653a06a7'),
 PRE+'G7_middle_active_obstruction18':('619832626179084ab7f370617b90b4d564f9dd794a9762ec9686eaedc102c2f0','92859f5ca363f790bced67260caecc91b057ebcf2ecdbb680592569ea17d27c4'),
 PRE+'G8_all_middle_active_obstruction18':('deb87eb2b11836feb0b0bb2c956689700a29a8fe4b50bace6a1b57d9143cc6dc','bc9ba4f4b76a4d88f0b20048124be6eedd61f718144b711adaa2623f29209f32')}
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(xs):
 s={0}
 for x in xs:s|={x^z for z in tuple(s)}
 return s
def compute():
 assert all('PENDING'not in hs for hs in PEERS.values()),'Every completed independent gate must be pinned before freezing the master'
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins)
 gp=H/'dependency_graph.py';pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('complete_precise_P3H5_active22_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(source,receipt)in PEERS.items():
  r=read(P/n/'independent_audit.json');assert r['audit_source_sha256']==source and r['subject_source_sha256']==PACKAGES[n][1]and r['subject_data_sha256']==PACKAGES[n][0]and r['status'].endswith('PASS')and r['global_rank_claim']is None
 ds={n:read(P/n/'data.json')for n in PACKAGES};lower=ds[PRE+'own_point9_obstruction18'];form=ds[PRE+'high_selected_point_form18'];g7=ds[PRE+'G7_middle_active_obstruction18'];g8=ds[PRE+'G8_all_middle_active_obstruction18']
 assert lower['selected_B_point_range']==form['selected_B_point_range']==[10,12]
 assert lower['all_selected_B9_original_supports_excluded']and lower['selected_B_point_lower10_with_predecessors']
 assert form['all_original_G_middle_point_weight6_cases_excluded']and form['all_original_full_first_S_third_N_and_middle_lifts_retained']
 assert g7['generic_original_G7_seven_middle_active_excluded']and g8['generic_original_G8_all_middle_active_excluded']
 for g in(g7,g8):
  assert g['no_selected_B_point_or_Hcount_premise']and g['all32_original_full_third_N_bits_independent']
  assert g['all23_effective_zero_product_orientations_retained']and g['all_full_first_S_shifts_and_full_middle_N_parameter_lifts_retained']
  assert not g['whole_P3H5_branch_excluded']and g['global_rank_claim']is None
 # The three proofs use the same physical original S/c contexts, allowing
 # different physical coordinate bases but no different original factors.
 contexts={r['prior_fullcross_physical_geometry_index']:r for r in form['all1152_complete_original_S_c_contexts']}
 assert len(contexts)==1152
 matched=[]
 for label,domain in [('G7',g7),('G8',g8)]:
  gc={r['prior_fullcross_physical_geometry_index']:r for r in domain['all1152_complete_original_physical_contexts']};assert set(gc)==set(contexts)
  for gi,r in gc.items():
   a=contexts[gi]
   assert span(r['full_original_AH_S_basis'])==span(a['full_original_AH_S_basis'])
   assert r['actual_odd_c_W_coordinates']==a['original_c_W_coordinates']
   assert span([64]+r['physical_first_AnnS_mod_x_basis'])==span([64]+a['physical_AnnS_mod_x_basis'])
   assert span(r['physical_T_basis'])==span(a['physical_T_basis'])
   matched.append(dict(generic_original_factor_theorem=label,prior_fullcross_physical_geometry_index=gi,full_original_S_and_actual_c_match=True,physical_first_and_third_coordinate_spaces_match=True))
 assert len(matched)==2304
 rmap={r['original_R_slot']:r for r in g7['all8_exact_original_single_R_slot_permutations']};assert set(rmap)==set(range(8))
 supports={tuple(r['original_active_slots']):r for r in form['all377_complete_original_selected_B10_to12_supports']}
 expected={s for b in(10,11,12)for s in combinations(range(5,18),b)};assert set(supports)==expected
 remaining={tuple(r['original_active_slots']):r for r in form['all145_remaining_original_high_point_supports']};assert len(remaining)==145
 apps=[];closed=[];cc=Counter();pointc=Counter()
 for slots in sorted(expected):
  r=supports[slots];h=r['original_active_H_slots'];K=r['original_active_G_K_slots'];R=r['original_inactive_G_R_slots'];bpoint=r['selected_B_point']
  assert bpoint==len(slots)and sorted(h+K)==list(slots)and set(K)|set(R)==set(range(10,18))and not set(K)&set(R)
  why=r['reason']
  if why=='excluded_original_H_relation_code_point_weight':
   assert len(h)==5;leaf='completed_original_H_relation_code_obstruction';cc['prior_H_code_cases']+=1
  elif why=='all_original_G_weight6_cases_excluded':
   assert len(K)==6;leaf='completed_all_original_G6_restriction_cases';cc['prior_G6_cases']+=1
  else:
   assert why=='remaining_original_G7_or_G8_full_lift_form'and slots in remaining
   assert len(K)in(7,8)
   localK=[k-10 for k in K];localR=[k-10 for k in R]
   if len(K)==7:
    assert len(R)==1;rr=rmap[localR[0]];assert rr['original_K_slots']==localK
    leaf='generic_original_G7_seven_middle_active_full_lift_obstruction';cc['new_original_G7_cases']+=1
    permutation=rr['simultaneous_original_G_slot_permutation']
   else:
    assert len(R)==0;leaf='generic_original_G8_all_middle_active_full_lift_obstruction';cc['new_original_G8_cases']+=1
    permutation=list(range(8))
   rec=dict(selected_B_point=bpoint,original_active_slots=list(slots),original_active_H_slots=h,original_active_G_K_slots=K,original_inactive_G_R_slots=R,local_original_K_indices=localK,local_original_R_indices=localR,same_original_simultaneous_G_slot_permutation=permutation,completed_original_factor_leaf=leaf,every_original_factor_and_invisible_lift_preserved=True)
   apps.append(rec);pointc[f'B{bpoint}_G{len(K)}']+=1
  closed.append(dict(selected_B_point=bpoint,original_active_slots=list(slots),prior_complete_support_reason=why,completed_original_factor_leaf=leaf,every_original_support_case_closed=True))
 assert len(closed)==377 and len(apps)==145
 assert cc=={'prior_H_code_cases':92,'prior_G6_cases':140,'new_original_G7_cases':120,'new_original_G8_cases':25}
 assert pointc=={'B10_G7':80,'B10_G8':10,'B11_G7':40,'B11_G8':10,'B12_G8':5}
 active=[]
 for r in form['all155_remaining_original_active_W_rank_cases']:
  slots=tuple(r['original_active_slots']);assert slots in remaining
  g=len(remaining[slots]['original_active_G_K_slots']);assert g in(7,8)
  active.append(dict(original_active_slots=list(slots),selected_B_point=r['selected_B_point'],active_first_W_rank=r['active_first_W_rank'],active_third_W_rank=r['active_third_W_rank'],completed_original_factor_leaf=('generic_original_G7_seven_middle_active_full_lift_obstruction'if g==7 else'generic_original_G8_all_middle_active_full_lift_obstruction')))
 assert len(active)==155
 values=[]
 for b in range(19):
  reason='completed_precise_selected_point_interval'if b not in(10,11,12)else'complete_original_high_point_support_composition'
  values.append(dict(original_selected_B_point_value=b,completed_leaf=reason,every_original_case_closed=True))
 out=dict(scope='Complete precise SEM13mu1 sourceA5 selectedB13 otherC8 P3H5 active22 original-factor obstruction; not a general SEM13 or global rank19 theorem.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_independent_source_and_receipt_pins=peerpins,all19_complete_original_selected_point_values=values,all377_complete_original_high_point_support_compositions=closed,all145_exact_original_G7_G8_support_applications=apps,all155_complete_original_active_rank_compositions=active,complete_original_support_leaf_census=dict(cc),complete_original_selected_point_G_application_census=dict(pointc),all2304_exact_original_physical_context_scope_matches=matched,all_original_full_first_middle_third_lifts_zero_products_and_repetitions_retained=True,no_G_only_AnnS_V_V_identity_assumed=True,no_full_image_inference_from_unrelated_restrictions=True,no_point5_maximum_guard_selected_lower_bound_inference=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,complete_precise_P3H5_active22_otherC8_excluded=True,whole_general_P3H5_family_excluded=False,whole_general_SEM13_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out)),'Complete payload must be JSON normalized'
 return out
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_ORIGINAL_PRECISE_P3H5_ACTIVE22_OTHER_C8_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_high_point_supports=377,exact_original_G7_G8_support_applications=145,complete_original_active_rank_cases=155,actual_scope_context_matches=2304,dependency_JSON_vertices=g['data_nodes'],dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],complete_precise_P3H5_active22_otherC8_excluded=True,whole_general_P3H5_family_excluded=False,whole_general_SEM13_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
