"""Read-only literal packed-digit, exact finite dispatch and artifact audit."""
from pathlib import Path
from collections import Counter
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='1d39b151ca07678100c3be4bb10a22269411c7770c78bf8282546026a216d4b4'
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(source,name):
 lines=[s for s in source.splitlines()if s.startswith('def '+name+' ')];assert len(lines)==1,name
 return ast.literal_eval(lines[0].split(':=',1)[1].strip().replace('![','['))
def main():
 start=time.monotonic();pins={};gates={};hist=Counter()
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=str((L/'verification.json').relative_to(ROOT));pin(rp,PRIMARY);d=json.loads((ROOT/rp).read_text())
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 def artifact(source,o):
  if 'source_sha256'in o:pin(source,o['source_sha256'])
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
  src=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)and 'error:'not in log and 'sorryAx'not in log,source
  parsed={n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  if 'exact_public_axiom_gates'in o:assert parsed==o['exact_public_axiom_gates'],source
  assert parsed and all(set(a)<=STD for a in parsed.values()),source
  for n,a in parsed.items():assert n not in gates;n0=','.join(a);hist[n0]+=1;gates[n]=a
 for source,o in d['rebuilt_objects_and_logs'].items():artifact(source,o)
 assert len(d['rebuilt_objects_and_logs'])==26 and len(gates)==36
 manifests={
 'results/sl3_F_2/semisimple_minimal12_point6_family_cover18/PARTIAL_MEMORY_RECOVERY.json':'cef5cba690fe201f654ee6c452c95279dfc02fe092dcfa5f143cc6b6d4f6ff71',
 'results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_ARRAY_RECOVERY.json':'045e4f18cc78a6bb9a784af29e1a1af9801b0a68fa7ad34cf06f3f5c116e8d4f',
 'results/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/PARTIAL_PROFILE17_RECOVERY.json':'e1c3af3d799b4fe40786dfad560136c048c9bb138db3be8f653ee75e54acb037'}
 reused={};failed=[]
 for p,h in manifests.items():
  pin(p,h);m=json.loads((ROOT/p).read_text());items=m.get('completed_objects_and_logs')or{m['source']:m}
  for source,o in items.items():assert source not in reused;artifact(source,o);reused[source]=o
  if 'failed_log'in m:
   pin(m['failed_log'],m['failed_log_sha256']);failed.append(m['failed_log']);failure=(ROOT/m['failed_log']).read_text();assert 'error:'in failure or 'lean::memory_exception'in failure
 assert len(reused)==19
 expected_reused={f'lean/sl3_F_2/semisimple_minimal12_point6_family_cover18/{s}.lean'for s in('Data','Chunk00','Chunk01')}|{f'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/{s}.lean'for s in['ArrayKeys']+[f'Chunk{i:02}'for i in range(2,17)]}
 assert set(reused)==expected_reused
 prior='proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18/independent_pair_orbit_data_application_lean_audit'
 pin(prior+'.py','2cfe522b692eb339adbf7be22bf690bc4a9db4facb098ee538fbdec5f2b960c1');pin(prior+'.json','fd5740c5bdb539c505f677cfe8c9785484f0c0e2c48d04e6a1f0ea0d570e3efc')
 old=json.loads((ROOT/(prior+'.json')).read_text());assert old['exact_representative_predicate_size']==8964 and old['independent_Python_literal_transport_targets_checked']==29160
 original=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover18/Data.lean').read_text();packed=(L/'PackedData.lean').read_text()
 sizes=literal(original,'familySize');keys=literal(original,'familyKeyCodes');rows=literal(original,'familyDispatchRows')
 pk=literal(packed,'familyPackedKeys');pr=literal(packed,'familyPackedDispatch')
 masks=literal((ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/PairOrbitData.lean').read_text(),'representativePairMasks')
 assert sizes==d['exact_family_sizes']==[896,1018,924,3426,2240,384,76]and len(pk)==7 and len(pr)==len(rows)==len(masks)==40
 packed_digits=0
 for values,numbers,bits in((keys,pk,15),(rows,pr,16)):
  for arr,number in zip(values,numbers):
   assert all(0<=v<1<<bits for v in arr)
   residual=number
   for value in arr:assert residual&((1<<bits)-1)==value;residual>>=bits;packed_digits+=1
   assert residual==0
 allkeys=[];dispatch_counts=Counter();representatives=set();dispatch_digest=hashlib.sha256()
 for f,arr in enumerate(keys):
  assert len(arr)==sizes[f]and len(set(arr))==len(arr)
  triples=[[(code//729),((code//27)%27),code%27]for code in arr]
  assert triples==d['exact_ordered_family_keys'][f]
  allkeys.extend(arr)
 assert len(set(allkeys))==len(allkeys)==8964
 for i in range(40):
  assert len(rows[i])==729 and len(masks[i])==27
  for a in range(27):
   for c in range(27):
    code=(i*27+a)*27+c;word=rows[i][a*27+c];f=(word//10000)%7;m=word%10000
    rep=bool(masks[i][a]>>c&1)
    if rep:
     assert m<sizes[f]and keys[f][m]==code
     representatives.add(code);dispatch_counts[f]+=1
    dispatch_digest.update(bytes((i,a,c,int(rep)))+word.to_bytes(2,'little'))
 assert representatives==set(allkeys)and len(representatives)==8964 and [dispatch_counts[f]for f in range(7)]==sizes
 lookup=(L/'PackedLookup.lean').read_text();assert 'theorem packDigits_lookup'in lookup and 'induction xs generalizing index'in lookup and 'cases index with'in lookup and 'exact ih hxs index'in lookup
 for token in('packDigits 32768 (familyKeyCodes f)=familyPackedKeys f','packDigits 65536 (familyDispatchRows i)=familyPackedDispatch i','packedDigit 32768 (familyPackedKeys f) n=(familyKeyCodes f).getD n 0','original_dispatch_of_packed','simpa only [packedDispatchFamily_eq,packedDispatchIndex_eq,packed_family_lookup_eq] using hh'):assert token in packed,token
 main=(L/'Main.lean').read_text();assert [int(v)for v in re.findall(r'· exact family_dispatch_(?:cached_|packed_)?(\d+)',main)]==list(range(40))
 assert len(re.findall(r'^import ',main,re.M))==40 and 'fin_cases i'in main and 'have h:=all_family_dispatches_packed i a c hrep'in main and '⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩'in main
 for i in range(17,40):
  src=(L/f'Chunk{i:02}.lean').read_text();assert f'family_dispatch_packed_{i:02}'in src and f'PackedCheckedFamilyDispatch {i} a c'in src and 'decide +kernel'in src and f'original_dispatch_of_packed {i} a c'in src
 assert d['new_native_premises']==0 and d['fresh_sources_compiled']==26 and d['authenticated_completed_sources_reused']==19 and d['completed_obstruction_leaves_rebuilt']==0 and d['actual_family_collection_key_bridges_pending']and not d['actual_whole_SEM12_point6_exclusion_proved']and not d['production_changed']and d['solver_calls']==0 and d['global_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_EXACT8964_PACKED_DIGIT_SEVEN_FAMILY_FINITE_DISPATCH_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=26,authenticated_reused_objects_and_logs=19,exact_public_standard_or_subset_gates=len(gates),exact_axiom_set_histogram=dict(hist),new_native_premises=0,all_original_integer_digits_independently_unpacked=packed_digits,all29160_original_dispatch_entries_checked=True,exact8964_representative_key_set_and_disjoint_seven_family_keys_checked=True,exact_family_sizes=sizes,all40_original_cached_or_packed_chunks_composed=True,exact_ordered_profile_pair_family_index_and_key_preserved=True,preserved_failed_logs_authenticated_separately=len(failed),failed_logs_not_accepted_as_completed_gates=True,original_predicate_and_all29160_transports_prior_independent_audit_authenticated=True,dispatch_stream_sha256=dispatch_digest.hexdigest(),no_duplicate_Lean_build_exporter_subject_verifier_or_solver_run=True,all_frozen_bytes_preserved=True,actual_family_collection_key_bridges_and_remaining_literal_families_separate=True,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
