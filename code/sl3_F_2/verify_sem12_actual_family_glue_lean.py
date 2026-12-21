"""Fresh conditional original-family key and actual point-six composition."""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point6_family_cover_cached18'
REL=Path('lean/sl3_F_2')/NAME/'ActualGlue.lean'
PREFIX='Sl3Rank.Sl3.Sem12FamilyCover.'
from verify_sem12_pair_orbit_cover_lean import PRIORS as COVER_PRIORS
PRIORS=list(COVER_PRIORS)+[('semisimple_minimal12_point6_count_cover18','pair_orbit_cover_verification','74a82c106d5377160a153e405256ce245c1632abc5ad0d2e8b0ddf2b622e7e8c')]
SOURCE_SHA='7690ca0efc9e27341b33b7a27af08a587b7b008338dc05c6f7354abd9fc1eb65'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=57);ap.add_argument('--cover-sha',required=True)
 args=ap.parse_args();output,result_path=ROOT/args.output,ROOT/args.result;lib=output/'lib'
 assert not lib.exists() and not result_path.exists(),'Fresh output and preserved receipts required'
 assert len(args.cover_sha)==64
 priors=PRIORS+[('semisimple_minimal12_point6_family_cover_packed18','verification',args.cover_sha)]
 pins=closure(ROOT/REL);support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in priors:
  path=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(path)==h,path
  r=json.loads(path.read_text());assert r['status'].endswith('LEAN_PASS')
  add(str(path.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes') and isinstance(value,dict):
    for p,h in value.items():
     if isinstance(h,str):add(p,h)
  built=r.get('rebuilt_objects_and_logs',{})
  if not built:built={r['source']:dict(olean_path=r['rebuilt_olean_path'],
   olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 for rel in ['results/sl3_F_2/semisimple_minimal12_point6_family_cover18/PARTIAL_MEMORY_RECOVERY.json','results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_ARRAY_RECOVERY.json','results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_PROFILE17_RECOVERY.json']:
  assert rel in support and sha(ROOT/rel)==support[rel]
  partial=json.loads((ROOT/rel).read_text());records=partial.get('completed_objects_and_logs')or{partial['source']:partial}
  for source,item in records.items():
   assert source in support and sha(ROOT/source)==support[source]
   assert item['olean_path']in support and support[item['olean_path']]==item['olean_sha256']
   assert item['log_path']in support and support[item['log_path']]==item['log_sha256']
   objects[source]=item['olean_path']
 flagmeta_path=ROOT/'lean/sl3_F_2/flag_near5_exclusion18/actual_verification.json'
 assert sha(flagmeta_path)=='26702c77862cb3ba1412564676e3f90973a893ae3a8ca8800cec8bd0273f36f4'
 flagmeta=json.loads(flagmeta_path.read_text());add(str(flagmeta_path.relative_to(ROOT)),sha(flagmeta_path))
 for key in ['formal_source_hashes','input_hashes','leaf_receipt_hashes']:
  for p,h in flagmeta[key].items():add(p,h)
 flagroot_path=ROOT/'results/sl3_F_2/flag_near5_exclusion18/actual_parent_audit.json'
 assert sha(flagroot_path)=='6b52baef891227b75fed625acf431daee0755c6595215ea7312bcd302b159452'
 flagroot=json.loads(flagroot_path.read_text());add(str(flagroot_path.relative_to(ROOT)),sha(flagroot_path))
 assert flagroot['status']=='ACTUAL_NO_FLAG_FIVE_LIVE14_COMPOSITION_USING_THREE_FRESH_LEAF_LIBRARIES_PASS'
 assert flagroot['actual_no_FLAG_five_complete'] and flagroot['new_native_premises']==0
 for key in ['independent_fresh_leaf_audit_hashes','earlier_seven_representative_root_audit_hashes']:
  for p,h in flagroot[key].items():add(p,h)
 flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib'
 for item in flagroot['records'][:3]:
  source=Path(item['source']).relative_to(ROOT);obj=flaglib/source.relative_to('lean').with_suffix('.olean')
  add(str(source),item['source_sha256']);add(str(obj.relative_to(ROOT)),item['rebuilt_olean_sha256'])
  assert sha(obj)==item['rebuilt_olean_sha256']
 assert sha(ROOT/REL)==SOURCE_SHA,'Frozen new generic source required'
 inputs={}
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 for table in [support,inputs]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p==str(REL) or p in objects:continue
  freshflag=flaglib/Path(p).relative_to('lean').with_suffix('.olean')
  obj=freshflag if p.startswith('lean/sl3_F_2/') and freshflag.is_file() else cache/Path(p).relative_to('lean').with_suffix('.olean')
  assert obj.is_file(),obj
  cached[str(obj.relative_to(ROOT))]=sha(obj)
  if p.startswith('lean/sl3_F_2/'):
   target=lib/Path(p).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
   if not target.exists():target.symlink_to(obj)
 for p in (cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
 start,tick=utc(),time.monotonic()
 cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'--memory=6000','-o',str(target),str(ROOT/REL)],
  cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
 text=cp.stdout+cp.stderr;log=output/'ActualGlue.log';log.write_text(text)
 assert cp.returncode==0 and 'error:'not in text and 'sorryAx'not in text,text[-20000:]
 gates={n:{x.strip()for x in raw.split(',')}for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 allowed=set(flagmeta['qualified_axioms'])|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
  'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
 assert len(allowed)==76
 expected={PREFIX+n:STD for n in ['actual_family_obstructions_of_checked_key_map','every_actual_representative_impossible_of_all_named_families','all_family_indices_of_checked_chunks']}
 expected[PREFIX+'all_family_indices_of_checked_chunks']={'propext','Quot.sound'}
 expected[PREFIX+'actual_sem_live12_point6_impossible_of_all_named_families']=allowed
 assert gates==expected,gates

 for table in [pins,support,inputs,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='CONDITIONAL_ACTUAL_NAMED_FAMILY_KEY_AND_POINT6_COMPOSITION_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,frozen_manual_source_hashes={str(REL):SOURCE_SHA},authenticated_prior_source_object_and_log_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},qualified_axioms=sorted(allowed),exact_public_axiom_gates={n:sorted(a)for n,a in gates.items()},new_native_premises=0,all_seven_actual_family_obstruction_premises_explicit=True,exact_finite_key_map_and_original_factor_semantics_preserved=True,generic64_index_chunk_coverage_including_final_modular_wrap_proved=True,no_global_or_intrinsic13_premise_added=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)

 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in
  ['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
