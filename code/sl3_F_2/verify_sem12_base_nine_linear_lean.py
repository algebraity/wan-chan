"""Exact nine direct-base ordinary literals applied to unchanged actual factors."""
import argparse,fcntl,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
PRE='Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'
MANUAL_SOURCE=Path('lean/sl3_F_2')/NAME/'BaseNineLinear.lean'
MANUAL_SHA='6572783ac0c59f41dfc84dafa057e70e611aaf270b42c36c33bc709776af2214'
GENERATOR='code/sl3_F_2/generate_sem12_base_nine_linear_lean.py'
GENERATOR_SHA='1eacb593a04232d41e4eb97131683d1929aa2a7c78c3eb6f2636b1f66d43fff2'
def export():
 import importlib.util
 assert sha(ROOT/GENERATOR)==GENERATOR_SHA
 spec=importlib.util.spec_from_file_location('frozen_zero_domain_export',ROOT/GENERATOR);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 body,meta=m.export();assert len(meta['cases'])==9 and len(meta['literal_sources'])==9
 assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA and (ROOT/MANUAL_SOURCE).read_text()==body
 return {'BaseNineLinear.lean':body}
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[(NAME,'domain_live_bounds_verification.json','680ec69cece0c239e7669642893483765ac6d6a8bf2851185f2827ca8e8bc249')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=53);ap.add_argument('--reuse',type=Path);ap.add_argument('--actual-base-sha',required=True);ap.add_argument('--zero-base-sha',required=True);ap.add_argument('--capacity-floor-sha',required=True);ap.add_argument('--live-capacity-sha',required=True);a=ap.parse_args()
 assert len(a.actual_base_sha)==64
 cover=ROOT/REL/'actual_base_domains_verification.json';assert sha(cover)==a.actual_base_sha
 floor_path=ROOT/REL/'actual_capacity_floors_verification.json';assert sha(floor_path)==a.capacity_floor_sha
 floors=json.loads(floor_path.read_text());assert floors['new_native_premises']==0 and floors['eleven_actual_cut_spaces']
 base=json.loads(cover.read_text());assert base['status']=='ACTUAL_ORIGINAL_ALL276_NEAR_CHOICES_FULL_BASE_DOMAINS_LEAN_PASS' and base['new_native_premises']==0 and base['actual_full_base_domain_membership_proved']
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 support={};objects={};priorpins={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for folder,name,digest in PRIORS+[(NAME,'actual_base_domains_verification.json',a.actual_base_sha),(NAME,'base_zero_exclusions_verification.json',a.zero_base_sha),(NAME,'actual_capacity_floors_verification.json',a.capacity_floor_sha),(NAME,'base_live_capacity_verification.json',a.live_capacity_sha),(NAME,'embedding_restriction_verification.json','1af569d459ddeaff61fcf202679d5bcdb34caaffc8bf2f7beb96e43b055d5925'),(NAME,'literal_collection_verification.json','f6def533e2fac6b7458925b7366aec8e0f3eee8a50726625e82400787425d299')]:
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
 pins=closure(ROOT/REL/'BaseNineLinear.lean');own=set(byte_exports);cache=ROOT/'lean/.lake/build/lib/lean'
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
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/GENERATOR]}
 reused={};built={};printed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  r=json.loads((ROOT/a.reuse).read_text());priorpins[str(a.reuse)]=sha(ROOT/a.reuse)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 expected={'BaseNineLinear':{PRE+n for n in ['base_linear_literal_radical_rows','original_matching_base_linear_target_impossible','all_nine_base_linear_good','all_nine_base_linear_actual_targets','all_nine_base_linear_matches','all_nine_actual_base_linear_impossible','all_base_linear_codes_bounded','all_base_linear_code_matches','actual_original_base_linear_choice_impossible','actual_original_profile14_only_FLAG_line_cases']}}
 lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+');fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 for name in ['BaseNineLinear']:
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
  allowed=set(floors['qualified_axioms'])|set(base['exact_public_axiom_gates'][PRE+'actual_original_profile14_full_base_domains'])
  actual={PRE+'actual_original_profile14_only_FLAG_line_cases'}
  assert all(gates[n]==allowed for n in actual),gates
  assert all(v<=STD for n,v in gates.items()if n not in actual),gates
  printed.update(gates);built[relative]=item
  (output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
  print(name,'PASS',round(item['elapsed_seconds'],6),flush=True)
 lock.close()
 for table in[pins,support,priorpins,inherited,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in export().items():assert(ROOT/REL/name).read_text()==body
 result=dict(status='ACTUAL_ORIGINAL_PROFILE14_ALL_NINE_DIRECT_BASE_LINEAR_CASES_EXCLUDED_ONLY_FLAG_LINE_CASES_REMAIN_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},qualified_axioms=sorted(allowed),new_native_premises=0,actual_at_most18_original_length=True,same_original_selected_embedding_and_full_factors_retained=True,one_shared_near_choice_retained=True,zero_factor_choices_previously_excluded=220,additional_full_family_live_capacity_choices_previously_excluded=32,nine_direct_base_linear_cases_excluded=9,fifteen_FLAG_line_cases_and_whole7_8_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
