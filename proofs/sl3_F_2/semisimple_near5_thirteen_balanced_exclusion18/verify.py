"""Exact case/dependency composition for the balanced SEM13 obstruction.

The linked full-coordinate proofs are mathematical premises of this finite
composition. Their root replays and Lean status remain explicitly labelled.
"""
from pathlib import Path
from itertools import permutations,product
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
COVERS=[('semisimple_near5_thirteen_balanced_ten_tight_subcover18','excluded_profiles60',60),
 ('semisimple_near5_thirteen_balanced_ten_near_subcover18','excluded_profiles24',24),
 ('semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18','excluded_profiles78',78),
 ('semisimple_near5_thirteen_balanced_ten_full_output_subcover18','excluded_profiles30',30),
 ('semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18','excluded_profiles63',63),
 ('semisimple_near5_thirteen_balanced_ten_profile22_SEM_six18','excluded_profiles6',6),
 ('semisimple_near5_thirteen_balanced_ten_odd_subcover18','excluded_profiles30',30),
 ('semisimple_near5_thirteen_balanced_ten_hard_domains_subcover18','excluded_profiles18',18)]
REDUCTIONS=['semisimple_near5_thirteen_balanced_point_lower8_18',
 'semisimple_near5_thirteen_balanced_point8_obstruction18','semisimple_near5_thirteen_nine_obstruction18',
 'semisimple_near5_thirteen_balanced_point_upper10_18','semisimple_near5_thirteen_balanced_ten_normal_forms18',
 'semisimple_minimal12_exclusion18','flag_near5_exclusion18']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def compute():
 deps={};root_replays=[]
 def pin(q):
  assert q.is_file(),q;deps[str(q.relative_to(ROOT))]=sha(q)
 for name in REDUCTIONS+[z[0]for z in COVERS]:
  for f in ['data.json','verify.py']:pin(P/name/f)
  d=json.loads((P/name/'data.json').read_text())
  for key in ['dependencies','immutable_dependencies','immutable_dependency_sha256']:
   for rel,h in d.get(key,{}).items():assert sha(ROOT/rel)==h;deps[rel]=h
  if(P/name/'certificates.json').exists():
   pin(P/name/'certificates.json')
   if 'certificates_sha256'in d:assert deps[str((P/name/'certificates.json').relative_to(ROOT))]==d['certificates_sha256']
  report=ROOT/'results/sl3_F_2'/name/'parent_audit.json';r=json.loads(report.read_text())
  assert 'PASS'in r['status'] and r.get('global_rank_claim')is None
  assert r.get('production_admitted',False)is False
  pin(report);root_replays.append(str(report.relative_to(ROOT)))
 query=P/'semisimple_near5_thirteen_ten_completion_query18'
 for f in ['input.json','prepare.py','query.py','verify.py']:pin(query/f)
 prepared=module('balanced_master_complete_profile_cover',query/'prepare.py')
 D=json.loads((query/'input.json').read_text());assert prepared.build()==D
 assert D['count_cover_uses_analytic_noFLAG5'] and D['independent_factor_bits']==248
 assert len(D['selected_profiles309'])==309 and D['parameter_cases']==51912
 prep_report=ROOT/'results/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18/parent_preparation_audit.json'
 prep=json.loads(prep_report.read_text());assert 'PASS'in prep['status'] and prep['full_case_cover_refuted']is False
 pin(prep_report)
 covered=set();branches=[]
 for name,key,n in COVERS:
  d=json.loads((P/name/'data.json').read_text());members=d[key]
  assert len(members)==len(set(members))==n and not(covered&set(members))
  assert set(members)<=set(range(309));covered.update(members)
  branches.append({'package':name,'profiles':members,'profile_count':n,'outside_frames':168,'all_full_factor_lifts_retained':True})
 assert covered==set(range(309)) and sum(b['profile_count']for b in branches)==309
 tau=D['actual_tau512']
 for perm in permutations(range(3)):
  for i,j,k in product(range(8),repeat=3):
   v=[i,j,k];a,b,c=[v[t]for t in perm]
   assert(tau>>(64*i+8*j+k)&1)==(tau>>(64*a+8*b+c)&1)
 sm=json.loads((P/'semisimple_minimal12_exclusion18/data.json').read_text())
 assert sm['FLAG_master_depends_on_this_closure']is False and sm['uses_global_minimum_six']is False
 assert not any('SEM13'in x for edge in sm['semantic_dependency_DAG']for x in edge)
 dag=[['balanced_common_five_support','selected_point_lower8'],['selected_point_lower8','point8_or9_or10'],
  ['selected_point_upper10','point8_or9_or10'],['point8_obstruction','selected_point_exact10'],
  ['point9_obstruction','selected_point_exact10'],['point8_or9_or10','selected_point_exact10'],
  ['selected_point_exact10','full_outside14_and168frames'],['analytic_FLAG_no5','complete309_profile_cover'],
  ['full_outside14_and168frames','complete309_profile_cover'],['analytic_FLAG_no5','analytic_SEM12_closure'],
  ['analytic_SEM12_closure','SEM_full_live13_line_and_capacity_bounds'],
  ['analytic_FLAG_no5','FLAG_full_live14_capacity_bounds'],
  ['full_outside14_and168frames','balanced_regular_inside9_bounds'],
  ['complete309_profile_cover','balanced_case_impossible']]
 for i in range(8):
  dag.append([f'full_coordinate_subcover{i}','balanced_case_impossible'])
  if i>=4:dag.append(['SEM_full_live13_line_and_capacity_bounds',f'full_coordinate_subcover{i}'])
  if i in(6,7):
   dag.append(['FLAG_full_live14_capacity_bounds',f'full_coordinate_subcover{i}'])
   dag.append(['balanced_regular_inside9_bounds',f'full_coordinate_subcover{i}'])
 nodes={z for e in dag for z in e};done=set()
 while nodes-done:
  ready={v for v in nodes-done if all(a in done for a,b in dag if b==v)};assert ready;done|=ready
 return {'scope':'Complete reviewed analytic balanced SEM13 exclusion for ordinary binary decompositions of length<=18; Lean composition pending.',
  'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'reviewed_root_replays':root_replays,
  'selected_point_reduction':{'lower':8,'upper':10,'excluded':[8,9],'remaining':10},
  'complete_profile_count_stages':D['complete_profile_count_stages'],'disjoint_profile_subcovers':branches,
  'all309_selected_profiles_excluded':True,'all168_full_outside_frames_retained':True,
  'full_profile_frame_cases':51912,'full_free_factor_coordinates':248,'actual_tensor_coefficients':512,
  'actual_SEM_inputs':28,'selected_modes':3,'mode_permutations_checked':6,'balanced_selected_instances':84,
  'semantic_dependency_DAG':dag,'uses_reviewed_analytic_FLAG_no5':True,'uses_reviewed_analytic_SEM12_closure':True,
  'SEM12_closure_depends_on_balanced_SEM13':False,'nonbalanced_SEM13_cases_excluded':False,
  'global_minimum_six_claim':False,'solver_result_used_as_premise':False,'new_solver_calls':0,
  'ordinary_field':'F2','extension_field_claim':False,'formal_pending':True,'global_rank_claim':None,
  'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'COMPLETE_BALANCED_SEM13_ANALYTIC_CASE_AND_DEPENDENCY_COMPOSITION_PASS_LEAN_PENDING',
  'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'profile_subcovers':8,
  'profiles_excluded':309,'profiles_open':0,'full_outside_frames':168,'full_profile_frame_cases':51912,
  'all_full_lifts_zero_products_and_repeated_covectors_retained':True,'uses_reviewed_analytic_FLAG_and_SEM12':True,
  'nonbalanced_SEM13_excluded':False,'formal_pending':True,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
