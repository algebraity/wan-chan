"""Same-original high-point histogram from actual point/pencil/FLAG bounds.

This gate proves only the input predicate for the separate arithmetic theorem.
It does not claim the arithmetic batch or the actual upper-eight conclusion.
"""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_forced_zero_actual_lean import PRIORS

REL=Path('lean/sl3_F_2/semisimple_minimal12_point_upper8_18/ActualCounts.lean')
SOURCE_SHA='d853bc657cbc09c32a5a6c0ca8ae1d5d344a260b0d8fc181bbc919472c6f7465'
CORE_REUSE=Path('results/sl3_F_2/semisimple_minimal12_point_upper8_18/actual_counts_core_reuse.json')
CORE_REUSE_SHA='05b3da0aebba9b79f797f4f474a83ca90563ae207ce5d0f6c56ab5f8e23bb632'
THEOREM='Sl3Rank.Sl3.Sem12HighPoint.original_canonical_high_weight_counts'
REORDER=Path('lean/sl3_F_2/semisimple_minimal12_point_upper8_18/CountSumReorder.lean')
REORDER_SHA='c0347e1d3ed6656f418f34efe3bcb20220cf0baec5fbf6d5dde66c64f9f4a564'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=48)
 a=ap.parse_args();output,result_path=ROOT/a.output,ROOT/a.result
 assert not output.exists()and not result_path.exists()
 assert sha(ROOT/REL)==SOURCE_SHA and sha(ROOT/REORDER)==REORDER_SHA
 pins=closure(ROOT/REL);support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in PRIORS:
  p=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(p)==h
  r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  add(str(p.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for q,digest in value.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 assert sha(ROOT/CORE_REUSE)==CORE_REUSE_SHA;add(str(CORE_REUSE),CORE_REUSE_SHA)
 core=json.loads((ROOT/CORE_REUSE).read_text());item=core['record']
 assert core['source_sha256']=='4abbdaa4e95660f60c0a67930ca309c629f7a7fd7b58a210b18fa6d8d1d1fa73'
 assert item['returncode']==0 and all(set(v)<=STD for v in item['exact_public_axiom_gates'].values())
 for p,h in[(core['source'],core['source_sha256']),(item['olean_path'],item['olean_sha256']),(item['log_path'],item['log_sha256'])]:add(p,h)
 objects[core['source']]=item['olean_path']
 reorder_reuse=Path('results/sl3_F_2/semisimple_minimal12_point_upper8_18/actual_counts_sum_reorder_reuse.json')
 assert sha(ROOT/reorder_reuse)=='1149f8cbc11fb056adaaa0b61694cc1f20eef88cc261ac29d3ce2795e4d013f7';add(str(reorder_reuse),sha(ROOT/reorder_reuse))
 reorder=json.loads((ROOT/reorder_reuse).read_text());item=reorder['record'];assert reorder['source']==str(REORDER)and reorder['source_sha256']==REORDER_SHA
 assert set(item['exact_public_axiom_gates'])=={'Sl3Rank.Sem12Upper8Arithmetic.count_total_reordered'}and all(set(v)<=STD for v in item['exact_public_axiom_gates'].values())
 for p,h in[(reorder['source'],reorder['source_sha256']),(item['olean_path'],item['olean_sha256']),(item['log_path'],item['log_sha256'])]:add(p,h)
 objects[reorder['source']]=item['olean_path']

 for p,h in support.items():assert sha(ROOT/p)==h,p
 tools={str(Path(__file__).relative_to(ROOT)):sha(__file__),
  'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py'),
  'code/sl3_F_2/verify_sem12_forced_zero_actual_lean.py':sha(ROOT/'code/sl3_F_2/verify_sem12_forced_zero_actual_lean.py')}
 output.mkdir(parents=True);lib=output/'lib';cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib'
 for source,obj in objects.items():
  target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/obj)
 for source in pins:
  if source in {str(REL),str(REORDER)}or source in objects:continue
  freshflag=flaglib/Path(source).relative_to('lean').with_suffix('.olean')
  obj=freshflag if source.startswith('lean/sl3_F_2/flag_near5_exclusion18/')and freshflag.is_file()else cache/Path(source).relative_to('lean').with_suffix('.olean')
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
   if not target.exists():target.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 start,tick=utc(),time.monotonic();built={};gates={}
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 for source in [REL]:
  target=lib/source.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
  cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/source)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
  text=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(text)
  local={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-12000:]
  if source==REORDER:
   assert set(local)=={'Sl3Rank.Sem12Upper8Arithmetic.count_total_reordered'}and all(v<=STD for v in local.values()),local
  else:
   countmeta=json.loads((ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/actual_count_verification.json').read_text());allowed=set(countmeta['qualified_axioms'])
   assert len(allowed)==74 and set(local)=={THEOREM}and local[THEOREM]==allowed,local
  gates.update(local);built[str(source)]=dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
  print(source.name,'PASS',flush=True)
 for table in[pins,support,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ACTUAL_ORIGINAL_CANONICAL_HIGH_POINT_HISTOGRAM_INPUT_COUNTS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,accepted_generic_sum_reordering_object_authenticated_and_reused=True,formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_source_object_log_and_input_hashes=support,inherited_cached_dependency_olean_hashes=cached,frozen_manual_source_hashes={str(REL):SOURCE_SHA,str(REORDER):REORDER_SHA},rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},qualified_axioms=sorted(gates[THEOREM]),new_native_premises=0,all_original_selected_and_outside_full_factors_retained=True,own_weight_at_least_nine_explicit=True,no_own_six_or_bounded_natural_count_premise=True,actual_fifteen_point_floors_and35_pencil_caps_and3_FLAG_no5_proved=True,actual_upper_eight_proved=False,whole_SEM12_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
