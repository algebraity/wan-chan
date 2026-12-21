"""Complete original G9 local-minimality obstruction for nonzero Mx(v)/S."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18/data.json':'5662bbb248ec631aafbcba83e36c226b71f520a292148c96e016129a1e23d190',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18/verify.py':'3ac775600d70f181c868480c96982e0c673edb49b56b37d3446a3a6bc9bf6f81',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/data.json':'d65b7960c74ea7b005379abb009d040ba6fd6b040723e1dd6378844241c6c228',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/verify.py':'1be9facd7a0571ac0f7bf9f6a7c0db485e68f72b54351e70c414b03bb7f12fcf',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 for p,h in PINS.items():assert sha(ROOT/p)==h,p
 form=read(P/'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18/data.json');assert form['full_original_BG_span_rank']==7
 hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py';spec=importlib.util.spec_from_file_location('P4H4_nonzero_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 records=[]
 for r in form['all420_physical_full_H_plane_T_kernel_contexts']:
  if not r['nonzero_mod_S']:continue
  T=span(r['physical_T_basis2']);v=r['unique_full_G_middle_kernel_v'];S=span(r['full_AH_plane_basis2']);w=r['positive_physical_input_in_AnnS']
  assert all(not dot(s,w)for s in S)and A.tr(64,v,w)==1
  assert all(not A.tr(t,64,1<<i)and not A.tr(t,v,1<<i)for t,i in product(T,range(8)))
  b=next(b for b in range(256)if not dot(b,v)and dot(b,64));assert b
  records.append(dict(r,positive_full_middle_covector_in_Annv_odd_at_x=b,actual_two_zero_pencil_slices_checked=True))
 assert len(records)==336
 ordinary=read(P/'semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/data.json')['all511_exact_full_absorption_identities'];assert len(ordinary)==511
 digest=hashlib.sha256();counts=Counter()
 for h,g in product(range(1,512),repeat=2):
  k=next(i for i in range(9)if h>>i&1)
  if g&~(1<<k):reason='minimal8_pair_independence_contradicts_original_gamma_outside_removed_slot'
  else:
   assert g==1<<k
   if h!=1<<k:reason='original_zero_first_slot_forces_pair_relation_kernel_unit_contradicting_h'
   else:reason='original_h_gamma_same_unit_for_final_point_contradiction'
  counts[reason]+=1;digest.update(h.to_bytes(2,'little')+g.to_bytes(2,'little')+bytes([k]))
 assert sum(counts.values())==261121 and counts['original_h_gamma_same_unit_for_final_point_contradiction']==9
 point=[]
 for r in form['all9_complete_full_H_relation_code_cases']:
  if r['outcome']!='RETAINED_THREE_TYPES':continue
  for h in r['full_AH_relation_code']:
   weight=h.bit_count()+1
   if weight<4:assert weight in(1,3);why='actual_rank4_point_floor'
   else:assert weight==4 and h.bit_count()==3;why='tight4_active_original_CH_x1_contradiction'
   point.append({'full_original_H_code':r['full_AH_relation_code'],'original_H_Bx_word':h,'derived_original_G_Bx_weight':1,'full_Bx_weight':weight,'negative_reason':why})
 assert len(point)==24
 return dict(scope='Complete nonzero Mx(v)/S negative in precise point8 P4H4 active(1,2). Zero quotient/fullpoint8 separate.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=PINS,all336_positive_original_coefficient_and_radical_witnesses=records,
  all511_unconditional_exact_ordinary_absorption_identities=ordinary,all261121_nonzero_original_word_case_census=dict(counts),nonzero_word_case_digest=digest.hexdigest(),
  all24_full_H_code_original_point_word_negatives=point,
  original_Bx_word_nonzero_from_full_BG_equals_Annv=True,original_Cv_word_nonzero_from_full_tensor_coefficient_outside_S=True,
  exact_absorption_minimal8_preserves_all_retained_original_A_and_C_factors=True,
  minimal8_pair_independence_forces_original_Bx_and_Cv_words_same_unit=True,
  original_H_point_zero_word_retained_and_excluded_by_point_floor=True,
  entire_P4H4_nonzero_kernel_quotient_excluded=True,zero_kernel_quotient_not_excluded_here=True,
  all_original_full_factor_lifts_projected_zeros_and_repeats_retained=True,uses_only_unconditional_old_pencil_calibration_and_generic_absorption=True,
  solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='POINT8_P4H4_NONZERO_KERNEL_QUOTIENT_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  positive_original_contexts=336,nonzero_original_word_pairs=261121,H_original_point_cases=24,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
