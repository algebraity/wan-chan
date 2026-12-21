"""Read-only exact original-key family6 adapter and accepted-artifact audit."""
from pathlib import Path
from collections import Counter
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
NAME='semisimple_minimal12_point6_actual_family_key_adapters18'
L=ROOT/'lean/sl3_F_2'/NAME
PRIMARY='9fc5426c3ff3a193cfca054fa29969324984838c2986ecad039c175c6e30b78d'
STD={'Classical.choice','Quot.sound','propext'}
ACTUAL=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,name):
 rows=[line for line in s.splitlines() if line.startswith('def '+name+' ')]
 assert len(rows)==1
 return ast.literal_eval(rows[0].split(':=',1)[1].strip().replace('![','['))
def main():
 start=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 path=str((L/'forced76_verification.json').relative_to(ROOT));pin(path,PRIMARY)
 d=json.loads((ROOT/path).read_text())
 for field,table in d.items():
  if isinstance(table,dict) and (field.endswith('hashes') or field.endswith('_pins')):
   for p,h in table.items():
    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 assert d['fresh_sources_compiled']==4 and d['new_native_premises']==0
 assert d['exact_families_instantiated']==[6] and d['exact_family_sizes']==[76]
 assert d['other_six_families_not_assumed'] and not d['actual_whole_SEM12_point6_exclusion_proved']
 assert d['no_completed_obstruction_leaf_rebuilt'] and not d['production_changed'] and d['solver_calls']==0
 gates={};gate_counts=Counter()
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
  if 'returncode' in o:assert o['returncode']==0
  text=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',text)
  assert 'error:' not in log and 'sorryAx' not in log
  parsed={n:sorted(x.strip() for x in a.split(',') if x.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  assert parsed==o['exact_public_axiom_gates'] and parsed
  for n,axioms in parsed.items():
   assert n not in gates
   actual=n.endswith('actualFamily6Key_obstruction') or n.endswith('actual_family6_original_raw_obstructions')
   assert set(axioms)==(ACTUAL if actual else STD)
   gates[n]=axioms;gate_counts[','.join(axioms)]+=1
 assert len(gates)==5 and len(d['rebuilt_objects_and_logs'])==4
 prior='proofs/sl3_F_2/semisimple_minimal12_point6_forced_zero_direct_stage_targets18/'
 pin(prior+'independent_all76_actual_lean_audit.py','78db1f0b17656e2925972ed2d29e6123ed3eca35b8098b79e0231046e43737ab')
 pin(prior+'independent_all76_actual_lean_audit.json','e6e7abe115d65935e3599573eb02516c98bf5218d01cf43cf5747b92091d7fe2')
 previous=json.loads((ROOT/(prior+'independent_all76_actual_lean_audit.json')).read_text())
 assert previous['literal_case_count']==76 and previous['accepted_leaf_objects']==76 and previous['all_accepted_public_axiom_gates']==283
 main=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_direct_stage_targets18/Main.lean').read_text()
 keys=[tuple(map(int,x)) for x in re.findall(r'⟨\((\d+),(\d+),(\d+)\),forcedZero_',main)]
 assert len(keys)==len(set(keys))==76
 original=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover18/Data.lean').read_text()
 packed=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_packed18/PackedData.lean').read_text()
 sizes=literal(original,'familySize');families=literal(original,'familyKeyCodes');pk=literal(packed,'familyPackedKeys')
 assert sizes==[896,1018,924,3426,2240,384,76]
 codes=[729*i+27*a+c for i,a,c in keys]
 assert codes==families[6] and len(codes)==len(set(codes))==sizes[6]
 assert all(0<=code<32768 for code in codes)
 residual=pk[6]
 for code in codes:assert residual&32767==code;residual>>=15
 assert residual==0
 # The encoding is injective on every original raw key, not just family6.
 all_codes={(729*i+27*a+c):(i,a,c) for i in range(40) for a in range(27) for c in range(27)}
 assert len(all_codes)==29160 and all(all_codes[code]==key for code,key in zip(codes,keys))
 types=(L/'Family6Types.lean').read_text()
 assert 'def actualFamily6Key (m : Fin 76) : CaseKey := (checkedForcedZeroCases m).key' in types
 assert 'intro r hr D hD e hc' in types and 'exact all76_forced_zero_actual_original_raw_impossible m hr D hD e hc' in types
 coverage=Counter()
 for block in range(2):
  text=(L/f'Family6Block{block:02}.lean').read_text()
  assert f'familyChunkIndex 76 (by decide) {block} j' in text
  assert 'packedDigit 32768 (familyPackedKeys 6) m.val=' in text and 'keyCode (actualFamily6Key m).1' in text and 'decide +kernel' in text
  for offset in range(64):
   m=(64*block+offset)%76;coverage[m]+=1
   assert (pk[6]>>(15*m))&32767==codes[m]
 assert set(coverage)==set(range(76)) and sum(coverage.values())==128
 assert Counter(coverage.values())=={1:24,2:52}
 for m in range(76):assert ((64*(m//64)+m%64)%76)==m
 adapter=(L/'Family6Adapter.lean').read_text()
 assert 'all_family_indices_of_checked_chunks (n:=76) (blocks:=2)' in adapter
 assert 'exact (h m).symm.trans (packed_family_lookup_eq 6 m.val)' in adapter
 assert 'theorem actual_family6_original_raw_obstructions : FamilyOriginalRawObstructions 6 :=' in adapter
 assert 'actual_family_obstructions_of_checked_key_map 6 actualFamily6Key rfl' in adapter
 assert 'actual_family6_key_codes actualFamily6Key_obstruction' in adapter
 glue=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/ActualGlue.lean').read_text()
 assert 'have he:=keyCode_injective hcode' in glue and 'exact @hactual j r hr D hD e (by simpa only [heq] using hc)' in glue
 assert 'P (familyChunkIndex n hn block.val j)' in glue and 'Nat.mod_eq_of_lt hm' in glue
 assert '∀ (e : Fin 12 ↪ Fin r),CanonicalOriginalRawCase D e key.1 key.2.1 key.2.2 → False' in glue
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_FORCED76_EXACT_ORIGINAL_FAMILY6_KEY_ADAPTER_LEAN_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_receipt_sha256=PRIMARY,
  authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=4,exact_public_axiom_gates=5,exact_axiom_set_census=dict(gate_counts),new_native_premises=0,
  whole76_actual_collection_prior_independent_review_authenticated=True,exact_original_family=6,exact_original_case_count=76,
  ordered_original_keys_sha256=hashlib.sha256(json.dumps(keys,separators=(',',':')).encode()).hexdigest(),
  all76_original_packed_key_digits_independently_unpacked=True,all29160_key_codes_injective=True,
  all128_modular_block_entries_checked=True,all76_indices_covered=True,wrapped_tail_entries=52,
  same_original_full_decomposition_and_embedding_preserved=True,no_external_support_positive_nonzero_or_key_match_premise=True,
  exact_family6_catalogue_adapter_complete=True,other_six_family_obligations_separate=True,
  no_completed_leaf_rebuild_exporter_compiler_subject_verifier_or_solver_run=True,all_frozen_bytes_preserved=True,
  whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_forced76_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
