"""Read-only exact family5 key bridge and retained actual384 artifact review."""
from pathlib import Path
from collections import Counter
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='a207d05089c606d434842395863ff0da727480063597a386f0ad9e596d55e167'
STD={'Classical.choice','Quot.sound','propext'};ACTUAL=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb')as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def literal(s,name):return ast.literal_eval(next(l for l in s.splitlines()if l.startswith('def '+name+' ')).split(':=',1)[1].strip().replace('![','['))
def main():
 start=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin((L/'augmented384_verification.json').relative_to(ROOT),PRIMARY);d=json.loads((L/'augmented384_verification.json').read_text())
 for k,table in d.items():
  if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in table.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 assert d['fresh_sources_compiled']==8 and d['exact_families_instantiated']==[5]and d['exact_family_sizes']==[384]and d['new_native_premises']==0
 assert d['other_six_families_not_assumed']and d['no_completed_obstruction_leaf_rebuilt']and not d['actual_whole_SEM12_point6_exclusion_proved']and not d['production_changed']
 gates={};census=Counter()
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s)and'error:'not in log and'sorryAx'not in log
  parsed={n:sorted(z.strip()for z in a.split(',')if z.strip())for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
  assert parsed==o['exact_public_axiom_gates']and set(parsed)==set(re.findall(r'#print axioms ([\w.]+)',s))
  for n,aa in parsed.items():
   assert n not in gates;gates[n]=aa;census[','.join(aa)]+=1
   assert set(aa)==(ACTUAL if n.endswith('actualFamily5Key_obstruction')or n.endswith('actual_family5_original_raw_obstructions')else STD)
 assert len(gates)==9
 previous=P=H.parent/'semisimple_minimal12_point6_augmented_direct_stage_targets18'
 pin((previous/'independent_all384_actual_lean_audit.py').relative_to(ROOT),'3bb4a866567857f606d96f5ec56688c688733e4d990e72ae37165e3d97837796')
 pin((previous/'independent_all384_actual_lean_audit.json').relative_to(ROOT),'eca83b1843e6e59a18e7e9050b528893ed413457c2a4160e44ea1e97cc6040e0')
 pr=json.loads((previous/'independent_all384_actual_lean_audit.json').read_text());assert pr['accepted_original_literal_source_object_log_triples']==384 and pr['all_four_memory_rejected_objects_and_sorryAx_excluded']and pr['all_four_unchanged_source12gb_successful_retries_authenticated']
 ordinary=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_augmented_direct_stage_targets18';keys=[]
 for j in range(6):keys.extend(tuple(map(int,z))for z in re.findall(r'⟨\((\d+),(\d+),(\d+)\),augmentedMinor_',(ordinary/f'CollectionChunk{j:02d}.lean').read_text()))
 assert len(keys)==len(set(keys))==384 and keys==sorted(keys)
 original=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover18/Data.lean').read_text();packed=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_packed18/PackedData.lean').read_text()
 sizes=literal(original,'familySize');families=literal(original,'familyKeyCodes');pk=literal(packed,'familyPackedKeys');assert sizes==[896,1018,924,3426,2240,384,76]
 codes=[729*i+27*a+c for i,a,c in keys];assert codes==families[5]and len(set(codes))==384
 residual=pk[5]
 for code in codes:assert 0<=code<32768 and residual&32767==code;residual>>=15
 assert residual==0
 allkeys={(729*i+27*a+c):(i,a,c)for i in range(40)for a in range(27)for c in range(27)};assert len(allkeys)==29160 and all(allkeys[z]==key for z,key in zip(codes,keys))
 types=(L/'Family5Types.lean').read_text();assert 'def actualFamily5Key (m : Fin 384) : CaseKey := (checkedAugmentedDirectCases m).key'in types
 assert 'intro r hr D hD e hc'in types and'exact all384_augmented_direct_actual_original_raw_impossible m hr D hD e hc'in types
 coverage=Counter()
 for block in range(6):
  s=(L/f'Family5Block{block:02d}.lean').read_text();assert f'familyChunkIndex 384 (by decide) {block} j'in s and'packedDigit 32768 (familyPackedKeys 5) m.val='in s and'keyCode (actualFamily5Key m).1'in s and'decide +kernel'in s
  for off in range(64):idx=(64*block+off)%384;coverage[idx]+=1;assert(pk[5]>>(15*idx))&32767==codes[idx]
 assert coverage==Counter(range(384))
 for m in range(384):assert(64*(m//64)+m%64)%384==m
 adapter=(L/'Family5Adapter.lean').read_text();assert'all_family_indices_of_checked_chunks (n:=384) (blocks:=6)'in adapter
 assert'exact (h m).symm.trans (packed_family_lookup_eq 5 m.val)'in adapter and'theorem actual_family5_original_raw_obstructions : FamilyOriginalRawObstructions 5 :='in adapter
 assert'actual_family_obstructions_of_checked_key_map 5 actualFamily5Key rfl'in adapter and'actual_family5_key_codes actualFamily5Key_obstruction'in adapter
 glue=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/ActualGlue.lean').read_text();assert'have he:=keyCode_injective hcode'in glue and'exact @hactual j r hr D hD e (by simpa only [heq] using hc)'in glue and'Nat.mod_eq_of_lt hm'in glue
 assert'∀ (e : Fin 12 ↪ Fin r),CanonicalOriginalRawCase D e key.1 key.2.1 key.2.2 → False'in glue
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='INDEPENDENT_ACTUAL_AUGMENTED384_EXACT_ORIGINAL_FAMILY5_KEY_ADAPTER_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),new_source_object_log_triples=8,exact_public_axiom_gates=9,axiom_set_census=dict(census),final_actual_axioms=sorted(ACTUAL),new_native_premises=0,whole384_actual_collection_separate_review_authenticated=True,exact_original_family=5,exact_original_case_count=384,ordered_original_keys_sha256=hashlib.sha256(json.dumps(keys,separators=(',',':')).encode()).hexdigest(),all384_packed_key_digits_independently_unpacked=True,all29160_raw_key_codes_injective=True,all384_modular_block_entries_checked_once=True,all384_indices_covered=True,same_original_full_decomposition_and_embedding_retained=True,no_external_actual_diagonal_support_positive_nonzero_or_key_match_premise=True,exact_family5_catalogue_adapter_complete=True,other_six_family_obligations_separate=True,no_completed_leaf_rebuild_exporter_producer_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_augmented384_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
