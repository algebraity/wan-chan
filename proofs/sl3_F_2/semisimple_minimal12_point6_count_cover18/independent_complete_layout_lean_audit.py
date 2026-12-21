"""Read-only complete original coupled support/positivity witness review."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPT='391fe2656254eb8f07928258fdf5453e5acc9fd6c46f4f1c6f1543f24461ed94';STD={'Classical.choice','Quot.sound','propext'};OLD={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=L/'complete_layout_verification.json';pin(str(rp.relative_to(ROOT)),RECEIPT);d=read(rp)
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,r in d['rebuilt_objects_and_logs'].items():
  pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);text=(ROOT/r['log_path']).read_text();src=(ROOT/source).read_text();assert 'error:'not in text and 'sorryAx'not in text and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
  for gate,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S):gates[gate]=sorted(v.strip()for v in a.split(','))
 assert gates==d['exact_public_axiom_gates']and len(gates)==2
 assert gates['Sl3Rank.Sl3.Sem12ProfileCounts.canonical_pair_points']==['propext']and set(gates['Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_complete_raw_case_cover'])==STD|OLD and set(d['qualified_axioms'])==STD|OLD
 assert d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']and not d['actual_whole_SEM12_point6_exclusion_proved']
 pin(str((H/'independent_layout_raw_cases_lean_audit.py').relative_to(ROOT)),'08262e844e8b698343d36ea051f6bb123b502b3079d8a7ccee56f6ee21b5b6b3');pin(str((H/'independent_layout_raw_cases_lean_audit.json').relative_to(ROOT)),'6210b7717d63eda0f8aaba8504c0022e37a9c0000a5df148105934c0fbe07b7d')
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=read(ROOT/qp);source=(L/'CompleteLayout.lean').read_text();layout=(L/'CanonicalLayout.lean').read_text();points=literal(source,'canonicalPairPoint');back=literal(layout,'canonicalPairBack');active=literal(layout,'canonicalActiveBasis');assert points==[r['y']for r in q['coupled_line_opposite_span_choices27']]
 pl=(ROOT/'lean/sl3_F_2/semisimple_minimal12_six_completion_query18/PairContexts.lean').read_text();nl=(ROOT/'lean/sl3_F_2/semisimple_minimal12_six_nine_remainder_domains18/Contexts.lean').read_text();pairs=[(int(a),int(b),json.loads(c))for a,b,c in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]+\])⟩',pl)][27:54];nine=[(int(a),json.loads(b))for a,b in re.findall(r'⟨(\d+),(\[[0-9,]+\])⟩',nl)][9:18];assert len(pairs)==27 and len(nine)==9
 for p,(line,domain,basis)in enumerate(pairs):assert nine[domain][0]==points[back[p]]
 WB=q['W_basis'];W={lin(WB,z)for z in range(16)}
 for i,y in enumerate(points):assert y in W and y not in(0,64)and all(not dot(v,y)for v in active[i])and any(dot(active[i][-1],z)for z in W)
 # Both span equalities and both positive/off-remainder witnesses come
 # from the SAME actual coupled choices, rather than separate existentials.
 for token in('structure CanonicalOriginalCompleteRawCase','raw : CanonicalOriginalRawCase D e i a c','firstRemainderSpan','canonicalRemainderBasis c j','thirdRemainderSpan','canonicalRemainderBasis a j','firstPositive : ∃ t : pointActive D 64','thirdPositive : ∃ t : pointActive D 64','firstOffR : ∀ t,t∉selected D 64\\pointActive D 64','canonicalPairPoint a','thirdOffR : ∀ t,t∉selected D 64\\pointActive D 64','canonicalPairPoint c','actual_sem_point6_both_original_coupled_full_domain_cover','canonicalPairBack a,canonicalPairBack c','hAn,hCn','rw [hc.2,spanL_ofFn] at hAr','rw [ha.2,spanL_ofFn] at hCr','have hh := hAv t ht','have hh := hCv t ht','rw [canonical_pair_points] at hh','actual_live12_original_selected_full_factors_ne_zero'):assert token in source,token
 assert source.count('canonical_original_coefficient_equations D hD e i hq hout')==1 and 'rw [canonical_target_eq] at hh'in source
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_CANONICAL_LAYOUT_WITNESS_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_complete_layout_lean_audit.py'),subject_receipt_sha256=RECEIPT,authenticated_unique_file_pins=len(pins),fresh_sources=1,exact_public_axiom_gates=2,all27_actual_coupled_physical_points_aligned=True,both_exact_original_remainder_five_spans_retained=True,both_original_active_positive_radical_witnesses_retained=True,both_original_off_remainder_annihilations_include_active_and_outside_slots=True,same_coupled_choices_supply_raw_domains_and_stronger_witnesses=True,original_full_factors_nonzero_and_actual256_equations_retained=True,all_full_lifts_repetitions_and_outside_original_slots_retained=True,actual_extraction_axioms_exactly_STD3_plus_two_old_SAT_restriction_certificates=True,new_native_premises=0,common_point_or_forced_zero_certificate_coverage_proved=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_complete_layout_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
