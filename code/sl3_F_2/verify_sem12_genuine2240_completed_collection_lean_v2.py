"""Terminal-only metadata continuation: await all retries and authenticate reused gates."""
import argparse,concurrent.futures,fcntl,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from resume_sem12_genuine2240_parallel_lean import ACTUAL_PRIORS,NORMAL
from verify_sem12_boolean_frame_family_lean import locks_for_stage

NAME='semisimple_minimal12_point6_multi_round_direct_stage_targets18'
REL=Path('lean/sl3_F_2')/NAME
OLD=Path('.work/agent3/sem12_genuine2240_eight_worker_continue')
PRE='Sl3Rank.Sl3.Sem12ProfileCounts.'
LEAF='Sl3Rank.Sl3.Sem12SlotMinors.multiRoundMinor_'
ALLOWED=STD

def module(path,name):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m

def gate(text):
 assert 'error:' not in text and 'sorryAx' not in text
 entries=[(n,({x.strip() for x in raw.split(',')} if raw.strip() else set())) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)]
 entries += [(n,set()) for n in re.findall(r"'([^']+)' does not depend on any axioms",text)]
 assert len(entries)==len({n for n,v in entries})
 return dict(entries)

def metadata_gates(name,text):
 gates=gate(text)
 if name=='Main.lean':
  assert set(gates)=={PRE+'multi_round_direct_case_list_length',PRE+'all_multi_round_direct_good',PRE+'all2240_multi_round_direct_actual_original_raw_impossible'}
  assert gates[PRE+'all2240_multi_round_direct_actual_original_raw_impossible']==ALLOWED
  assert all(v<=STD for v in gates.values())
 else:
  index=int(Path(name).stem.removeprefix('CollectionChunk'))
  assert set(gates)=={PRE+f'multi_round_direct_chunk{index:02d}_length'} and all(v<=STD for v in gates.values())
 return gates

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True)
 ap.add_argument('--cpus',default='55');ap.add_argument('--wait-owned-controller',action='store_true')
 ap.add_argument('--snapshot',type=Path,required=True);ap.add_argument('--snapshot-sha',required=True)
 ap.add_argument('--reuse-metadata',type=Path,action='append',default=[]);a=ap.parse_args()
 output,destination=ROOT/a.output,ROOT/a.result;assert not output.exists()and not destination.exists()
 cpus=list(map(int,a.cpus.split(',')));assert cpus==[55], 'One existing metadata core only'
 oldproc=Path('/proc/4083905/stat')
 while oldproc.exists()and int(oldproc.read_text().rsplit(') ',1)[1].split()[19])==194995399:
  assert a.wait_owned_controller,'Original owned genuine2240 leaf workers must terminate before collection metadata'
  print('WAIT_ORIGINAL_OWNED_GENUINE2240_CONTROLLER',flush=True);time.sleep(10)
 while True:
  live=[]
  for proc in Path('/proc').iterdir():
   if not proc.name.isdigit():continue
   try:
    args=(proc/'cmdline').read_bytes().split(b'\0')
    if args[0].endswith(b'/bin/lean')and any((NAME+'/MultiRoundMinor').encode()in v for v in args):
     stat=(proc/'stat').read_text().rsplit(') ',1)[1].split();live.append((int(proc.name),int(stat[19])))
   except(FileNotFoundError,ProcessLookupError,PermissionError):pass
  if not live:break
  assert a.wait_owned_controller,'All original or unchanged-retry literal children must terminate before metadata'
  print('WAIT_ORIGINAL_OR_RETRY_LITERAL_CHILDREN',live,flush=True);time.sleep(10)
 while True:
  direct=set(); failed=set()
  for p in sorted((ROOT/OLD).glob('worker*_progress.json')):
   d=json.loads(p.read_text()); assert not direct.intersection(d['completed']); direct.update(d['completed']); failed.update(d['failed'])
  recovered=set()
  for p in sorted((ROOT/'results/sl3_F_2'/NAME).glob('retry_*_12gb.json')):
   d=json.loads(p.read_text()); assert d['status'].endswith('LEAN_PASS') and d['new_native_premises']==0
   for source in d['rebuilt_objects_and_logs']:
    assert source in failed and source not in direct and source not in recovered
    recovered.add(source)
  count=50+len(direct)+len(recovered)
  assert count<=2240
  if count==2240:break
  assert a.wait_owned_controller, 'All2240 accepted literal/retry receipts are required before metadata'
  print('WAIT_ALL2240_ACCEPTED_LITERAL_AND_RETRY_RECEIPTS',count,2240,flush=True);time.sleep(10)
 start,tick=utc(),time.monotonic();support={};objects={};old_receipts={};base={}
 def pin(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 predecessor='code/sl3_F_2/verify_sem12_genuine2240_completed_collection_lean.py';assert sha(ROOT/predecessor)=='604397a630f7aab6e222da12a476cbdb867553aea61cfa1023064e2911477368';pin(predecessor,'604397a630f7aab6e222da12a476cbdb867553aea61cfa1023064e2911477368')
 for folder,name,digest in list(ACTUAL_PRIORS)+NORMAL:
  p=Path('lean/sl3_F_2')/folder/(name+'.json');assert sha(ROOT/p)==digest
  r=json.loads((ROOT/p).read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  pin(str(p),digest);old_receipts[str(p)]=digest
  for key,table in r.items():
   if key.endswith('hashes')and isinstance(table,dict):
    for path,h in table.items():
     if isinstance(h,str):pin(path,h)
  records=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in records.items():
   objects[source]=item['olean_path'];pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
  if (folder,name,digest)in NORMAL and r.get('literal_representative_case'):
   case=tuple(r['literal_representative_case']);match=[(s,i)for s,i in records.items()if Path(s).stem=='MultiRoundMinor'+'_'.join(map(str,case))]
   assert len(match)==1;base[match[0][0]]=match[0][1]
 assert len(base)==3
 snapshot_path=ROOT/a.snapshot;assert sha(snapshot_path)==a.snapshot_sha
 snapshot=json.loads(snapshot_path.read_text());assert snapshot['status']=='OWN_GENUINE2240_PARALLELISM_CONTINUATION_SNAPSHOT_PASS'
 pin(str(a.snapshot),a.snapshot_sha)
 for source,h in snapshot['prepared_source_hashes'].items():assert sha(ROOT/source)==h;pin(source,h)
 types_record=None
 for source,item in snapshot['completed_objects_and_logs'].items():
  if Path(source).name=='CollectionTypes.lean':types_record=item;continue
  assert source not in base;base[source]=item
 assert len(base)==50 and types_record is not None
 accepted=dict(base);rejected={};workerpins={}
 for p in sorted((ROOT/OLD).glob('worker*_progress.json')):
  d=json.loads(p.read_text());workerpins[str(p.relative_to(ROOT))]=sha(p)
  for source,item in d['completed'].items():assert source not in accepted;accepted[source]=item
  for source,item in d['failed'].items():assert source not in rejected;rejected[source]=item
 assert len(accepted)+len(rejected)==2240,(len(accepted),len(rejected))
 retry_receipts={}
 for p in sorted((ROOT/'results/sl3_F_2'/NAME).glob('retry_*_12gb.json')):
  r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  retry_receipts[str(p.relative_to(ROOT))]=sha(p)
  for source,item in r['rebuilt_objects_and_logs'].items():
   assert source in rejected and source not in accepted;assert sha(ROOT/source)==r['formal_source_hashes'][source]
   accepted[source]=item
 assert len(accepted)==2240,'Only complete authenticated successful leaves may enter metadata'
 for source,item in accepted.items():
  text=(ROOT/item['log_path']).read_text();assert 'error:'not in text and'sorryAx'not in text
  assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
  label=Path(source).stem.removeprefix('MultiRoundMinor');gates=gate(text)
  expected={LEAF+label+'_'+k:STD for k in ['good','ordinary_impossible']}
  assert all(gates[n]==v for n,v in expected.items()),source
  assert all(v<=STD for v in gates.values()),source
  pin(source,sha(ROOT/source));pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256']);objects[source]=item['olean_path']
 for source,item in rejected.items():
  assert sha(ROOT/item['log_path'])==item['log_sha256'];assert any(x in(ROOT/item['log_path']).read_text()for x in ['sorryAx','memory_exception','excessive memory'])
  pin(item['log_path'],item['log_sha256'])
 exporter=ROOT/'code/sl3_F_2/sem12_direct_stage_chain_export.py';assert sha(exporter)==support[str(exporter.relative_to(ROOT))]
 exp=module(exporter,'unchanged_multi_round_direct_export');cpath=ROOT/'code/sl3_F_2/generate_sem12_multi_round_direct_collections_lean.py';collect=module(cpath,'unchanged_genuine2240_collection_export')
 cases=sorted(tuple(map(int,Path(p).stem.removeprefix('MultiRoundMinor').split('_')))for p in accepted)
 assert len(cases)==len(set(cases))==2240
 generated={}
 for source in accepted:
  case=tuple(map(int,Path(source).stem.removeprefix('MultiRoundMinor').split('_')));generated[case]=Path(source)
  if source not in base:
   exports=exp.export(case,False);assert exports=={Path(source).name:(ROOT/source).read_text()},source
 metadata=collect.export(cases,generated,False);byte_exports={}
 for name,body in metadata.items():
  p=ROOT/REL/name;assert p.read_text()==body,p;byte_exports[str(p.relative_to(ROOT))]=sha(p)
 type_source=str(REL/'CollectionTypes.lean');type_object=ROOT/types_record['olean_path'];type_log=ROOT/types_record['log_path']
 assert sha(type_object)==types_record['olean_sha256']and sha(type_log)==types_record['log_sha256']
 assert gate(type_log.read_text())=={PRE+'checked_multi_round_direct_actual_raw_impossible':ALLOWED}
 assert 'error:'not in type_log.read_text()and'sorryAx'not in type_log.read_text()
 objects[type_source]=str(type_object.relative_to(ROOT));pin(objects[type_source],sha(type_object));pin(str(type_log.relative_to(ROOT)),sha(type_log))
 pins=closure(ROOT/REL/'Main.lean');own=set(byte_exports)-{type_source}
 for p,h in support.items():assert sha(ROOT/p)==h,p
 for p,h in retry_receipts.items():assert sha(ROOT/p)==h,p
 output.mkdir(parents=True);lib=output/'lib';lib.mkdir();cache=ROOT/'lean/.lake/build/lib/lean';oldlib=ROOT/OLD/'lib';cached={}
 for source in pins:
  if source in own:continue
  rel=Path(source).relative_to('lean').with_suffix('.olean');obj=ROOT/objects[source]if source in objects else oldlib/rel
  if not obj.is_file():obj=cache/rel
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/rel;p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  q=lib/'sl3_F_2'/p.name
  if not q.exists():q.symlink_to(p)
 paths=[lib,oldlib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,cpath,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_boolean_frame_family_lean.py']}
 built={};printed={};metadata_reused={}
 for path in a.reuse_metadata:
  d=json.loads((ROOT/path).read_text());pin(str(path),sha(ROOT/path))
  for source,item in d['rebuilt_objects_and_logs'].items():
   assert source in byte_exports and sha(ROOT/source)==item['source_sha256']
   assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
   assert source not in metadata_reused;metadata_reused[source]=item
   p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.symlink_to(ROOT/item['olean_path'])
 def compile_one(name,cpu):
  source=ROOT/REL/name
  if str(source.relative_to(ROOT))in metadata_reused:
   item=metadata_reused[str(source.relative_to(ROOT))]
   text=(ROOT/item['log_path']).read_text();gates=metadata_gates(name,text)
   assert item['exact_public_axiom_gates']=={n:sorted(v) for n,v in gates.items()}
   return str(source.relative_to(ROOT)),item,gates
  reservation,lock,launch=locks_for_stage(cpu,26)
  target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');before=time.monotonic()
  cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True)
  lock.close();reservation.close();text=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(text)
  assert cp.returncode==0,text[-18000:]
  gates=metadata_gates(name,text)
  assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-18000:]
  item=dict(source_sha256=sha(source),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before,returncode=0,launch_resource_observation=launch,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
  print(name,'PASS',round(item['elapsed_seconds'],6),flush=True);return str(source.relative_to(ROOT)),item,gates
 chunks=sorted(n for n in metadata if n.startswith('CollectionChunk'));assert len(chunks)==35
 def worker(index):
  done=[]
  for n in chunks[index::len(cpus)]:
   done.append(compile_one(n,cpus[index]))
   (output/f'metadata_worker{index}_progress.json').write_text(json.dumps(dict(rebuilt_objects_and_logs={s:r for s,r,g in done},reproducer_source_hashes=tools,new_native_premises=0),indent=2)+'\n')
  return done
 while True:
  available=int(next(l.split()[1]for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:')))/1024**2
  if available>=20+6*len(cpus):break
  print('WAIT_PARALLEL_METADATA_HEADROOM',round(available,3),flush=True);time.sleep(10)
 with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus))as pool:
  for records in pool.map(worker,range(len(cpus))):
   for source,item,gates in records:built[source]=item;printed.update(gates)
 source,item,gates=compile_one('Main.lean',cpus[0]);built[source]=item;printed.update(gates)
 for table in[pins,support,workerpins,retry_receipts,byte_exports,cached,tools]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ALL2240_DIRECT_STAGE_COMPLETE_ACTUAL_ORIGINAL_RAW_MINOR_CHAIN_EXCLUSIONS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built)-len(metadata_reused),literal_case_count=2240,completed_literal_certificates_authenticated_and_reused=2240,original_successful_collection_type_reused=True,reused_successful_metadata_sources=len(metadata_reused),exact_ordered_literal_cases=cases,formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,original_worker_progress_hashes=workerpins,separate_unchanged12gb_retry_receipt_hashes=retry_receipts,inherited_cached_dependency_olean_hashes=cached,accepted_literal_objects_and_logs=accepted,rejected_original6gb_records=rejected,rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},qualified_axioms=sorted(ALLOWED),new_native_premises=0,augmented_original_diagonal_rows=False,no_completed_frozen_leaf_rebuilt=True,same_original_good_condition_and_full_original300_products_retained=True,all_actual_profile_full_basis_and_tensor_target_matches_kernel_checked=True,no_extra_diagonal_support_positive_nonzero_or_layout_match_premise=True,terminal_only_orchestration_continuation=True,all_retry_receipts_required_before_inventory=True,reused_metadata_exact_axiom_gates_checked=True,actual_family4_exact_key_adapter_pending=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None)
 destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['accepted_literal_objects_and_logs','rejected_original6gb_records','rebuilt_objects_and_logs','exact_ordered_literal_cases','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
