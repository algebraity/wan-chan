"""Compose actual upper-eight from unbounded counts and the exceptional obstruction."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point_upper8_18'
REL=Path('lean/sl3_F_2')/NAME/'ActualUpperEight.lean'
SOURCE_SHA='c7ded5cbf411427d286dc98f42799bd9a4f744adfa38a11d921f28332777f671'
PRE='Sl3Rank.Sl3.Sem12HighPoint.'
SAT={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--arithmetic-sha',required=True)
 ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=48);ap.add_argument('--memory-mb',type=int,default=6000)
 a=ap.parse_args();output,result_path=ROOT/a.output,ROOT/a.result;assert not output.exists()and not result_path.exists()
 assert sha(ROOT/REL)==SOURCE_SHA
 available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2
 assert a.memory_mb==6000 and available>=26,available
 for proc in Path('/proc').iterdir():
  if not proc.name.isdigit():continue
  try:
   assert not (b'/bin/lean' in (proc/'cmdline').read_bytes()and os.sched_getaffinity(int(proc.name))=={a.cpu}),str(proc)
  except (FileNotFoundError,ProcessLookupError,PermissionError):pass
 support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 priors=[(NAME,'arithmetic_verification.json',a.arithmetic_sha),(NAME,'actual_counts_verification.json','8585b2441580595d46f3e1415fb823159be069564f9cdbe2c157d646d30a6296'),('semisimple_minimal12_high_point_exception18','verification.json','60b675792ea65c70e39e8bc8468fdbf57b5c5b6bc3eb6d3c3d1e44faf62f9f28')]
 for dirname,filename,digest in priors:
  path=ROOT/'lean/sl3_F_2'/dirname/filename;assert sha(path)==digest
  r=json.loads(path.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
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
 start,tick=utc(),time.monotonic();cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory='+str(a.memory_mb),'-o',str(target),str(ROOT/REL)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
 text=cp.stdout+cp.stderr;log=output/'ActualUpperEight.log';log.write_text(text)
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-18000:]
 counts_path=ROOT/'lean/sl3_F_2'/NAME/'actual_counts_verification.json';assert sha(counts_path)=='8585b2441580595d46f3e1415fb823159be069564f9cdbe2c157d646d30a6296'
 allowed=set(json.loads(counts_path.read_text())['qualified_axioms']);assert len(allowed)==74
 expected={PRE+n:allowed for n in ['actual_original_canonical_high_point_impossible','actual_canonical_live12_own_point_le_eight','actual_sem_live12_own_point_le_eight','actual_sem_all_modes_live12_own_point_le_eight']}
 assert gates==expected,gates
 for table in[pins,support,tools]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ACTUAL_ALL28_SEM_CENTERS_ALL3_MODES_LIVE12_OWN_POINT_AT_MOST_EIGHT_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_source_object_log_input_and_engine_hashes=support,rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},qualified_axioms=sorted(allowed),new_native_premises=0,unbounded_original_natural_histogram_and_actual_bounds_derived=True,exceptional_histogram_excluded_with_full_original_factors=True,all28_actual_tensor_automorphisms_and_mode_symmetry_applied=True,same_original_actual_decomposition_and_full_slots_retained=True,no_completed_frozen_leaf_rebuilt=True,actual_selected_own_point_upper_eight_proved=True,ordinary_completion_length_at_most18_explicit=True,selected_original_radical_live_exactly12_explicit=True,no_intrinsic_SEM_rank13_claim=True,whole_SEM12_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
