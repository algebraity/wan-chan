"""Fresh original-source necessary-minor chain to forced-zero ordinary contradiction."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
REL=Path('lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/ForcedZeroChains.lean')
SOURCE_SHA='f3a5eecfcecb95b92f62e762f19752b62f9ad55502e0d998f9f6d177fb168495'
PRIORS={'lean/sl3_F_2/semisimple_minimal12_point6_multi_round_minor_targets18/first_verification.json': '5daade0fae8a0c45204904fa0cb8166d18b0105259f1e75b0013367f5b67284d', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/forced_zero_verification.json': 'a93e11482712ab8e60c1ed12526c6a238a15d081b12b565f15355e64a23eea35', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/first_linear_target_verification.json': '5c9ac313cbbaecd4c6cfa9e0dd75cd5e5bb85a2acefe45974b22a00851c95685', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/full_factor_source_verification.json': '39e2b5cdc5c814c7b2c02141b869b64cac4a2f4e2e499d362df24e4aae9add6a', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/encoded_rows_verification.json': '0a8904985bc988ab2266216519e7eadb7bfd7274894a5c0da6f8e0727d2cc610', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/ordinary_slot_verification.json': '120fd40a546624a30fa511170ff34f12e19de41817a7d1a3e642997a173204ef'}
PRIORS['lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/first_minor_target_verification.json']='ed1dec750fce17f09a0c99d2a5678740842ad939e3bde75b85cb48ba55161aa3'
PREFIX='Sl3Rank.Sl3.Sem12SlotMinors.'
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=56);a=ap.parse_args()
 output,result_path=ROOT/a.output,ROOT/a.result;lib=output/'lib'
 assert not lib.exists() and not result_path.exists()
 assert sha(ROOT/REL)==SOURCE_SHA
 pins=closure(ROOT/REL);support={};objects={}
 def add(p,h):
  if p in support:assert support[p]==h,p
  support[p]=h
 for p,h in PRIORS.items():
  assert sha(ROOT/p)==h,p
  r=json.loads((ROOT/p).read_text());assert r['status'].endswith('LEAN_PASS') and r['new_native_premises']==0
  add(p,h)
  for k,v in r.items():
   if k.endswith('hashes')and isinstance(v,dict):
    for q,digest in v.items():
     if isinstance(digest,str):add(q,digest)
  built=r.get('rebuilt_objects_and_logs')or{r['source']:dict(olean_path=r['rebuilt_olean_path'],olean_sha256=r['rebuilt_olean_sha256'],log_path=r['compile_log_path'],log_sha256=r['compile_log_sha256'])}
  for source,item in built.items():
   objects[source]=item['olean_path'];add(item['olean_path'],item['olean_sha256']);add(item['log_path'],item['log_sha256'])
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
 for p,h in support.items():assert sha(ROOT/p)==h,p
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean');p.parent.mkdir(parents=True,exist_ok=True);p.symlink_to(ROOT/obj)
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p==str(REL)or p in objects:continue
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
 cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-o',str(target),str(ROOT/REL)],cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
 txt=cp.stdout+cp.stderr;log=output/'ForcedZeroChains.log';log.write_text(txt)
 assert cp.returncode==0 and 'error:'not in txt and 'sorryAx'not in txt,txt[-20000:]
 gates={n:{x.strip()for x in z.split(',')}for n,z in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",txt,re.S)}
 expected={PREFIX+'OriginalForcedZeroChainTarget.'+n:STD for n in ['original_products_zero','ordinary_impossible']}
 assert gates==expected,gates
 for table in [pins,support,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='ORIGINAL300_NECESSARY_MINOR_CHAIN_FORCED_ZERO_FULL_FACTOR_CORE_LEAN_PASS',started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,frozen_manual_source_hashes={str(REL):SOURCE_SHA},authenticated_prior_source_object_log_input_and_engine_hashes=support,inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},qualified_axioms=sorted(STD),exact_public_axiom_gates={n:sorted(v)for n,v in gates.items()},new_native_premises=0,same_original300_product_vector_retained_through_every_necessary_minor_round=True,final_source_XOR_readouts_force_all_original_active_last_row_or_column_products_zero=True,full_opposite_factor_nonzero_and_actual_positive_active_restriction_premises_explicit=True,both_outer_orientations_and_all_full_factor_lifts_retained=True,literal76_forced_zero_certificates_checked=False,actual_original_raw_case_interface_supplied=False,actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in ['rebuilt_objects_and_logs','qualified_axioms','exact_public_axiom_gates']},indent=2))
if __name__=='__main__':main()
