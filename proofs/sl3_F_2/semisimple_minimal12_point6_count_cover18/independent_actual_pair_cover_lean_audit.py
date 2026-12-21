"""Read-only forty finite chunks and unconditional actual all-28 pair-cover review."""
from pathlib import Path
from collections import Counter
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPTS={'pair_orbit_chunks_verification.json':'70c780fe58320ec58d592fe483ea50bd8678f49e0fb2868de7cf780d64db5af6','pair_orbit_cover_verification.json':'74a82c106d5377160a153e405256ce245c1632abc5ad0d2e8b0ddf2b622e7e8c'}
STD={'Classical.choice','Quot.sound','propext'};ACT=STD|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1','Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def main():
 st=time.monotonic();pins={};counts=Counter();chunkmeta=None
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for name,h in RECEIPTS.items():
  rp=L/name;pin(str(rp.relative_to(ROOT)),h);d=read(rp)
  for k,table in d.items():
   if isinstance(table,dict)and(k.endswith('hashes')or k.endswith('_pins')):
    for p,hh in table.items():
     if isinstance(hh,str)and re.fullmatch('[a-f0-9]{64}',hh):pin(p,hh)
  gates={}
  for source,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/r['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
   for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
   counts['objects_and_logs']+=1
  assert gates==d['exact_public_axiom_gates']
  if name.startswith('pair_orbit_chunks'):
   chunkmeta=d;assert len(gates)==40 and all(a==['propext']for a in gates.values())and d['fresh_sources_compiled']==6 and d['reused_unchanged_initial_fresh_chunks']==34 and d['total_checked_chunks']==40
   assert d['initial6000MB_failure_logs_and_successful_outputs_preserved']and d['resumed_only_original_six_unfinished_chunks_in_separate_private_build']and not d['finite_to_actual_composition_proved']
  else:
   assert len(gates)==3 and set(d['qualified_axioms'])==ACT
   for n,a in gates.items():assert set(a)==(ACT if n.endswith('original_any_SEM_point6_complete_representative_pair_cover')else STD)
   for f in ('all29160_actual_raw_cases_have_checked_profile_stabilizer_and_representative_target','actual_all28_SEM_own_six_live_twelve_completions_reach_exact8964_representative_predicate','same_original_twelve_factors_all_full_lifts_repetitions_and_outside_slots_retained','both_exact_original_remainder_five_spans_and_offR_supports_and_active_positive_witnesses_retained','full256_original_coefficients_and_unchanged_original300_product_vector_retained','no_external_count_profile_frame_domain_pair_transport_support_or_positive_witness_premise'):assert d[f]
   assert not d['all8964_representatives_impossible']
  counts['exact_gates']+=len(gates)
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 for ext,h in(('.py','2cfe522b692eb339adbf7be22bf690bc4a9db4facb098ee538fbdec5f2b960c1'),('.json','fd5740c5bdb539c505f677cfe8c9785484f0c0e2c48d04e6a1f0ea0d570e3efc')):pin(str((H/('independent_pair_orbit_data_application_lean_audit'+ext)).relative_to(ROOT)),h)
 prior=read(H/'independent_pair_orbit_data_application_lean_audit.json');assert prior['independent_Python_literal_transport_targets_checked']==29160 and prior['exact_representative_predicate_size']==8964
 memory=Counter();builtlogs=set();chunkindices=[]
 for source,r in chunkmeta['rebuilt_objects_and_logs'].items():
  src=(ROOT/source).read_text();i=int(re.search(r'PairOrbitChunk(\d\d)\.lean$',source).group(1));chunkindices.append(i);memory[r['lean_memory_limit_mb']]+=1;builtlogs.add(r['log_path'])
  assert f'theorem pairOrbitChunk{i:02d} : ∀ a c : Fin 27,'in src and 'decide +kernel'in src
  assert [int(v)for v in re.findall(r'(?:profileStabilizerMasks|pairTransportStabilizer|isRepresentativePair|pairTransportLeft|pairTransportRight) (\d+)',src)]==[i]*5
  assert len(re.findall(r'^theorem ',src,re.M))==1 and not re.search(r'\b(if|sorry|axiom|native_decide|admit)\b',src)
 assert sorted(chunkindices)==list(range(40))and memory=={6000:34,12000:6}
 oldlogs={p for p in chunkmeta['authenticated_prior_source_object_and_log_hashes']if p.startswith('.work/agent3/sem12_pair_orbit_chunks_fresh/PairOrbitChunk')and p.endswith('.log')};assert len(oldlogs)==38
 failed=oldlogs-builtlogs;assert len(failed)==4
 retried={int(re.search(r'PairOrbitChunk(\d\d)\.lean$',p).group(1))for p,r in chunkmeta['rebuilt_objects_and_logs'].items()if r['lean_memory_limit_mb']==12000};oldindices={int(re.search(r'PairOrbitChunk(\d\d)\.log$',p).group(1))for p in oldlogs};assert retried==set(range(34,40))and retried-oldindices=={38,39}
 for p in failed:assert 'lean::memory_exception'in(ROOT/p).read_text()and 'excessive memory consumption'in(ROOT/p).read_text()
 final=(L/'PairOrbitCover.lean').read_text();assert [int(s)for s in re.findall(r'· exact pairOrbitChunk(\d\d)',final)]==list(range(40))
 assert [int(s)for s in re.findall(r'^import .*\.PairOrbitChunk(\d\d)$',final,re.M)]==list(range(40))
 for token in ('theorem all_raw_pair_transports_covered : ∀ i : Fin 40,∀ a c : Fin 27,','fin_cases i','all_raw_pair_transports_covered i a c','original_any_SEM_point6_complete_representative_cover_of_checked_pair_cover hr D hD x hx hs hl hk','all_raw_pair_transports_covered','CanonicalOriginalCompleteRawCase E e i a c'):assert token in final,token
 theorem=final.split('theorem original_any_SEM_point6_complete_representative_pair_cover',1)[1].split('end Sl3Rank',1)[0]
 assert all(t in theorem for t in('(hr : r≤18)','(hD : D.eval=Sl3Rank.Sl3.tau)','(hx : x∈Sl3Rank.Sl3.rank4)','(hs : x∉PC.flagsL)','=12)','=6)'))
 assert 'hfinite'not in theorem and 'hpos'not in theorem and 'hout'not in theorem and 'hq :'not in theorem and 'hA :'not in theorem and 'hC :'not in theorem
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_UNCONDITIONAL_ACTUAL_ALL28_SEM_POINT6_COMPLETE_PAIR_COVER_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_actual_pair_cover_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),completed_objects_and_logs=counts['objects_and_logs'],exact_public_axiom_gates=counts['exact_gates'],literal_finite_chunks=40,all29160_literal_transports_have_closed_chunk_proofs=True,reused_initial_successful_objects_unchanged=34,separate_private_12000MB_retry_objects=6,all_initial_failed_logs_preserved=4,initial_unstarted_chunks_completed_in_private_retry=2,previous_independent_python_targets_authenticated=29160,exact_representative_predicate_size=8964,actual_all28_own6_live12_completions_reach_complete_same_label_representative=True,no_external_count_profile_frame_domain_support_or_normalization_premise=True,original_full_factors_lifts_repetitions_outside_slots_and300_product_interface_retained=True,final_actual_axioms_exactly76_inherited=True,new_native_premises=0,all8964_representatives_impossible=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_actual_pair_cover_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
