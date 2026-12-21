"""Resume76forced-zero actual cases, preserving14completed literal certificates.

Use authenticated partial successes and two recovered memory-bounded first leaves.
All62remaining leaves use direct literal stages under6GBperworker.
"""
import argparse,concurrent.futures,hashlib,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_forced_zero_actual_lean import PRIORS as ACTUAL_PRIORS
BASE='semisimple_minimal12_point6_minor_obstruction18'
NAME='semisimple_minimal12_point6_forced_zero_direct_stage_targets18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12SlotMinors.'
ACTUAL_PREFIX='Sl3Rank.Sl3.Sem12ProfileCounts.'
PRIORS=list(ACTUAL_PRIORS)+[
 ('semisimple_minimal12_point6_count_cover18','forced_zero_actual_verification','d13b9d01dc2e342b54f70315c80cbf7dfb62fb8d391dd15de267db37baeaad89'),
 ('semisimple_minimal12_point6_forced_zero_targets18','first_verification','5bad2b7a89d025b75d54ba68f80514149759ae52806e3e76f4aa72c31ae5e097')]

PRIORS += [('semisimple_minimal12_point6_forced_zero_split_literal_rows_targets18', 'first_verification', '4297e700c58c936cb2ff88d33570c3a6ae7abd841ea1bb01ba135856e3309def'), ('semisimple_minimal12_point6_forced_zero_direct_stage_targets18', 'first_verification', '9d74e238af0567071f7f5d49f9216bfd2b970f33a53f33911ec8621d553119ac')]
SNAPSHOT=Path('.work/agent3/sem12_all_forced_zero_fresh/memory_recovery_completed_snapshot.json')
SNAPSHOT_SHA='8825b60ceb03ab23b173ccc8b6f5e4da74679d15d2540418d2b844cf5b2a3091'

def collection_source(cases,mapping):
 imports=[];entries=[]
 for c in cases:
  label='_'.join(map(str,c));leaf='forcedZero_'+label
  imports.append('import '+'.'.join(mapping[c].relative_to('lean').with_suffix('').parts))
  entries.append('⟨('+','.join(map(str,c))+'),'+leaf+','+leaf+'_good,'+
    'by decide +kernel,by decide +kernel,by decide +kernel,rfl⟩')
 return '\n'.join(imports)+'''
import sl3_F_2.semisimple_minimal12_point6_count_cover18.ForcedZeroActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedForcedZeroCase where
  key : Fin 40 × Fin 27 × Fin 27
  leaf : OriginalForcedZeroChainTarget
  good : leaf.good
  profiles_eq : leaf.profiles=canonicalProfile key.1
  left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2
  right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2
  target_eq : leaf.target=canonicalTargetCode

def checkedForcedZeroCases : Fin 76 → CheckedForcedZeroCase :=
  !['''+',\n    '.join(entries)+''']

theorem all_forced_zero_good (m : Fin 76) :
    (checkedForcedZeroCases m).leaf.good := (checkedForcedZeroCases m).good

theorem all_forced_zero_literal_matches (m : Fin 76) :
    (checkedForcedZeroCases m).leaf.profiles=canonicalProfile (checkedForcedZeroCases m).key.1 ∧
    (checkedForcedZeroCases m).leaf.left=canonicalLayoutLeft (checkedForcedZeroCases m).key.1
      (checkedForcedZeroCases m).key.2.1 (checkedForcedZeroCases m).key.2.2 ∧
    (checkedForcedZeroCases m).leaf.right=canonicalLayoutRight (checkedForcedZeroCases m).key.1
      (checkedForcedZeroCases m).key.2.1 (checkedForcedZeroCases m).key.2.2 ∧
    (checkedForcedZeroCases m).leaf.target=canonicalTargetCode :=
  ⟨(checkedForcedZeroCases m).profiles_eq,(checkedForcedZeroCases m).left_eq,
    (checkedForcedZeroCases m).right_eq,(checkedForcedZeroCases m).target_eq⟩

/-- All76 actual original raw representatives are excluded, with no separate
support, factor-nonzero, positive active restriction, or literal-layout premise. -/
theorem all76_forced_zero_actual_original_raw_impossible (m : Fin 76)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (checkedForcedZeroCases m).key.1
      (checkedForcedZeroCases m).key.2.1 (checkedForcedZeroCases m).key.2.2) : False := by
  exact original_forced_zero_target_actual_raw_impossible (checkedForcedZeroCases m).leaf
    (all_forced_zero_good m) hr D hD e (checkedForcedZeroCases m).key.1
    (checkedForcedZeroCases m).key.2.1 (checkedForcedZeroCases m).key.2.2
    (checkedForcedZeroCases m).profiles_eq (checkedForcedZeroCases m).left_eq
    (checkedForcedZeroCases m).right_eq (checkedForcedZeroCases m).target_eq hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all_forced_zero_good
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all_forced_zero_literal_matches
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all76_forced_zero_actual_original_raw_impossible
'''

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpus',default='48,49');ap.add_argument('--memory-mb',type=int,default=6000);a=ap.parse_args()
 cpus=list(map(int,a.cpus.split(',')));assert cpus and len(cpus)==len(set(cpus))and a.memory_mb>0
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib';assert not lib.exists()and not result_path.exists()
 support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in PRIORS:
  path=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(path)==h,path
  r=json.loads(path.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
  add(str(path.relative_to(ROOT)),h)
  for k,v in r.items():
   if k.endswith('hashes')and isinstance(v,dict):
    for p,digest in v.items():
     if isinstance(digest,str):add(p,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 assert sha(ROOT/SNAPSHOT)==SNAPSHOT_SHA
 snapshot=json.loads((ROOT/SNAPSHOT).read_text())
 assert snapshot['status']=='OWN_FORCED_ZERO_BATCH_MEMORY_RECOVERY_STOP_READINESS_PASS'
 reused={}
 for source,item in snapshot['completed_objects_and_logs'].items():
  label=Path(source).stem.removeprefix('ForcedZero');case=tuple(map(int,label.split('_')))
  assert len(case)==3 and case not in reused
  text=(ROOT/item['log_path']).read_text()
  parsed={n:{x.strip()for x in z.split(',')}for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
  assert parsed=={PREFIX+'forcedZero_'+label+'_'+n:STD for n in ['good','ordinary_impossible']}
  assert item['returncode']==0 and 'error:'not in text and 'sorryAx'not in text
  add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
  objects[source]=item['olean_path'];reused[case]=Path(source)
 assert len(reused)==11
 add(str(SNAPSHOT),SNAPSHOT_SHA)
 oldexporter=ROOT/'code/sl3_F_2/generate_sem12_forced_zero_target_lean.py'
 assert sha(oldexporter)=='a314cd7e1119c4f0c3cf908f479523159b282ea2a79afc519f09f879f02962a9'
 spec=importlib.util.spec_from_file_location('old_frozen_forced_zero',oldexporter)
 oldmodule=importlib.util.module_from_spec(spec);spec.loader.exec_module(oldmodule)
 for case,source in reused.items():
  body=oldmodule.export(case)[source.name];assert(ROOT/source).read_bytes()==body.encode()
  add(str(source),sha(ROOT/source))
 reused[(24,0,5)]=Path('lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_targets18/ForcedZero24_0_5.lean')
 reused[(0,1,3)]=Path('lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_split_literal_rows_targets18/ForcedZero0_1_3.lean')
 reused[(0,1,8)]=Path('lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_direct_stage_targets18/ForcedZero0_1_8.lean')
 assert len(reused)==14
 flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib'
 exporter=ROOT/'code/sl3_F_2/generate_sem12_direct_stage_forced_zero_target_lean.py'
 assert sha(exporter)==support[str(exporter.relative_to(ROOT))]
 spec=importlib.util.spec_from_file_location('frozen_forced_zero_export',exporter);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 certificates=[]
 for p in sorted((ROOT/'proofs/sl3_F_2'/BASE).glob('certificates_shard*.json')):certificates+=json.loads(p.read_text())['cases']
 selected=[c for c in certificates if c['leaf']=='ACTIVE_LINE_ZERO'];assert len(selected)==76 and all(not c['diagonal_all_six']for c in selected)
 cases=sorted(tuple(c['case'])for c in selected);assert len(set(cases))==76 and (24,0,5)in cases
 case_sha=hashlib.sha256(json.dumps(cases,separators=(',',':')).encode()).hexdigest()
 for p,h in support.items():assert sha(ROOT/p)==h,p
 start,tick=utc(),time.monotonic();own=set();byte_exports={};generated={}
 for index,case in enumerate(cases):
  if case in reused:
   p=ROOT/reused[case]
   assert str(p.relative_to(ROOT))in support and sha(p)==support[str(p.relative_to(ROOT))]
  else:
   exported=module.export(case);assert len(exported)==1
   name,body=next(iter(exported.items()));p=ROOT/REL/name
   if p.exists():assert p.read_bytes()==body.encode(),p
   else:p.write_text(body)
   own.add(str(p.relative_to(ROOT)))
  generated[case]=p;byte_exports[str(p.relative_to(ROOT))]=sha(p)
  if index%10==0:print('Prepared',index+1,'/76',flush=True)
 collection=ROOT/REL/'Main.lean';text=collection_source(cases,{c:p.relative_to(ROOT)for c,p in generated.items()})
 if collection.exists():assert collection.read_bytes()==text.encode()
 else:collection.write_text(text)
 own.add(str(collection.relative_to(ROOT)));byte_exports[str(collection.relative_to(ROOT))]=sha(collection)
 pins=closure(collection)
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_sem12_forced_zero_actual_lean.py',ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/generate_sem12_literal_rows_forced_zero_target_lean.py',oldexporter]}
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p in own or p in objects:continue
  flagobj=flaglib/Path(p).relative_to('lean').with_suffix('.olean')
  obj=flagobj if p.startswith('lean/sl3_F_2/')and flagobj.is_file()else cache/Path(p).relative_to('lean').with_suffix('.olean')
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if p.startswith('lean/sl3_F_2/'):
   target=lib/Path(p).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
   if not target.exists():target.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));allowed=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
 def compile_one(source,cpu,expected):
  target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
  t0=time.monotonic();cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True)
  txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:{x.strip()for x in z.split(',')}for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  record=dict(olean_path=str(target.relative_to(ROOT)),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=cpu,returncode=cp.returncode,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
  ok=cp.returncode==0 and 'error:'not in txt and 'sorryAx'not in txt and gates==expected
  if ok:record['olean_sha256']=sha(target)
  else:record['failure_excerpt']=txt[-20000:]
  return ok,record
 fresh=[c for c in cases if c not in reused]
 def worker(index):
  done={};failed={};subset=fresh[index::len(cpus)]
  for case in subset:
   label='_'.join(map(str,case));expected={PREFIX+'forcedZero_'+label+'_'+n:STD for n in ['good','ordinary_impossible','literalSourceRows_eq']}
   expected[PREFIX+'forcedZero_'+label+'_literalSourceRhs_eq']={'propext'}
   source=generated[case];ok,record=compile_one(source,cpus[index],expected)
   (done if ok else failed)[str(source.relative_to(ROOT))]=record
   (output/('worker'+str(index)+'_progress.json')).write_text(json.dumps(dict(cpu=cpus[index],completed=done,failed=failed),indent=2)+'\n')
   print('Worker',cpus[index],source.stem,'PASS'if ok else'FAILED',len(done),'+',len(failed),'/',len(subset),flush=True)
  return done,failed
 built={};failed={}
 with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus))as pool:
  futures=[pool.submit(worker,i)for i in range(len(cpus))]
  for future in concurrent.futures.as_completed(futures):
   done,bad=future.result();built.update(done);failed.update(bad)
 assert not failed,failed
 assert len(built)==62
 expected={ACTUAL_PREFIX+'all_forced_zero_good':STD,ACTUAL_PREFIX+'all_forced_zero_literal_matches':STD,ACTUAL_PREFIX+'all76_forced_zero_actual_original_raw_impossible':allowed}
 ok,record=compile_one(collection,cpus[0],expected);assert ok,record
 built[str(collection.relative_to(ROOT))]=record
 for table in[pins,support,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ALL76_RESUMED_DIRECT_STAGE_FORCED_ZERO_COMPLETE_ACTUAL_ORIGINAL_RAW_CASE_EXCLUSIONS_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=63,authenticated_first_literal_reused=True,authenticated_partial_completed_leaves_reused=11,authenticated_recovered_memory_bounded_leaves_reused=2,literal_case_count=76,exact_ordered_literal_cases=cases,ordered_literal_cases_sha256=case_sha,formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,qualified_axioms=sorted(allowed),exact_new_public_axiom_gate_count=251,new_native_premises=0,all76_original_source_necessary_minor_chains_kernel_checked=True,all76_actual_raw_cases_excluded_without_external_support_positive_or_nonzero_premise=True,all_original_factors_indices_full_lifts_and_unmodified300_product_vector_retained=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','qualified_axioms','exact_ordered_literal_cases']},indent=2))
if __name__=='__main__':main()
