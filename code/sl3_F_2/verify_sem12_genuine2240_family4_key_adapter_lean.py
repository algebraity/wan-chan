"""Exact family4 adapter for the completed actual genuine2240 collection.

No completed leaf or collection is recompiled. Every64-index map is checked and
a generic modular-index cover supplies all family indices without truncation.
"""
import argparse,concurrent.futures,fcntl,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_actual_family_glue_lean import PRIORS as GLUE_PRIORS
from resume_sem12_genuine2240_parallel_lean import ACTUAL_PRIORS,NORMAL
NAME='semisimple_minimal12_point6_actual_family_key_adapters18';REL=Path('lean/sl3_F_2')/NAME;PREFIX='Sl3Rank.Sl3.Sem12FamilyCover.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpus',default='55');ap.add_argument('--memory-mb',type=int,default=6000);ap.add_argument('--cover-sha',required=True);ap.add_argument('--glue-sha',required=True);ap.add_argument('--genuine-sha',required=True);ap.add_argument('--reuse-progress',type=Path);a=ap.parse_args();assert a.memory_mb==6000
 assert all(len(x)==64 for x in [a.cover_sha,a.glue_sha,a.genuine_sha]);cpus=list(map(int,a.cpus.split(',')));assert len(cpus)==1
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib';assert not lib.exists()and not result_path.exists();support={};objects={}
 priors=list(GLUE_PRIORS)+list(ACTUAL_PRIORS)+list(NORMAL)+[('semisimple_minimal12_point6_family_cover_packed18','verification',a.cover_sha),('semisimple_minimal12_point6_family_cover_cached18','actual_glue_verification',a.glue_sha),('semisimple_minimal12_point6_multi_round_direct_stage_targets18','verification',a.genuine_sha)]
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in priors:
  p=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(p)==h,p;r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0;add(str(p.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for q,digest in value.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
  for source,item in r.get('accepted_literal_objects_and_logs',{}).items():
   objects[source]=item['olean_path'];add(source,r['formal_source_hashes'][source]);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 for rel in ['results/sl3_F_2/semisimple_minimal12_point6_family_cover18/PARTIAL_MEMORY_RECOVERY.json','results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_ARRAY_RECOVERY.json','results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_PROFILE17_RECOVERY.json']:
  assert rel in support and sha(ROOT/rel)==support[rel];partial=json.loads((ROOT/rel).read_text());records=partial.get('completed_objects_and_logs')or{partial['source']:partial}
  for source,item in records.items():
   assert source in support and sha(ROOT/source)==support[source];assert support[item['olean_path']]==item['olean_sha256']and support[item['log_path']]==item['log_sha256'];objects[source]=item['olean_path']
 for p,h in support.items():assert sha(ROOT/p)==h,p
 exporter=ROOT/'code/sl3_F_2/generate_sem12_actual_family_key_adapters_lean.py';spec=importlib.util.spec_from_file_location('actual_key_adapter_export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);families=(4,);exports=m.export(families);own=set();byte_exports={};(ROOT/REL).mkdir(parents=True,exist_ok=True)
 for name,body in exports.items():
  p=ROOT/REL/name
  if p.exists():assert p.read_bytes()==body.encode(),p
  else:p.write_text(body)
  own.add(str(p.relative_to(ROOT)));byte_exports[str(p.relative_to(ROOT))]=sha(p)
 pins={}
 for f in families:
  for p,h in closure(ROOT/REL/f'Family{f}Adapter.lean').items():
   if p in pins:assert pins[p]==h
   pins[p]=h
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_actual_family_glue_lean.py']}
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib';cached={}
 for source in pins:
  if source in own or source in objects:continue
  rel=Path(source).relative_to('lean').with_suffix('.olean')
  matches=[p for p,h in support.items()if p.endswith('/'+str(rel))and(ROOT/p).is_file()]
  assert matches,source
  obj=ROOT/matches[0]
  assert sha(obj)==support[matches[0]]and support.get(source)==pins[source],source
  cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/rel;p.parent.mkdir(parents=True,exist_ok=True)
   if not p.exists():p.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));start,tick=utc(),time.monotonic()
 reused={}
 if a.reuse_progress:
  rp=ROOT/a.reuse_progress;partial=json.loads(rp.read_text());add(str(a.reuse_progress),sha(rp))
  for source,item in partial['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/item['olean_path']);reused[source]=item
 def compile_one(name,cpu,expected,subsets=None):
  subsets=subsets or{};source=ROOT/REL/name;target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True);t0=time.monotonic()
  if str(source.relative_to(ROOT))in reused:
   item=reused[str(source.relative_to(ROOT))];text=(ROOT/item['log_path']).read_text()
   gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
   assert 'error:'not in text and'sorryAx'not in text and set(gates)==set(expected)|set(subsets)and all(gates[n]==v for n,v in expected.items())and all(gates[n]<=v for n,v in subsets.items())
   return str(source.relative_to(ROOT)),item
  lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+');fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
  while True:
   available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
   conflicts=[]
   for proc in Path('/proc').iterdir():
    if not proc.name.isdigit():continue
    try:
     ar=(proc/'cmdline').read_bytes().split(b'\0')
     if ar[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={cpu}:conflicts.append(proc.name)
    except(FileNotFoundError,ProcessLookupError,PermissionError):pass
   if available>=26 and not conflicts:break
   print('WAIT_FAMILY5_HEADROOM_OR_CPU',available,conflicts,flush=True);time.sleep(10)
  cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True);lock.close();txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  assert cp.returncode==0 and'error:'not in txt and'sorryAx'not in txt,txt[-20000:]
  assert set(gates)==set(expected)|set(subsets)and all(gates[n]==v for n,v in expected.items())and all(gates[n]<=v for n,v in subsets.items()),gates
  return str(source.relative_to(ROOT)),dict(source_sha256=sha(source),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=cpu,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
 built={}
 for f in families:
  p,r=compile_one(f'Family{f}Types.lean',cpus[f%len(cpus)],{PREFIX+f'actualFamily{f}Key_obstruction':STD});built[p]=r;(output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
 blocks=[(f,b)for f in families for b in range((m.SIZES[f]+63)//64)]
 def worker(k):
  done={}
  for f,b in blocks[k::len(cpus)]:
   p,r=compile_one(f'Family{f}Block{b:02d}.lean',cpus[k],{},{PREFIX+f'actual_family{f}_key_block{b:02d}':STD});done[p]=r;(output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs={**built,**done},new_native_premises=0),indent=2)+'\n');(output/('worker'+str(k)+'_progress.json')).write_text(json.dumps(dict(cpu=cpus[k],completed=done),indent=2)+'\n');print('Actual key-map',f,b,'PASS',flush=True)
  return done
 with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus))as pool:
  for f in concurrent.futures.as_completed([pool.submit(worker,k)for k in range(len(cpus))]):built.update(f.result())
 for f in families:
  p,r=compile_one(f'Family{f}Adapter.lean',cpus[f%len(cpus)],{PREFIX+f'actual_family{f}_original_raw_obstructions':STD},{PREFIX+f'actual_family{f}_key_codes':STD});built[p]=r;(output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
 for table in[pins,support,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in m.export(families).items():assert(ROOT/REL/name).read_bytes()==body.encode()
 result=dict(status='GENUINE_MULTIROUND_ACTUAL_FAMILY4_EXACT_ORIGINAL_LITERAL_KEY_ADAPTER_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built)-len(reused),reused_successful_metadata_sources=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD),new_native_premises=0,exact_families_instantiated=list(families),exact_family_sizes=[m.SIZES[f]for f in families],original_full_factors_embedding_coefficients_and_same_literal_keys_retained=True,all_family_indices_covered_by_kernel_checked_modular64_blocks=True,no_external_key_layout_support_positive_or_nonzero_premise=True,other_six_families_not_assumed=True,no_completed_obstruction_leaf_rebuilt=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','qualified_axioms']},indent=2))
if __name__=='__main__':main()
