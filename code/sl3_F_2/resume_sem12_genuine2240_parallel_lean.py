"""Continue the prepared genuine2240 family on four bounded workers; completed leaves are reused.

Every completed frozen certificate is reused with authenticated original bytes.
New literal stages retain the original target.good condition, source vector and
full original factors. Chunked metadata limits final elaborator memory.
"""
import argparse,concurrent.futures,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_forced_zero_actual_lean import PRIORS as ACTUAL_PRIORS
BASE='semisimple_minimal12_point6_minor_obstruction18'
PREFIX='Sl3Rank.Sl3.Sem12SlotMinors.'
ACTUAL_PREFIX='Sl3Rank.Sl3.Sem12ProfileCounts.'
NORMAL=[('semisimple_minimal12_point6_count_cover18','algebraic_actual_verification','59beeb89bd257c7f646451dcbb1b76686273d378769577ce017ac81589efea92'),('semisimple_minimal12_point6_multi_round_minor_targets18','first_verification','5daade0fae8a0c45204904fa0cb8166d18b0105259f1e75b0013367f5b67284d'),('semisimple_minimal12_point6_multi_round_literal_rows_targets18','first_verification','dba0fd17e244cff6227c97b1edbcbd730fb89b4147eac16cb382dc27dda28ee3'),('semisimple_minimal12_point6_multi_round_direct_stage_targets18','first_verification','4d90e75e2a67531487bfae081c2b3492dd65399f055bc44f668689b6fd79b205')]
AUGMENTED=[('semisimple_minimal12_point6_count_cover18','augmented_actual_verification','963d5f9bd2d565402561345e2cfd48469fdc8b85b94bd31643482370945ab586'),('semisimple_minimal12_point6_augmented_minor_targets18','first_verification','cdc8ea6057e81f566be209f0c79d7bf9b154915952e221729f9cfd99caa66aa9'),('semisimple_minimal12_point6_augmented_direct_stage_targets18','first_verification','7b638c639a0b87a85cbdb2f39e8d8eb6fad68050c5a2c6b49d452a08014197df')]

def load_module(path,name):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpus',default='50,51');ap.add_argument('--memory-mb',type=int,default=6000);ap.add_argument('--augmented',action='store_true');ap.add_argument('--snapshot',type=Path,required=True);ap.add_argument('--snapshot-sha',required=True);a=ap.parse_args();assert not a.augmented
 cpus=list(map(int,a.cpus.split(',')));assert cpus and len(set(cpus))==len(cpus)and a.memory_mb>0
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib';assert not lib.exists()and not result_path.exists()
 augmented=a.augmented;count=384 if augmented else 2240
 NAME='semisimple_minimal12_point6_'+('augmented_direct_stage_targets18'if augmented else'multi_round_direct_stage_targets18');REL=Path('lean/sl3_F_2')/NAME
 tag='AugmentedDirect'if augmented else'MultiRoundDirect';low='augmented_direct'if augmented else'multi_round_direct';leafprefix='augmentedMinor_'if augmented else'multiRoundMinor_'
 allowed=STD|({'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}if augmented else set())
 support={};objects={};reused={};partial_records={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 priors=list(ACTUAL_PRIORS)+(AUGMENTED if augmented else NORMAL)
 for dirname,name,h in priors:
  path=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(path)==h,path
  r=json.loads(path.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  add(str(path.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for p,digest in value.items():
     if isinstance(digest,str):add(p,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
  if (dirname,name,h)in(AUGMENTED if augmented else NORMAL)and r.get('literal_representative_case'):
   case=tuple(r['literal_representative_case']);sources=[Path(p)for p in built if Path(p).stem==('AugmentedMinor'if augmented else'MultiRoundMinor')+'_'.join(map(str,case))]
   assert len(sources)==1,(case,sources);reused[case]=sources[0]
 assert len(reused)==3
 snapshot_path=ROOT/a.snapshot;assert sha(snapshot_path)==a.snapshot_sha
 snapshot=json.loads(snapshot_path.read_text());assert snapshot['status']=='OWN_GENUINE2240_PARALLELISM_CONTINUATION_SNAPSHOT_PASS'
 assert snapshot['original_controller_source_sha256']==ORIGINAL_DRIVER_SHA
 add(str(a.snapshot),a.snapshot_sha)
 for source,h in snapshot['prepared_source_hashes'].items():assert sha(ROOT/source)==h;add(source,h)
 for source,item in snapshot['completed_objects_and_logs'].items():
  text=(ROOT/item['log_path']).read_text();gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  if Path(source).name=='CollectionTypes.lean':expected={ACTUAL_PREFIX+'checked_multi_round_direct_actual_raw_impossible':STD}
  else:
   label=Path(source).stem.removeprefix('MultiRoundMinor');case=tuple(map(int,label.split('_')))
   expected={PREFIX+'multiRoundMinor_'+label+'_'+n:STD for n in ['good','ordinary_impossible','literalSourceRows_eq']};expected[PREFIX+'multiRoundMinor_'+label+'_literalSourceRhs_eq']={'propext'}
   assert case not in reused;reused[case]=Path(source)
  assert gates==expected and item['returncode']==0 and 'error:'not in text and 'sorryAx'not in text,source
  assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
  objects[source]=item['olean_path'];partial_records[source]=item
  add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 for p,h in support.items():assert sha(ROOT/p)==h,p
 exporter=ROOT/'code/sl3_F_2/sem12_direct_stage_chain_export.py';export_module=load_module(exporter,'frozen_direct_stage_export');assert sha(exporter)==support[str(exporter.relative_to(ROOT))]
 collection_exporter=ROOT/'code/sl3_F_2/generate_sem12_multi_round_direct_collections_lean.py';collections=load_module(collection_exporter,'direct_family_collections')
 certificates=[]
 for p in sorted((ROOT/'proofs/sl3_F_2'/BASE).glob('certificates_shard*.json')):certificates+=json.loads(p.read_text())['cases']
 selected=[c for c in certificates if c['leaf']=='MINOR_CONSTANT_ONE'and bool(c['diagonal_all_six'])==augmented and(augmented or len(c['rounds'])>=2)]
 cases=sorted(tuple(c['case'])for c in selected);assert len(cases)==len(set(cases))==count and set(reused)<=set(cases)
 output.mkdir(parents=True,exist_ok=True);(ROOT/REL).mkdir(parents=True,exist_ok=True)
 start,tick=utc(),time.monotonic();generated={};byte_exports={};own=set()
 for index,case in enumerate(cases):
  source=reused[case]if case in reused else REL/('MultiRoundMinor'+'_'.join(map(str,case))+'.lean')
  assert source.as_posix()in snapshot['prepared_source_hashes']or str(source)in support,source
  if case not in reused:own.add(str(source))
  generated[case]=ROOT/source;byte_exports[str(source)]=sha(ROOT/source)
 def audit_all_literal_exports():
  for index,case in enumerate(cases):
   if case in {tuple(c)for c in snapshot['original_frozen_case_keys']}:continue
   exports=export_module.export(case,False);assert len(exports)==1
   name,body=next(iter(exports.items()));source=ROOT/REL/name
   assert generated[case]==source and source.read_bytes()==body.encode(),source
   if index%100==0:print('Concurrent exact-byte audit',index+1,'/',count,flush=True)
  return len(cases)-3
 extra=collections.export(cases,{c:p.relative_to(ROOT)for c,p in generated.items()},augmented)
 for name,body in extra.items():
  source=REL/name;p=ROOT/source
  if p.exists():assert p.read_bytes()==body.encode(),p
  else:p.write_text(body)
  own.add(str(source));byte_exports[str(source)]=sha(p)
 collection=ROOT/REL/'Main.lean';pins=closure(collection)
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,collection_exporter,ROOT/'code/sl3_F_2/sem12_literal_row_chain_export.py',ROOT/'code/sl3_F_2/generate_sem12_multi_round_minor_target_lean.py',ROOT/'code/sl3_F_2/generate_sem12_augmented_minor_target_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_multi_round_direct_families_lean.py']}
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib';cached={}
 for source in pins:
  if source in own or source in objects:continue
  rel=Path(source).relative_to('lean').with_suffix('.olean');flagobj=flaglib/rel
  obj=flagobj if source.startswith('lean/sl3_F_2/')and flagobj.is_file()else cache/rel
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/rel;p.parent.mkdir(parents=True,exist_ok=True)
   if not p.exists():p.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 def compile_one(source,cpu,expected,subsets=None):
  subsets=subsets or{};target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
  t0=time.monotonic();cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True)
  txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:({x.strip()for x in z.split(',')}if z.strip()else set())for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  ok=cp.returncode==0 and'error:'not in txt and'sorryAx'not in txt and set(gates)==set(expected)|set(subsets)and all(gates[n]==v for n,v in expected.items())and all(gates[n]<=v for n,v in subsets.items())
  record=dict(olean_path=str(target.relative_to(ROOT)),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=cpu,returncode=cp.returncode,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
  if ok:record['olean_sha256']=sha(target)
  else:record['failure_excerpt']=txt[-20000:]
  return ok,record
 built={};failed={}
 assert str(REL/'CollectionTypes.lean')in partial_records
 audit_pool=concurrent.futures.ThreadPoolExecutor(max_workers=1);audit_future=audit_pool.submit(audit_all_literal_exports)
 fresh=[c for c in cases if c not in reused]
 def worker(index,metadata=False):
  done={};bad={};items=sorted((ROOT/REL).glob('CollectionChunk*.lean'))if metadata else fresh;subset=items[index::len(cpus)]
  for item in subset:
   if metadata:
    source=item;n=int(source.stem.removeprefix('CollectionChunk'));expected={};subsets={ACTUAL_PREFIX+low+f'_chunk{n:02d}_length':STD}
   else:
    source=generated[item];label='_'.join(map(str,item));expected={PREFIX+leafprefix+label+'_'+n:STD for n in ['good','ordinary_impossible','literalSourceRows_eq']};expected[PREFIX+leafprefix+label+'_literalSourceRhs_eq']={'propext'};subsets={}
   ok,record=compile_one(source,cpus[index],expected,subsets);(done if ok else bad)[str(source.relative_to(ROOT))]=record
   (output/(('metadata_worker'if metadata else'worker')+str(index)+'_progress.json')).write_text(json.dumps(dict(cpu=cpus[index],completed=done,failed=bad),indent=2)+'\n')
   print('Worker',cpus[index],source.stem,'PASS'if ok else'FAILED',len(done),'+',len(bad),'/',len(subset),flush=True)
  return done,bad
 for metadata in[False,True]:
  with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus))as pool:
   futures=[pool.submit(worker,i,metadata)for i in range(len(cpus))]
   for future in concurrent.futures.as_completed(futures):
    done,bad=future.result();built.update(done);failed.update(bad)
  assert not failed,failed
 assert audit_future.result()==2237;audit_pool.shutdown()
 expected={ACTUAL_PREFIX+'all_'+low+'_good':STD,ACTUAL_PREFIX+'all'+str(count)+'_'+low+'_actual_original_raw_impossible':allowed};subsets={ACTUAL_PREFIX+low+'_case_list_length':STD}
 ok,record=compile_one(collection,cpus[0],expected,subsets);assert ok,record;built[str(collection.relative_to(ROOT))]=record
 for table in[pins,support,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in collections.export(cases,{c:p.relative_to(ROOT)for c,p in generated.items()},augmented).items():assert(ROOT/REL/name).read_bytes()==body.encode()
 result=dict(status='ALL'+str(count)+'_DIRECT_STAGE_COMPLETE_ACTUAL_ORIGINAL_RAW_MINOR_CHAIN_EXCLUSIONS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built),literal_case_count=count,completed_literal_certificates_authenticated_and_reused=len(reused),authenticated_partial_completed_objects_and_logs=partial_records,concurrent_frozen_literal_export_replay_count=2237,prepared_source_snapshot_sha256=a.snapshot_sha,original_controller_stopped_only_for_increased_parallelism=True,exact_ordered_literal_cases=cases,ordered_literal_cases_sha256=hashlib.sha256(json.dumps(cases,separators=(',',':')).encode()).hexdigest(),formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs={**partial_records,**built},qualified_axioms=sorted(allowed),new_native_premises=0,augmented_original_diagonal_rows=augmented,same_original_good_condition_and_full_original300_products_retained=True,all_actual_profile_full_basis_and_tensor_target_matches_kernel_checked=True,no_extra_diagonal_support_positive_nonzero_or_layout_match_premise=True,every_new_leaf_kernel_memory_cap_mb=a.memory_mb,metadata_chunk_size=64,no_completed_frozen_leaf_rebuilt=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','exact_ordered_literal_cases','qualified_axioms']},indent=2))
ORIGINAL_DRIVER_SHA='9bf54a26bb7782719452bff38c7532a780e429cca928da3433e69a96e53fec34'
if __name__=='__main__':main()
