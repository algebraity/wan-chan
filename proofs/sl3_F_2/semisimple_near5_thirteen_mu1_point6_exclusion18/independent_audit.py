"""Independent immutable manifest and complete support-split composition audit."""
from pathlib import Path
import hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='4d4b672def95e17472faf42431346bb2db220aa165215da1337d2868b61125f4';SOURCE='852c73d4b7187043d1250a2640b7998f01618b158133570280ea23537776b38d'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text());pins=d['immutable_data_and_source_pins'];assert len(pins)==15
 packages=['semisimple_near5_thirteen_defect18','semisimple_near5_thirteen_nonzero_relation_refinements18','semisimple_near5_thirteen_mu1_six_rank3_obstruction18','semisimple_near5_thirteen_mu1_six_rank2_beta_zero18','semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18','semisimple_near5_thirteen_mu1_six_beta_one_obstruction18','semisimple_minimal12_exclusion18']
 expected={str((P/n/f).relative_to(ROOT))for n in packages for f in['data.json','verify.py']};expected.add('proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/algebra.py')
 assert set(pins)==expected and all(sha(ROOT/r)==h for r,h in pins.items())
 rows=d['all5_outside_inside_point6_support_cases'];assert len(rows)==5 and[(r['outside_kernel_weight'],r['inside_relation_weight'])for r in rows]==[(t,6-t)for t in range(1,6)]
 ds={n:json.loads((P/n/'data.json').read_text())for n in packages}
 assert ds[packages[1]]['inside_relation_weight_lower']==3
 assert ds[packages[2]]['whole_P2_H4_branch_excluded']
 assert ds[packages[3]]['only_retained_open_case_k_p_q']==[10,3,3]
 assert ds[packages[4]]['counts']=={'POINT_RANK_NEGATIVE':123,'PENCIL_RANK_NEGATIVE':38}and len(ds[packages[4]]['all161_local_count_contradictions'])==161
 assert ds[packages[5]]['complete224_beta_one_hyperplane_cover']and ds[packages[5]]['symbolic_five_group_leaves']==4
 beta=d['all2_P3_H3_beta_cases'];assert len(beta)==2 and{(r['outside_kernel_weight'],r['inside_relation_weight'],r['beta_at_x'])for r in beta}=={(3,3,0),(3,3,1)}
 assert beta[0]['leaf']=='beta_zero_reduction_then_local_ten_count'and beta[1]['leaf']=='complete_beta_one_full_completion'
 # Audit the immutable data dependency DAG without replaying old finite leaves.
 graph={};visiting=set();finished=set()
 def children(path):
  if path in graph:return graph[path]
  data=json.loads(path.read_text());out=set()
  for key,val in data.items():
   if isinstance(val,dict)and any(s in key for s in['depend','pin']):
    for rel,h in val.items():
     if isinstance(rel,str)and rel.startswith('proofs/')and isinstance(h,str)and len(h)==64 and rel.endswith('/data.json'):
      child=ROOT/rel;assert sha(child)==h;out.add(child)
  graph[path]=out;return out
 def visit(path):
  assert path not in visiting,('cycle',path)
  if path in finished:return
  visiting.add(path)
  for child in children(path):visit(child)
  visiting.remove(path);finished.add(path)
 for n in packages:visit(P/n/'data.json')
 newleaves={P/n/'data.json'for n in packages[2:6]};semseen=set()
 def descend(path):
  if path in semseen:return
  semseen.add(path)
  for child in children(path):descend(child)
 descend(P/packages[-1]/'data.json');assert not semseen&newleaves
 assert d['uses_established_global_lower18_only_to_exclude_unit_outside_kernel']and d['uses_analytic_SEM12_closure_in_earlier_support_and_beta_zero_reductions']
 assert not d['whole_SEM13_branch_excluded']and not d['global_minimum_six_assumed']and d['balanced_h_zero_oppositepoint5_not_excluded']and d['arbitrary_two_point_fives_not_forced_balanced']and d['mu_zero_transfers_not_generally_excluded']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_MU1_POINT6_MASTER_COMPOSITION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'immutable_math_pins':15,'exact_support_cases':5,'exact_P3H3_beta_cases':2,'acyclic_data_dependency_nodes':len(finished),'SEM12_ancestors_do_not_use_new_mu1_leaves':True,'global_lower18_only_for_unit_outside_kernel_in_support_cover':True,'no_mutable_receipts_pinned':True,'no_finite_leaf_rerun_claim':True,'precise_nonzero_mu1_relation_branch_requires_opposite_point_at_least7':True,'balanced_and_other_transfer_weights_remain_separate':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'whole_SEM13_or_global_rank_claim':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
