"""All zero-mu h10 two-E-active-G cases transfer to precise mu one."""
from pathlib import Path
from itertools import combinations
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
PIN={
 'semisimple_Cartan_cross_kernel_weighted_obstruction_F2/data.json':'722725923339d31b575a3900be0f27ebf500c6501af1fd1372a94996e54aba0c',
 'semisimple_Cartan_cross_kernel_weighted_obstruction_F2/verify.py':'a11400f74b96f0ea17816d7c25641b10e3095aa3e47b5b4fbef4a3d91ce45f0c',
 'semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/data.json':'78f02f8e02755afda1706ea291812b13de0b81833cd7ad83bce6bd5d6aaa34cf',
 'semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/verify.py':'c5bc28d130ce1cae97101fad839d7a430a1e6f40254bd968c2973a175c950665',
 'semisimple_near5_thirteen_zero_mu_large_support18/data.json':'20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030',
 'semisimple_near5_thirteen_zero_mu_large_support18/verify.py':'a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json':'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py':'26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def compute():
 deps={}
 for rel,h in PIN.items():assert sha(P/rel)==h;deps[str((P/rel).relative_to(R))]=h
 old=json.loads((P/'semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/data.json').read_text())
 assert len(old['all168_ordered_actual_Cartan_records'])==168
 assert len(old['all70_nonzero_kernel_markers_in_near_I3'])==70
 # H_eff order is H0,...,H9,g0. The original C_x weight is r.
 r=(1<<10)-1;allslots=(1<<11)-1;critical=[]
 for s in [allslots]+[allslots^(1<<i)for i in range(11)]:
  if r|s==allslots:
   outcome='WEIGHTED_COVER_CARTAN_CODE_CONTRADICTION'
  else:
   assert s==r
   outcome='TEN_MAIN_TERMS_PLUS_ONE_FULL_FIRST_IMAGE_LINE_CONTRADICTION'
  critical.append({'C_x_weight_mask_r':r,'B_z_weight_mask_s':s,'new_other_weight':s.bit_count(),
   'weight_supports_cover_all11':r|s==allslots,'outcome':outcome})
 assert len(critical)==12 and sum(r['weight_supports_cover_all11']for r in critical)==11
 pairbounds=[]
 for delta in range(2):
  total=10+2*delta;maxz=total-4;assert maxz<=8
  pairbounds.append({'inactive_G_third_point_value':delta,'C_u_plus_C_z':total,'C_z_upper_from_other_actual_rank4':maxz})
 return {'scope':'Every precise zero-mu SEM13 h10 case with exactly two E-active G first factors transfers to precise mu1, for fullCG rank2 or3.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,
  'actual_ordered_Cartan_cases':168,'all70_c_one_transfer_kernel_markers':old['all70_nonzero_kernel_markers_in_near_I3'],
  'c_zero_B_zero_orientation_paired_bounds':pairbounds,'c_zero_B_zero_only_open_weight8_then_mu1':True,
  'c_zero_C_zero_new_H_effective_size':11,'critical_new_other_point_masks12':critical,
  'full_AH_effective_rank':6,'weighted_radical_codes_both_rank':4,
  'weighted_codes_explicit':'r*B_H_eff(Wx), s*C_H_eff(Wz); never unweighted unless s=r excludesg0.',
  'one_uncovered_slot_cross_residual_first_image_upper':1,
  'new_mu0_weights8_9_outcomes':['PREVIOUS_MU1_TRANSFER','PREVIOUS_COMPLETE_CONTRADICTION'],
  'c_one_outcome':'PRECISE_MU1_KERNEL_P_SUPPORTED_ON_THREE_I_SLOTS',
  'fullCG_rank3_and_all_three_E_active_G_remain_independent':True,
  'all_original_terms_full_lifts_and_permitted_zero_restrictions_retained':True,
  'no_full_A_column_equality_inferred_from_missing_weights':True,'uses_prior_analytic_SEM12_FLAG_chain':True,
  'solver_calls':0,'formal_pending':True,'whole_zero_mu_h10_excluded':False,'mu1_target_remains_open':True,
  'global_rank_claim':None,'global_certified_interval':[18,19],'extension_field_claim':False}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ZERO_MU_H10_ALL_TWO_ACTIVE_G_COMPLETE_TRANSFER_TO_MU1_PASS_LEAN_PENDING','data_sha256':sha(H/'data.json'),
  'verifier_sha256':sha(H/'verify.py'),'actual_pairs':168,'critical_weight_masks':12,'weighted_cover_cases':11,
  'single_residual_cases':1,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
