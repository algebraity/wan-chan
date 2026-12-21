"""Actual all28-center profile14 entry after the complete unbounded count cover."""
import argparse,fcntl,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
PRE='Sl3Rank.Sl3.Sem12SevenEightProfiles.'
MANUAL_SOURCE=Path('lean/sl3_F_2')/NAME/'ActualProfile14Entry.lean'
MANUAL_SHA='9ca8b6dfad227b91cda5a1bc68f4142e844fef040109ee511c50bcc216a1ae2c'
def export():
 assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA
 return {'ActualProfile14Entry.lean':(ROOT/MANUAL_SOURCE).read_text()}
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[(NAME,'count_bounds_verification.json','62fb227a3ce4b3a37c962a056c35e5179c3ceecdeb69ca98a673b42ac3c179e5'),(NAME,'profile14_verification.json','17740e886164dc738c623f172ea7074ec2cd7950bf880a3934d2bb6a7c332dac'),('semisimple_minimal12_point6_count_cover18','frame_normalization_verification.json','0b11a63341b3039f24c687b193662bc37f60848920c17470c760736d1de21894')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=53);ap.add_argument('--reuse',type=Path);ap.add_argument('--count-cover-sha',required=True);a=ap.parse_args()
 assert len(a.count_cover_sha)==64
 cover=ROOT/REL/'count_cover_verification.json';assert sha(cover)==a.count_cover_sha
 count=json.loads(cover.read_text());assert count['status']=='ALL_NATURAL_SEVEN_EIGHT_COUNTS_EXACT96_CANDIDATE_COVER_LEAN_PASS'and count['kernel_blocks']==483 and count['complete_unbounded_natural_histogram_cover_proved']and count['new_native_premises']==0
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 support={};objects={};priorpins={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for folder,name,digest in PRIORS+[(NAME,'count_cover_verification.json',a.count_cover_sha)]:
  path=Path('lean/sl3_F_2')/folder/name;assert sha(ROOT/path)==digest;r=json.loads((ROOT/path).read_text())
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
 pins=closure(ROOT/REL/'ActualProfile14Entry.lean');own=set(byte_exports);cache=ROOT/'lean/.lake/build/lib/lean'
 inherited={}
 for source,digest in pins.items():
  if source in own:continue
  assert source in support and support[source]==digest,source
  relative=Path(source).relative_to('lean').with_suffix('.olean')
  if source not in objects:
   if source=='lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/MinimalPairs.lean':
    objects[source]='.work/agent3/minimal_pair_kernel_fresh/MinimalPairs.olean'
   elif source.startswith('lean/sl3_F_2/'):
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
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 reused={};built={};printed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  r=json.loads((ROOT/a.reuse).read_text());priorpins[str(a.reuse)]=sha(ROOT/a.reuse)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 expected={'ActualProfile14Entry':{PRE+n for n in ['original_canonical_seven_eight_profile14_normalization','original_any_SEM_point7_8_profile14_normalization']}}
 lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+');fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 for name in ['ActualProfile14Entry']:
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
  assert set(gates)==expected[name],gates
  count_gates=json.loads((ROOT/REL/'count_bounds_verification.json').read_text())['exact_public_axiom_gates']
  allowed=set(count_gates['Sl3Rank.Sl3.Sem12SevenEightActualCounts.original_canonical_seven_eight_counts'])
  assert gates=={n:allowed for n in expected[name]},gates
  printed.update(gates);built[relative]=item
  (output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
  print(name,'PASS',round(item['elapsed_seconds'],6),flush=True)
 lock.close()
 for table in[pins,support,priorpins,inherited,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in export().items():assert(ROOT/REL/name).read_text()==body
 result=dict(status='ACTUAL_ALL28_SEM_POINT7_8_LIVE12_UNCONDITIONAL_PROFILE14_ENTRY_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},qualified_axioms=sorted(allowed),new_native_premises=0,all28_actual_sem_centers=True,same_original_selected_embedding_profiles_and_full_factors_retained=True,entire_outside_annihilation_retained=True,no_caller_count_candidate_or_bounded_parameter_or_profile_normalization_premise=True,canonical_selected_embedding_extracted_from_original_live12=True,one_simultaneous_full_frame_stabilizer_and_whole_slot_permutation=True,finite_domain_capacity_and_FLAG_cover_and_whole7_8_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
