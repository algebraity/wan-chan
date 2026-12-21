"""Package32 already accepted ordinary proofs; compile only one new metadata chunk."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
PRE='Sl3Rank.Sl3.Sem12SevenEightSlots.LiteralFamily.Collection.'
MANUAL_SOURCE=Path('lean/sl3_F_2')/NAME/'LiteralCollectionChunk00.lean'
MANUAL_SHA='a3dd6feb2a1cfed495a83edda9a5b8caa04e944206cc1d8909a220e3d259f8fe'
def export():
 assert sha(ROOT/MANUAL_SOURCE)==MANUAL_SHA
 return {'LiteralCollectionChunk00.lean':(ROOT/MANUAL_SOURCE).read_text()}
REL=Path('lean/sl3_F_2')/NAME
PRIORS=[('literal_collection_types_verification.json','d966e11a597f51a6a47d7ae0cfd818c9e5a267bd7907a6a200adf7f1a5d0228f')]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpu',type=int,default=48);ap.add_argument('--reuse',type=Path);a=ap.parse_args()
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
 from generate_sem12_seven_eight_literal_collection_lean import export as metadata_export
 files,records=metadata_export();assert len(records)==395 and files['LiteralCollectionChunk00.lean']==(ROOT/MANUAL_SOURCE).read_text()
 worker=ROOT/'.work/agent3/sem12_seven_eight_all395_literal_fresh/progress.json';worker_bytes=worker.read_bytes();worker_data=json.loads(worker_bytes)
 accepted_prefix={}
 for item in records[:32]:
  source=item['source'];record=worker_data['completed'][source]
  assert record['returncode']==0 and record['kind']==item['kind'] and list(record['case'])==item['case']
  assert sha(ROOT/source)==item['source_sha256'] and sha(ROOT/record['olean_path'])==record['olean_sha256'] and sha(ROOT/record['log_path'])==record['log_sha256']
  text=(ROOT/record['log_path']).read_text();assert 'error:'not in text and 'sorryAx'not in text
  parsed={n:({v.strip()for v in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  ns='Sl3Rank.Sl3.Sem12SevenEightSlots.'+item['namespace']+'.'
  assert set(parsed)=={ns+n for n in ['checkedTarget_good','checkedTarget_matches_actual','checkedTarget_ordinary_impossible','checkedTarget_actual_original_impossible']}and all(v<=STD for v in parsed.values())
  pin(source,item['source_sha256']);pin(record['olean_path'],record['olean_sha256']);pin(record['log_path'],record['log_sha256']);objects[source]=record['olean_path'];accepted_prefix[source]=record
 exports=export();byte_exports={}
 for name,text in exports.items():
  path=ROOT/REL/name;assert path.read_text()==text;byte_exports[str(path.relative_to(ROOT))]=sha(path)
 pins=closure(ROOT/REL/'LiteralCollectionChunk00.lean');own=set(byte_exports);cache=ROOT/'lean/.lake/build/lib/lean'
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
 output.mkdir(parents=True);capture=output/'original_successful_worker_progress_capture.json';capture.write_bytes(worker_bytes);pin(str(capture.relative_to(ROOT)),sha(capture));lib=output/'lib';lib.mkdir()
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 for extra in ['code/sl3_F_2/generate_sem12_seven_eight_literal_collection_lean.py','code/sl3_F_2/generate_sem12_seven_eight_literal_family_lean.py','code/sl3_F_2/generate_sem12_seven_eight_first_linear_lean.py']:
  tools[extra]=sha(ROOT/extra)
 reused={};built={};printed={};start,tick=utc(),time.monotonic()
 if a.reuse:
  r=json.loads((ROOT/a.reuse).read_text());priorpins[str(a.reuse)]=sha(ROOT/a.reuse)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in own and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path']);reused[source]=item
 expected={'LiteralCollectionChunk00':{PRE+'chunk00_length'}|{PRE+'certificate'+str(i).zfill(3)for i in range(32)}}
 for name in ['LiteralCollectionChunk00']:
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
 for table in[pins,support,priorpins,inherited,tools,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in export().items():assert(ROOT/REL/name).read_text()==body
 result=dict(status='FIRST32_ORDINARY_LITERAL_CERTIFICATES_METADATA_ONLY_COLLECTION_PILOT_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1-len(reused),reused_successful_source_objects=len(reused),formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=byte_exports,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,arbitrary_original_decomposition_length=True,same_original_selected_embedding_profiles_and_full_factors_retained=True,entire_outside_annihilation_retained=True,existing_successful_ordinary_proofs_reused=32,no_completed_leaf_rebuilt=True,accepted_ordinary_prefix_objects_and_logs=accepted_prefix,complete395_collection_and_exact_domain_cover_and_whole7_8_pending=True,production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
