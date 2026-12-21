"""Read-only conditional original point6 composition and unchanged retry audit."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='d87c482754716f49c48c4ce95775d55fc9ff7e16e56b5bf1c290b915bd23b2e1';SOURCE='49841b634ec62f32214d7475816a885cce459982951e6cbcbfb4c71bec09796f';PRE='Sl3Rank.Sl3.Sem12FamilyCover.'
def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb')as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def main():
 start=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin((L/'one_remaining_verification.json').relative_to(ROOT),PRIMARY);d=json.loads((L/'one_remaining_verification.json').read_text());pin((L/'OneFamilyRemaining.lean').relative_to(ROOT),SOURCE)
 for k,table in d.items():
  if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in table.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0 and d['completed_exact_actual_families']==[0,1,2,3,5,6]and d['remaining_explicit_family_premises']==[4]
 assert not d['unconditional_point6_exclusion_proved']and not d['whole_SEM12_proved']and d['no_completed_frozen_leaf_rebuilt']and not d['production_changed']
 old=json.loads((L/'two_remaining_verification.json').read_text());assert old['remaining_explicit_family_premises']==[4,5]
 source,o=next(iter(d['rebuilt_objects_and_logs'].items()));assert len(d['rebuilt_objects_and_logs'])==1 and source==str((L/'OneFamilyRemaining.lean').relative_to(ROOT))
 pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
 assert 'error:'not in log and'sorryAx'not in log and not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s)
 gg={n:sorted(x.strip()for x in aa.split(',')if x.strip())for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
 assert gg==d['exact_public_axiom_gates']and set(gg)==set(re.findall(r'#print axioms ([\w.]+)',s))and len(gg)==2
 family=gg[PRE+'all_named_families_of_remaining_one'];actual=gg[PRE+'actual_sem_live12_point6_impossible_of_one_remaining_family']
 assert family==old['exact_public_axiom_gates'][PRE+'all_named_families_of_remaining_two']and actual==old['exact_public_axiom_gates'][PRE+'actual_sem_live12_point6_impossible_of_two_remaining_families']and(len(family),len(actual))==(5,76)
 assert set(family)<=set(actual)and d['qualified_axioms']==actual
 pin((H/'independent_augmented384_lean_audit.py').relative_to(ROOT),'1448a491d3a33227d45df7178bf5cecc8991c12bc8c94aac2b78c563f0ca59e9');pin((H/'independent_augmented384_lean_audit.json').relative_to(ROOT),'b7dc6b5ca169b484671a962655ee6709c2450f8529292247c54a238ce7f7b4c8')
 reviewed=json.loads((H/'independent_augmented384_lean_audit.json').read_text());assert reviewed['exact_family5_catalogue_adapter_complete']and reviewed['all384_indices_covered']and reviewed['new_native_premises']==0
 # Literal theorem body: one substitution discharges precisely the former family5 premise.
 assert s.count('(h4 : FamilyOriginalRawObstructions 4)')==2 and 'FamilyOriginalRawObstructions 5)'not in s
 assert 'all_named_families_of_remaining_two h4 actual_family5_original_raw_obstructions'in s
 actual_body=s.split('theorem actual_sem_live12_point6_impossible_of_one_remaining_family',1)[1].split('end Sl3Rank',1)[0]
 for token in ['(h4 : FamilyOriginalRawObstructions 4)','{r : ℕ} (hr : r≤18)','(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)','(x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL)','(hl : subspaceLive D.b (radical tau (vec 8 x))=12)','(hk : D.wt2 (vec 8 x)=6)','h4 actual_family5_original_raw_obstructions hr D hD x hx hs hl hk']:assert token in actual_body
 assert not any(z in actual_body for z in['(hdiag :','(hSupport :','(hNonzero :','(hPositive :','(hmatch :'])
 # Preserved failure and resource supplement authenticate the unchanged source/tool.
 provenance=ROOT/'results/sl3_F_2'/H.name/'ONE_FAMILY_UNCHANGED_12GB_RETRY_PROVENANCE.json';provsha=sha(provenance);pin(provenance.relative_to(ROOT),provsha);pv=json.loads(provenance.read_text())
 assert pv['accepted_primary_receipt_sha256']==PRIMARY and pv['same_source_sha256']==SOURCE and pv['memory_cap_mb']==12000 and pv['exact_observed_MemAvailable_value_not_recorded']and pv['new_native_premises']==0
 pin(pv['original_rejected6gb_evidence_path'],pv['original_rejected6gb_evidence_sha256']);failed=json.loads((ROOT/pv['original_rejected6gb_evidence_path']).read_text());assert failed['memory_mb']==6000 and not failed['accepted']and failed['no_prior_object_rebuilt']and failed['new_native_premises_accepted']==0
 for p,h in failed['source_and_tool_and_log_hashes'].items():pin(p,h)
 failed_log=next(p for p in failed['source_and_tool_and_log_hashes']if p.endswith('.log'));assert'memory'in(ROOT/failed_log).read_text().lower()and failed_log!=o['log_path']
 tool='code/sl3_F_2/verify_sem12_one_actual_family_remaining_lean.py';assert pv['same_verifier_sha256']==pins[tool];producer=(ROOT/tool).read_text()
 assert'--memory-mb'in producer and'a.memory_mb in (6000,12000)'in producer and'available>=a.memory_mb/1000+20'in producer and'sem12_short_metadata_serial.lock'in producer
 assert pv['minimum_actual_MemAvailable_gib_enforced_by_unchanged_source']==32 and pv['minimum_headroom_gib']==20
 # Numeric observed headroom and the outer reservation lock are not claimed from this verifier.
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='INDEPENDENT_ACTUAL_POINT6_COMPOSITION_WITH_ONE_EXPLICIT_FAMILY_REVIEW_PASS',audit_source_sha256=own,subject_receipt_sha256=PRIMARY,subject_source_sha256=SOURCE,authenticated_unique_file_pins=len(pins),accepted_new_source_object_log_triples=1,exact_public_axiom_gates=2,generic_family_axiom_count=5,actual_conditional_axiom_count=76,both_exact_axiom_lists_identical_to_existing_two_family_theorems=True,new_native_premises=0,completed_exact_actual_families=[0,1,2,3,5,6],remaining_explicit_family_premises=[4],remaining_family_case_count=2240,same_original_actual_D_full_slots_and_point_facts_retained=True,no_external_count_layout_support_positive_or_nonzero_premise=True,exact_augmented384_family5_separate_review_authenticated=True,unchanged12gb_success_and_preserved6gb_failure_authenticated=True,source_level32GiB_availability_and20GiB_headroom_policy_checked=True,numeric_original_MemAvailable_observation_not_recorded=True,outer_12gb_serialization_lock_not_inferred_from_verifier_source=True,retry_provenance_sha256=provsha,no_accepted_prior_object_rebuilt=True,no_exporter_producer_compiler_solver_or_conditional_actual_application_run=True,all_frozen_subject_bytes_preserved=True,unconditional_point6_exclusion_proved=False,whole_SEM12_proved=False,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_one_remaining_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
