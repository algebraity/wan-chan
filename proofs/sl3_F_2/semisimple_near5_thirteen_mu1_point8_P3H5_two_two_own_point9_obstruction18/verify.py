"""Complete original-support selected B9 composition in precise P3H5(2,2)."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point8_obstruction18':('8ffff6d006dffa21b0e2a50c8fef03b6ffd18be0af333f1c613e89184424f0aa','e9cd728f10f6b5ad77455251f28560693ec4fa4599cb99c2f24386cbd188778f'),
 PRE+'own_point9_form18':('d346ffbb94f592ce5d4b83f80f4b392fe05692104a128b78685269c61e9fe65d','6ad2d0f7ef8e7b7955ee2adbbacb39bb9f7866e01085fccc831d1077209e24ff'),
 PRE+'G6_two_first_third_plane_obstruction18':('5e2d8c01534d23d0bbeb6481c22878d3f9fccb8a54a1b91086950e7dffb9e70e','154c81913b04390636697e3f3de9abd171c0174ea0bbeb976437b6e1b29f0f65')}
PEERS={
 PRE+'own_point9_form18':('12bf7d445e31f6b604a8c5d4e1c05e7f4e4db73423fcb3bf36df199448a50e88','337dd696dd7ecc06130eac0df68e4356b548b82b41e63a5757b9f3d1466ec460'),
 PRE+'G6_two_first_third_plane_obstruction18':('3ecd9f24a9dea4237c1ed24dec1b49d1cba4bf77b9b7404716cfb0a99996ed91','1f1cd82d104120032096f423b92dc44d50ba097f48f94af2651cd9441f253480')}
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p)
 m=importlib.util.module_from_spec(s)
 s.loader.exec_module(m)
 return m
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items() for f,h in zip(('data.json','verify.py'),hs)}
 peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items() for f,h in zip(('independent_audit.py','independent_audit.json'),hs)}
 pins.update(peerpins)
 gp=H/'dependency_graph.py'
 pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items(): assert sha(ROOT/p)==h,p
 graph=load('complete_B9_original_composition_graph',gp).compute(pins)
 assert not graph['errors'],graph['errors']
 assert graph['all_transitive_shortcuts_redundant']
 for n,(source,receipt) in PEERS.items():
  a=read(P/n/'independent_audit.json')
  assert a['audit_source_sha256']==source and a['subject_source_sha256']==PACKAGES[n][1]
  assert a['subject_data_sha256']==PACKAGES[n][0] and a['status'].endswith('PASS') and a['global_rank_claim'] is None
 lower=read(P/(PRE+'own_point8_obstruction18')/'data.json')
 form=read(P/(PRE+'own_point9_form18')/'data.json')
 neg=read(P/(PRE+'G6_two_first_third_plane_obstruction18')/'data.json')
 assert lower['all_selected_B8_original_supports_excluded'] and lower['selected_B_point_range']==[9,12]
 assert form['selected_B_point_range_with_predecessors']==[9,12] and not form['selected_B9_excluded']
 assert form['remaining_original_H_point_weight']==3 and form['remaining_original_G_point_weight']==6
 assert form['remaining_ordered_active_W_ranks']==[2,3]
 assert form['remaining_original_K_first_U_rank']==2 and form['remaining_original_K_third_W_rank']==2
 assert form['remaining_original_K_first_AnnS_rank']==4 and form['remaining_original_K_full_third_rank']==4
 assert neg['generic_original_K6_two_first_third_plane_excluded'] and not neg['whole_selected_B9_excluded']
 assert neg['full_original_R_middle_read_only_from_same_minimal_full_middle_matrix']
 assert neg['all_original_R_first_S_shifts_and8_full_R_third_N_parameters_free']
 assert neg['no_original_R_full_third_rank_assumption'] and neg['all_original_K_zero_products_and_repetitions_retained']
 subset={tuple(r['original_K_slots']):r for r in neg['all28_original_K6_R2_index_subsets']}
 assert set(subset)==set(combinations(range(8),6))
 supports={tuple(r['original_B9_active_slots']):r for r in form['all715_original_B9_supports']}
 assert set(supports)==set(combinations(range(5,18),9))
 remaining=form['all280_remaining_original_B9_support_cases']
 assert len(remaining)==280
 remkeys={}
 applications=[]
 Hs=set(range(5,10))
 Gs=set(range(10,18))
 for r in remaining:
  slots=tuple(r['original_B9_active_slots'])
  hh=sorted(set(slots)&Hs)
  kk=sorted(set(slots)&Gs)
  rr=sorted(Gs-set(kk))
  assert (r['h'],r['g'],r['active_first_W_rank'],r['active_third_W_rank'],r['original_K_first_U_rank'],r['original_K_third_W_rank'])==(3,6,2,3,2,2)
  assert len(hh)==3 and len(kk)==6 and len(rr)==2 and not r['excluded']
  localK=tuple(i-10 for i in kk)
  localR=[i-10 for i in rr]
  assert localR==subset[localK]['original_R_slots']
  assert slots not in remkeys
  rec=dict(original_B9_active_slots=list(slots),original_active_H_slots=hh,original_active_G_K_slots=kk,
   original_inactive_G_R_slots=rr,local_original_K6_indices=list(localK),local_original_R2_indices=localR,
   original_active_first_third_W_ranks=[2,3],same_original_K_first_U_rank=2,same_original_K_third_W_rank=2,
   leaf='generic_original_K6_two_first_third_plane_obstruction',all_original_factors_and_lifts_preserved=True)
  applications.append(rec)
  remkeys[slots]=rec
 assert set(remkeys)=={tuple(sorted(h+k)) for h in combinations(range(5,10),3) for k in combinations(range(10,18),6)}
 cases=[]
 cseen=set()
 closure=Counter()
 for r in form['all15280_complete_original_K_restriction_cases']:
  key=(tuple(r['original_B9_active_slots']),r['active_first_W_rank'],r['active_third_W_rank'],r['original_K_first_U_rank'],r['original_K_third_W_rank'])
  assert key not in cseen
  cseen.add(key)
  if r['excluded']:
   leaf='completed_original_point9_necessary_form_leaf'
   closure['prior_completed_disjoint_cases']+=1
  else:
   assert key[0] in remkeys and key[1:]==(2,3,2,2)
   leaf='generic_original_K6_two_first_third_plane_obstruction'
   closure['new_original_K6_disjoint_cases']+=1
  cases.append(dict(original_B9_active_slots=list(key[0]),active_first_W_rank=key[1],active_third_W_rank=key[2],
   original_K_first_U_rank=key[3],original_K_third_W_rank=key[4],prior_necessary_form_reason=r['reason'],
   completed_original_factor_leaf=leaf,all_original_cases_closed=True))
 assert len(cases)==15280 and closure=={'prior_completed_disjoint_cases':15000,'new_original_K6_disjoint_cases':280}
 original=[]
 hc=Counter()
 for slots in combinations(range(5,18),9):
  s=supports[slots]
  hh=sorted(set(slots)&Hs)
  kk=sorted(set(slots)&Gs)
  rr=sorted(Gs-set(kk))
  assert hh==s['original_active_H_slots'] and kk==s['original_active_G_K_slots'] and rr==s['original_inactive_G_R_slots']
  hc[len(hh)]+=1
  original.append(dict(original_B9_active_slots=list(slots),original_active_H_slots=hh,original_active_G_K_slots=kk,
   original_inactive_G_R_slots=rr,prior_complete_support_reason=s['reason'],
   remaining_original_K6_leaf_applies=(slots in remkeys),every_original_support_case_closed=True))
 assert hc=={5:70,4:280,3:280,2:80,1:5}
 out=dict(scope='Complete selected B9 exclusion in universal precise SEM13mu1 otherC8 P3H5active22; selected B range10..12 only.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_independent_source_and_receipt_pins=peerpins,
  all715_complete_original_B9_supports=original,original_H_support_census={str(k):v for k,v in sorted(hc.items())},
  all15280_complete_original_restriction_case_compositions=cases,complete_disjoint_original_case_census=dict(closure),
  all280_exact_original_K6_subset_applications=applications,
  original_G_slot_translation_only_simultaneous_index_shift10=True,
  no_selected_B_lower10_inferred_from_generic_point5_maximum_guard=True,
  all_original_zero_repeated_products_and_full_invisible_lifts_retained=True,
  no_full_R_third_image_inferred_from_distinct_restriction=True,
  full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,
  all_selected_B9_original_supports_excluded=True,selected_B_point_lower10_with_predecessors=True,selected_B_point_range=[10,12],
  whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,
  global_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out)),'Complete payload must be JSON normalized'
 return out
def main():
 st=time.monotonic()
 ap=argparse.ArgumentParser()
 ap.add_argument('--freeze',action='store_true')
 args=ap.parse_args()
 d=compute()
 if args.freeze:
  assert not (H/'data.json').exists()
  (H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else: assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph']
 out=dict(status='COMPLETE_ORIGINAL_PRECISE_P3H5_TWO_TWO_SELECTED_B9_OBSTRUCTION_PASS',
  source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_B9_supports=715,
  complete_original_restriction_cases=15280,exact_original_K6_subset_applications=280,
  dependency_JSON_vertices=g['data_nodes'],dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],
  selected_B_point_range=[10,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,
  global_rank_claim=None,seconds=time.monotonic()-st)
 if args.freeze: (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__': main()
