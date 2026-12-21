"""Original actual seven/eight count inputs and unbounded finite-digit coverage."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from generate_sem12_seven_eight_count_bounds_lean import NAME,export

REL=Path('lean/sl3_F_2')/NAME
PRIOR=Path('lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json')
PRIOR_SHA='9464b4a7780781993153366065a253760204b62b57d7acd48ced5f725d629720'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=52);ap.add_argument('--reuse',type=Path);a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
 assert available>=26,available
 for p in Path('/proc').iterdir():
  if not p.name.isdigit():continue
  try:
   args=(p/'cmdline').read_bytes().split(b'\0')
   assert not(args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(p.name))=={a.cpu}),str(p)
  except(FileNotFoundError,PermissionError,ProcessLookupError):pass
 assert sha(ROOT/PRIOR)==PRIOR_SHA;prior=json.loads((ROOT/PRIOR).read_text());assert prior['new_native_premises']==0
 actual_axioms=set(prior['qualified_axioms']);assert len(actual_axioms)==74
 support={str(PRIOR):PRIOR_SHA}
 for key,table in prior.items():
  if key.endswith('hashes')and isinstance(table,dict):
   for p,h in table.items():
    if isinstance(h,str):
     if p in support:assert support[p]==h,p
     support[p]=h
 sources=export();pins={};byte_exports={}
 for name,text in sources.items():
  source=ROOT/REL/name;assert source.read_text()==text;byte_exports[str(source.relative_to(ROOT))]=sha(source);pins.update(closure(source))
 for p,h in support.items():assert sha(ROOT/p)==h,p
 output.mkdir(parents=True);lib=output/'lib';lib.mkdir();cache=ROOT/'lean/.lake/build/lib/lean';oldlib=ROOT/'.work/agent3/sem12_actual_upper8_fresh/lib';objects={}
 for source in pins:
  if source in byte_exports:continue
  if source in support:assert pins[source]==support[source],source
  relative=Path(source).relative_to('lean').with_suffix('.olean');obj=oldlib/relative
  if source.startswith('lean/sl3_F_2/'):
   candidates=[ROOT/p for p in support if p.endswith('/'+str(relative)) and (ROOT/p).is_file()]
   assert candidates,('no authenticated inherited object',source)
   obj=candidates[0]
  elif not obj.exists():obj=cache/relative
  assert obj.is_file(),obj;objects[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   known=str(obj.relative_to(ROOT));assert known in support and objects[known]==support[known],source
   p=lib/relative;p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(obj)
 (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/generate_sem12_seven_eight_count_bounds_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 reused={};built={};parsed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  old=json.loads((ROOT/a.reuse).read_text());support[str(a.reuse)]=sha(ROOT/a.reuse)
  for key,table in old.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if p in support:assert support[p]==h,p
     support[p]=h
  for source,item in old['rebuilt_objects_and_logs'].items():
   assert sha(ROOT/source)==item['source_sha256']and sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 expected={
  'CountBounds':{'Sl3Rank.Sem12SevenEightArithmetic.'+n:STD for n in ['seven_eight_special_small','seven_eight_small_caps','special_digits_cover','all_seven_eight_counts_have_bounded_parameters']},
  'ActualCounts':{'Sl3Rank.Sl3.Sem12SevenEightActualCounts.original_canonical_seven_eight_counts':actual_axioms}}
 for name in ['CountBounds','ActualCounts']:
  rel=REL/(name+'.lean');source=ROOT/rel;target=lib/rel.relative_to('lean').with_suffix('.olean')
  if str(rel)in reused:
   item=reused[str(rel)];text=(ROOT/item['log_path']).read_text()
  else:
   before=time.monotonic();log=output/(name+'.log')
   with log.open('w')as stream:
    cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(source)],cwd=ROOT,env=env,stdout=stream,stderr=subprocess.STDOUT,text=True)
   text=log.read_text()
   assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-16000:]
   item=dict(source_sha256=sha(source),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  assert set(gates)==set(expected[name])and all(gates[n]<=allowed for n,allowed in expected[name].items()),gates
  if name=='ActualCounts':assert gates==expected[name]
  parsed.update(gates);built[str(rel)]=item
  (output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built),indent=2)+'\n')
  print(name,'PASS',round(item.get('elapsed_seconds',0),6),flush=True)
 for table in[pins,support,objects,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,text in export().items():assert(ROOT/REL/name).read_text()==text
 result=dict(status='ACTUAL_ORIGINAL_SEVEN_EIGHT_HISTOGRAM_INPUTS_AND_COMPLETE_UNBOUNDED_DIGIT_RECONSTRUCTION_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=2-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_hashes=support,inherited_dependency_olean_hashes=objects,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in parsed.items()},qualified_actual_axioms=sorted(actual_axioms),new_native_premises=0,special_digit_patterns=21,odd_ternary_codes=729,remaining_parameter_ranges=[6,6,3],same_original_decomposition_embedding_profiles_outside_retained=True,finite_parameter_bounds_derived_from_unbounded_naturals=True,actual96candidate_count_cover_and14orbit_cover_pending=True,actual_SEM12_point7_8_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_actual_axioms']},indent=2))

if __name__=='__main__':main()
