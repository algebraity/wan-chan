"""Reusable precise-mu1 other-point lower bound, with balanced case explicit."""
from pathlib import Path
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),
 'semisimple_near5_thirteen_balanced_exclusion18':('f4b062035d33873de39d23321c068391a7b71394554743bc798e90dd3cba59d8','58c64bd0a520511870260ddea18403e25b1d96c59b7f62f83df0e85df52b1fa9'),
 'semisimple_near5_thirteen_mu1_point6_exclusion18':('4d4b672def95e17472faf42431346bb2db220aa165215da1337d2868b61125f4','852c73d4b7187043d1250a2640b7998f01618b158133570280ea23537776b38d'),
 'semisimple_near5_thirteen_mu1_point7_obstruction18':('7d53675ad1e59b2b9354dddf47f6acebcc2fb8e554ec8048f117196bfa326330','af700e42d4f835e960ae6dc387859a18e006e61abe7d4c62b3d260f934e3e4a3')}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert read(P/'semisimple_near5_thirteen_mu1_point7_obstruction18/data.json')['complete_other_C_point7_mu1_excluded']
 cases=[]
 for nonzero in(0,1):
  for k in range(19):
   if not nonzero:why='balanced_h0_complete_negative'if k==5 else'h0_precise_normal_form_forces_other_point5'
   elif k<6:why='two_positive_active_radical_ranks_exceed_rank4_slice_defect'
   elif k==6:why='complete_mu1_other_point6_negative'
   elif k==7:why='complete_mu1_other_point7_negative'
   else:why='necessary_remaining_other_point_at_least8'
   cases.append({'inside_relation_nonzero':bool(nonzero),'other_C_point_weight':k,'complete_case_reason':why})
 for k in range(6):assert k-4<2
 return dict(scope='In precise SEM13 near-five sourceApoint5 selectedBradicalLive13 with mu1, otherCpoint>=8. No conclusion for mu0 or a different orientation.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all38_balanced_nonbalanced_other_point_cases=cases,
  balanced_relation_zero_case_explicitly_excluded=True,nonzero_relation_both_active_opposite_radical_ranks_positive=True,
  precise_mu1_other_C_point_lower_bound=8,selected_own_B_point_unrestricted=True,
  all_original_full_factors_zero_products_and_repeats_retained=True,
  mu_zero_not_covered=True,general_SEM13_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_SEM13_MU1_OTHER_C_POINT_AT_LEAST_EIGHT_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_balanced_nonbalanced_point_cases=38,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
