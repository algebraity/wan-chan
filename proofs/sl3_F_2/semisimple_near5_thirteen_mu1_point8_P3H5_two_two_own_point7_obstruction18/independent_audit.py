"""Independent original-support/line-case composition audit; no subject import."""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
SOURCE='72a315f36ccea3dbb1a29c87c6947267a8acefff4bd231ad9433489c92f33ad0'
DATA='895317c6bab02850c926b25a19770e28d3722a8f313d595f089d9f6d1de30175'
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
REVIEWS={
 'own_point6_obstruction18':('4baf64e0d80a20ec63f1e00f9e869676944f7f2e8c2209c0cca969f7d8803feb','87ae08c6701b6fcdc35a00ee4e14742cfbbf9b4952bbb5ad0681371589acce95'),
 'own_point7_form18':('2c030bb5c470dfefcc4897f4b65d8e8c942d086a8b0a8bb0723102443735dc24','5578a4ff0cc2604678cbafacb0bbdd1bfc30307ee234f8bc160e953f3c05137d'),
 'own_point7_D_remainders_obstruction18':('c799796879856c4cd70dc6575a4502d8877d68b7addab9e04da446a976e572c4','5aa912d388f3784eb800847d22fc5358ef30d271caf40a9d9dcdc2e90a550424'),
 'own_point7_distinct_R_full_domain18':('6c4c641d77ae6e67b69f8e54523aa8a64d16e37d96c714f2704666513b209753','f99794c1d45e350098f837b4fa799163afb7fb9e2a10d4111b04b6afa29c41f8'),
 'own_point7_distinct_full_obstruction18':('0efbd6696ba5a8d3fc82313cbdec33e9d083d7bce9e563df11493796b0d0f410','d13867d48844e1443a1d860193228ddba4169631f6f18428bfafd1964f9e2613'),
 'own_point7_H4_R_lifts18':('56df3ccc7ca8917169fc2979186f5d4fe92127ad94cac73a1187037324c7b65f','480c44801263adefe8890e44f284ad16f2e7fc9ec7f3b1ef0455b9099e1323ae'),
 'own_point7_H4_obstruction18':('39e40aa4eab619cc8af52f7ef5d51019f57e234650a7cdefd57e3217e5711c79','54eef0465c634b2e66a329ed3c6a4896233716b8eeace4a77c9d7776d2277219')}

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return (a&b).bit_count()%2
def span(vs):
 out={0}
 for v in vs:out|={v^w for w in tuple(out)}
 return out
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)

def main():
 start=time.monotonic()
 before={f:sha(H/f) for f in ('verify.py','data.json','verification.json','dependency_graph.py')}
 assert before['verify.py']==SOURCE and before['data.json']==DATA
 d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
 G,A=load('B7_composition_independent_graph',gp),load('B7_composition_independent_actual',ap)
 pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 expected={PRE+n for n in REVIEWS}|{'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18'}
 assert set(d['mathematical_predecessor_packages'])==expected
 # The preserved failed serialization revisions must not be mathematical inputs.
 assert not any('/own_point7_distinct_R_domain18/' in p or '/own_point7_distinct_obstruction18/' in p for p in pins)
 reviewed={}
 for n,(s,h) in REVIEWS.items():
  q=P/(PRE+n);r=read(q/'independent_audit.json')
  assert sha(q/'independent_audit.py')==s and sha(q/'independent_audit.json')==h
  assert r['audit_source_sha256']==s and r['subject_source_sha256']==sha(q/'verify.py') and r['subject_data_sha256']==sha(q/'data.json')
  assert r['status'].endswith('PASS') and r['global_rank_claim'] is None
  reviewed[n]={'source_sha256':s,'receipt_sha256':h}
 form=read(P/(PRE+'own_point7_form18')/'data.json')
 lower=read(P/(PRE+'own_point6_obstruction18')/'data.json')
 dl=read(P/(PRE+'own_point7_D_remainders_obstruction18')/'data.json')
 kl=read(P/(PRE+'own_point7_distinct_full_obstruction18')/'data.json')
 hl=read(P/(PRE+'own_point7_H4_obstruction18')/'data.json')
 assert lower['selected_B_point_lower7_with_predecessors'] and form['selected_B_point_range']==[7,12]
 assert form['B7_ordered_active_A_C_W_ranks']==[1,2] and form['B7_support_pairs']==[[2,5],[3,4],[4,3]]
 assert dl['all_H2G5_selected_B7_supports_excluded'] and dl['H3G4_rho_beta_selected_B7_excluded']
 assert kl['generic_original_K4_two_line_configuration_excluded'] and kl['B7_H3_rho_different_beta_excluded'] and hl['H4G3_selected_B7_excluded']
 stored={tuple(r['original_B7_active_slots']):r for r in d['all1716_disjoint_original_B7_supports']}
 prior={tuple(r['original_B7_active_slots']):r for r in form['all1716_original_B7_support_cases']}
 allslots=set(combinations(range(5,18),7));assert set(stored)==set(prior)==allslots and len(allslots)==1716
 counts=Counter();leaf=Counter();linecounts=Counter();records=0
 labels={
  'code':'reviewed_original_H5_kernel_code_has_no_point_word_of_this_weight',
  'zero':'reviewed_original_small_pair_rank_at_most_three_below_four',
  'h2':'complete_original_R3_quotient_forces_full_B_R_in_D_then_positive_third_rank',
  'h3same':'minimal_original_R4_small_tensor_forces_full_B_R_in_D_then_positive_third_rank',
  'h3different':'generic_original_K4_nonzero_U_first_and_W_third_line_full_lift_obstruction',
  'h4':'complete_original_R5_full_lifts_50328_positive_masks_and_24_exact_K_support_witnesses'}
 for slots in allslots:
  r,p=stored[slots],prior[slots];hs=set(slots)&set(range(5,10));ks=set(slots)&set(range(10,18));h,g=len(hs),len(ks)
  for f,v in (('original_active_H_slots',sorted(hs)),('original_active_G_slots',sorted(ks)),('original_inactive_R_slots',sorted(set(range(10,18))-ks)),('h',h),('g',g)):
   assert r[f]==p[f]==v
  if h in (1,5):
   assert p['reason']=='excluded_original_H_kernel_point_word';expectedcases=[('none',labels['code'])]
  elif h==0:
   assert p['reason']=='active_small_pair_rank_at_most2_plus_one_below4';expectedcases=[('none',labels['zero'])]
  elif h==2:expectedcases=[('rho_different_beta_forced_by_original_support_form',labels['h2'])]
  elif h==3:expectedcases=[('rho_equals_beta',labels['h3same']),('rho_different_beta',labels['h3different'])]
  else:
   assert (h,g)==(4,3);expectedcases=[('rho_equals_beta_forced_by_active_H_span_S',labels['h4'])]
  assert [(c['line_condition'],c['negative']) for c in r['complete_disjoint_actual_line_cases']]==expectedcases and r['all_cases_closed']
  counts[f'h{h}_g{g}']+=1
  for condition,negative in expectedcases:leaf[negative]+=1;linecounts[condition]+=1;records+=1
 assert counts=={'h0_g7':8,'h1_g6':140,'h2_g5':560,'h3_g4':700,'h4_g3':280,'h5_g2':28}
 assert dict(counts)==d['complete_original_H_G_support_census'] and dict(leaf)==d['complete_leaf_application_census']
 assert records==2416 and leaf[labels['code']]+leaf[labels['zero']]==176 and sum(leaf[z] for z in (labels['h2'],labels['h3same'],labels['h3different'],labels['h4']))==2240
 # Re-enumerate the full H relation-space classification rather than treating
 # a support count as a substitute for the H-code condition.
 codes={tuple(sorted(span((a,b)))) for a,b in combinations(range(1,32),2)}
 good={C for C in codes if all(c.bit_count()!=1 for c in C) and 31 not in C and all(any(c>>i&1 for c in C)for i in range(5))}
 assert len(codes)==155 and len(good)==25
 assert good=={tuple(r['full_original_H_kernel'])for r in form['all155_full_H_kernel_cases']if r['allowed_prior_H_code']}
 assert all(c.bit_count()in(0,2,3,4)for C in good for c in C)
 # All allowed positive seven-term active ranks have small-pair rank <=2.
 smallcases=[(a,c)for a,c in product(range(1,5),repeat=2)if (4+a)+(4+c)<=7+4]
 assert set(smallcases)=={(1,1),(1,2),(2,1)} and all(a*c+1<4 for a,c in smallcases)
 assert all(8-g<6 for g in (3,4,5)) # A C-line-one orientation would kill these G products.
 W=span((1,4,64,128));even=span((1,4,128))-{0};linecases={}
 for beta,rho in product(even,repeat=2):
  U={w for w in W if not dot(beta,w)};nonzero=any(dot(rho,u)for u in U)
  assert nonzero==(rho!=beta);linecases[beta,rho]=nonzero
 assert len(linecases)==49 and sum(linecases.values())==42
 assert len(d['all49_original_beta_rho_line_splits'])==49
 assert {(r['nonzero_even_beta'],r['nonzero_even_rho']):r['rho_U_nonzero']for r in d['all49_original_beta_rho_line_splits']}==linecases
 for r in d['all49_original_beta_rho_line_splits']:
  assert r['disjoint_equal_or_different']==('equal'if r['nonzero_even_beta']==r['nonzero_even_rho']else'different')
 remaining={(h,g,h+g)for h,g in product((0,2,3,4),range(1,9))if 8<=h+g<=12}
 assert len(remaining)==13 and {(r['h'],r['g'],r['selected_B_weight'])for r in d['all13_remaining_H_G_weight_cases']}==remaining
 centers={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(centers)==28
 assert {r['actual_SEM_center']for r in d['all28_actual_SEM_matrix_calibrations']}==centers
 for r in d['all28_actual_SEM_matrix_calibrations']:
  x=r['actual_SEM_center'];assert rank(A.rows(x))==r['actual_point_matrix_rank']==4
  assert len([w for w in range(256)if not A.image(x,w)])==16 and r['actual_radical_dimension']==4
 cells=0
 for i,j,k in product(range(8),repeat=3):
  abc=(1<<i,1<<j,1<<k);v=A.tau(*abc)
  for perm in permutations(range(3)):assert A.tau(*(abc[z]for z in perm))==v;cells+=1
 assert cells==d['actual_all_six_factor_permutation_coefficients']==3072
 assert d['corrected_H3_full_domain_only_used'] and d['no_R_only_U_V_V_block_assumed'] and d['no_generic_point5_guard_lower8_inference']
 assert d['all_selected_B7_original_supports_excluded'] and d['selected_B_point_lower8_with_predecessors'] and d['selected_B_point_range']==[8,12]
 assert not d['whole_P3H5_branch_excluded'] and not d['production_admitted'] and d['formal_pending'] and d['global_rank_claim'] is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_P3H5_TWO_TWO_SELECTED_B7_COMPOSITION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),independently_authenticated_predecessor_reviews=reviewed,original_supports=1716,disjoint_support_line_records=records,prior_support_contradictions=176,new_leaf_applications=2240,independent_H_codes=155,retained_H_codes=25,physical_beta_rho_line_cases=49,distinct_line_cases=42,remaining_H_G_weight_cases=13,actual_SEM_centers=28,actual_factor_permutation_coefficients=cells,all_original_modes_and_leaf_hypotheses_checked=True,H3_primary_author_is_not_its_independent_reviewer=True,H3_uses_separate_Agent2_independent_reviews=True,primary_bytes_preserved=True,subject_verifier_not_imported=True,selected_B_point_range=[8,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

if __name__=='__main__':main()
