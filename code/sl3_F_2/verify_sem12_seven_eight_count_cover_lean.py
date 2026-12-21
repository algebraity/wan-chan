"""Separate bounded native-free arithmetic pilot and complete96-histogram cover."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from generate_sem12_seven_eight_count_cover_lean import NAME,DATA,DATA_SHA,PRE,export

REL=Path('lean/sl3_F_2')/NAME
BOUNDS=REL/'count_bounds_verification.json'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--bounds-sha',required=True)
 ap.add_argument('--cpu',type=int,default=52);ap.add_argument('--mode',choices=['pilot','full'],required=True)
 ap.add_argument('--reuse',type=Path);a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result
 assert not output.exists()and not destination.exists()
 assert sha(ROOT/BOUNDS)==a.bounds_sha
 prior=json.loads((ROOT/BOUNDS).read_text())
 assert prior['status']=='ACTUAL_ORIGINAL_SEVEN_EIGHT_HISTOGRAM_INPUTS_AND_COMPLETE_UNBOUNDED_DIGIT_RECONSTRUCTION_LEAN_PASS'
 assert prior['new_native_premises']==0
 exports=export();byte_exports={};pins={}
 names=['CountSmallCaps.lean','CountCandidates.lean','SevenEightCountBlock12_11.lean']if a.mode=='pilot'else list(exports)
 for name in names:
  p=ROOT/REL/name;assert p.read_text()==exports[name];byte_exports[str(p.relative_to(ROOT))]=sha(p)
 pins=closure(ROOT/REL/('SevenEightCountBlock12_11.lean'if a.mode=='pilot'else'CountCoverMain.lean'))
 inherited={};objects={};allprior={}
 for key,table in prior.items():
  if key.endswith('hashes')and isinstance(table,dict):
   for p,h in table.items():
    if isinstance(h,str):
     if p in allprior:assert allprior[p]==h,p
     allprior[p]=h
 for source,item in prior['rebuilt_objects_and_logs'].items():
  allprior[item['olean_path']]=item['olean_sha256'];allprior[item['log_path']]=item['log_sha256']
 support={str(BOUNDS):a.bounds_sha,str(DATA):DATA_SHA}
 cache=ROOT/'lean/.lake/build/lib/lean'
 for source,h in pins.items():
  if source in byte_exports:continue
  assert source in prior['formal_source_hashes']and h==prior['formal_source_hashes'][source],source
  rel=Path(source).relative_to('lean').with_suffix('.olean')
  if source in prior['rebuilt_objects_and_logs']:
   item=prior['rebuilt_objects_and_logs'][source];p=ROOT/item['olean_path']
   support[item['log_path']]=item['log_sha256']
  elif source.startswith('lean/sl3_F_2/'):
   matches=[ROOT/p for p in allprior if p.endswith('/'+str(rel))and(ROOT/p).is_file()]
   assert matches,source;p=matches[0]
  else:p=cache/rel
  assert p.is_file(),p;key=str(p.relative_to(ROOT));digest=sha(p)
  if source.startswith('lean/sl3_F_2/'):assert key in allprior and allprior[key]==digest,(source,key)
  objects[source]=key;inherited[key]=digest
 for p,h in support.items():assert sha(ROOT/p)==h,p
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/generate_sem12_seven_eight_count_cover_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 output.mkdir(parents=True);lib=output/'lib';lib.mkdir()
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));built={};reused={};parsed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  reuse=json.loads((ROOT/a.reuse).read_text());support[str(a.reuse)]=sha(ROOT/a.reuse)
  assert reuse['new_native_premises']==0
  for source,item in reuse['rebuilt_objects_and_logs'].items():
   assert source in byte_exports and sha(ROOT/source)==reuse['formal_source_hashes'][source]
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 def headroom():
  while True:
   available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
   if available>=26:break
   print('WAIT_HEADROOM',round(available,3),flush=True);time.sleep(10)
  for p in Path('/proc').iterdir():
   if not p.name.isdigit():continue
   try:
    args=(p/'cmdline').read_bytes().split(b'\0')
    assert not(args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(p.name))=={a.cpu}),str(p)
   except(FileNotFoundError,ProcessLookupError,PermissionError):pass
 for name in names:
  source=str(REL/name);p=ROOT/source;target=lib/Path(source).relative_to('lean').with_suffix('.olean')
  if source in reused:
   item=reused[source];text=(ROOT/item['log_path']).read_text()
  else:
   headroom();t0=time.monotonic()
   cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(p)],cwd=ROOT,env=env,capture_output=True,text=True)
   text=cp.stdout+cp.stderr;log=output/(p.stem+'.log');log.write_text(text)
   assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-18000:]
   item=dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,returncode=cp.returncode)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",text):gates[n]=set()
  if name=='CountSmallCaps.lean':wanted={PRE+n for n in ['seven_eight_tight_small_caps','all_natural_seven_eight_counts_have_small_parameters']}
  elif name=='CountCandidates.lean':wanted={PRE+'countCandidate_spec'}
  elif name=='CountCoverMain.lean':wanted={PRE+n for n in ['every_bounded_seven_eight_count_is_candidate','every_natural_seven_eight_count_is_candidate']}
  else:
   suffix=p.stem.removeprefix('SevenEightCountBlock');s,b=suffix.split('_');wanted={PRE+f'seven_eight_count_block_{s}_{b}'}
  assert set(gates)==wanted and all(v<=STD for v in gates.values()),gates
  parsed.update(gates);built[source]=item
  progress=dict(status='PARTIAL_SEVEN_EIGHT_COUNT_COVER_SOURCE_PROGRESS_LEAN_PASS',new_native_premises=0,formal_source_hashes=pins,rebuilt_objects_and_logs=built)
  (output/'accepted_source_progress.json').write_text(json.dumps(progress,indent=2)+'\n')
  print(name,'PASS',round(item.get('elapsed_seconds',0),6),flush=True)
 for table in[pins,support,tools,inherited,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 reexport=export()
 for name in names:assert(ROOT/REL/name).read_text()==reexport[name]
 result=dict(status=('SEVEN_EIGHT_SMALL_CAPS_AND_NONTRIVIAL96_CANDIDATE_PILOT_LEAN_PASS'if a.mode=='pilot'else'ALL_NATURAL_SEVEN_EIGHT_COUNTS_EXACT96_CANDIDATE_COVER_LEAN_PASS'),started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built)-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_support_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in parsed.items()},new_native_premises=0,finite_parameter_sizes=[21,729,3,3,2],distinct_parameter_tuples=275562,kernel_blocks=1 if a.mode=='pilot' else 483,pilot_block=[12,11]if a.mode=='pilot'else None,complete_unbounded_natural_histogram_cover_proved=a.mode=='full',actual14orbit_and_full_factor_extraction_pending=True,actual_point7_8_exclusion_proved=False,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
