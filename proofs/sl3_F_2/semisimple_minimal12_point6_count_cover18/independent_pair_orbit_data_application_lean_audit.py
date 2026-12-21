"""Read-only recovered finite pair data and conditional actual application review."""
from pathlib import Path
from itertools import product
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPTS={'pair_orbit_data_verification.json':'7966f74c1747d05d55ac69e4e8a46c7989a1e1bcba69a58769f81cd51d1324dc','pair_orbit_application_verification.json':'904272e2c6091cb9138cb74e4334640f87b38d94ac03ba458b79f81a6193c525'}
STD={'Classical.choice','Quot.sound','propext'};ACT=STD|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1','Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def literal(s,n):return ast.literal_eval(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!','').replace('true','True').replace('false','False'))
def main():
 st=time.monotonic();pins={};gatecount=0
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
  assert gates==d['exact_public_axiom_gates']and len(gates)==3;gatecount+=3
  if name.startswith('pair_orbit_data'):
   assert {n.rsplit('.',1)[1]:set(a)for n,a in gates.items()}=={'pair_profile_permutation_inverses':{'propext'},'pair_profile_stabilizers':{'propext','Quot.sound'},'representative_pair_count':STD}
   assert set(d['qualified_axioms'])==STD and d['completed_fresh_build_read_only_recovery']and d['new_sources_compiled_by_this_audit']==0 and d['original_compile_elapsed_seconds']is None and d['original_expected_all_propext_gate_was_too_narrow']and not d['full_actual_pair_orbit_cover_proved']
  else:
   assert set(d['qualified_axioms'])==ACT and len(ACT)==76
   for n,a in gates.items():assert set(a)==(STD if n.endswith('pairRawMap_actual_representative_of_checked_transport')else ACT)
  assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 for ext,h in (('.py','12ba83f25fa2bf3c0ea00a09c7c752c99f9a8a306407505357f6cad7c7a869ba'),('.json','34f927832ebc0e86105c6c68739513a0dcf32bb810d236b171a6cd4f6d5f4beb')):pin(str((H/('independent_same_label_transport_lean_audit'+ext)).relative_to(ROOT)),h)
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';cp='proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/cover.json'
 pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');pin(cp,'a1dc2d8b10a987d22da617663236d5a9de47048891e53be6996034fd9c9c9c94');q=read(ROOT/qp);cover=read(ROOT/cp)
 src=(L/'PairOrbitData.lean').read_text();app=(L/'PairOrbitApplication.lean').read_text();act=literal((L/'PairGeometry.lean').read_text(),'pairAction')
 masks=literal(src,'profileStabilizerMasks');perms=literal(src,'pairProfilePermFn');invs=literal(src,'pairProfilePermInv');stabs=literal(src,'pairTransportStabilizer');swaps=literal(src,'pairTransportSwap');repMasks=literal(src,'representativePairMasks')
 assert len(masks)==len(perms)==len(invs)==len(stabs)==len(swaps)==len(repMasks)==40
 marked=0;inversechecks=0
 for i in range(40):
  by={r['actual_stabilizer_index']:r['whole18_term_permutation']for r in cover['all40_selected_profile_stabilizers'][i]};assert masks[i]==sum(1<<s for s in by)
  for s in range(12):
   p=perms[i][s];iv=invs[i][s];assert sorted(p)==sorted(iv)==list(range(12))and all(iv[p[j]]==p[iv[j]]==j for j in range(12));inversechecks+=12
   if s not in by:assert p==list(range(12));continue
   assert by[s]==p+list(range(12,18));profiles=q['representatives40'][i]['first_W12'];f=q['actual_stabilizers12'][s]['W_covector_action'];assert all(f[profiles[p[j]]]==profiles[j]for j in range(12));marked+=1
 assert marked==109 and inversechecks==5760
 reps={tuple(r)for r in cover['all8964_representatives']};frommasks={(i,a,c)for i,a,c in product(range(40),range(27),range(27))if repMasks[i][a]>>c&1};assert frommasks==reps and len(reps)==8964
 trans={tuple(r['case']):r for r in cover['all29160_case_transports']};assert set(trans)==set(product(range(40),range(27),range(27)));targets=set()
 for (i,a,c),r in trans.items():
  s=stabs[i][a][c];swap=swaps[i][a][c];assert 0<=s<12 and s==r['actual_stabilizer_index']and swap==r['swap_A_C']and masks[i]>>s&1
  target=(i,act[s][c]if swap else act[s][a],act[s][a]if swap else act[s][c]);assert list(target)==r['representative']and target in reps;targets.add(target)
 assert targets==reps
 for token in ('(profileStabilizerMasks i).testBit','isRepresentativePair i (pairTransportLeft','(stabilizerMap D s).reindex','(pairProfilePerm i s).viaFintypeEmbedding e','if pairTransportSwap i a c then outerSwap E else E','pair_profile_stabilizers i s ht.1','canonical_original_raw_case_stabilizer_transport','canonical_original_raw_case_outer_swap','(hfinite : ∀ i a c,CheckedPairTransport i a c)','original_any_SEM_point6_raw29160_cover','canonical_actual_raw_case_supplies_complete_witness hr E hE e i a c hcase'):assert token in app,token
 assert app.count('(hfinite : ∀ i a c,CheckedPairTransport i a c)')==2
 assert app.count('CanonicalOriginalCompleteRawCase E e i a c')==1
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_PAIR_ORBIT_DATA_AND_CONDITIONAL_ACTUAL_APPLICATION_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_pair_orbit_data_application_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),fresh_original_objects_and_logs=2,exact_public_axiom_gates=gatecount,literal_profile_permutations=480,inverse_coordinate_checks=inversechecks,marked_exact_profile_stabilizers=marked,exact_representative_predicate_size=8964,independent_Python_literal_transport_targets_checked=29160,original_completed_object_log_and_narrow_producer_preserved=True,original_data_compile_elapsed_seconds=None,recovery_gate_exact_mixed_standard_axiom_sets_preserved=True,conditional_actual_application_axioms_exactly_76_inherited=True,new_native_premises=0,same_original_full_factors_whole_slot_permutation_and_exact_label_complete_recovery_retained=True,formal_universal_finite_cover_premise_remains_explicit=True,unconditional_actual_pair_cover_proved_by_subjects=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_pair_orbit_data_application_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
