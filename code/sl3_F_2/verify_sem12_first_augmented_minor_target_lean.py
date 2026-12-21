"""Fresh first262-row augmented original-slot minor contradiction, case5/0/0."""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_augmented_minor_chains_lean import PRIORS as AUGMENTED_PRIORS
BASE='semisimple_minimal12_point6_minor_obstruction18'
NAME='semisimple_minimal12_point6_augmented_minor_targets18'
REL=Path('lean/sl3_F_2')/NAME/'AugmentedMinor5_0_0.lean'
PRIORS={str(Path('lean/sl3_F_2')/base/(name+'.json')):h for base,name,h in AUGMENTED_PRIORS}
PRIORS['lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/augmented_minor_chains_verification.json']='b8558e045d9f77b611010e472445aff1f11f5d23932fb911b309aababdd792e3'
PREFIX='Sl3Rank.Sl3.Sem12SlotMinors.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=56);a=ap.parse_args()
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib'
 assert not lib.exists()and not result_path.exists()
 support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for p,h in PRIORS.items():
  assert sha(ROOT/p)==h,p
  r=json.loads((ROOT/p).read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  add(p,h)
  for k,v in r.items():
   if k.endswith('hashes')and isinstance(v,dict):
    for q,digest in v.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 exporter=ROOT/'code/sl3_F_2/generate_sem12_augmented_minor_target_lean.py'
 spec=importlib.util.spec_from_file_location('literal_forced_zero',exporter);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 exports=module.export();assert list(exports)==[REL.name]
 for name,body in exports.items():assert(ROOT/REL.parent/name).read_bytes()==body.encode()
 byte_exports={str(REL):sha(ROOT/REL)};pins=closure(ROOT/REL)
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_augmented_minor_chains_lean.py']}
 for p,h in support.items():assert sha(ROOT/p)==h,p
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p==str(REL)or p in objects:continue
  obj=cache/Path(p).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
  cached[str(obj.relative_to(ROOT))]=sha(obj)
  if p.startswith('lean/sl3_F_2/'):
   target=lib/Path(p).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
   if not target.exists():target.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 start,tick=utc(),time.monotonic()
 cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'--memory=12000','-o',str(target),str(ROOT/REL)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
 txt=cp.stdout+cp.stderr;log=output/'AugmentedMinor5_0_0.log';log.write_text(txt)
 assert cp.returncode==0 and 'error:'not in txt and 'sorryAx'not in txt,txt[-20000:]
 gates={n:{x.strip()for x in z.split(',')}for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
 expected={PREFIX+'augmentedMinor_5_0_0_'+n:STD for n in['good','ordinary_impossible']};assert gates==expected,gates
 for table in[pins,support,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in module.export().items():assert(ROOT/REL.parent/name).read_bytes()==body.encode()
 result=dict(status='FIRST_LITERAL_AUGMENTED262_ORIGINAL300_MINOR_EXCLUSION_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},qualified_axioms=sorted(STD),exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},new_native_premises=0,literal_representative_case=[5,0,0],analytic_minor_rounds=1,necessary_original300_equations_appended=0,original_tensor_source_rows=256,original_diagonal_source_rows=6,full_original_product_coordinates=300,same_original300_retained_through_all_necessary_minor_rounds=True,original_diagonal_factor_values_explicit_in_ordinary_interface=True,actual_original_raw_case_interface_supplied=False,literal384_augmented_cases_checked=False,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','qualified_axioms','exact_public_axiom_gates']},indent=2))
if __name__=='__main__':main()
