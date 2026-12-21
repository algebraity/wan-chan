"""Compose the completed augmented family, retaining exactly genuine2240."""
import argparse,fcntl,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point6_actual_family_key_adapters18'
REL=Path('lean/sl3_F_2')/NAME/'OneFamilyRemaining.lean'
SOURCE_SHA='49841b634ec62f32214d7475816a885cce459982951e6cbcbfb4c71bec09796f'
PRE='Sl3Rank.Sl3.Sem12FamilyCover.'
SAT={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--two-sha',required=True);ap.add_argument('--augmented-sha',required=True)
 ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=48);ap.add_argument('--memory-mb',type=int,default=6000)
 a=ap.parse_args();output,result_path=ROOT/a.output,ROOT/a.result;assert not output.exists()and not result_path.exists()
 assert sha(ROOT/REL)==SOURCE_SHA
 assert a.memory_mb in (6000,12000)
 support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for filename,digest in [('two_remaining_verification.json',a.two_sha),('augmented384_verification.json',a.augmented_sha)]:
  path=ROOT/'lean/sl3_F_2'/NAME/filename;assert sha(path)==digest
  r=json.loads(path.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  if filename=='two_remaining_verification.json':
   assert r['remaining_explicit_family_premises']==[4,5];old_gates=r['exact_public_axiom_gates']
  else:assert r['exact_families_instantiated']==[5]and r['exact_family_sizes']==[384]
  add(str(path.relative_to(ROOT)),digest)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for p,h in value.items():
     if isinstance(h,str):add(p,h)
  for source,item in r['rebuilt_objects_and_logs'].items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 for p,h in support.items():assert sha(ROOT/p)==h,p
 pins=closure(ROOT/REL);suffix_objects={}
 for p,h in support.items():
  if p.endswith('.olean')and'/sl3_F_2/'in p:
   module='lean/sl3_F_2/'+p.rsplit('/sl3_F_2/',1)[1][:-6]+'.lean'
   suffix_objects.setdefault(module,p)
 for source in pins:
  if source==str(REL)or not source.startswith('lean/sl3_F_2/'):continue
  assert source in support and support[source]==pins[source],source
  if source not in objects:objects[source]=suffix_objects[source]
 output.mkdir(parents=True);lib=output/'lib';cache=ROOT/'lean/.lake/build/lib/lean'
 for source,obj in objects.items():
  target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
  if not target.exists():target.symlink_to(ROOT/obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 tools={str(Path(__file__).relative_to(ROOT)):sha(__file__),'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py')}
 target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+');fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 while True:
  available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2
  conflicts=[]
  for proc in Path('/proc').iterdir():
   if not proc.name.isdigit():continue
   try:
    args=(proc/'cmdline').read_bytes().split(b'\0')
    if args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={a.cpu}:conflicts.append(proc.name)
   except(FileNotFoundError,ProcessLookupError,PermissionError):pass
  if available>=a.memory_mb/1000+20 and not conflicts:break
  print('WAIT_ONE_REMAINING_HEADROOM_OR_CPU',available,conflicts,flush=True);time.sleep(10)
 start,tick=utc(),time.monotonic();cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory='+str(a.memory_mb),'-o',str(target),str(ROOT/REL)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
 lock.close()
 text=cp.stdout+cp.stderr;log=output/'OneFamilyRemaining.log';log.write_text(text)
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-18000:]
 allowed=set(old_gates[PRE+'actual_sem_live12_point6_impossible_of_two_remaining_families'])
 assert gates=={PRE+'all_named_families_of_remaining_one':set(old_gates[PRE+'all_named_families_of_remaining_two']),PRE+'actual_sem_live12_point6_impossible_of_one_remaining_family':allowed},gates
 for table in[pins,support,tools]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ACTUAL_SEM12_POINT6_COMPOSITION_WITH_EXACTLY_ONE_EXPLICIT_FAMILY_OBLIGATION_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_source_object_log_input_and_engine_hashes=support,rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},qualified_axioms=sorted(allowed),new_native_premises=0,completed_exact_actual_families=[0,1,2,3,5,6],remaining_explicit_family_premises=[4],same_original_actual_decomposition_and_full_slots_retained=True,no_completed_frozen_leaf_rebuilt=True,unconditional_point6_exclusion_proved=False,whole_SEM12_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
