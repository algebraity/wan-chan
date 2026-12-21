"""Actual complete full-coordinate base domains at every near orientation."""
import argparse,fcntl,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
PRE='Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'
MANUAL_SOURCE=Path('lean/sl3_F_2')/NAME/'ActualBaseDomains.lean'
MANUAL_SHA='9e2b24c9f1f7113d7019832225499d897b6d471f15c8f75a336c135450744940'
GENERATOR='code/sl3_F_2/generate_sem12_base_domain_origin_chunks_lean.py'
GENERATOR_SHA='f163760fb7aa06832cef77faa3df86765bd3c9925827cf1cb5c7c13f9356044f'
def export(stop_after):
 assert sha(ROOT/GENERATOR)==GENERATOR_SHA
 spec=importlib.util.spec_from_file_location('frozen_actual_base_export',ROOT/GENERATOR);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 files,metadata=m.export()
 if stop_after=='ActualBaseDomains':
  assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA
  files['ActualBaseDomains.lean']=(ROOT/MANUAL_SOURCE).read_text()
 names=['BaseDomainData','BaseDomainChecks']+metadata['origin_module_order']+['ActualBaseDomains'];wanted=names[:names.index(stop_after)+1]
 return {name+'.lean':files[name+'.lean']for name in wanted}
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[('near_orientations_verification.json','c31571fd9a897f64e3779bdb9e7681b32b1fa1dd10c3956ac8d0bc5920656778'),('domain_factorization_verification.json','ca6c0f53c51e93b1169da7de93979795c0e4c633c8125d5565b578bf40eaa31d')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=48);ap.add_argument('--reuse',type=Path);ap.add_argument('--stop-after',choices=['BaseDomainData','BaseDomainChecks','BaseDomainOrigins','ActualBaseDomains'],default='ActualBaseDomains');a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 support={};objects={};priorpins={}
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
 exports=export(a.stop_after);byte_exports={}
 for name,text in exports.items():
  path=ROOT/REL/name
  if not path.exists():path.write_text(text)
  assert path.read_text()==text;byte_exports[str(path.relative_to(ROOT))]=sha(path)
 pins=closure(ROOT/REL/(a.stop_after+'.lean'));own=set(byte_exports);cache=ROOT/'lean/.lake/build/lib/lean'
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
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/GENERATOR,ROOT/'code/sl3_F_2/generate_sem12_base_domain_extraction_lean.py',ROOT/'code/sl3_F_2/generate_sem12_base_domain_extraction_split_lean.py',ROOT/'code/sl3_F_2/generate_sem12_base_domain_origin_candidates_lean.py']}
 support['proofs/sl3_F_2/minimal_restriction_live18/data.json']='d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'
 reused={};built={};printed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  r=json.loads((ROOT/a.reuse).read_text());priorpins[str(a.reuse)]=sha(ROOT/a.reuse)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 expected={'BaseDomainData':set(),'BaseDomainChecks':{PRE+'actual_radical_basis_valid',PRE+'all150_full_domain_factorizations'}|{PRE+f'actual_radical_basis_block{i:02d}'for i in range(15)}|{PRE+f'full_domain_factorization_block{i:02d}'for i in range(15)}}
 spec=importlib.util.spec_from_file_location('frozen_chunk_meta',ROOT/GENERATOR);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 _,metadata=module.export()
 for module_name,names in metadata['origin_chunk_expected_gates'].items():expected[module_name]=set(names)
 expected['ActualBaseDomains']={PRE+n for n in ['original_context_zero_evaluations','original_context_mem_full_base_span','actual_original_profile14_full_base_domains']}

 lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+');fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 names=list(expected);names=names[:names.index(a.stop_after)+1]
 for name in names:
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
  for n in re.findall(r"'([^']+)' does not depend on any axioms",text):assert n not in gates;gates[n]=set()
  assert set(gates)==expected[name],gates
  assert all(v<=STD for n,v in gates.items()if n!=PRE+'actual_original_profile14_full_base_domains'),gates
  if name=='ActualBaseDomains':assert gates[PRE+'actual_original_profile14_full_base_domains']==STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'},gates
  printed.update(gates);built[relative]=item
  (output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
  print(name,'PASS',round(item['elapsed_seconds'],6),flush=True)
 lock.close()
 for table in[pins,support,priorpins,inherited,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in export(a.stop_after).items():assert(ROOT/REL/name).read_text()==body
 result=dict(status=('ACTUAL_ORIGINAL_ALL276_NEAR_CHOICES_FULL_BASE_DOMAINS_LEAN_PASS'if a.stop_after=='ActualBaseDomains'else'PARTIAL_FULL_BASE_DOMAIN_FINITE_BRIDGE_LEAN_PASS'),started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built)-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,arbitrary_original_decomposition_length=True,same_original_selected_embedding_profiles_and_full_factors_retained=True,entire_outside_annihilation_retained=True,completed_stage=a.stop_after,actual_full_base_domain_membership_proved=a.stop_after=='ActualBaseDomains',all6624_contexts_and150_full_domain_factorizations_covered=a.stop_after=='ActualBaseDomains',capacity_rejections_and_FLAG_line_domains_and_whole7_8_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
