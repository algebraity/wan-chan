"""Original-factor two-coefficient obstruction for the exceptional SEM12 profile.

The initial successful development object can be authenticated read-only; later
audits use a new isolated library and compile only this new source.
"""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_forced_zero_actual_lean import PRIORS

NAME='semisimple_minimal12_high_point_exception18'
REL=Path('lean/sl3_F_2')/NAME/'Exception.lean'
SOURCE_SHA='3026fc5a9e3941596f558bd85b25e279d6d59a17cde949827ba97464335ce5aa'
RECOVER_OBJ=Path('.work/agent3/sem12_exception_development4/Exception.olean')
RECOVER_LOG=Path('.work/agent3/sem12_exception_development4/Exception.log')
RECOVER_OBJ_SHA='fff4f9c85e1705b9fc5fbc4b55523d7949ec32eaa2b47b213ac29771b5dab0a9'
RECOVER_LOG_SHA='0ff366d727adc1dde0e5a313865d12abb6681f65bcaee06c78cb129d351bec3c'
PREFIX='Sl3Rank.Sl3.Sem12HighPoint.'
NAMES=['original_profile_evaluation','original_tight_middle_domains',
 'scalar_pair_identity','physical_coordinate_identities',
 'exceptional_counts_support','actual_exceptional_histogram_impossible']

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=52)
 ap.add_argument('--recover-primary',action='store_true');a=ap.parse_args()
 output,result_path=ROOT/a.output,ROOT/a.result;assert not output.exists()and not result_path.exists()
 assert sha(ROOT/REL)==SOURCE_SHA;pins=closure(ROOT/REL);support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in PRIORS:
  p=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(p)==h
  r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  add(str(p.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for q,digest in value.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 for p,h in support.items():assert sha(ROOT/p)==h,p
 tools={str(Path(__file__).relative_to(ROOT)):sha(__file__),
  'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py'),
  'code/sl3_F_2/verify_sem12_forced_zero_actual_lean.py':sha(ROOT/'code/sl3_F_2/verify_sem12_forced_zero_actual_lean.py')}
 output.mkdir(parents=True);lib=output/'lib';cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for source,obj in objects.items():
  target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/obj)
 for source in pins:
  if source==str(REL)or source in objects:continue
  obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
  cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
   if not target.exists():target.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 start,tick=utc(),time.monotonic()
 if a.recover_primary:
  assert sha(ROOT/RECOVER_OBJ)==RECOVER_OBJ_SHA and sha(ROOT/RECOVER_LOG)==RECOVER_LOG_SHA
  target,log=ROOT/RECOVER_OBJ,ROOT/RECOVER_LOG;text=log.read_text();elapsed=23.50370600190945
 else:
  target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
  paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
  cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=4000','-o',str(target),str(ROOT/REL)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True,timeout=150)
  text=cp.stdout+cp.stderr;log=output/'Exception.log';log.write_text(text);assert cp.returncode==0,text[-12000:];elapsed=time.monotonic()-tick
 gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 expected={PREFIX+n:({'propext'}if n=='exceptional_counts_support'else STD)for n in NAMES}
 assert gates==expected and'error:'not in text and'sorryAx'not in text,gates
 for table in[pins,support,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ACTUAL_ORIGINAL_EXCEPTIONAL_HIGH_POINT_HISTOGRAM_TWO_COEFFICIENT_OBSTRUCTION_LEAN_PASS',started_utc=start,stopped_utc=utc(),compile_elapsed_seconds=elapsed,recovered_existing_successful_primary_build=a.recover_primary,fresh_sources_compiled=0 if a.recover_primary else 1,formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_source_object_log_and_input_hashes=support,inherited_cached_dependency_olean_hashes=cached,frozen_manual_source_hashes={str(REL):SOURCE_SHA},rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},qualified_axioms=sorted(STD),new_native_premises=0,original_full_factors_and_embedding_retained=True,exact_exceptional_histogram_is_explicit_premise=True,all_original_outside_middle_factors_retained=True,no_factor_nonzero_distinctness_or_global_length_premise=True,no_intrinsic_SEM13_or_whole_SEM12_claim=True,actual_selected_point_upper8_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
