"""Compose exact viable-pair/certificate cover with actual original-factor normalization."""
import argparse,fcntl,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REL=Path('lean/sl3_F_2')/NAME
PRE='Sl3Rank.Sl3.Sem12SevenEightLineModes.'
FILES=['LineViablePairCoverMain','ActualLineCover']
PUBLIC={
 'LineViablePairCoverMain':{PRE+'all5670_viable_side_addresses',PRE+'all15_compatible_viable_pair_dispatch',PRE+'all266_verified_line_applications',PRE+'compatible_viable_pair_verified'},
 'ActualLineCover':{PRE+'actual_original_remaining15_impossible_of_mode_row_consequences',PRE+'actual_all_SEM_point7_8_impossible_of_mode_row_consequences'}}


def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=55)
 ap.add_argument('--pair-receipt-sha',required=True)
 a=ap.parse_args();out,destination=ROOT/a.output,ROOT/a.result
 assert not out.exists()and not destination.exists()
 pair_path=REL/'viable_pair_cover_verification.json'
 pair_digest=a.pair_receipt_sha;assert sha(ROOT/pair_path)==pair_digest
 priors=[(pair_path,pair_digest),(REL/'actual_viable_modes_verification.json','7176336f4540c41339d69b41dc7ab8924a90cbbb79144bd70104b717fd9c0295'),(REL/'viable_pair_core_verification.json','30cc08b237258ef5906b0b0b78b9c94e526c9771b00c17ccb3adb7b9b0c8df93')]
 inventories=[]
 for path,digest in priors:
  assert sha(ROOT/path)==digest
  inventory=json.loads((ROOT/path).read_text());assert inventory['status'].endswith('LEAN_PASS')and inventory['new_native_premises']==0
  inventories.append(inventory)
 support={};object_by_source={}
 for inventory in inventories:
  for key,table in inventory.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if isinstance(h,str):
      if p in support:assert support[p]==h
      support[p]=h
  for source,item in inventory['rebuilt_objects_and_logs'].items():
   support[item['olean_path']]=item['olean_sha256'];support[item['log_path']]=item['log_sha256'];object_by_source[source]=item['olean_path']
 pins=closure(ROOT/REL/'ActualLineCover.lean');own={str(REL/(n+'.lean'))for n in FILES};cache=ROOT/'lean/.lake/build/lib/lean';objects={};inherited={}
 for source,digest in pins.items():
  if source in own:continue
  assert support.get(source)==digest,source
  suffix=str(Path(source).relative_to('lean').with_suffix('.olean'))
  candidates=([object_by_source[source]]if source in object_by_source else[])+[str((cache/suffix).relative_to(ROOT))]+[p for p in support if p.endswith('/'+suffix)]
  obj=next(p for p in candidates if p in support and(ROOT/p).is_file())
  assert sha(ROOT/obj)==support[obj],obj
  objects[source]=obj;inherited[obj]=support[obj]
 out.mkdir(parents=True);lib=out/'lib';lib.mkdir()
 for source,obj in objects.items():
  target=lib/Path(source).relative_to('lean').with_suffix('.olean')
  target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/obj)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 engines={str(LEAN):sha(LEAN),str(MATHLIB/'lake-manifest.json'):sha(MATHLIB/'lake-manifest.json')}
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 baseline=ROOT/'lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/base_live_capacity_verification.json'
 assert sha(baseline)=='284529e60cb994f27eb460d7d8c9135b6a6b2aa8e3c0cede273b6b8fff615f7e'
 old=set(json.loads(baseline.read_text())['qualified_axioms']);built={};printed={};start,tick=utc(),time.monotonic()
 for name in FILES:
  source=REL/(name+'.lean');target=lib/source.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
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
   if available>=26 and not conflicts:break
   print('WAIT_HEADROOM_OR_CPU',available,conflicts,flush=True);time.sleep(10)
  before=time.monotonic()
  cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/source)],cwd=ROOT,env=env,text=True,capture_output=True)
  lock.close();text=cp.stdout+cp.stderr;log=out/(name+'.log');log.write_text(text)
  assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-16000:]
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  for n in re.findall(r"'([^']+)' does not depend on any axioms",text):assert n not in gates;gates[n]=set()
  expected=STD if name=='LineViablePairCoverMain'else old
  assert set(gates)==PUBLIC[name]and all((v<=expected if name=='LineViablePairCoverMain'else v==expected)for v in gates.values()),gates
  item=dict(source_sha256=sha(ROOT/source),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before)
  built[str(source)]=item;printed.update(gates)
  (out/'accepted_source_progress.json').write_text(json.dumps(dict(status='PARTIAL_ACCEPTED_NEW_COMPOSITION_SOURCES',new_native_premises=0,rebuilt_objects_and_logs=built),indent=2)+'\n')
  print(name,'PASS',item['elapsed_seconds'],flush=True)
 for table in[pins,tools,engines,inherited,dict((str(p),h)for p,h in priors)]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ACTUAL_ALL28_SEM_POINT7_8_ORIGINAL_FACTOR_COVER_CONDITIONAL_ONLY_ON_ALL_MODE_ROW_CONSEQUENCES_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
  formal_source_hashes=pins,reproducer_source_hashes=tools,compiler_and_mathlib_manifest_hashes=engines,
  authenticated_prior_receipt_hashes={str(p):h for p,h in priors},inherited_dependency_olean_hashes=inherited,
  rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,
  fresh_sources_compiled=2,same_original_full_factor_and_original_dead_slots_retained=True,complete_mode_row_consequences_premise_explicit=True,full_original_finite_base_line_and_metadata_covers_discharged=True,only_universal_mode_row_consequence_gate_explicit=True,
  whole_point7_8_proved=False,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
