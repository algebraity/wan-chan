"""Compile only unproved explicit seven/eight ordinary leaves with bounded memory."""
import argparse,hashlib,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from generate_sem12_seven_eight_literal_family_lean import NAME,REFERENCES,all_cases,export

PRE='Sl3Rank.Sl3.Sem12SevenEightSlots.'
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[('original_slot_verification.json','766520ccc8b2936dcb47836f188a760b756f84fee7a93612f7f11123cadd58e7'),
 ('full_factor_source_verification.json','2cec2e94d4b0139076c0792ad5a7b49afdc62981e9b2bed00a5287237db53f1c'),
 ('physical_slot_verification.json','b0c7d3f2ae4232672930accbbb032a0fe591d7470b736a99f6b433e0a06a8611'),
 ('physical_minor_chains_verification.json','1dd01e22baf5a14d7e65f07ff62af9003abd3d231c696fdd1d1f6eafa07a0263'),
 ('linear_targets_verification.json','7f82f5b836dfaac2306c55f975f1d41e93f7114b2c77bd04538c8ba8542cc3ba'),
 ('first_linear_verification.json','b172790e588beadc056d641c4356464664f947623926bb846695b02f432c7137'),
 ('first_minor_verification.json','3c74c233b9de74b3791f68f75bfb8a76f9da4978e9ac4c85ea9c7abf857279a9')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=57);a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 support={};objects={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for filename,digest in PRIORS:
  path=ROOT/REL/filename;assert sha(path)==digest;pin(str(path.relative_to(ROOT)),digest);d=json.loads(path.read_text())
  assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  for key,table in d.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if isinstance(h,str):pin(p,h)
  built=d.get('rebuilt_objects_and_logs')or{d['source']:dict(olean_path=d['rebuilt_olean_path'],olean_sha256=d['rebuilt_olean_sha256'],log_path=d['compile_log_path'],log_sha256=d['compile_log_sha256'])}
  for source,item in built.items():objects[source]=item['olean_path'];pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
 for p,h in support.items():assert sha(ROOT/p)==h,p
 preparation=ROOT/REL/'literal_family_preparation.json';prepared=json.loads(preparation.read_text());pin(str(preparation.relative_to(ROOT)),sha(preparation))
 cases=all_cases();exports={};metadata={};pins={};own=set()
 for kind,case in cases:
  name,text,meta=export(kind,case);source=REL/name
  assert(ROOT/source).read_text()==text and sha(ROOT/source)==prepared['records'][name]['source_sha256'],source
  exports[str(source)]=sha(ROOT/source);metadata[str(source)]=meta
  if not meta['reused_frozen_first']:own.add(str(source))
  pins.update(closure(ROOT/source))
 assert len(own)==393
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),ROOT/'code/sl3_F_2/generate_sem12_seven_eight_literal_family_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 tools.update({p:h for p,h in REFERENCES.values()})
 output.mkdir(parents=True);lib=output/'lib';private=lib/'sl3_F_2'/NAME;private.mkdir(parents=True)
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for source in pins:
  if source in own or source in objects:continue
  obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True)
   if not p.exists():p.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 built={};failed={};start,tick=utc(),time.monotonic()
 for source in sorted(own):
  while True:
   available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
   conflict=[]
   for p in Path('/proc').iterdir():
    if not p.name.isdigit():continue
    try:
     args=(p/'cmdline').read_bytes().split(b'\0')
     if args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(p.name))=={a.cpu}:conflict.append(p.name)
    except(FileNotFoundError,PermissionError,ProcessLookupError):pass
   if available>=26 and not conflict:break
   (output/'headroom_wait.json').write_text(json.dumps(dict(available_gib=available,conflicts=conflict,waiting_for_source=source,updated_utc=utc()),indent=2)+'\n');time.sleep(10)
  name=Path(source).stem;target=private/(name+'.olean');assert not target.exists()
  assert sha(ROOT/source)==exports[source]
  before=time.monotonic();cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/source)],cwd=ROOT,env=env,capture_output=True,text=True)
  text=cp.stdout+cp.stderr;log=output/(name+'.log');log.write_text(text)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  meta=metadata[source];namespace=PRE+meta['namespace']+'.'
  if meta['kind']=='linear':expected={namespace+n for n in ['checkedTarget_good','checkedTarget_matches_actual','checkedTarget_ordinary_impossible','checkedTarget_actual_original_impossible']}
  else:expected={namespace+n for n in ['checkedRowsBlock'+str(i)for i in range(8)]+['literalSourceRows_eq','literalSourceRhs_eq']+['checkedStage'+str(i)for i in range(meta['stages'])]+['checkedTarget_good','checkedTarget_ordinary_impossible']}
  ok=cp.returncode==0 and'error:'not in text and'sorryAx'not in text and set(gates)==expected and all(v<=STD for v in gates.values())
  record=dict(olean_path=str(target.relative_to(ROOT)),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before,returncode=cp.returncode,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},kind=meta['kind'],case=meta['case'])
  if ok:record['olean_sha256']=sha(target);built[source]=record
  else:record['failure_excerpt']=text[-16000:];failed[source]=record
  assert sha(ROOT/source)==exports[source]
  (output/'progress.json').write_text(json.dumps(dict(cpu=a.cpu,completed=built,failed=failed,prior_frozen_literals_reused=2,expected_fresh_literals=393),indent=2)+'\n')
  print(name,'PASS'if ok else'REJECTED',len(built),'+',len(failed),'/393',round(record['elapsed_seconds'],3),flush=True)
 assert not failed,failed
 for table in[pins,support,tools,cached,exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ALL395_EXPLICIT_SEVEN_EIGHT_ORDINARY_ORIGINAL588_LITERAL_EXCLUSIONS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built),reused_frozen_first_literals=2,linear_literal_count=325,physical_minor_literal_count=70,exact_ordered_literal_cases=cases,formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=exports,authenticated_prior_source_object_log_input_hashes=support,inherited_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD),new_native_premises=0,original_product_source_dimension=588,all256_full_coefficients_retained=True,no_completed_leaf_rebuilt=True,every_new_kernel_memory_cap_mb=6000,actual_count_orbit_tight_near_FLAG_line_capacity_cover_pending=True,actual_SEM12_point7_8_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_ordered_literal_cases']},indent=2))

if __name__=='__main__':main()
