"""Immutable dependency/case composition for reviewed analytic SEM12 closure."""
from pathlib import Path
from itertools import product
import json,hashlib,argparse,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
PACKAGES={4:'semisimple_minimal12_tight4_obstruction18',5:'semisimple_minimal12_point5_obstruction18',6:'semisimple_minimal12_point6_minor_obstruction18',7:'semisimple_minimal12_point_seven_eight_obstruction18',8:'semisimple_minimal12_point_seven_eight_obstruction18'}
def compute():
 names=['minimal_restriction_live18','flag_near5_exclusion18','semisimple_minimal12_point_upper8_18','semisimple_centralizer_rank12_witness']+sorted(set(PACKAGES.values()))
 deps={}
 for name in names:
  for filename in['data.json','verify.py']:
   path=P/name/filename;assert path.is_file();deps[str(path.relative_to(ROOT))]=sha(path)
 # The point-six verifier has a separate frozen mathematical helper and
 # static proof artifacts. Its index binds each of them, without receipts.
 six=json.loads((P/PACKAGES[6]/'data.json').read_text())
 for n,h in six['frozen_files'].items():assert sha(P/PACKAGES[6]/n)==h;deps[str((P/PACKAGES[6]/n).relative_to(ROOT))]=h
 inherited=json.loads((P/'minimal_restriction_live18/data.json').read_text());sem=[r for r in inherited['directions']if r['type']=='semisimple_rank_four'];assert len(sem)==28
 assert all(r['slice_rank']==4 and r['restriction_rank_lower']==12 and len(r['radical_basis'])==4 for r in sem)
 first=json.loads((P/'semisimple_minimal12_point_upper8_18/data.json').read_text());assert len(first['all7555_count_tuples'])==7555
 assert six['raw_case_count']==29160 and six['certificate_case_count']==8964 and sum(six['raw_transported_leaf_counts'].values())==29160
 assert six['uses_boolean_square_reduction']and not six['extension_field_claim']and six['solver_calls']==0
 branch=[{'selected_point_weight':k,'package':PACKAGES[k],'ordinary_term_limit':18,'selected_radical_live_count':12,'excluded':True}for k in range(4,9)]
 instances=[{'SEM_input':r['x'],'radical_basis':r['radical_basis'],'selected_mode':m,'necessary_live_lower':13}for r,m in product(sorted(sem,key=lambda z:z['x']),range(3))]
 assert len(instances)==84 and len({(r['SEM_input'],r['selected_mode'])for r in instances})==84
 dag=[['inherited_SEM12_lower_and_point_rank4','selected_live_exact12_and_point_weight_at_least4'],['analytic_FLAG_no5_master','selected_SEM12_point_upper8'],['selected_live_exact12_and_point_weight_at_least4','exhaustive_point_weights4_to8'],['selected_SEM12_point_upper8','exhaustive_point_weights4_to8']]
 for k in range(4,9):dag.append([f'point{k}_exclusion','selected_live12_impossible'])
 dag += [['exhaustive_point_weights4_to8','selected_live12_impossible'],['selected_live12_impossible','all_modes_SEM_live_at_least13'],['inherited_SEM12_lower_and_point_rank4','all_modes_SEM_live_at_least13']]
 # Finite topological elimination checks the declared semantic DAG. Full
 # linked mathematical proofs and their static replays remain separate.
 nodes={z for e in dag for z in e};done=set()
 while nodes-done:
  ready={z for z in nodes-done if all(a in done for a,b in dag if b==z)};assert ready;done|=ready
 return {'scope':'analytic composition: ordinary r<=18 forces every SEM radical live>=13 in all modes, conditional on reviewed analytic FLAG-no5; formal pending','field':'F2','source_sha256':sha(HERE/'verify.py'),'immutable_dependency_sha256':deps,'inherited_ordinary_SEM_restriction_lower':12,'inherited_point_matrix_rank':4,'selected_point_weight_interval_if_live12':[4,8],'all5_excluded_point_weight_cases':branch,'semantic_dependency_DAG':dag,'all84_ownSEM_live13_instances':instances,'sharp_ordinary_SEM_rank12_control_preserved':True,'ordinary_SEM_restriction_rank13_claim':False,'uses_analytic_FLAG_no5':True,'FLAG_master_depends_on_this_closure':False,'uses_global_minimum_six':False,'solver_result_used_as_premise':False,'new_solver_calls':0,'formal_composition_pending':True,'global_rank19_claim':False,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ANALYTIC_SEM12_COMPOSITION_DEPENDENCY_AND_EXHAUSTIVE_CASE_UNION_PASS','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'point_weight_cases':[4,5,6,7,8],'SEM_inputs':28,'selected_modes':3,'live13_instances':84,'uses_analytic_FLAG_no5':True,'ordinary_SEM_restriction_lower':12,'sharp_local_rank12_control_preserved':True,'solver_result_used_as_premise':False,'formal_composition_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
