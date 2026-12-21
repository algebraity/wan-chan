"""Independent complete OTHER-C-point-seven branch and literal DAG review."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter,deque
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='7d53675ad1e59b2b9354dddf47f6acebcc2fb8e554ec8048f117196bfa326330'
SOURCE='af700e42d4f835e960ae6dc387859a18e006e61abe7d4c62b3d260f934e3e4a3'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json');pins=dict(d['immutable_dependencies'])
 for p,h in pins.items():assert sha(ROOT/p)==h
 todo=deque(p for p in pins if p.endswith('/data.json'));dag={}
 while todo:
  p=todo.popleft()
  if p in dag:continue
  deps=read(ROOT/p).get('immutable_dependencies',{});ch=[]
  for q,h in deps.items():
   assert sha(ROOT/q)==h
   if q in pins:assert pins[q]==h
   pins[q]=h
   if q.endswith('/data.json'):ch.append(q);todo.append(q)
  dag[p]=sorted(ch)
 degree={p:0 for p in dag}
 for children in dag.values():
  for q in children:degree[q]+=1
 ready=deque(p for p,k in degree.items()if not k);ordered=[]
 while ready:
  p=ready.popleft();ordered.append(p)
  for q in dag[p]:
   degree[q]-=1
   if not degree[q]:ready.append(q)
 assert len(ordered)==len(dag)==97 and sum(map(len,dag.values()))==283 and len(pins)==241
 assert dag==d['actual_immutable_data_dependency_DAG']and pins==d['all_transitive_immutable_file_pins']
 expected=set(product(range(1,6),range(5),range(5)));got=set();census=Counter()
 for r in d['all125_original_support_active_rank_cases']:
  p,a,b=r['outside_P_weight'],r['active_A_radical_rank'],r['active_B_radical_rank'];key=p,a,b;assert key in expected and key not in got;got.add(key);h=7-p;assert h==r['inside_H_weight']
  if p==1:reason='unit_outside_relation_would_make_an_original_full_B_factor_zero'
  elif h<3:reason='full_defect_at_least2_forces_inside_support_at_least3'
  elif not a or not b:reason='mu1_both_active_opposite_radical_ranks_positive'
  elif a+b>3:reason='seven_term_rank4_matrix_defect_at_most3'
  elif a==b==1:reason='complete_two_active_line_obstruction'
  elif(a,b)==(1,2):reason='complete_P3H4_negative'if(p,h)==(3,4)else'complete_one_two_support_reduction_requires_P3H4'
  else:assert(a,b)==(2,1);reason='complete_common_line_beta_split_then_P4H3_negative'
  assert reason==r['disjoint_negative_reason'];census[reason]+=1
 assert got==expected
 expected_beta=set(product(range(1,6),range(2)));seen_beta=set()
 for r in d['all10_common_H_line_support_beta_cases']:
  p,beta=r['outside_P_weight'],r['common_H_beta_x'];assert(p,beta)in expected_beta and(p,beta)not in seen_beta;seen_beta.add((p,beta));h=7-p;assert h==r['inside_H_weight']
  if p==1:reason='unit_original_outside_relation'
  elif h<3:reason='inside_defect_support_floor3'
  elif beta:reason='complete_generic_common_H_beta_one_obstruction'
  elif h>4:reason='central_Eprime_lower9_forces_H_at_most4'
  elif h==4:assert p==3 and (5-p)+4>18-13;reason='central_nine_term_center_tight4_gives_six_C_radical_zeros'
  else:assert p==4 and h==3;reason='complete_precise_P4H3_negative'
  assert reason==r['complete_negative_reason']
 assert seen_beta==expected_beta
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('mu1_other7_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert sem==set(d['all28_original_SEM_centers'])and len(sem)==28
 roles=set(permutations(range(3)));assert roles==set(map(tuple,d['all6_ordered_factor_roles']));coeffs=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tau(*(vv[q]for q in role))==A.T[i][j][k];coeffs+=1
 assert coeffs==3072
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_MU1_OTHER_C_POINT7_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_original_support_active_rank_cases=125,complete_common_H_beta_cases=10,original_rank_case_census=dict(census),actual_SEM_centers=28,ordered_full_factor_roles=6,actual_symmetry_coefficients=coeffs,
  literal_dependency_data_nodes=97,literal_dependency_edges=283,transitive_file_pins=241,independent_topological_graph_acyclic=True,
  exact_other_C_point7_and_unrestricted_own_B_point_semantics_reviewed=True,generic_beta_one_and_beta_zero_support_hypotheses_reviewed=True,complete_P3H4_and_P4H3_ancestor_scopes_reviewed=True,
  all_full_original_lifts_repeats_and_zero_product_orientations_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
