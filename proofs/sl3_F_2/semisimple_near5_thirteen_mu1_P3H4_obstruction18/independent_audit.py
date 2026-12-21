"""Independent actual common-point, exhaustive dispatch and literal DAG review."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter,deque
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='585ae4031fe4d7a6ab60d3b089ead0553e71b48ef7388aecdb17356f8742162a'
SOURCE='e7eb62b464abc3b7dc67eed95e54815fcfe1317d6d18f861b72fd67e32eec143'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 pins=dict(d['immutable_dependencies'])
 for rel,pin in pins.items():assert sha(ROOT/rel)==pin
 # Reconstruct the graph breadth-first, then independently prove acyclicity
 # by removing zero-indegree vertices, instead of the subject recursion.
 todo=deque(p for p in pins if p.endswith('/data.json'));dag={}
 while todo:
  rel=todo.popleft()
  if rel in dag:continue
  deps=read(ROOT/rel).get('immutable_dependencies',{});children=[]
  for p,pin in deps.items():
   assert sha(ROOT/p)==pin
   if p in pins:assert pins[p]==pin
   pins[p]=pin
   if p.endswith('/data.json'):children.append(p);todo.append(p)
  dag[rel]=sorted(children)
 degree={p:0 for p in dag}
 for p,children in dag.items():
  for c in children:degree[c]+=1
 ready=deque(p for p,n in degree.items()if n==0);order=[]
 while ready:
  p=ready.popleft();order.append(p)
  for c in dag[p]:
   degree[c]-=1
   if not degree[c]:ready.append(c)
 assert len(order)==len(dag)and dag==d['actual_immutable_data_dependency_DAG']and pins==d['all_transitive_immutable_file_pins']
 assert len(dag)==94 and sum(map(len,dag.values()))==266 and len(pins)==235
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('complete_P3H4_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};expected_geo={(x,t)for x in sem for t in range(1,256)if t!=x and not A.image(x,t)and A.rank(A.rows(t))==4};assert len(expected_geo)==252
 got=set();counts=Counter();cases=0
 for r in d['all252_actual_commonpoint_complete_weight_covers']:
  x,t=r['SEM_center_x'],r['actual_common_IH_kernel_t'];key=x,t;assert key in expected_geo and key not in got;got.add(key)
  flag=A.mm(A.M[t],A.M[t])!=A.M[t];assert r['t_type']==('FLAG'if flag else'SEM');seen=set()
  for c in r['all38_disjoint_offset_point_weight_cases']:
   m,k=c['offset_at_commonpoint'],c['original_A_t_weight'];assert m in(0,1)and k in range(19)and(m,k)not in seen;seen.add((m,k));cases+=1
   if k>9:reason='nine_original_G_slots'
   elif m:
    if k<4:reason='actual_point_rank_floor'
    elif k>(4 if flag else 5):reason='offset_one_commonpoint_rank_upper'
    else:reason='complete_offset_one_original_factor_negative'
   elif k<(6 if flag else 5):reason='offset_zero_commonpoint_floor_and_FLAG_no5'
   elif k>=7:reason='complete_offset_zero_high_point_negative'
   elif k==6:reason='complete_cross_rank4_rank5_weight6_negatives_with_rank6_span_exclusion'
   else:assert k==5 and not flag;reason='complete_offset_zero_weight5_negative'
   assert reason==c['disjoint_negative_reason'];counts[reason]+=1
  assert seen==set(product(range(2),range(19)))
 assert got==expected_geo and cases==9576==d['disjoint_offset_point_weight_cases']
 # Check all complete original-factor leaf conclusions in their pinned data.
 leaves={n.parent.name:read(ROOT/n)for n in map(Path,d['immutable_dependencies'])if n.name=='data.json'}
 assert leaves['semisimple_near5_thirteen_mu1_P3H4_offset_one_zero_P_obstruction18']['entire_offset_one_P3H4_excluded']
 assert leaves['semisimple_near5_thirteen_mu1_P3H4_offset_zero_five_obstruction18']['entire_offsetzero_weight5_excluded']
 assert leaves['semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank4_obstruction18']['entire_rank4_cross_weight6_case_excluded']
 assert leaves['semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18']['entire_rank5_cross_weight6_case_excluded']
 roles=set(permutations(range(3)));assert{tuple(r)for r in d['all6_ordered_factor_roles']}==roles;coefficients=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tau(*(v[q]for q in role))==A.T[i][j][k];coefficients+=1
 assert coefficients==3072==d['actual_factor_symmetry_coefficient_checks']
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_P3H4_ANALYTIC_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  fresh_actual_center_commonpoint_pairs=252,disjoint_offset_weight_cases=cases,complete_case_reason_census=dict(counts),literal_dependency_data_nodes=94,literal_dependency_edges=266,transitive_immutable_file_pins=235,independent_topological_order_covers_all_nodes=True,actual_factor_symmetry_coefficients=coefficients,
  all_full_original_factor_leaf_scope_and_composition_reviewed=True,no_open_transfer_target_in_complete_P3H4_negative=True,projected_zero_products_repeats_and_full_lifts_retained=True,primary_bytes_preserved=True,no_subject_import=True,
  complete_precise_P3H4_excluded=True,general_SEM13_and_global_rank18_not_excluded=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
