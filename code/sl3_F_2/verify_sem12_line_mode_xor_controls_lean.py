"""Check eight original slots preserve the full mapped tensor and column rank."""
import argparse,fcntl,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REL=Path('lean/sl3_F_2')/NAME/'LineModeXorControls.lean'
SOURCE_SHA='c3165d927df81d5443fd79b0df85ac80810b916dfaf6eac0662971ee49e54336'
PRIOR=Path('lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/line_mode_semantic_core_verification.json')
PRIOR_SHA='ddd2f8c2b313c33d814d3435ab008ef8d913957eb32cca264929a6041c16b5b9'
SECOND=Path('lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/constraint_row_xor_verification.json')
SECOND_SHA='141b9b209c4db06ca678de525abf1c34ca88bc017ccb74f0a967630f75b7b687'
PRE='Sl3Rank.Sl3.Sem12SevenEightLineModes.'
PUBLIC={PRE+n for n in ['all30_line_cut_rows_length_le_eight','mode_row_consequences_of_positive_xor','original_full_mode_zero_of_row_consequences','original_full_mode_domain_of_row_consequences','original_full_mode_capacity_of_row_consequences']}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=52)
 a=ap.parse_args();out,destination=ROOT/a.output,ROOT/a.result
 assert not out.exists()and not destination.exists()and sha(ROOT/REL)==SOURCE_SHA
 assert sha(ROOT/PRIOR)==PRIOR_SHA
 prior=json.loads((ROOT/PRIOR).read_text());assert prior['new_native_premises']==0
 assert sha(ROOT/SECOND)==SECOND_SHA
 second=json.loads((ROOT/SECOND).read_text());assert second['new_native_premises']==0
 support={};object_by_source={}
 for inventory in [prior,second]:
  for key,table in inventory.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if isinstance(h,str):
      if p in support:assert support[p]==h
      support[p]=h
  for source,item in inventory['rebuilt_objects_and_logs'].items():
   support[item['olean_path']]=item['olean_sha256'];support[item['log_path']]=item['log_sha256'];object_by_source[source]=item['olean_path']
 pins=closure(ROOT/REL);cache=ROOT/'lean/.lake/build/lib/lean';objects={};inherited={}
 for source,digest in pins.items():
  if source==str(REL):continue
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
 target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 engines={str(LEAN):sha(LEAN),str(MATHLIB/'lake-manifest.json'):sha(MATHLIB/'lake-manifest.json')}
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
 start,tick=utc(),time.monotonic()
 cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/REL)],cwd=ROOT,
  env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
 lock.close();text=cp.stdout+cp.stderr;log=out/'LineModeXorControls.log';log.write_text(text)
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-14000:]
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 for n in re.findall(r"'([^']+)' does not depend on any axioms",text):assert n not in gates;gates[n]=set()
 baseline=ROOT/'lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/base_live_capacity_verification.json'
 assert sha(baseline)=='284529e60cb994f27eb460d7d8c9135b6a6b2aa8e3c0cede273b6b8fff615f7e'
 old=set(json.loads(baseline.read_text())['qualified_axioms'])
 assert set(gates)==PUBLIC and gates[PRE+'original_full_mode_capacity_of_row_consequences']==old and all(v<=STD for n,v in gates.items()if n!=PRE+'original_full_mode_capacity_of_row_consequences'),gates
 for table in[pins,tools,engines,inherited,{str(PRIOR):PRIOR_SHA,str(SECOND):SECOND_SHA}]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 item=dict(source_sha256=SOURCE_SHA,olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
 result=dict(status='POSITIVE_ORIGINAL17_RAW_ROW_XOR_CONTROLS_ZERO_FULL_DOMAIN_AND_LIVE_CAPACITY_SOUNDNESS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
  formal_source_hashes=pins,reproducer_source_hashes=tools,compiler_and_mathlib_manifest_hashes=engines,
  authenticated_prior_receipt_hashes={str(PRIOR):PRIOR_SHA,str(SECOND):SECOND_SHA},inherited_dependency_olean_hashes=inherited,
  rebuilt_objects_and_logs={str(REL):item},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},new_native_premises=0,
  fresh_sources_compiled=1,same_original_full_factor_and_original_dead_slots_retained=True,finite_positive_original17_row_XOR_controls_explicit=True,original_base_and_line_inputs_explicit=True,actual_choices_and_complete_finite_mode_cover_pending=True,
  whole_point7_8_proved=False,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
