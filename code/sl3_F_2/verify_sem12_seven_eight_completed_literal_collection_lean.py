"""Reuse all395 accepted ordinary leaves and compile only new exact metadata sources."""
import argparse,fcntl,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
PRE='Sl3Rank.Sl3.Sem12SevenEightSlots.LiteralFamily.Collection.'
GENERATOR='code/sl3_F_2/generate_sem12_seven_eight_literal_collection_lean.py'
GENERATOR_SHA='ef1ed5715eab588826f740700dced237d4c456af28be982540f86e0923c3409f'
def export():
 assert sha(ROOT/GENERATOR)==GENERATOR_SHA
 sp=importlib.util.spec_from_file_location('frozen_full395_metadata',ROOT/GENERATOR);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
 return m.export()[0]
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[('literal_collection_types_verification.json','d966e11a597f51a6a47d7ae0cfd818c9e5a267bd7907a6a200adf7f1a5d0228f'),
 ('literal_collection_pilot_verification.json','0dd50bd17cb0fca51f73bb4a97033993a34605067f4ee460e5c36b5087701e09'),
 ('first_linear_verification.json','b172790e588beadc056d641c4356464664f947623926bb846695b02f432c7137'),
 ('first_minor_verification.json','3c74c233b9de74b3791f68f75bfb8a76f9da4978e9ac4c85ea9c7abf857279a9')]


def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=53);ap.add_argument('--reuse',type=Path);ap.add_argument('--wait-owned-controller',action='store_true');a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 static=ROOT/REL/'literal_family_verification.json'
 while not static.exists():
  assert a.wait_owned_controller,'The complete static ordinary family receipt is required'
  proc=Path('/proc/207770/stat');assert proc.exists(),'Original static controller ended without a successful receipt'
  assert int(proc.read_text().rsplit(') ',1)[1].split()[19])==195619543,'Original static controller identity changed'
  print('WAIT_ORIGINAL_STATIC395_RECEIPT',flush=True);time.sleep(20)
 sr=json.loads(static.read_text());assert sr['status']=='ALL395_EXPLICIT_SEVEN_EIGHT_ORDINARY_ORIGINAL588_LITERAL_EXCLUSIONS_LEAN_PASS'and sr['new_native_premises']==0
 assert sr['fresh_sources_compiled']==393 and sr['reused_frozen_first_literals']==2 and sr['linear_literal_count']==325 and sr['physical_minor_literal_count']==70
 assert len(sr['exact_ordered_literal_cases'])==395
 support={};objects={};priorpins={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for name,digest in PRIORS+[('literal_family_verification.json',sha(static))]:
  path=REL/name;assert sha(ROOT/path)==digest;r=json.loads((ROOT/path).read_text())
  assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0;priorpins[str(path)]=digest
  for key,table in r.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for p,h in table.items():
     if isinstance(h,str):pin(p,h)
  for source,item in r['rebuilt_objects_and_logs'].items():
   objects[source]=item['olean_path'];pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
 exports=export();byte_exports={}
 for name,text in exports.items():
  path=ROOT/REL/name
  if not path.exists():path.write_text(text)
  assert path.read_text()==text;byte_exports[str(path.relative_to(ROOT))]=sha(path)
 pins=closure(ROOT/REL/'LiteralCollectionMain.lean');own=set(byte_exports);cache=ROOT/'lean/.lake/build/lib/lean'
 inherited={}
 for source,digest in pins.items():
  if source in own:continue
  assert source in support and support[source]==digest,source
  relative=Path(source).relative_to('lean').with_suffix('.olean')
  if source not in objects:
   if source.startswith('lean/sl3_F_2/'):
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
 tools[GENERATOR]=GENERATOR_SHA
 reused={};built={};printed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  r=json.loads((ROOT/a.reuse).read_text());priorpins[str(a.reuse)]=sha(ROOT/a.reuse)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean')
   if p.exists():assert sha(p)==item['olean_sha256']
   else:p.symlink_to(ROOT/item['olean_path'])
   reused[source]=item
 expected={}
 for block in range(13):
  expected['LiteralCollectionChunk'+str(block).zfill(2)]={PRE+'chunk'+str(block).zfill(2)+'_length'}|{PRE+'certificate'+str(i).zfill(3)for i in range(32*block,min(395,32*(block+1)))}
 expected['LiteralCollectionMain']={PRE+n for n in ['all395_count','all395_exact_keys','all395_keys_nodup','all395_ordinary_impossible']}
 lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+')
 fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
 for name in list(expected):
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
  assert set(gates)==expected[name]and all(v<=STD for v in gates.values()),gates
  printed.update(gates);built[relative]=item
  (output/'accepted_source_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
  print(name,'PASS',round(item['elapsed_seconds'],6),flush=True)
 lock.close()
 for table in[pins,support,priorpins,inherited,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in export().items():assert(ROOT/REL/name).read_text()==body
 result=dict(status='ALL395_ORDINARY_FULL_DOMAIN_CERTIFICATES_EXACT_METADATA_COLLECTION_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(exports)-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,arbitrary_original_decomposition_length=True,same_original_selected_embedding_profiles_and_full_factors_retained=True,entire_outside_annihilation_retained=True,existing_successful_ordinary_proofs_reused=395,no_completed_leaf_rebuilt=True,linear_certificates=325,physical_minor_certificates=70,exact395_keys_and_nodup_kernel_checked=True,actual_full_domain_extraction_and_whole7_8_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
