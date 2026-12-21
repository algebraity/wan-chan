"""Read-only exact original coupled-layout and raw29160 Lean bridge review."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
STD={'Classical.choice','Quot.sound','propext'};RESTR={'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'};PC={f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)};OLD_E12={'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
SUBJECTS={'layout_verification.json':'5c62a95569974122e48bc2ab8861423de04bc01aeb8a074bcdf91eab24bc98b2','original_raw_cases_verification.json':'4beae090a5562938aaca4ba547509f194369bf2e1b0dcafc4001a0cc53c383ee'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def main():
 st=time.monotonic();pins={};reports=[]
 def pin(p,h):
  if p in pins:assert pins[p]==h
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in SUBJECTS.items():
  pin(str((L/n).relative_to(ROOT)),h);d=read(L/n)
  for field,value in d.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,ph in value.items():
     if isinstance(ph,str)and re.fullmatch('[a-f0-9]{64}',ph):pin(p,ph)
  gates={}
  for source,r in d['rebuilt_objects_and_logs'].items():
   pin(r['olean_path'],r['olean_sha256']);pin(r['log_path'],r['log_sha256']);text=(ROOT/r['log_path']).read_text();body=(ROOT/source).read_text();assert 'error:'not in text and 'sorryAx'not in text and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',body)
   for gate,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S):assert gate not in gates;gates[gate]=sorted(v.strip()for v in a.split(','))
   for gate in re.findall(r"'([^']+)' does not depend on any axioms",text):assert gate not in gates;gates[gate]=[]
  assert gates==d['exact_public_axiom_gates'];expected=STD|RESTR|(PC|OLD_E12 if n.startswith('original_raw')else set());assert set().union(*(set(v)for v in gates.values()))==set(d['qualified_axioms'])==expected
  assert len(gates)==(2 if n.startswith('original_raw')else 5)and d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None and not d['extension_field_tensor_rank_claim']and not d['actual_whole_SEM12_point6_exclusion_proved']
  reports.append(dict(receipt=n,receipt_sha256=h,exact_public_axiom_gates=len(gates),qualified_axioms=len(expected)))
 # Prior actual-normalization evidence is linked without rebuilding it.
 pin(str((H/'independent_actual_normalization_lean_audit.py').relative_to(ROOT)),'b8c9d97f79644f01631d768535e133647641b7622592447918962e0713857736');pin(str((H/'independent_actual_normalization_lean_audit.json').relative_to(ROOT)),'55c9ad1c24fea8ac6c64c83d16a3d767cc2d2eef1106c442231250359dbcd119')
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';np='proofs/sl3_F_2/semisimple_minimal12_six_nine_remainder_domains18/data.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');pin(np,'06620f5acd611f1159ccccc796d46d871971df3bab9544e1551c9f9397557102');q=read(ROOT/qp);nd=read(ROOT/np)['all28_actual_SEM_records'];assert[ r['SEM_input']for r in nd].index(64)==1 and sum(r['SEM_input']==64 for r in nd)==1
 source=(L/'CanonicalLayout.lean').read_text();raw=(L/'OriginalRawCases.lean').read_text();back=literal(source,'canonicalPairBack');active=literal(source,'canonicalActiveBasis');rem=literal(source,'canonicalRemainderBasis');assert sorted(back)==list(range(27))and len(active)==len(rem)==27
 pairs=q['coupled_line_opposite_span_choices27'];remainders={r['y']:r['basis']for r in q['exact_remainder_spans9']};WB=q['W_basis'];N=q['AnnW_basis'];assert WB==[1,4,64,128]and N==[2,8,16,32]
 for i,r in enumerate(pairs):assert active[i]==N+[lin(WB,r['line_W4'])]and rem[i]==remainders[r['y']]and len(span(active[i]))==len(span(rem[i]))==32
 # Reparse the actual coupled and remainder catalogues, independently of
 # the primary exporter and its index lookup implementation.
 pl=(ROOT/'lean/sl3_F_2/semisimple_minimal12_six_completion_query18/PairContexts.lean').read_text();nl=(ROOT/'lean/sl3_F_2/semisimple_minimal12_six_nine_remainder_domains18/Contexts.lean').read_text();parsed_pairs=[(int(a),int(b),json.loads(c))for a,b,c in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]+\])⟩',pl)];parsed_nine=[(int(a),json.loads(b))for a,b in re.findall(r'⟨(\d+),(\[[0-9,]+\])⟩',nl)];assert len(parsed_pairs)==28*27 and len(parsed_nine)==28*9
 for p,(line,domain,basis)in enumerate(parsed_pairs[27:54]):
  mapped=back[p];assert basis==active[mapped]and parsed_nine[9+domain][1]==rem[mapped]and pairs[mapped]['line_W4']==line and pairs[mapped]['y']==parsed_nine[9+domain][0]
 canonical=nd[1];assert len(canonical['all27_coupled_source_line_opposite_span_choices'])==27
 assert{(r['source_active_line_W4'],r['opposite_R_kernel_point_y'])for r in canonical['all27_coupled_source_line_opposite_span_choices']}=={(r['line_W4'],r['y'])for r in pairs}
 # Every literal full basis product is an actual 8x8 rank-one matrix;
 # no quotient, RREF parameters or affine substitute factors are introduced.
 full_products=0
 for family in(active,rem):
  for a,c in product(family,repeat=2):
   for x,y in product(a,c):
    packed=xor(y<<(8*j)for j in range(8)if x>>j&1)
    assert all(((packed>>(8*j+k))&1)==((x>>j&1)&(y>>k&1))for j,k in product(range(8),repeat=2));full_products+=1
 assert full_products==36450
 reps=q['representatives40'];layoutrefs=0
 for r,a,c in product(reps,range(27),range(27)):
  assert len(r['first_W12'])==12 and sum(dot(p,4)for p in r['first_W12'])==6
  for profile in r['first_W12']:
   left,right=(active[a],active[c])if dot(profile,4)else(rem[c],rem[a]);assert len(left)==len(right)==5 and len(span(left))==len(span(right))==32;layoutrefs+=1
 assert layoutrefs==40*27*27*12
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py';pin(str(hp.relative_to(ROOT)),'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695');table=load('layout_raw_independent_actual',hp).actual();target=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text();code=int(re.search(r'def canonicalTargetCode : ℕ := (\d+)',target).group(1));actual=xor(1<<(64*h+8*j+k)for h,w in enumerate(WB)for j,k in product(range(8),repeat=2)if dot(table[1<<j][w],1<<k));assert code==actual
 # Precise source/interface preservation, checked against the read proof.
 for s in('canonicalLayoutLeft','canonicalActiveBasis a else canonicalRemainderBasis c','canonicalActiveBasis c else canonicalRemainderBasis a','Equiv.ofBijective f','original_selected_full_restriction_equations D hD','actual_sem_point6_both_original_coupled_full_domain_cover','actual_live12_original_selected_full_factors_ne_zero'):assert s in source
 for s in('choose u hu','choose v hv','original_full_factors_source_holds','BinaryMinor.SourceHolds (originalProducts u v)','original_any_SEM_point6_profile40_normalization hr D hD','canonical_original_factor_domains hr E hE','canonical_original_coefficient_equations E hE','rw [canonical_target_eq] at hT'):assert s in raw
 d=read(L/'original_raw_cases_verification.json');assert d['raw_cases']==29160 and d['no_external_count_profile_layout_or_normalization_premise']and d['unchanged_original300_product_vector_with_full256_source_equations']and not d['pair_symmetry_reduction_to8964_proved']and not d['all_raw_cases_proved_impossible']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_ORIGINAL_COUPLED_LAYOUT_AND_RAW29160_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_layout_raw_cases_lean_audit.py'),subject_reviews=reports,authenticated_unique_file_pins=len(pins),fresh_sources=2,exact_public_axiom_gates=7,actual_to_query_coupled_index_alignment_entries=27,full_actual_coupled_catalogue_records_reparsed=28*27,full_actual_remainder_catalogue_records_reparsed=28*9,all_original_full_factor_basis_products_checked=full_products,all_raw_layout_full_slot_domain_references_checked=layoutrefs,raw_layout_cases=29160,separate_original_A_and_C_choices=27,actual_original_coefficient_target_cells=256,unchanged_original_product_vector_coordinates=300,same_original_embedding_full_factors_nonzero_and_outside_annihilation_retained=True,one_common_original300_vector_across_source_constraints=True,no_external_count_domain_or_normalization_premise=True,layout_final_axioms_exactly_STD3_plus_old_SAT_E12_H1=True,raw_cover_final_axioms_exactly_STD3_plus70_old_PC_plus3_old_restriction_certificates=True,new_native_premises=0,pair_symmetry_29160_to8964_proved=False,all_raw_cases_impossible=False,whole_SEM12_point6_exclusion_proved=False,no_duplicate_Lean_build_or_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_layout_raw_cases_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
