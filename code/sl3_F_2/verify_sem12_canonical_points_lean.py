"""Fresh actual canonical matrix point floors and all52 original count constraints."""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point6_count_cover18'
REL=Path('lean/sl3_F_2')/NAME/'CanonicalPoints.lean'
PREFIX='Sl3Rank.Sl3.Sem12ProfileCounts.'
PRIORS=[('semisimple_minimal12_point6_count_cover18',n,h)for n,h in [
 ('canonical_pencils_verification','772abe0d1e08a4f1b002a35ce60d87f4eba34a9ca3503ac635abb431987d2831'),
 ('histogram_verification','9c8ebb154cbd618786af59c44c6e9bd5510c3e73f3ea0429f670a0c7eb6ab450'),
 ('pencils_verification','e4bb2c953a19de9ddccc78e01cb6adf60da6d6ab171ddaa38c324c52e7c05fd2'),
 ('bounds_verification','d67b6032a7bea817638c20398cc98bc9cf735d58149b4b14daf188bde510b15a')]]+[
 ('semisimple_minimal12_point6_minor_obstruction18',n,h)for n,h in [
 ('first_linear_target_verification','5c9ac313cbbaecd4c6cfa9e0dd75cd5e5bb85a2acefe45974b22a00851c95685'),
 ('full_factor_source_verification','39e2b5cdc5c814c7b2c02141b869b64cac4a2f4e2e499d362df24e4aae9add6a'),
 ('encoded_rows_verification','0a8904985bc988ab2266216519e7eadb7bfd7274894a5c0da6f8e0727d2cc610'),
 ('ordinary_slot_verification','120fd40a546624a30fa511170ff34f12e19de41817a7d1a3e642997a173204ef')]]


def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=56)
 args=ap.parse_args();output,result_path=ROOT/args.output,ROOT/args.result;lib=output/'lib'
 assert not lib.exists() and not result_path.exists(),'Fresh output and preserved receipts required'
 pins=closure(ROOT/REL);support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in PRIORS:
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
 generator=ROOT/'code/sl3_F_2/generate_sem12_canonical_points_lean.py'
 spec=importlib.util.spec_from_file_location('fresh_canonical_pencil_export',generator)
 mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
 exports=mod.export();assert set(exports)=={'CanonicalPoints.lean'}
 assert (ROOT/REL).read_text()==exports['CanonicalPoints.lean']
 inputs={str(mod.DATA.relative_to(ROOT)):mod.DATA_SHA}
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),generator,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 for table in [support,inputs]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p==str(REL) or p in objects:continue
  obj=cache/Path(p).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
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
 cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(ROOT/REL)],
  cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
 text=cp.stdout+cp.stderr;log=output/'CanonicalPoints.log';log.write_text(text)
 assert cp.returncode==0 and 'error:'not in text and 'sorryAx'not in text,text[-20000:]
 gates={n:{x.strip()for x in raw.split(',')}for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 pc=STD|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}
 expected={PREFIX+'original_canonical_point_floor':STD,PREFIX+'original_canonical_necessary_counts':pc}
 assert gates==expected,gates
 for table in [pins,support,inputs,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ACTUAL_CANONICAL_POINT_PENCIL_ALL52_ORIGINAL_COUNT_PREMISES_LEAN_PASS',
  started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,
  formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,
  byte_checked_generated_export_hashes={str(REL):sha(ROOT/REL)},
  authenticated_prior_source_object_and_log_hashes=support,inherited_cached_dependency_olean_hashes=cached,
  rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
   log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},qualified_axioms=sorted(pc),
  exact_public_axiom_gates={n:sorted(a)for n,a in gates.items()},new_native_premises=0,
  all35_actual_pencil_lower_bounds_supplied=True,original12_same_slot_profile_pencil_count_predicate_proved=True,
  original_own_weight_six_explicit=True,original_outside_annihilation_and_full_selected_lifts_retained=True,
  actual_canonical_point_floors_supplied=True,actual_noFLAG5_supplied=False,actual_count268_membership_proved=False,
  actual_selected_profile40_normalization_proved=False,actual_physical_transport_proved=False,
  actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,
  global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in
  ['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
