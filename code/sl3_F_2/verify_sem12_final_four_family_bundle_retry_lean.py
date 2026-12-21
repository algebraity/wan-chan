"""Symbolic recovery of the four completed actual-family exact key adapters.

No completed leaf or collection is recompiled. Every64-index map is checked and
a generic modular-index cover supplies all family indices without truncation.
"""
import argparse,concurrent.futures,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_actual_family_glue_lean import PRIORS as GLUE_PRIORS
from verify_sem12_forced_zero_actual_lean import PRIORS as ACTUAL_PRIORS
NAME='semisimple_minimal12_point6_actual_family_key_adapters18';REL=Path('lean/sl3_F_2')/NAME;PREFIX='Sl3Rank.Sl3.Sem12FamilyCover.'
SAT={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpus',default='57,58,59');ap.add_argument('--memory-mb',type=int,default=6000);ap.add_argument('--cover-sha',required=True);ap.add_argument('--glue-sha',required=True);ap.add_argument('--multiple-sha',required=True);a=ap.parse_args()
 assert all(len(x)==64 for x in [a.cover_sha,a.glue_sha,a.multiple_sha]);cpus=list(map(int,a.cpus.split(',')));assert cpus and len(set(cpus))==len(cpus)
 assert a.memory_mb==12000 and cpus==[57]
 available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2
 assert available>=32,available
 for proc in Path('/proc').iterdir():
  if not proc.name.isdigit():continue
  try:
   assert not (b'/bin/lean' in (proc/'cmdline').read_bytes()and os.sched_getaffinity(int(proc.name))=={57}),str(proc)
  except (FileNotFoundError,ProcessLookupError,PermissionError):pass
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib';assert not lib.exists()and not result_path.exists();support={};objects={}
 priors=list(GLUE_PRIORS)+list(ACTUAL_PRIORS)+[('semisimple_minimal12_point6_family_cover_packed18','verification',a.cover_sha),('semisimple_minimal12_point6_family_cover_cached18','actual_glue_verification',a.glue_sha),('semisimple_minimal12_point6_count_cover18','common_point_actual_verification','6e67c49ce5d0aa13f2f71569038dcf31d37b932406f1f5521453da7814fc45f3'),('semisimple_minimal12_point6_linear_compatible_targets18','verification','bc980ee78091fc1e6f4c12b7c632e044b9027db5a72279a239bb0b9e85d8316e'),('semisimple_minimal12_point6_single_minor_targets18','actual_verification','d87d99a9e47fbd6ef92691de1ceedb5abdd0bf33f721d0a82744211de42ef9f3'),('semisimple_minimal12_point6_multiple_minor_actual_targets18','verification',a.multiple_sha)]
 priors+=[('semisimple_minimal12_point6_count_cover18','algebraic_actual_verification','59beeb89bd257c7f646451dcbb1b76686273d378769577ce017ac81589efea92'),('semisimple_minimal12_point6_single_minor_targets18','verification','280ab7f6ba9e3c6fce228cb23c8839fb00699dfa580aaadf7970a7b9af29a71e'),('semisimple_minimal12_point6_multiple_minor_targets18','verification','0acb13cb736c8bffb05671e01ad8c442097b0ca4763b7187aeff6c10b4432560'),('semisimple_minimal12_point6_one_round_minor_targets18','first_verification','d7dfd14e730be13f66354acd6da9a317659068cbfe57a4d81a5cba1b12526ead')]
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for dirname,name,h in priors:
  p=ROOT/'lean/sl3_F_2'/dirname/(name+'.json');assert sha(p)==h,p;r=json.loads(p.read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0;add(str(p.relative_to(ROOT)),h)
  for key,value in r.items():
   if key.endswith('hashes')and isinstance(value,dict):
    for q,digest in value.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 for rel in ['results/sl3_F_2/semisimple_minimal12_point6_family_cover18/PARTIAL_MEMORY_RECOVERY.json','results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_ARRAY_RECOVERY.json','results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_PROFILE17_RECOVERY.json']:
  assert rel in support and sha(ROOT/rel)==support[rel];partial=json.loads((ROOT/rel).read_text());records=partial.get('completed_objects_and_logs')or{partial['source']:partial}
  for source,item in records.items():
   assert source in support and sha(ROOT/source)==support[source];assert support[item['olean_path']]==item['olean_sha256']and support[item['log_path']]==item['log_sha256'];objects[source]=item['olean_path']
 for p,h in support.items():assert sha(ROOT/p)==h,p
 exporter=ROOT/'code/sl3_F_2/generate_sem12_congruent_packed_key_recovery_lean.py';spec=importlib.util.spec_from_file_location('actual_key_adapter_export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);families=(0,1,2,3);exports=m.export();own=set();byte_exports={};(ROOT/REL).mkdir(parents=True,exist_ok=True)
 for name,body in exports.items():
  p=ROOT/REL/name
  if p.exists()and p.read_bytes()!=body.encode():
   raise AssertionError('Preserve every existing source: '+str(p))
  elif not p.exists():p.write_text(body)
  own.add(str(p.relative_to(ROOT)));byte_exports[str(p.relative_to(ROOT))]=sha(p)
 for f in range(3):
  p=ROOT/REL/f'Family{f}Adapter.lean';assert p.is_file();own.add(str(p.relative_to(ROOT)));byte_exports[str(p.relative_to(ROOT))]=sha(p)
 partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_MEMORY_RECOVERY.json');assert sha(ROOT/partial_path)=='d7bd9d4228cf769fe0e8cb40c31e900e657fe245ec3cb3a02bd5ff5a1820e40b'
 partial=json.loads((ROOT/partial_path).read_text());add(str(partial_path),sha(ROOT/partial_path))
 for source,item in partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 symbolic_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_SYMBOLIC_PROJECTION_RECOVERY.json');assert sha(ROOT/symbolic_partial_path)=='6d468cbf587a062d0e2c22550e2d82a09b9de631c4a27c5533eb84e350b4259f'
 symbolic_partial=json.loads((ROOT/symbolic_partial_path).read_text());add(str(symbolic_partial_path),sha(ROOT/symbolic_partial_path))
 for source,item in symbolic_partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 packed_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_SYMBOLIC_CODES_RECOVERY.json');assert sha(ROOT/packed_partial_path)=='da2f01798e7ca3fb18e4c16a7ac1bbe12a11e51a1b132fd39662186d837dd43e'
 packed_partial=json.loads((ROOT/packed_partial_path).read_text());add(str(packed_partial_path),sha(ROOT/packed_partial_path))
 for source,item in packed_partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 plain_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_ISOLATED_PLAIN_ARITHMETIC_RECOVERY.json');assert sha(ROOT/plain_partial_path)=='c64874b982865ae7fcd8fa645acb78fee22a45d3c10f58e3e9ce007138f7f2c4'
 plain_partial=json.loads((ROOT/plain_partial_path).read_text());add(str(plain_partial_path),sha(ROOT/plain_partial_path))
 for source,item in plain_partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 congruence_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_CHUNK_CONGRUENCE_RECOVERY.json');assert sha(ROOT/congruence_partial_path)=='5127a55deddefd1bdf59485e14c0d31435491aea91852ce80ba7ed22acd322b0'
 congruence_partial=json.loads((ROOT/congruence_partial_path).read_text());add(str(congruence_partial_path),sha(ROOT/congruence_partial_path))
 for source,item in congruence_partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 final_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_FINAL_ADAPTER_RECOVERY.json');assert sha(ROOT/final_partial_path)=='3ff787ddbb25952a415b0e927fe011c7736568ee505b05e9e35406ab39937f64'
 final_partial=json.loads((ROOT/final_partial_path).read_text());add(str(final_partial_path),sha(ROOT/final_partial_path))
 for source,item in final_partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 last_partial_path=Path('results/sl3_F_2/semisimple_minimal12_point6_actual_family_key_adapters18/PARTIAL_LAST_ADAPTER_RECOVERY.json');assert sha(ROOT/last_partial_path)=='13bd2f86c5abbd0d58553574dcba746c817e99d3c5e72dfa39e7788dc6d5f61f'
 last_partial=json.loads((ROOT/last_partial_path).read_text());add(str(last_partial_path),sha(ROOT/last_partial_path))
 for source,item in last_partial['completed_objects_and_logs'].items():
  assert sha(ROOT/source)==item['source_sha256'];add(source,item['source_sha256']);add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256']);assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256'];objects[source]=item['olean_path']
 pins={}
 for p,h in closure(ROOT/REL/'FourFamiliesCongruent.lean').items():pins[p]=h
 tools={str(p.relative_to(ROOT)):sha(p)for p in[Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_actual_family_glue_lean.py']}
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';flaglib=ROOT/'.work/agent3/independent_20261016/no_flag_five_from_fresh_leaves/lib';cached={}
 for source in pins:
  if source in own or source in objects:continue
  rel=Path(source).relative_to('lean').with_suffix('.olean');flag=flaglib/rel;obj=flag if source.startswith('lean/sl3_F_2/')and flag.is_file()else cache/rel
  assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
  if source.startswith('lean/sl3_F_2/'):
   p=lib/rel;p.parent.mkdir(parents=True,exist_ok=True)
   if not p.exists():p.symlink_to(obj)
 for p in(cache/'sl3_F_2').iterdir():
  target=lib/'sl3_F_2'/p.name
  if not target.exists():target.symlink_to(p)
 paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'));env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));start,tick=utc(),time.monotonic()
 def compile_one(name,cpu,expected,subsets=None):
  subsets=subsets or{};source=ROOT/REL/name;target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True);t0=time.monotonic()
  cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'--memory='+str(a.memory_mb),'-o',str(target),str(source)],cwd=ROOT,env=env,text=True,capture_output=True);txt=cp.stdout+cp.stderr;log=output/(source.stem+'.log');log.write_text(txt)
  gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
  for name in re.findall(r"'([^']+)' does not depend on any axioms",txt):gates[name]=set()
  assert cp.returncode==0 and'error:'not in txt and'sorryAx'not in txt,txt[-20000:]
  assert set(gates)==set(expected)|set(subsets)and all(gates[n]==v for n,v in expected.items())and all(gates[n]<=v for n,v in subsets.items()),gates
  return str(source.relative_to(ROOT)),dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-t0,cpu=cpu,exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()})
 built={}
 p,r=compile_one('FourFamiliesCongruent.lean',cpus[0],{PREFIX+'four_completed_actual_families':STD|SAT});built[p]=r
 for table in[pins,support,tools,cached,byte_exports]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for name,body in m.export().items():assert(ROOT/REL/name).read_bytes()==body.encode()
 result=dict(status='FOUR_COMPLETED_ACTUAL_FAMILIES_EXACT_ORIGINAL_KEYS_CHUNK_CONGRUENCE_ISOLATED_ARITHMETIC_PACKED_LOOKUP_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=len(built),formal_source_hashes=pins,reproducer_source_hashes=tools,byte_checked_generated_export_hashes=byte_exports,authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD|SAT),new_native_premises=0,exact_families_instantiated=list(families),exact_family_sizes=[896,1018,924,3426],authenticated_completed_key_types_and_blocks_reused=55,authenticated_symbolic_projection_objects_reused=55,symbolic_original_metadata_chunk_projections=54,authenticated_small_code_projection_objects_reused=55,finite_code_arithmetic_isolated_from_metadata=True,giant_conversion_replaced_by54_small_equalities_and_append_congruence=True,authenticated_plain_chunk_and54_congruence_objects_reused=55,authenticated_final_aggregate_and_family0_1_2_modules_reused=4,authenticated_last_generic_and_family3_modules_reused=2,only_unchanged_final_bundle_retried=True,final_bundle_memory_cap_mb=a.memory_mb,all_family_indices_covered_by_List_map_get_theorems_for_family3=True,original_full_factors_embedding_coefficients_and_same_literal_keys_retained=True,families0_1_2_all_indices_covered_by_kernel_checked_modular64_blocks=True,no_external_key_layout_support_positive_or_nonzero_premise=True,unproved_families_4_5_6_not_assumed=True,no_completed_obstruction_leaf_rebuilt=True,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['rebuilt_objects_and_logs','qualified_axioms']},indent=2))
if __name__=='__main__':main()
