"""Independent intrinsic positivity and precise own-six composition review."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='90ca73c76083e8f8e546379bdb3deac53a428d14f7171c89359a73bcc842c44b'
SOURCE='4cb140f5b16fba483d00bb3b9aad8d1084590faa53a9dae25d492f65376d5d33'
AUDIT='5370950fa33f3947441fddf941af8d164200f9ee5bd232add00c0e6da7ca8926'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_point6_projected_obstruction18/independent_audit.py';assert sha(hp)==AUDIT
 sp=importlib.util.spec_from_file_location('own6_master_independent_rref',hp);M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);A=M.load_actual()
 cases=[list(z)for z in product(range(4),repeat=2)if 4>=(4+z[0])+(4+z[1])-6]
 assert cases==d['all6_defect_rank_cases']and len(cases)==6
 partition=dict(p_zero=[z for z in cases if not z[0]],q_zero_with_p_positive=[z for z in cases if z[0]and not z[1]],both_positive=[z for z in cases if z[0]and z[1]])
 assert partition==d['disjoint_active_rank_case_partition']and partition['both_positive']==[[1,1]]
 plane_codes=0
 for rs in product(range(4),repeat=4):
  ws=[sum(M.dot(r,u)for r in rs)for u in range(1,4)]
  assert sum(ws)<=8 and min(ws)<=2;plane_codes+=1
 assert plane_codes==256
 # Reconstruct all P5 spaces without importing the subject classifier.
 qs=M.rref_spaces(6,2);assert len(qs)==651
 pairs={M.tensor(a,c):(a,c)for a,c in product(range(1,8),repeat=2)}
 good={q:[m for m in pairs if M.quotient(m)in q]for q in qs if M.rk(m for m in pairs if M.quotient(m)in q)==5}
 assert len(good)==7
 expected=set()
 for q,ms in good.items():
  assert len(ms)==6
  for alpha in range(1,8):
   thirds=[pairs[m][1]for m in ms if pairs[m][0]==alpha];assert len(thirds)<=1
   if thirds:expected.add((q,alpha,thirds[0]))
 got=set()
 for z in d['all42_q_zero_P5_shared_first_contexts']:
  q=frozenset(M.span(z['quotient_plane_basis']));a,k=z['first_alpha'],z['unique_H_third_kappa'];key=q,a,k
  assert key not in got;got.add(key)
  assert z['all3_nonzero_H_patterns']==[[0,k],[k,0],[k,k]]
 assert got==expected and len(got)==42
 # General collinear-lambda exclusion, independently of the P5 case.
 # Six C plane columns R4,mu,t must saturate all three rank-four floors.
 saturated=0
 for rs in product(range(4),repeat=6):
  ws=[sum(M.dot(r,u)for r in rs)for u in range(1,4)]
  assert sum(ws)<=12
  if min(ws)>=4:
   assert ws==[4]*3 and all(rs)and Counter(rs)=={1:2,2:2,3:2};saturated+=1
 assert saturated==90
 annihilator=0
 for c in range(1,4):
  active=[u for u in range(1,4)if M.dot(c,u)];assert M.rk(active)==2
  for a in range(4):assert all(not M.dot(a,u)for u in active)==(a==0);annihilator+=1
 assert annihilator==12
 # Semantic rank argument: saturation makes every R first restriction and alpha
 # vanish on ker(gamma), hence the entire first flattening has dimension <=2.
 # The actual quotient volume first flattening has rank three.
 slices=[sum(int(len({i,j,k})==3)<<(3*j+k)for j,k in product(range(3),repeat=2))for i in range(3)]
 assert M.rk(slices)==3
 finaldir=P/'semisimple_near5_thirteen_mu1_P4H3_point6_projected_obstruction18';fd=read(finaldir/'data.json');fr=read(finaldir/'independent_audit.json')
 assert fr['audit_source_sha256']==AUDIT and fr['subject_data_sha256']==M.DATA and fr['subject_source_sha256']==M.SOURCE
 assert fr['status']=='INDEPENDENT_P4H3_OWN6_PROJECTED_SUPPORT_OBSTRUCTION_PASS'
 assert fd['statistics']['contexts']==fr['contexts']==d['projected_contexts']==328020
 assert fd['statistics']['first_kernel']==d['first_point_leaves']==318276 and fd['statistics']['third_plane']==d['third_plane_leaves']==9744
 # Full factors and exact polynomial/point premises remain the linked leaves.
 reviews={
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18':('bc28dbf054d8c1f6c28f8a0c0917877fb7da6efd3de2e1aa4a07c6237b92684b','INDEPENDENT_P4H3_OWN6_SUPPORT_PLANES_PASS'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_pair_rank6_middle_domain18':('26c24f43f4464270c2533247e52d8ecb8aec19db08f001b2eaa38c61722dc09d','INDEPENDENT_OWN6_PAIR_RANK6_EXACT_MIDDLE_PASS'),
 'semisimple_near5_thirteen_mu1_P4H3_point6_nonzero_compressed_products18':('2cfc9451cb594530633718bbee35f256686e2b3d1ef00aa3e0b3f6fd949612b8','INDEPENDENT_OWN6_NONZERO_COMPRESSED_PRODUCTS_PASS')}
 for name,(pin,status)in reviews.items():
  folder=P/name;assert sha(folder/'independent_audit.py')==pin
  rr=read(folder/'independent_audit.json');assert rr['status']==status and rr['subject_data_sha256']==sha(folder/'data.json')and rr['subject_source_sha256']==sha(folder/'verify.py')
 assert sha(P/'semisimple_near5_thirteen_mu1_P4H3_point6_pair_rank6_middle_domain18/independent_support.py')=='3534373a9e69fd72cba8f38517410c1b300f14b98b18bd9e0d9d531d619b95a5'
 roles=list(permutations(range(3)));assert d['all6_ordered_roles']==list(map(list,roles));cells=0
 for vs in product([1<<i for i in range(8)],repeat=3):
  for role in roles:assert A.tau(*(vs[i]for i in role))==A.tau(*vs);cells+=1
 sem={x for x in range(1,256)if M.rk(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 assert sorted(sem)==d['all28_actual_SEM_inputs']and len(sem)==28 and cells==3072
 graph=d['new_dependency_DAG'];seen=set();active=set()
 def visit(k):
  assert k not in active
  if k in seen:return
  active.add(k)
  for j in graph[k]:assert j in graph;visit(j)
  active.remove(k);seen.add(k)
 for k in graph:visit(k)
 # Check the actual immutable transitive dependency graph, not just its summary.
 active=set();seen=set();edges=0;pinchecks=0
 def descend(path):
  nonlocal edges,pinchecks
  path=path.resolve();assert path not in active,path
  if path in seen:return
  active.add(path)
  obj=read(path)
  for rel,pin in obj.get('immutable_dependencies',{}).items():
   dest=ROOT/rel;assert sha(dest)==pin;pinchecks+=1
   if dest.name=='data.json':edges+=1;descend(dest)
  active.remove(path);seen.add(path)
 descend(H/'data.json')
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P4H3_OWN6_COMPLETE_ANALYTIC_COMPOSITION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),projected_independent_source_sha256=AUDIT,
  intrinsic_defect_cases=6,four_column_plane_codes=256,fresh_P5_quotient_planes=651,q_zero_shared_first_contexts=42,
  independent_lambda_mu_saturated_codes=90,active_annihilator_truth_cases=12,projected_contexts=328020,
  actual_SEM_inputs=28,ordered_roles=6,actual_tensor_role_cells=cells,
  explicit_acyclic_graph_nodes=len(graph),transitive_immutable_data_nodes=len(seen),transitive_data_edges=edges,transitive_pin_checks=pinchecks,
  no_new_live_floor_premise_after_precise_form=True,all_original_full_factors_and_K_lifts_preserved=True,
  primary_bytes_preserved=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
