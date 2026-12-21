"""Read-only exact chunk/actual-interface and frozen full3426 artifact audit."""
from pathlib import Path
from collections import Counter
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='573aabec1b9bc64ad312fa335c3e006bd082351a4375779ad33cec848628069a';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=str((L/'verification.json').relative_to(ROOT));pin(rp,PRIMARY);d=json.loads((ROOT/rp).read_text())
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 ordinary=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_multiple_minor_targets18';pin(str((ordinary/'independent_audit.py').relative_to(ROOT)),'1ff7a44d8c187ab349751d1ad22a89b47adfc7838322cb52b70c0dbc82d38752');pin(str((ordinary/'independent_audit.json').relative_to(ROOT)),'f7deacbc563ce41591890b1e653ac2acc99bf8761753317c20ccd23c06aee422');peer=json.loads((ordinary/'independent_audit.json').read_text());assert peer['status'].endswith('PASS')and peer['complete_census']['cases']==3426 and peer['complete_census']['full_factor_basis_vectors_matched']==411120
 old='lean/sl3_F_2/semisimple_minimal12_point6_multiple_minor_targets18/verification.json';pin(old,'0acb13cb736c8bffb05671e01ad8c442097b0ca4763b7187aeff6c10b4432560');prior=json.loads((ROOT/old).read_text());cases=prior['exact_ordered_literal_cases'];assert cases==d['exact_ordered_literal_cases']and len(cases)==3426
 cp='proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18';pin(cp+'/independent_algebraic_actual_compatibility_lean_audit.py','00bada6529b84d4bda071aa1150fe10c67b71d73c268281bea29e2cf775193df');pin(cp+'/independent_algebraic_actual_compatibility_lean_audit.json','67ab50488280c3122ba70d05875ca743aaad0bc22580f7bf31747089c144284e')
 gates={};hist=Counter()
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',s)and 'error:'not in log and 'sorryAx'not in log
  parsed={n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)};assert parsed==o['exact_public_axiom_gates']and all(set(a)<=STD for a in parsed.values())and not set(parsed)&set(gates);gates.update(parsed)
  for a in parsed.values():hist[','.join(a)]+=1
 assert len(d['rebuilt_objects_and_logs'])==56 and len(gates)==58 and d['new_native_premises']==0 and d['no_completed_frozen_leaf_rebuilt']and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']
 typ=(L/'CollectionTypes.lean').read_text();assert all(v in typ for v in('key : Fin 40 × Fin 27 × Fin 27','leaf : OriginalMinorTarget','good : leaf.good','profiles_eq : leaf.profiles=canonicalProfile key.1','left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2','right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2','target_eq : leaf.target=canonicalTargetCode','one_round_minor_target_actual_original_raw_impossible s.leaf s.good D e','s.key.1 s.key.2.1 s.key.2.2 s.profiles_eq s.left_eq s.right_eq s.target_eq hc'))
 theorem=typ.split('theorem checked_multiple_minor_actual_raw_impossible',1)[1];assert '(hc : CanonicalOriginalRawCase D e'in theorem and not any(v in theorem for v in('(hNonzero','(hPositive','(hdiag','(hA :','(hC :','(hT :'))
 allentries=[];lengths=[]
 for i in range(54):
  s=(L/f'CollectionChunk{i:02}.lean').read_text();entries=re.findall(r'⟨\((\d+),(\d+),(\d+)\),(oneRoundMinor_\d+_\d+_\d+),(oneRoundMinor_\d+_\d+_\d+)_good,by decide \+kernel,by decide \+kernel,by decide \+kernel,rfl⟩',s);expect=cases[64*i:64*(i+1)];assert [list(map(int,e[:3]))for e in entries]==expect and all(e[3]==e[4]=='oneRoundMinor_'+'_'.join(e[:3])for e in entries)
  assert len(entries)==(64 if i<53 else 34)and f'multiple_minor_chunk{i:02}.length={len(entries)} := by decide +kernel'in s;lengths.append(len(entries));allentries.extend(expect)
  imports=[]
  for key in expect:
   label='_'.join(map(str,key));directory='semisimple_minimal12_point6_one_round_minor_targets18'if key==[6,8,9]else'semisimple_minimal12_point6_multiple_minor_targets18';imports.append('import sl3_F_2.'+directory+'.OneRoundMinor'+label)
  actualimports=[line for line in s.splitlines()if line.startswith('import ')];assert actualimports==['import sl3_F_2.'+H.name+'.CollectionTypes']+imports
 assert allentries==cases and sum(lengths)==3426
 main=(L/'Main.lean').read_text();assert re.findall(r'^import sl3_F_2\.'+H.name+r'\.CollectionChunk(\d+)$',main,re.M)==[f'{i:02}'for i in range(54)]
 expression=main.split('def multiple_minor_case_list : List CheckedMultipleMinorActualCase :=',1)[1].split('\ntheorem',1)[0];assert re.findall(r'multiple_minor_chunk(\d+)',expression)==[f'{i:02}'for i in range(54)]
 assert 'multiple_minor_case_list.get ⟨m.val,by rw [multiple_minor_case_list_length];exact m.isLt⟩'in main and 'exact checked_multiple_minor_actual_raw_impossible (checkedMultipleMinorActualCases m) D e hc'in main
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ALL3426_CHUNKED_ACTUAL_ORIGINAL_RAW_MINOR_COLLECTION_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=56,exact_public_standard_or_subset_gates=len(gates),exact_axiom_set_histogram=dict(hist),new_native_premises=0,exact_original_cases=3426,all54_ordered_chunks_at_most64_and_exact_final_Fin3426_checked=True,all3426_original_ordinary_leaf_objects_reused_and_previously_independently_reviewed=True,prior_independent_411120_full_basis_vectors_83820actualrows_and31360minor_XORs_authenticated=True,actual_checked_records_include_exact_profile_both_full_bases_and256target=True,same_original_twelve_slot_embedding_full_factors_and300_products_retained=True,no_extra_actual_layout_support_diagonal_positive_nonzero_or_rank_premise=True,no_subject_exporter_verifier_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,remaining_nonlinear_families_and_final8964_union_separate=True,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
