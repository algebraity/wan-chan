"""Read-only completion audit of successful fresh pair-data build after expected-subset mismatch."""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point6_count_cover18'
REL=Path('lean/sl3_F_2')/NAME/'PairOrbitData.lean'
PREFIX='Sl3Rank.Sl3.Sem12ProfileCounts.'
PRIORS=[('semisimple_minimal12_point6_count_cover18',n,h)for n,h in [
 ('selection_verification','d614857313616b64a4bc6f9c1ee71827623c38c28b82c0ae51fec5d08e404745'),
 ('physical_normalization_verification','1a74d65ec1d8b3b261c6bbf8484b3c5fc867724049bd6098cc8559081f4e5139'),
 ('actual_count_verification','7dee9b2307e09dc5baa2727cefcdb13e8c33c53163fb0705c15b391af3f5b3cc'),
 ('permutation_verification','99eb49304dbbc3dcb798b0deea0e901b936ac8c44981fee8fdfb84f2ebaf78c1'),
 ('normalization_verification','23fe269955df18f6024184e75c6a4f90de82f83c0b15913b44df3d9d68fbb042'),
 ('canonical_points_verification','e756d7f79b1e1a3160794494df7fdc6d8e8dc7e5fcd16992b77d0f226d6bfec8'),
 ('verification','618dea638b59b1d71834000c0d00abb7455536f3d68d83832bf59d9e168bd1d3'),
 ('composition_verification','5246c4caa9398de35e7e94e91bef101b0fc13588610697a3e13c22707e638e78'),
 ('canonical_pencils_verification','772abe0d1e08a4f1b002a35ce60d87f4eba34a9ca3503ac635abb431987d2831'),
 ('histogram_verification','9c8ebb154cbd618786af59c44c6e9bd5510c3e73f3ea0429f670a0c7eb6ab450'),
 ('pencils_verification','e4bb2c953a19de9ddccc78e01cb6adf60da6d6ab171ddaa38c324c52e7c05fd2'),
 ('bounds_verification','d67b6032a7bea817638c20398cc98bc9cf735d58149b4b14daf188bde510b15a')]]+[
 ('semisimple_minimal12_point6_minor_obstruction18',n,h)for n,h in [
 ('first_linear_target_verification','5c9ac313cbbaecd4c6cfa9e0dd75cd5e5bb85a2acefe45974b22a00851c95685'),
 ('full_factor_source_verification','39e2b5cdc5c814c7b2c02141b869b64cac4a2f4e2e499d362df24e4aae9add6a'),
 ('encoded_rows_verification','0a8904985bc988ab2266216519e7eadb7bfd7274894a5c0da6f8e0727d2cc610'),
 ('ordinary_slot_verification','120fd40a546624a30fa511170ff34f12e19de41817a7d1a3e642997a173204ef')]]

PRIORS += [('semisimple_minimal12_point5_obstruction18','verification','43b3174bb20702e6ce1230cce912d105ede6a8cc10dfc40656849c20bf416afa')]

PRIORS += [('semisimple_minimal12_point6_count_cover18', 'frame_normalization_verification', '0b11a63341b3039f24c687b193662bc37f60848920c17470c760736d1de21894'), ('semisimple_minimal12_six_completion_query18', 'coupled_verification', 'dca1d95c046f5ecc2f196a4df30e57472e89302219b7e4bf4c5e36d998475c32'), ('semisimple_minimal12_exclusion18', 'selected_nonzero_verification', 'dec0d2c790e7bc17e422e75370c0a8c3b94f17cb265112f780362f35fa7b64f6'), ('semisimple_minimal12_point5_obstruction18', 'verification', '43b3174bb20702e6ce1230cce912d105ede6a8cc10dfc40656849c20bf416afa'), ('semisimple_minimal12_active_lines18', 'actual_core_verification', '4349d1647e2260a8cb2bedd775cecd7eabb6293158fed847c5525bb41c66a941'), ('semisimple_minimal12_six_remainder_ranks18', 'generic_verification', '5b479aff940c5c8f6224fca4df318756d74dedd87733793db154ad26b1880004'), ('semisimple_minimal12_six_remainder_ranks18', 'verification', '205435e61102a1526c43ac552e86827739b2171b2a579cb6cfa79a6e528b950f'), ('semisimple_minimal12_six_remainder_domains18', 'verification', '2120e699b70730d56c2ba23b1007e427dc9f39ab1b7617f4c04e04be584e6aee'), ('semisimple_minimal12_six_remainders_exact5_18', 'verification', 'd1f74836a21705ea8c5c091446b73cba364a90a5daa071d93c5c9cb8fdfb2174'), ('semisimple_minimal12_six_nine_remainder_domains18', 'verification', '191db5f544c0dd10f4330b55f55ca093fc83c0ccb9811f8a1964eed4bec72009')]

PRIORS += [('semisimple_minimal12_point6_count_cover18','layout_verification','5c62a95569974122e48bc2ab8861423de04bc01aeb8a074bcdf91eab24bc98b2'),('semisimple_minimal12_point6_count_cover18','original_raw_cases_verification','4beae090a5562938aaca4ba547509f194369bf2e1b0dcafc4001a0cc53c383ee')]

PRIORS += [('semisimple_minimal12_point6_count_cover18','pair_geometry_verification','a5198ce4426d93bb3e71beeea5d19c1b61c8f93517d5d59f9e1da6019b0710df'),('semisimple_minimal12_point6_count_cover18','pair_transport_verification','85e7bed7994117d44f2b95f03f5021eba4198ff22248f32ac703f44d7596e951')]

ORIGINAL_REPRODUCER_SHA='0e518e62cef80e3b4b21a8bd50960deb7318453555b817c141f30a7c45f36a25'
ORIGINAL_FRESH_OLEAN_SHA='a33a40d177b710cd023d794279b2e35107fd9ea7f4619e94f8a84aa297fb08a3'
ORIGINAL_COMPILE_LOG_SHA='34f6ea01e01f4f4a2714b855b76d0f4a22ffb041808460d8a2cbc2c21685b3e2'
ORIGINAL_SOURCE_SHA='c70f42a22e86d96aec6a3bfdd5db8961b7c989ebcc596095c494f2c223a73264'

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=56)
 args=ap.parse_args();output,result_path=ROOT/args.output,ROOT/args.result;lib=output/'lib'
 assert lib.is_dir() and not result_path.exists(),'Existing completed fresh build and preserved receipts required'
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
 generator=ROOT/'code/sl3_F_2/generate_sem12_pair_orbit_data_lean.py'
 spec=importlib.util.spec_from_file_location('fresh_canonical_pencil_export',generator)
 mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
 exports=mod.export();assert set(exports)=={'PairOrbitData.lean'}
 assert (ROOT/REL).read_text()==exports['PairOrbitData.lean']
 inputs={str(mod.QUERY.relative_to(ROOT)):mod.QUERY_SHA,str(mod.COVER.relative_to(ROOT)):mod.COVER_SHA}
 tools={str(p.relative_to(ROOT)):sha(p)for p in [Path(__file__),generator,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_pair_orbit_data_lean.py']}
 for table in [support,inputs]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 for source,obj in objects.items():
  p=lib/Path(source).relative_to('lean').with_suffix('.olean')
  assert p.is_file() and p.resolve()==(ROOT/obj).resolve(),p
 cache=ROOT/'lean/.lake/build/lib/lean';cached={}
 for p in pins:
  if p==str(REL) or p in objects:continue
  freshflag=flaglib/Path(p).relative_to('lean').with_suffix('.olean')
  dependency=freshflag if p.startswith('lean/sl3_F_2/')and freshflag.is_file()else cache/Path(p).relative_to('lean').with_suffix('.olean')
  assert dependency.is_file(),dependency
  cached[str(dependency.relative_to(ROOT))]=sha(dependency)
  if p.startswith('lean/sl3_F_2/'):
   linked=lib/Path(p).relative_to('lean').with_suffix('.olean')
   assert linked.is_file() and linked.resolve()==dependency.resolve(),linked
 target=lib/REL.relative_to('lean').with_suffix('.olean');log=output/'PairOrbitData.log'
 assert target.is_file() and not target.is_symlink()
 assert sha(target)==ORIGINAL_FRESH_OLEAN_SHA
 assert sha(log)==ORIGINAL_COMPILE_LOG_SHA
 assert sha(ROOT/REL)==ORIGINAL_SOURCE_SHA
 assert sha(ROOT/'code/sl3_F_2/verify_sem12_pair_orbit_data_lean.py')==ORIGINAL_REPRODUCER_SHA
 start,tick=utc(),time.monotonic()
 text=log.read_text()
 assert 'error:'not in text and 'sorryAx'not in text and 'axioms:'in text
 gates={n:{x.strip()for x in raw.split(',')}for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
 allowed=STD
 expected={PREFIX+'pair_profile_permutation_inverses':{'propext'},
  PREFIX+'pair_profile_stabilizers':{'propext','Quot.sound'},
  PREFIX+'representative_pair_count':STD}
 assert gates==expected,gates
 for table in [pins,support,inputs,tools,cached]:
  for p,h in table.items():assert sha(ROOT/p)==h,p
 result=dict(status='EXACT_PROFILE_STABILIZING_PERMUTATIONS_AND8964_PAIR_REPRESENTATIVES_LEAN_PASS',
  started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled_in_original_run=1,
  new_sources_compiled_by_this_audit=0,original_compile_elapsed_seconds=None,
  original_compile_time_not_retained_after_expected_subset_mismatch=True,
  completed_fresh_build_read_only_recovery=True,
  formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,
  byte_checked_generated_export_hashes={str(REL):sha(ROOT/REL)},
  authenticated_prior_source_object_and_log_hashes=support,inherited_cached_dependency_olean_hashes=cached,
  rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
   log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},qualified_axioms=sorted(allowed),
  exact_public_axiom_gates={n:sorted(a)for n,a in gates.items()},new_native_premises=0,
  all40_by12_literal_selected_slot_permutations_have_checked_inverses=True,
  all_chosen_profile_stabilizers_restore_exact_original_ordered_representatives=True,
  exact_pair_representative_predicate_has_kernel_checked_cardinality8964=True,
  pair_transport_lookup_data_byte_equal_to_frozen29160_map=True,
  all29160_chosen_pair_targets_verified=False,
  full_actual_pair_orbit_cover_proved=False,
  original_expected_all_propext_gate_was_too_narrow=True,
  actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,
  global_rank_claim=None,extension_field_tensor_rank_claim=False)
 result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in
  ['rebuilt_objects_and_logs','exact_public_axiom_gates','qualified_axioms']},indent=2))

if __name__=='__main__':main()
