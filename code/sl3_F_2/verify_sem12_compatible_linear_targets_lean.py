"""Rebuild immutable1018linear proofs with one compatible import change.

This is necessary because the frozen legacy linear and minor modules export the
same auto-generated Decidable instance name and cannot be jointly imported.
All originals remain unchanged; new copies preserve their exact theorem bodies.
"""
import argparse,concurrent.futures,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_forced_zero_actual_lean import PRIORS as ACTUAL_PRIORS
BASE='semisimple_minimal12_point6_minor_obstruction18'
NAME='semisimple_minimal12_point6_linear_compatible_targets18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12SlotMinors.'
ACTUAL_PREFIX='Sl3Rank.Sl3.Sem12ProfileCounts.'
PRIORS=list(ACTUAL_PRIORS)+[('semisimple_minimal12_point6_count_cover18','algebraic_actual_verification','59beeb89bd257c7f646451dcbb1b76686273d378769577ce017ac81589efea92'),
 ('semisimple_minimal12_point6_plain_linear_targets18','verification','e5a18cb3d2012b2f1541f34aa8a4f9e7e4756cb047fbb85de62c8c890b9dfa9b'),
 ('semisimple_minimal12_point6_extra_linear_targets18','verification','9b029d833f417bfb1b9c15fb0144fe68a596942e87fc06effd8cdda147c36c65'),
 ('semisimple_minimal12_point6_linear_target_obstruction18','verification','cb173ec298a988b9c177e570f10446ebaa200f9131fccb6f83011afc5154fc44')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpus',default='50,51');ap.add_argument('--memory-mb',type=int,default=6000);a=ap.parse_args()
 cpus=list(map(int,a.cpus.split(',')));assert cpus and len(cpus)==len(set(cpus))and a.memory_mb>0
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib';assert not lib.exists()and not result_path.exists()
 support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in PRIORS:
  path=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(path)==h,path
  r=json.loads(path.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  add(str(path.relative_to(ROOT)),h)
  for k,v in r.items():
   if k.endswith('hashes')and isinstance(v,dict):
    for p,digest in v.items():
     if isinstance(digest,str):add(p,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib'
 exporter=ROOT/'code/sl3_F_2/generate_sem12_compatible_linear_targets_lean.py'
 spec=importlib.util.spec_from_file_location('compatible_linear_export',exporter);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 cases,mapping=module.load();assert len(cases)==1018
 case_sha=hashlib.sha256(json.dumps(cases,separators=(',',':')).encode()).hexdigest()
 for p,h in support.items():assert sha(ROOT/p)==h,p
 start,tick=utc(),time.monotonic();own=set();byte_exports={};generated={}
 for index,case in enumerate(cases):
  exported=module.export(case);assert len(exported)==1
  name,body=next(iter(exported.items()));p=ROOT/REL/name
  if p.exists():assert p.read_bytes()==body.encode(),p
  else:p.write_text(body)
  generated[case]=p;byte_exports[str(p.relative_to(ROOT))]=sha(p)
  own.add(str(p.relative_to(ROOT)))
  if index%100==0:print('Generated',index+1,'/1018',flush=True)
 collection=ROOT/REL/'Main.lean';text=module.collection_source()
 if collection.exists():assert collection.read_bytes()==text.encode()
 else:collection.write_text(text)
 own.add(str(collection.relative_to(ROOT)));byte_exports[str(collection.relative_to(ROOT))]=sha(collection)
 pins=closure(collection)
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_sem12_algebraic_actual_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p in own or p in objects:continue
  flagobj=flaglib/Path(p).relative_to('lean').with_suffix('.olean')
  obj=flagobj if p.startswith('lean/sl3_F_2/')and flagobj.is_file()else cache/Path(p).relative_to('lean').with_suffix('.olean')
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if p.startswith('lean/sl3_F_2/'):
   target=lib/Path(p).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
   if not target.exists():target.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));allowed=STD
 def compile_one(source,cpu,expected):
  target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
  t0=time.monotonic();cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True)
  txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:{x.strip()for x in z.split(',')}for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  record=dict(olean_path=str(target.relative_to(ROOT)),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=cpu,returncode=cp.returncode,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
  ok=cp.returncode==0 and 'error:'not in txt and 'sorryAx'not in txt and gates==expected
  if ok:record['olean_sha256']=sha(target)
  else:record['failure_excerpt']=txt[-20000:]
  return ok,record
 fresh=list(cases)
 def worker(index):
  done={};failed={};subset=fresh[index::len(cpus)]
  for case in subset:
   label='_'.join(map(str,case));expected={PREFIX+'linearLeaf_'+label+'_'+n:STD for n in['good','ordinary_impossible']}
   source=generated[case];ok,record=compile_one(source,cpus[index],expected)
   (done if ok else failed)[str(source.relative_to(ROOT))]=record
   (output/('worker'+str(index)+'_progress.json')).write_text(json.dumps(dict(cpu=cpus[index],completed=done,failed=failed),indent=2)+'\n')
   print('Worker',cpus[index],source.stem,'PASS'if ok else'FAILED',len(done),'+',len(failed),'/',len(subset),flush=True)
  return done,failed
 built={};failed={}
 with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus))as pool:
  futures=[pool.submit(worker,i)for i in range(len(cpus))]
  for future in concurrent.futures.as_completed(futures):
   done,bad=future.result();built.update(done);failed.update(bad)
 assert not failed,failed
 assert len(built)==1018
 expected={ACTUAL_PREFIX+'all_compatible_linear_good':STD,ACTUAL_PREFIX+'all1018_compatible_linear_actual_raw_impossible':STD}
 ok,record=compile_one(collection,cpus[0],expected);assert ok,record
 built[str(collection.relative_to(ROOT))]=record
 for table in[pins,support,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ALL1018_COMPATIBLE_LINEAR_COMPLETE_ACTUAL_ORIGINAL_RAW_CASE_EXCLUSIONS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1019,literal_case_count=1018,exact_ordered_literal_cases=cases,ordered_literal_cases_sha256=case_sha,formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,qualified_axioms=sorted(allowed),exact_new_public_axiom_gate_count=2038,new_native_premises=0,original_legacy1018_sources_objects_receipts_and_proof_bodies_preserved=True,only_leaf_source_change_is_importing_compatible_explicit_instance_core=True,all1018_actual_profile_full_basis_and_tensor_target_matches_kernel_checked=True,all_actual_leaf_exclusions_use_same_original_factors_embedding_and256_coefficients=True,no_extra_diagonal_support_positive_nonzero_or_layout_match_premise=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','qualified_axioms','exact_ordered_literal_cases']},indent=2))
if __name__=='__main__':main()
