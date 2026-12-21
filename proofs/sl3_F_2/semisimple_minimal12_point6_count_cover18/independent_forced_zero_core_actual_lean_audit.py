"""Read-only original300 forced-zero chain and exact-label actual witness bridge."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
MIN='semisimple_minimal12_point6_minor_obstruction18';ML=ROOT/'lean/sl3_F_2'/MIN
RECEIPTS={str((ML/'forced_zero_chains_verification.json').relative_to(ROOT)):'9c33e9f3ae5268e4823451b73aa0dbe0bfac7d546e619e5bca6110cedfe46347',str((L/'forced_zero_actual_verification.json').relative_to(ROOT)):'d13b9d01dc2e342b54f70315c80cbf7dfb62fb8d391dd15de267db37baeaad89'}
STD={'Classical.choice','Quot.sound','propext'};ACT=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s.update(v^w for w in tuple(s))
 return s
def main():
 st=time.monotonic();pins={};gatescount=0
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for rel,h in RECEIPTS.items():
  pin(rel,h);d=read(ROOT/rel)
  for k,table in d.items():
   if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,hh in table.items():
     if isinstance(hh,str)and re.fullmatch('[a-f0-9]{64}',hh):pin(p,hh)
  gates={}
  for source,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
   for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
  assert gates==d['exact_public_axiom_gates'];gatescount+=len(gates)
  for n,a in gates.items():assert set(a)==(ACT if n.endswith('original_forced_zero_target_actual_raw_impossible')else STD)
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
  if rel.endswith('chains_verification.json'):assert len(gates)==2 and not d['literal76_forced_zero_certificates_checked']and not d['actual_original_raw_case_interface_supplied']
  else:assert len(gates)==4 and not d['literal76_forced_zero_targets_instantiated']and d['checked_target_and_exact_profile_basis_and_target_matches_remain_explicit']
 assert gatescount==6
 for ext,h in(('.py','12ba83f25fa2bf3c0ea00a09c7c752c99f9a8a306407505357f6cad7c7a869ba'),('.json','34f927832ebc0e86105c6c68739513a0dcf32bb810d236b171a6cd4f6d5f4beb')):pin(str((H/('independent_same_label_transport_lean_audit'+ext)).relative_to(ROOT)),h)
 core=(ML/'ForcedZeroChains.lean').read_text();actual=(L/'ForcedZeroActual.lean').read_text()
 for t in ('sourcePrefix (packedSourceRows s.profiles s.left s.right)','rhsPrefix (packedSourceRhs s.target)','matchesOriginalSlots','2^(s.coordinate t j).val','original_slot_chain_sound a c','combine_rows (originalProducts a c)','original_full_factors_source_holds','forced_zero_original_active_line_impossible s.active cf af','forced_zero_original_active_line_impossible s.active af cf','(fun t ht => (hNonzero t).1)','(fun t ht => (hNonzero t).2)'):assert t in core,t
 assert 'if s.transpose=true then slotIndex t j 4 else slotIndex t 4 j'in core
 for t in ('canonical_active_basis_profiles,if_neg hj','canonical_selected_eq_image','pointActive_subset_selected','Finset.mem_image.1 ht','canonical_positive_original_active_reindex D e i hc.raw.1 hc.raw.2.1 D.a hc.firstPositive','canonical_positive_original_active_reindex D e i hc.raw.1 hc.raw.2.1 D.c hc.thirdPositive','hc.raw.2.2.2.2.2','(hc.raw.2.2.2.2.1 t).1','(hc.raw.2.2.2.2.1 t).2.2','canonical_actual_raw_case_supplies_complete_witness hr D hD e i a c hc'):assert t in actual,t
 final=actual.split('theorem original_forced_zero_target_actual_raw_impossible',1)[1].split('end Sl3Rank',1)[0]
 for t in('(s : OriginalForcedZeroChainTarget) (hg : s.good)','(hp : s.profiles=canonicalProfile i)','(hleft : s.left=canonicalLayoutLeft i a c)','(hright : s.right=canonicalLayoutRight i a c)','(htarget : s.target=canonicalTargetCode)','(hc : CanonicalOriginalRawCase'):assert t in final,t
 assert 'hPositive'not in final and 'hNonzero'not in final and 'hNA :'not in final and 'hNC :'not in final
 active=literal((L/'CanonicalLayout.lean').read_text(),'canonicalActiveBasis');W=span([1,4,64,128]);checks=0
 for bs in active:
  for b in bs[:4]:
   for w in W:assert not dot(b,w);checks+=1
 assert checks==1728
 # Necessity of the full opposite nonzero premise, for both orientations.
 controls=0
 for a in range(32):
  for c in range(32):
   if c and not any((a>>4&1)*(c>>j&1)for j in range(5)):assert not a>>4&1
   if a and not any((a>>j&1)*(c>>4&1)for j in range(5)):assert not c>>4&1
   controls+=2
 assert controls==2048
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ORIGINAL300_FORCED_ZERO_CHAIN_AND_ACTUAL_SAME_LABEL_INTERFACE_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_forced_zero_core_actual_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=2,exact_public_axiom_gates=gatescount,all_active_nonlast_basis_radical_pairings=checks,both_orientation_nonzero_opposite_scalar_controls=controls,same_original300_vector_retained_through_every_necessary_minor=True,actual_original_positive_active_factor_reindexed_through_same_embedding=True,no_external_nonzero_positivity_or_support_premise_at_actual_raw_interface=True,checked_target_and_exact_profiles_bases_target_matches_remain_explicit=True,generic_gates_exact_STD3=True,final_actual_gate_exact_STD3_plus_old_E12_H1=True,new_native_premises=0,literal76_family_checked_by_subjects=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_forced_zero_core_actual_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
