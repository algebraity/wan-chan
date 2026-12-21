"""Read-only conditional actual family-key and exact chunk-index composition review."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='b9da95f16eda15f3b3422014884cfaef7d61b69304018cce76306b733dfb41dd'
STD={'Classical.choice','Quot.sound','propext'}
ACT=STD|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1','Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=str((L/'actual_glue_verification.json').relative_to(ROOT));pin(rp,PRIMARY);d=json.loads((ROOT/rp).read_text())
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',s)and 'error:'not in log and 'sorryAx'not in log
  gates.update({n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)})
 assert gates==d['exact_public_axiom_gates']and len(gates)==4
 for n,a in gates.items():
  expected=ACT if n.endswith('actual_sem_live12_point6_impossible_of_all_named_families')else {'Quot.sound','propext'}if n.endswith('all_family_indices_of_checked_chunks')else STD
  assert set(a)==expected,n
 p='proofs/sl3_F_2/semisimple_minimal12_point6_family_cover_packed18/independent_audit';pin(p+'.py','ea9efd4b24054364786f747dac462b4ff69938dc963796bb4da5ca17c6da8f76');pin(p+'.json','4cb79d0499dabe615fac6a784d249ff563cce0b8e602cf52b9941e706fa9dfe3')
 q='proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18/independent_actual_pair_cover_lean_audit';pin(q+'.py','9d5a35193497b3df95bfe5b8b427c22d6ed8b7cb45f5d1b5e043b9007e37cc48')
 # The primary receipt authenticates the prior complete cover; its independent
 # source is also checked here. No completed formal build is repeated.
 src=(L/'ActualGlue.lean').read_text()
 for t in('abbrev CaseKey := Fin 40 × Fin 27 × Fin 27','∀ {r : ℕ},r≤18 →','CanonicalOriginalRawCase D e key.1 key.2.1 key.2.2 → False','∀ (m : Fin (familySize family))','(64*block+j.val)%n','(hcap : n≤64*blocks)','m.val/64','m.val%64','have he:=keyCode_injective hcode','Prod.ext he.1 (Prod.ext he.2.1 he.2.2)','every_representative_in_named_family_packed i a c hrep','original_any_SEM_point6_complete_representative_pair_cover hr D hD x hx hs hl hk','hfamilies i a c hrep hr E hE e hcomplete.raw'):assert t in src,t
 theorem=src.split('theorem actual_sem_live12_point6_impossible_of_all_named_families',1)[1].split('end Sl3Rank',1)[0]
 assert '(hfamilies : ∀ family,FamilyOriginalRawObstructions family)'in theorem and '(hl : subspaceLive D.b (radical tau (vec 8 x))=12)'in theorem and '(hk : D.wt2 (vec 8 x)=6)'in theorem
 # Independently check the exact modular chunk construction on every family
 # size, including the wrapped tail of each final block.
 sizes=[896,1018,924,3426,2240,384,76];indices=0;wrapped=0
 for n in sizes:
  blocks=(n+63)//64
  images={(64*b+j)%n for b in range(blocks)for j in range(64)};assert images==set(range(n))
  for m in range(n):assert m//64<blocks and m%64<64 and (64*(m//64)+m%64)%n==m;indices+=1
  wrapped+=64*blocks-n
 assert indices==8964 and d['new_native_premises']==0 and d['all_seven_actual_family_obstruction_premises_explicit']and not d['actual_whole_SEM12_point6_exclusion_proved']and not d['production_changed']and d['solver_calls']==0 and d['global_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_CONDITIONAL_ACTUAL_FAMILY_KEY_CHUNK_AND_POINT6_COMPOSITION_LEAN_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=1,exact_public_axiom_gates=4,generic_standard_gates=2,generic_Quot_sound_propext_gate=1,conditional_actual_exact_inherited_axioms=76,new_native_premises=0,all8964_exact_chunk_index_recoveries_checked=True,wrapped_tail_entries=wrapped,full_original_D_and_same_twelve_slot_embedding_preserved=True,all_seven_actual_family_obstruction_obligations_remain_explicit=True,no_duplicate_Lean_build_exporter_subject_verifier_or_solver_run=True,all_frozen_bytes_preserved=True,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_actual_glue_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
