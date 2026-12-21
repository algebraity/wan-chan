"""Two new14-profile sources, reusing all prior actual maps and full original slots."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from generate_sem12_seven_eight_profile14_lean import NAME,DATA,DATA_SHA,ACTION_SOURCE,ACTION_SHA,PRE,export
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[('count_bounds_verification.json','62fb227a3ce4b3a37c962a056c35e5179c3ceecdeb69ca98a673b42ac3c179e5'),('count_cover_pilot_verification.json','6b65deae2b34e6ff284c247d8ff6f53d0e4d8194168a86d9a5c34de0e6b88aae')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=53);ap.add_argument('--reuse',type=Path);a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 support={str(DATA):DATA_SHA,str(ACTION_SOURCE):ACTION_SHA};objects={};priorpins={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for name,digest in PRIORS:
  path=REL/name;assert sha(ROOT/path)==digest;r=json.loads((ROOT/path).read_text())
  assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0;priorpins[str(path)]=digest
  for key,table in r.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if isinstance(h,str):pin(p,h)
  for source,item in r['rebuilt_objects_and_logs'].items():
   objects[source]=item['olean_path'];pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
 exports=export();byte_exports={}
 for name,text in exports.items():
  path=ROOT/REL/name;assert path.read_text()==text;byte_exports[str(path.relative_to(ROOT))]=sha(path)
 pins=closure(ROOT/REL/'Physical14Normalization.lean');own=set(byte_exports);cache=ROOT/'lean/.lake/build/lib/lean'
 inherited={}
 for source,digest in pins.items():
  if source in own:continue
  assert source in support and support[source]==digest,source
  relative=Path(source).relative_to('lean').with_suffix('.olean')
  if source not in objects:
   if source.startswith('lean/sl3_F_2/'):
    matches=[p for p in support if p.endswith('/'+str(relative))and(ROOT/p).is_file()];assert matches,source
    objects[source]=matches[0]
   else:objects[source]=str((cache/relative).relative_to(ROOT))
  obj=ROOT/objects[source];assert obj.is_file(),obj;digest=sha(obj)
  assert objects[source]in support and support[objects[source]]==digest,(source,objects[source])
  inherited[objects[source]]=digest
 for p,h in support.items():assert sha(ROOT/p)==h,p
 output.mkdir(parents=True);lib=output/'lib';lib.mkdir()
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/generate_sem12_seven_eight_profile14_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 reused={};built={};printed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  r=json.loads((ROOT/a.reuse).read_text());priorpins[str(a.reuse)]=sha(ROOT/a.reuse)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 expected={'Finite14Normalization':{PRE+n for n in ['normalization_count_witnesses96','representative14_multiplicities','finite_profile14_normalization']},'Physical14Normalization':{PRE+'original_candidate_profile14_normalization'}}
 for name in ['Finite14Normalization','Physical14Normalization']:
  source=ROOT/REL/(name+'.lean');relative=str(source.relative_to(ROOT))
  if relative in reused:item=reused[relative];text=(ROOT/item['log_path']).read_text()
  else:
   while True:
    available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
    if available>=26:break
    print('WAIT_HEADROOM',round(available,3),flush=True);time.sleep(10)
   for proc in Path('/proc').iterdir():
    if not proc.name.isdigit():continue
    try:
     args=(proc/'cmdline').read_bytes().split(b'\0');assert not(args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={a.cpu}),str(proc)
    except(FileNotFoundError,ProcessLookupError,PermissionError):pass
   target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');before=time.monotonic()
   cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(source)],cwd=ROOT,env=env,capture_output=True,text=True)
   text=cp.stdout+cp.stderr;log=output/(name+'.log');log.write_text(text)
   assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-18000:]
   item=dict(source_sha256=sha(source),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  assert set(gates)==expected[name]and all(v<=STD for v in gates.values()),gates
  printed.update(gates);built[relative]=item
  (output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
  print(name,'PASS',round(item['elapsed_seconds'],6),flush=True)
 for table in[pins,support,priorpins,inherited,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in export().items():assert(ROOT/REL/name).read_text()==body
 result=dict(status='EXACT96_CANDIDATE_TO14_PROFILES_AND_SAME_ORIGINAL_FULL_FACTOR_TRANSPORT_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=2-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,checked_candidate_count=96,ordered_profile_representatives=14,existing_actual_tensor_actions_reused=12,same_original_decomposition_embedding_and_whole_slot_permutation_retained=True,all_outside_slots_fixed_and_full_lifts_preserved=True,exact96_candidate_membership_premise_explicit=True,complete_unbounded96_count_cover_and_actual7_8_exclusion_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
