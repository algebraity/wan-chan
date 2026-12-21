"""Read-only full-domain same-label recovery and original-slot symmetry review."""
from pathlib import Path
from collections import Counter,defaultdict
import hashlib,json,re,time
H=Path(__file__).resolve().parent; ROOT=H.parents[2]; L=ROOT/'lean/sl3_F_2'/H.name
RECEIPTS={'complete_uniqueness_verification.json':'09b8fb1e87f56c069b378de30147ad3d9ea3f7c82a9eece2c47f86eb21096030','pair_transport_verification.json':'85e7bed7994117d44f2b95f03f5021eba4198ff22248f32ac703f44d7596e951'}
STD={'Classical.choice','Quot.sound','propext'}; OLD={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for w in vs:v^=w
 return v
def span(vs):
 s={0}
 for v in vs:s.update(v^w for w in tuple(s))
 return s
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
     if isinstance(hh,str)and re.fullmatch('[0-9a-f]{64}',hh):pin(p,hh)
  gates={}
  for source,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/r['log_path']).read_text()
   assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)and 'error:'not in log and 'sorryAx'not in log
   for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
  assert gates==d['exact_public_axiom_gates'];gatecount+=len(gates)
  if name.startswith('complete'):
   assert len(gates)==11 and set(d['qualified_axioms'])==STD|OLD
   for n,a in gates.items():assert set(a)==(STD|OLD if n.endswith('canonical_actual_raw_case_supplies_complete_witness')else STD)
  else:assert len(gates)==3 and all(set(a)==STD for a in gates.values())and set(d['qualified_axioms'])==STD and not d['finite_29160_to8964_pair_coverage_proved']
  assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']
 assert gatecount==14
 for base,hs in {'independent_complete_layout_lean_audit':('81f19955a3578b74c457f15372c5ac3399937c89f48e99e1a3bb154458cac089','eb9de292a20a4cf2e4f4ad1f16bb8436f053b108b94a083f8c6f73a270509a10'),'independent_pair_geometry_lean_audit':('ea443af44bcee38d5b5d6d3e44660c67a24839d6becfc1e2b5fbc8485aa1679c','f1cacc4aff4f11850378d24ea6345cf3ce797907d9a13c9e02343542f82aa357')}.items():
  for ext,hh in zip(('.py','.json'),hs):pin(str((H/(base+ext)).relative_to(ROOT)),hh)
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=read(ROOT/qp)
 src=(L/'CompleteUniqueness.lean').read_text();layout=(L/'CanonicalLayout.lean').read_text();complete=(L/'CompleteLayout.lean').read_text();transport=(L/'PairTransport.lean').read_text()
 active=literal(layout,'canonicalActiveBasis');rem=literal(layout,'canonicalRemainderBasis');points=literal(complete,'canonicalPairPoint');lines=literal(src,'canonicalPairLine');sep=literal(src,'remainderDomainSeparator');ix=literal(src,'remainderDomainSeparationBasis');WB=q['W_basis']
 assert len(active)==len(rem)==len(points)==len(lines)==len(sep)==len(ix)==27
 R=[span(vs)for vs in rem];assert len({tuple(sorted(s))for s in R})==9 and all(len(s)==32 for s in R)
 separators=0;active_profiles=0
 for p in range(27):
  assert lines[p]!=0 and all(dot(v,WB[h])==(int(j==4)*(lines[p]>>h&1))for j,v in enumerate(active[p])for h in range(4))
  for v in span(active[p]):
   prof=sum(dot(v,w)<<h for h,w in enumerate(WB));assert prof in(0,lines[p]);active_profiles+=1
   # A positive radical restriction identifies precisely the scalar-one case.
   assert any(dot(v,w)for w in span(WB))==(prof==lines[p])
  for z in range(27):
   assert ((lines[p],points[p])==(lines[z],points[z]))==(p==z)
   assert (R[p]==R[z])==(points[p]==points[z])
   if points[p]==points[z]:continue
   f=sep[p][z];j=ix[p][z];assert 0<=j<5 and all(not dot(v,f)for v in rem[p])and dot(rem[z][j],f)==1
   assert not R[z]<=R[p];separators+=1
 assert separators==648 and active_profiles==864
 assert 'canonical_remainder_basis_point_zero'not in src and 'remainder_span_annihilates_own_point'not in src
 for token in ('canonical_remainder_separators p q hn','hsub (Submodule.subset_span','hs.1 hm','canonical_raw_remainder_span_bounds','hcomplete.thirdRemainderSpan','hcomplete.firstRemainderSpan','hcomplete.firstPositive','hcomplete.thirdPositive','canonical_raw_active_domains D e i a c hc t','canonical_coupled_labels_injective','canonical_original_complete_raw_case_cover hr D hD e i hc.1 hc.2.1','canonical_complete_choices_unique_of_raw D e i a c a\' c\' hc hcomplete','subst a\'','subst c\'','exact hcomplete'):assert token in src,token
 # Full stabilizer/profile inventories were previously independently checked.
 # Reconstruct all compatible profile permutations as a check of orientation.
 actions=[s['W_covector_action']for s in q['actual_stabilizers12']];reps=q['representatives40'];compat=0;slotchecks=0
 for action in actions:
  assert all((action[v]&4)==(v&4)for v in range(16))
  for rep in reps:
   profiles=rep['first_W12'];mapped=[action[v]for v in profiles]
   if Counter(mapped)!=Counter(profiles):continue
   buckets=defaultdict(list)
   for j,v in enumerate(mapped):buckets[v].append(j)
   sigma=[buckets[v].pop()for v in profiles];assert sorted(sigma)==list(range(12))and all(action[profiles[sigma[t]]]==profiles[t]for t in range(12));compat+=1
   # Two different ordinary embeddings exercise the same single whole-slot permutation.
   for e in (list(range(12)),list(range(6,18))):
    rho=list(range(18))
    for t in range(12):rho[e[t]]=e[sigma[t]]
    assert sorted(rho)==list(range(18))and all(rho[j]==j for j in set(range(18))-set(e));slotchecks+=18
 for token in ('σ.viaFintypeEmbedding e','(stabilizerMap D s).reindex ρ','viaFintypeEmbedding_apply_notMem_range','pair_action_own_bit','stabilizer_remainder_domain_image s c','stabilizer_remainder_domain_image s a','stabilizer_full_factor_nonzero','canonical_original_coefficient_equations E hE e i hq hout','D.swap12.swap23.swap12','CanonicalOriginalRawCase (outerSwap D) e i c a','outerSwap_actual D hD'):assert token in transport,token
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_EXACT_LABEL_COMPLETE_RECOVERY_AND_FULL_ORIGINAL_TRANSPORT_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_same_label_transport_lean_audit.py'),subject_receipt_sha256=RECEIPTS,authenticated_unique_file_pins=len(pins),fresh_sources=2,exact_public_axiom_gates=gatecount,all_distinct_full_remainder_domain_separators=separators,all_full_active_space_profiles=active_profiles,exact_coupled_labels=27,profile_compatible_stabilizer_permutations=compat,whole_original_slot_coordinate_checks=slotchecks,actual_weak_raw_case_recovers_complete_witness_for_same_literal_labels=True,full_R5_separation_used_without_own_point_annihilation_assumption=True,positive_original_active_column_identifies_source_line=True,no_independent_support_or_positive_witness_premise_at_actual_recovery=True,one_full_tensor_stabilizer_and_whole_slot_permutation_preserve_all_three_original_families=True,optional_outer_swap_exchanges_exact_coupled_labels=True,all_full_lifts_repetitions_and_original_outside_slots_retained=True,uniqueness_actual_axioms_exactly_STD3_plus_old_E12_H1=True,transport_exact_STD3=True,new_native_premises=0,finite_29160_to8964_pair_coverage_proved=False,actual_common_point_certificate_coverage_proved=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_same_label_transport_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
