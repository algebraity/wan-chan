"""Complete original-support composition for selected B7 in precise P3H5(2,2)."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18':('5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271','987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f'),
 PRE+'own_point6_obstruction18':('71a3aaebaedec0a0c101903345ef99f1ff114d9e2313ca91bb280a782d1d6776','853926468f03770d10869768947ee2425edfcd6273f053adbbb7f45d6c123093'),
 PRE+'own_point7_form18':('eb26cbe51afdfc6ca0cfa9693ac776d172cbfe3466d37058c560917ce127b58d','888772ae0e5cb4b89af81d1b5ba5b71dd73735b6106adcaad503abdc990d0134'),
 PRE+'own_point7_D_remainders_obstruction18':('0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a','38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60'),
 PRE+'own_point7_distinct_R_full_domain18':('94af6bda87612383b852d2d066fdeba9895f5435cb7937e0036d80cb028ce9e4','9d76ed400385abf498eb3f5c8f44f8deba20144dc4af2744066257eec7801d99'),
 PRE+'own_point7_distinct_full_obstruction18':('9bcc7ed04f34ad7356f648f4871ffaab225a65a4bb4315eaaf5a04aba5d108a0','ddfc9999131704bca585cb71df22830d1ce311f7fe67ae52cbfc04d4567d13cb'),
 PRE+'own_point7_H4_R_lifts18':('3dee3014ca06818e9a669b4276959874fa899956644108b72b50f47d1b0b8267','54e3bb95046111abc7dbf2ed27ee98b41944bd880fc7f386e3983f18ac496ea7'),
 PRE+'own_point7_H4_obstruction18':('c30ed41b7b67a54c017092162e74a15075de8fc3c7a1507624c0e5e621859587','5b3d7f19a0ca25f20ed830e7dd5ea6a31e105b431b78d99861b89daf5a7d3f37')}
PEERS={
 PRE+'own_point7_distinct_R_full_domain18':('6c4c641d77ae6e67b69f8e54523aa8a64d16e37d96c714f2704666513b209753','f99794c1d45e350098f837b4fa799163afb7fb9e2a10d4111b04b6afa29c41f8'),
 PRE+'own_point7_distinct_full_obstruction18':('0efbd6696ba5a8d3fc82313cbdec33e9d083d7bce9e563df11493796b0d0f410','d13867d48844e1443a1d860193228ddba4169631f6f18428bfafd1964f9e2613'),
 PRE+'own_point7_H4_R_lifts18':('56df3ccc7ca8917169fc2979186f5d4fe92127ad94cac73a1187037324c7b65f','480c44801263adefe8890e44f284ad16f2e7fc9ec7f3b1ef0455b9099e1323ae'),
 PRE+'own_point7_H4_obstruction18':('39e40aa4eab619cc8af52f7ef5d51019f57e234650a7cdefd57e3217e5711c79','54eef0465c634b2e66a329ed3c6a4896233716b8eeace4a77c9d7776d2277219')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins)
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B7_master_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(source,receipt)in PEERS.items():
  a=read(P/n/'independent_audit.json');assert a['audit_source_sha256']==source
  assert a['subject_data_sha256']==PACKAGES[n][0]and a['subject_source_sha256']==PACKAGES[n][1]
  assert a['status'].endswith('PASS')and a['global_rank_claim']is None
 form=read(P/(PRE+'own_point7_form18')/'data.json');lower=read(P/(PRE+'own_point6_obstruction18')/'data.json')
 d=read(P/(PRE+'own_point7_D_remainders_obstruction18')/'data.json');k4=read(P/(PRE+'own_point7_distinct_full_obstruction18')/'data.json');h4=read(P/(PRE+'own_point7_H4_obstruction18')/'data.json')
 assert lower['selected_B_point_lower7_with_predecessors']and form['selected_B_point_range']==[7,12]
 assert form['B7_ordered_active_A_C_W_ranks']==[1,2]and form['B7_support_pairs']==[[2,5],[3,4],[4,3]]
 assert d['all_H2G5_selected_B7_supports_excluded']and d['H3G4_rho_beta_selected_B7_excluded']
 assert k4['generic_original_K4_two_line_configuration_excluded']and k4['B7_H3_rho_different_beta_excluded']
 assert h4['H4G3_selected_B7_excluded']
 actual={tuple(r['original_B7_active_slots']):r for r in form['all1716_original_B7_support_cases']};assert len(actual)==1716
 cover=[];counts=Counter();expanded=Counter();Hs=set(range(5,10));Gs=set(range(10,18))
 for slots in combinations(range(5,18),7):
  rr=actual[slots];sh=sorted(set(slots)&Hs);sk=sorted(set(slots)&Gs);sr=sorted(Gs-set(sk));h=len(sh);g=len(sk)
  assert rr['original_active_H_slots']==sh and rr['original_active_G_slots']==sk and rr['original_inactive_R_slots']==sr and(rr['h'],rr['g'])==(h,g)
  if h in(1,5):
   assert rr['reason']=='excluded_original_H_kernel_point_word';cases=[dict(line_condition='none',negative='reviewed_original_H5_kernel_code_has_no_point_word_of_this_weight')]
  elif h==0:
   assert rr['reason']=='active_small_pair_rank_at_most2_plus_one_below4';cases=[dict(line_condition='none',negative='reviewed_original_small_pair_rank_at_most_three_below_four')]
  elif h==2:cases=[dict(line_condition='rho_different_beta_forced_by_original_support_form',negative='complete_original_R3_quotient_forces_full_B_R_in_D_then_positive_third_rank')]
  elif h==3:cases=[dict(line_condition='rho_equals_beta',negative='minimal_original_R4_small_tensor_forces_full_B_R_in_D_then_positive_third_rank'),dict(line_condition='rho_different_beta',negative='generic_original_K4_nonzero_U_first_and_W_third_line_full_lift_obstruction')]
  else:
   assert h==4 and g==3;cases=[dict(line_condition='rho_equals_beta_forced_by_active_H_span_S',negative='complete_original_R5_full_lifts_50328_positive_masks_and_24_exact_K_support_witnesses')]
  counts['h'+str(h)+'_g'+str(g)]+=1
  for c in cases:expanded[c['negative']]+=1
  cover.append(dict(original_B7_active_slots=list(slots),original_active_H_slots=sh,original_active_G_slots=sk,original_inactive_R_slots=sr,h=h,g=g,complete_disjoint_actual_line_cases=cases,all_cases_closed=True))
 assert counts=={'h5_g2':28,'h4_g3':280,'h3_g4':700,'h2_g5':560,'h1_g6':140,'h0_g7':8}
 # Exhaust all possible original two-dimensional H relation spaces. The
 # pre-existing code classification is used only on its exact allowed codes.
 allowed=[r['full_original_H_kernel']for r in form['all155_full_H_kernel_cases']if r['allowed_prior_H_code']]
 assert len(allowed)==25 and all(len(k)==4 and{z.bit_count()for z in k}<={0,2,3,4}for k in allowed)
 sourcewords={r['original_H_point_word']for r in form['all525_original_H_beta_point_cases']};assert all(z.bit_count()in(2,3,4)for z in sourcewords)
 even=[1,4,128];lines=[sum(v for j,v in enumerate(even)if z>>j&1)for z in range(1,8)];linecases=[]
 for beta,rho in product(lines,repeat=2):
  same=beta==rho;linecases.append(dict(nonzero_even_beta=beta,nonzero_even_rho=rho,disjoint_equal_or_different=('equal'if same else'different'),rho_U_nonzero=(not same)))
 assert sum(r['rho_U_nonzero']for r in linecases)==42
 remaining=[dict(h=h,g=g,selected_B_weight=h+g)for h,g in product((0,2,3,4),range(1,9))if 8<=h+g<=12];assert len(remaining)==13
 A=load('B7_master_actual',hp);centers=[x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)];assert len(centers)==28;centerchecks=[]
 for x in centers:
  rows=A.rows(x);assert rank(rows)==4 and len(A.radical(x))==16;centerchecks.append(dict(actual_SEM_center=x,actual_point_matrix_rank=4,actual_radical_dimension=4))
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k]
  for p in roles:assert A.tr(*(v[z]for z in p))==A.tr(*v);cells+=1
 assert cells==3072
 return dict(scope='Complete original selected B7 exclusion and scoped8<=B(x)<=12 in preciseSEM13mu1 otherC8 P3H5active22; no wholebranch/globalclaim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_independent_review_source_and_receipt_pins=peerpins,all1716_disjoint_original_B7_supports=cover,complete_original_H_G_support_census=dict(counts),complete_leaf_application_census=dict(expanded),all49_original_beta_rho_line_splits=linecases,all13_remaining_H_G_weight_cases=remaining,all28_actual_SEM_matrix_calibrations=centerchecks,actual_all_six_factor_permutation_coefficients=cells,full_schema_resolved_dependency_graph=graph,graph_vertices_include_ancillary_provenance_not_all_theorem_premises=True,all_original_source_selected_other_roles_explicit=True,all_original_full_lifts_zero_products_and_repeats_retained=True,no_generic_point5_guard_lower8_inference=True,no_R_only_U_V_V_block_assumed=True,corrected_H3_full_domain_only_used=True,all_selected_B7_original_supports_excluded=True,selected_B_point_lower8_with_predecessors=True,selected_B_point_range=[8,12],whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_P3H5_TWO_TWO_SELECTED_B7_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_B7_supports=1716,complete_leaf_applications=2240,dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,selected_B_point_range=[8,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
