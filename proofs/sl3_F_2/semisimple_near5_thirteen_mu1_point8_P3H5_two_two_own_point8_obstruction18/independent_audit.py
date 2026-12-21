"""Independent original-support/rank/product composition audit for selected B8."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='e9cd728f10f6b5ad77455251f28560693ec4fa4599cb99c2f24386cbd188778f';DATA='8ffff6d006dffa21b0e2a50c8fef03b6ffd18be0af333f1c613e89184424f0aa'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('B8master_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 packages={n:read(P/n/'data.json')for n in d['mathematical_predecessor_packages']};assert len(packages)==11
 bad={PRE+'own_point8_H3_product_plane_R_domain18',PRE+'own_point8_H3_product_plane_obstruction18'};assert not(set(packages)&bad)
 peer_names=set()
 for path,h in d['ancillary_completed_independent_source_and_receipt_pins'].items():
  assert sha(ROOT/path)==h
  if path.endswith('/independent_audit.json'):
   q=(ROOT/path).parent;a=read(ROOT/path);peer_names.add(q.name);assert a['audit_source_sha256']==sha(q/'independent_audit.py')and a['subject_source_sha256']==sha(q/'verify.py')and a['subject_data_sha256']==sha(q/'data.json')and a['status'].endswith('PASS')and a['global_rank_claim']is None and a['primary_bytes_preserved']
 assert len(peer_names)==10 and peer_names==set(packages)-{PRE+'own_point7_obstruction18'}
 lower=packages[PRE+'own_point7_obstruction18'];form=packages[PRE+'own_point8_form18'];assert lower['selected_B_point_range']==[8,12]and lower['selected_B_point_lower8_with_predecessors']and form['all_A1C2_cases_excluded']and form['H4_A2C2_excluded_by_generic_K4_nonzero_lines']
 assert packages[PRE+'own_point8_H2_obstruction18']['complete_B8_H2_A1C3_excluded']and packages[PRE+'G_C_line_six_obstruction18']['B8_H2_A2C2_excluded']and packages[PRE+'own_point8_H4_obstruction18']['complete_B8_H4_A1C3_excluded']and packages[PRE+'own_point8_H3_two_two_obstruction18']['complete_B8_H3_A2C2_excluded']and packages[PRE+'own_point8_H3_product_line_obstruction18']['H3_B8_A1C3_product_line_excluded']and packages[PRE+'own_point8_H3_product_plane_full_obstruction18']['H3_B8_A1C3_product_plane_excluded']
 stored={tuple(r['original_B8_active_slots']):r for r in d['all1287_complete_original_B8_supports']};prior={tuple(r['original_B8_active_slots']):r for r in form['all1287_original_B8_supports']};assert len(stored)==len(prior)==1287
 expanded={(tuple(r['original_B8_active_slots']),r['active_first_W_rank'],r['active_third_W_rank']):r for r in d['all2030_complete_original_support_active_rank_cases']};assert len(expanded)==2030
 Hslots=set(range(5,10));Gslots=set(range(10,18));allslots=set(combinations(range(5,18),8));assert set(stored)==set(prior)==allslots
 pairs={(a,c)for a,c in product(range(1,5),repeat=2)if a+c<=4};assert pairs=={(1,1),(1,2),(1,3),(2,1),(2,2),(3,1)}
 hcounts=Counter();rankcounts=Counter();apps=Counter();seen=set();precut=Counter()
 for slots in sorted(allslots):
  r=stored[slots];p=prior[slots];hh=sorted(set(slots)&Hslots);kk=sorted(set(slots)&Gslots);rr=sorted(Gslots-set(kk));h=len(hh);g=len(kk);hcounts[h]+=1
  assert r['original_active_H_slots']==p['original_active_H_slots']==hh and r['original_active_G_slots']==p['original_active_G_slots']==kk and r['original_inactive_R_slots']==p['original_inactive_R_slots']==rr and(p['h'],p['g'])==(h,g)and r['prior_complete_original_support_reason']==p['reason']and r['every_original_case_closed']
  expected=[]
  if h in(0,1,5):
   precut[h]+=1;assert not p['complete_positive_active_rank_cases']and not r['all_original_remaining_rank_and_product_alternatives']
  else:
   assert h in(2,3,4);pc={(v['active_first_W_rank'],v['active_third_W_rank']):v for v in p['complete_positive_active_rank_cases']};assert set(pc)==pairs
   for a,c in sorted(pairs):
    retained=(a,c)in((1,3),(2,2))and not(h==4 and(a,c)==(2,2));assert pc[a,c]['excluded']==(not retained)
    if not retained:continue
    key=slots,a,c;seen.add(key);e=expanded[key];assert(e['h'],e['g'])==(h,g)and e['all_cases_closed'];rankcounts[f'h{h}_A{a}_C{c}']+=1
    if(h,a,c)==(2,1,3):choices=[('all','complete_original_H2_R2_full_third_rank_obstruction')]
    elif(h,a,c)==(2,2,2):choices=[('all','generic_original_six_G_third_line_obstruction')]
    elif(h,a,c)==(4,1,3):choices=[('all','complete_original_H4_R4_full_lift_and_pair_relation_obstruction')]
    elif(h,a,c)==(3,2,2):choices=[('all','complete_original_H3_two_two_R3_full_lift_obstruction')]
    else:
     assert(h,a,c)==(3,1,3);choices=[(0,'three_original_R_products_cannot_span_required_small_four_space'),(1,'complete_original_product_line_R3_full_lift_obstruction'),(2,'complete_original_product_plane_R3_full_middle_deficit_obstruction')]
    assert[(v['active_original_K_product_rank'],v['leaf'])for v in e['all_disjoint_original_active_product_cases']]==choices
    for dim,leaf in choices:apps[leaf]+=1
    expected.append(e)
   assert sorted(r['all_original_remaining_rank_and_product_alternatives'],key=lambda e:(e['active_first_W_rank'],e['active_third_W_rank']))==expected
 assert seen==set(expanded)and sum(apps.values())==d['all_original_leaf_applications']==3150 and dict(rankcounts)==d['complete_original_rank_case_census']and dict(apps)==d['complete_original_disjoint_leaf_application_census']and{str(k):v for k,v in sorted(hcounts.items())}==d['complete_original_H_support_census']
 assert hcounts=={0:1,1:40,2:280,3:560,4:350,5:56}and rankcounts=={'h2_A1_C3':280,'h2_A2_C2':280,'h3_A1_C3':560,'h3_A2_C2':560,'h4_A1_C3':350}
 # Independent actual SEM and simultaneous mode-permutation calibrations.
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('B8master_separate_actual',hp).actual()
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';A=load('B8master_separate_matrix',ap)
 centers={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};cal={r['actual_SEM_center']:r for r in d['all28_actual_SEM_calibrations']};assert len(centers)==28 and centers==set(cal)
 for x in centers:assert rank(table[x][1<<j]for j in range(8))==4 and len({y for y in range(256)if not table[x][y]})==16 and cal[x]==dict(actual_SEM_center=x,actual_matrix_rank=4,actual_radical_dimension=4)
 cells=0
 for i,j,k in product(range(8),repeat=3):
  v=(1<<i,1<<j,1<<k);z=dot(table[v[0]][v[1]],v[2])
  for order in permutations(range(3)):assert dot(table[v[order[0]]][v[order[1]]],v[order[2]])==z;cells+=1
 assert cells==d['actual_all_six_factor_permutation_coefficients']==3072
 for f in('all_original_indices_lifts_repetitions_and_zero_product_orientations_retained','product_line_not_confused_with_third_plane_rank','beta_in_Gamma_only_derived_in_original_product_plane_case','only_canonical_corrected_product_plane_full_packets_used','historical_serialization_failures_not_mathematical_premises','no_cross_mode_full_image_inference_without_actual_full_equation','no_generic_point5_guard_selected_lower9_inference','all_selected_B8_original_supports_excluded','selected_B_point_lower9_with_predecessors'):assert d[f]
 assert d['selected_B_point_range']==[9,12]and not d['whole_P3H5_branch_excluded']and not d['production_admitted']and d['formal_pending']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_SELECTED_B8_SUPPORT_RANK_PRODUCT_COMPOSITION_AUDIT_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),mathematical_predecessor_packages=11,completed_separate_leaf_and_form_audits=10,all_original_B8_supports=1287,all_original_support_rank_alternatives=2030,all_disjoint_original_leaf_applications=3150,product_line_product_plane_and_zero_all_covered=True,complete_rank_case_census=dict(rankcounts),actual_SEM_centers=28,actual_mode_permutation_coefficients=3072,all_original_indices_zero_products_repeats_and_full_lifts_retained=True,leaf_separate_finite_curation_distinguished_from_root_independent_math_review=True,historical_failed_replays_not_used_as_mathematical_premises=True,subject_verifier_or_exporter_not_imported=True,primary_bytes_preserved=True,selected_B_point_range=[9,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
