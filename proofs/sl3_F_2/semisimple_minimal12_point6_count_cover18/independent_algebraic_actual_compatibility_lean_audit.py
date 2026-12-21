"""Read-only compatibility repair and three original-factor raw interfaces.

No subject exporter, reproducer, Lean compiler, or solver is run. Frozen legacy
linear/minor sources remain separate; compatibility copies are additive.
"""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
ML=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18'
RECEIPT=L/'algebraic_actual_verification.json'
RECEIPT_SHA='59beeb89bd257c7f646451dcbb1b76686273d378769577ce017ac81589efea92'
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin(str(RECEIPT.relative_to(ROOT)),RECEIPT_SHA);d=json.loads(RECEIPT.read_text())
 assert d['status']=='COMPATIBLE_LINEAR_CORE_AND_ACTUAL_ORIGINAL_ALGEBRAIC_INTERFACES_LEAN_PASS'
 for k,table in d.items():
  if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in table.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,item in d['rebuilt_objects_and_logs'].items():
  pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
  src=(ROOT/source).read_text();log=(ROOT/item['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
  assert 'error:'not in log and 'sorryAx'not in log
  for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):
   assert n not in gates;gates[n]=sorted(x.strip()for x in a.split(','))
 assert gates==d['exact_public_axiom_gates']and len(gates)==5
 assert all(set(v)==STD for v in gates.values())
 assert d['fresh_sources_compiled']==2 and d['new_native_premises']==0 and d['solver_calls']==0
 assert not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 original=(ML/'LinearTargets.lean').read_text();compatible=(ML/'LinearTargetsCompatible.lean').read_text()
 assert sha(ML/'LinearTargets.lean')=='03cb93419369c828409350a94b3755981d1947e201aef37cf48db13f376b1b66'
 old='instance (s : LinearTargetLeaf) : Decidable s.good := by'
 new='instance linearTargetCompatibleDecidableGood (s : LinearTargetLeaf) : Decidable s.good := by'
 imported='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains\n'
 assert compatible.count(new)==1 and compatible.count(imported)==1 and original.count(old)==1
 assert compatible.replace(new,old).replace(imported,'')==original
 # Diagnose the actual retained integration failure without invoking Lean.
 faildir=ROOT/'.work/agent3/legacy_linear_minor_joint_import_failure'
 failure=json.loads((faildir/'confirmation.json').read_text());pin(str((faildir/'confirmation.json').relative_to(ROOT)),sha(faildir/'confirmation.json'))
 assert failure['status']=='EXPECTED_LEGACY_LINEAR_MINOR_JOINT_IMPORT_COLLISION_CONFIRMED'and failure['returncode']==1
 pin(failure['source'],failure['source_sha256']);pin(failure['log_path'],failure['log_sha256'])
 fsrc=(ROOT/failure['source']).read_text();flog=(ROOT/failure['log_path']).read_text()
 assert fsrc=='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.LinearTargets\nimport sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorTargets\n'
 assert "environment already contains 'Sl3Rank.Sl3.Sem12SlotMinors.instDecidableGood'"in flog
 assert not failure['completed_frozen_proofs_rebuilt']
 actual=(L/'AlgebraicActual.lean').read_text()
 theorems=[('linear_target_actual_original_raw_impossible','LinearTargetLeaf'),('one_round_minor_target_actual_original_raw_impossible','OriginalMinorTarget'),('multi_round_minor_target_actual_original_raw_impossible','OriginalMinorChainTarget')]
 for name,typ in theorems:
  body=actual.split('theorem '+name,1)[1].split('\n\n',1)[0]
  for t in(f'(s : {typ}) (hg : s.good)','(e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)','(hp : s.profiles=canonicalProfile i)','(hleft : s.left=canonicalLayoutLeft i a c)','(hright : s.right=canonicalLayoutRight i a c)','(htarget : s.target=canonicalTargetCode)','(hc : CanonicalOriginalRawCase D e i a c)','apply s.ordinary_impossible hg (fun t => D.a (e t)) (fun t => D.c (e t))','exact hc.2.2.2.2.2','exact hc.2.2.1','exact hc.2.2.2.1'):assert t in body,(name,t)
  assert 'hNonzero'not in body and 'hPositive'not in body and 'hComplete'not in body
 # Check that the compatible core still passes the one unchanged original
 # product source through the same rows and the same actual full factors.
 for token in('originalProducts','packedSourceRows','packedSourceRhs','source_holds','ordinary_impossible'):assert token in compatible,token
 assert 'LinearTargetsCompatible'in actual and 'MinorChains'in actual
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_COMPATIBLE_LINEAR_CORE_AND_THREE_ACTUAL_ORIGINAL_RAW_INTERFACES_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_algebraic_actual_compatibility_lean_audit.py'),subject_receipt_sha256=RECEIPT_SHA,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=2,exact_public_axiom_gates=len(gates),all_gates_exact_STD3=True,new_native_premises=0,only_original_core_changes_unique_instance_name_and_minor_chain_import=True,legacy_joint_import_failure_preserved_and_authenticated=True,three_actual_original_full_factor_raw_interfaces_checked=True,same_original300_product_vector_retained=True,literal_checked_target_and_exact_profile_full_basis_target_matches_remain_explicit=True,compatibility1018_leaf_copies_checked_by_this_subject=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_algebraic_actual_compatibility_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
