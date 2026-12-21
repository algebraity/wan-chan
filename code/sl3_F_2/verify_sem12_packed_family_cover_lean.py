"""Fresh bounded finite dispatch cover only; completed obstruction leaves are never recompiled."""
import argparse,concurrent.futures,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_pair_orbit_application_lean import PRIORS
NAME='semisimple_minimal12_point6_family_cover_packed18';REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12FamilyCover.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpus',default='51');ap.add_argument('--memory-mb',type=int,default=6000);a=ap.parse_args()
 cpus=list(map(int,a.cpus.split(',')));assert cpus and len(cpus)==len(set(cpus))
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib';assert not lib.exists()and not result_path.exists()
 support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in PRIORS:
  p=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(p)==h,p;r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0;add(str(p.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for q,digest in value.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 snapshot=Path('results/sl3_F_2/semisimple_minimal12_point6_family_cover18/PARTIAL_MEMORY_RECOVERY.json');assert sha(ROOT/snapshot)=='cef5cba690fe201f654ee6c452c95279dfc02fe092dcfa5f143cc6b6d4f6ff71'
 partial=json.loads((ROOT/snapshot).read_text());add(str(snapshot),sha(ROOT/snapshot))
 for source,item in partial['completed_objects_and_logs'].items():
  add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);objects[source]=item['olean_path']
 array_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_ARRAY_RECOVERY.json');assert sha(ROOT/array_partial_path)=='045e4f18cc78a6bb9a784af29e1a1af9801b0a68fa7ad34cf06f3f5c116e8d4f'
 array_partial=json.loads((ROOT/array_partial_path).read_text());add(str(array_partial_path),sha(ROOT/array_partial_path))
 add(array_partial['source'],array_partial['source_sha256']);add(array_partial['olean_path'],array_partial['olean_sha256']);add(array_partial['log_path'],array_partial['log_sha256']);objects[array_partial['source']]=array_partial['olean_path']
 profile_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_PROFILE17_RECOVERY.json');assert sha(ROOT/profile_partial_path)=='e1c3af3d799b4fe40786dfad560136c048c9bb138db3be8f653ee75e54acb037'
 profile_partial=json.loads((ROOT/profile_partial_path).read_text());add(str(profile_partial_path),sha(ROOT/profile_partial_path))
 for source,item in profile_partial['completed_objects_and_logs'].items():
  add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);objects[source]=item['olean_path']
 for p,h in support.items():assert sha(ROOT/p)==h,p
 exporter=ROOT/'code/sl3_F_2/generate_sem12_packed_family_cover_lean.py';spec=importlib.util.spec_from_file_location('finite_family_export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 exports=m.export();original_exporter=ROOT/'code/sl3_F_2/generate_sem12_obstruction_family_cover_lean.py';original=importlib.util.spec_from_file_location("old_frozen_export",original_exporter);old=importlib.util.module_from_spec(original);original.loader.exec_module(old);groups,inputs=old.load();own=set();byte_exports={};(ROOT/REL).mkdir(parents=True,exist_ok=True)
 for name,body in exports.items():
  p=ROOT/REL/name
  if p.exists():assert p.read_bytes()==body.encode(),p
  else:p.write_text(body)
  own.add(str(p.relative_to(ROOT)));byte_exports[str(p.relative_to(ROOT))]=sha(p)
 pins=closure(ROOT/REL/'Main.lean');tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_pair_orbit_application_lean.py',original_exporter]}
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib';cached={}
 for source in pins:
  if source in own or source in objects:continue
  rel=Path(source).relative_to('lean').with_suffix('.olean');f=flaglib/rel;obj=f if source.startswith('lean/sl3_F_2/')and f.is_file()else cache/rel
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/rel;p.parent.mkdir(parents=True,exist_ok=True)
   if not p.exists():p.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));start,tick=utc(),time.monotonic()
 def compile_one(name,cpu,expected):
  source=ROOT/REL/name;target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True);t0=time.monotonic()
  cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True);txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  assert cp.returncode==0 and'error:'not in txt and'sorryAx'not in txt,txt[-20000:]
  assert set(gates)==set(expected)and all(v<=STD for v in gates.values()),gates
  return str(source.relative_to(ROOT)),dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=cpu,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
 built=dict([compile_one('PackedLookup.lean',cpus[0],[PREFIX+'packDigits_lookup'])])
 p,r=compile_one('PackedData.lean',cpus[0],[PREFIX+n for n in ['familyPackedKeys_eq','familyPackedDispatch_eq','familyKeyCode_bounds','familyDispatchCode_bounds','packed_family_lookup_eq','packed_dispatch_lookup_eq','packedDispatchCode_eq','packedDispatchFamily_eq','packedDispatchIndex_eq','original_dispatch_of_packed']]);built[p]=r
 def worker(k):
  done={}
  for i in list(range(17,40))[k::len(cpus)]:
   p,r=compile_one(f'Chunk{i:02d}.lean',cpus[k],[PREFIX+f'family_dispatch_packed_{i:02d}']);done[p]=r;(output/('worker'+str(k)+'_progress.json')).write_text(json.dumps(dict(cpu=cpus[k],completed=done),indent=2)+'\n');print('Finite packed dispatch',i,'PASS',flush=True)

  return done
 with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus))as pool:
  for f in concurrent.futures.as_completed([pool.submit(worker,k)for k in range(len(cpus))]):built.update(f.result())
 p,r=compile_one('Main.lean',cpus[0],[PREFIX+'all_family_dispatches_packed',PREFIX+'every_representative_in_named_family_packed']);built[p]=r
 for table in[pins,support,inputs,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in m.export().items():assert(ROOT/REL/name).read_bytes()==body.encode()
 result=dict(status='ALL8964_REPRESENTATIVES_KERNEL_PACKED_EXACT_SEVEN_FAMILY_LITERAL_INDEX_DISPATCH_COVER_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=26,authenticated_completed_sources_reused=19,formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD),new_native_premises=0,exact_family_sizes=old.SIZES,exact_family_names=old.FAMILIES,exact_ordered_family_keys=groups,all8964_representatives_checked_against_same_Lean_predicate=True,every_family_index_bound_and_exact_original_key_kernel_checked=True,completed_obstruction_leaves_rebuilt=0,actual_family_collection_key_bridges_pending=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_ordered_family_keys','qualified_axioms']},indent=2))
if __name__=='__main__':main()
