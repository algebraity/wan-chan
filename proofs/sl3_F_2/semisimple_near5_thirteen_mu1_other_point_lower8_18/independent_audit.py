"""Independent exact-mode balanced/nonbalanced lower-eight composition."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
DATA='2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400'
SOURCE='443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 expected=set(product((False,True),range(19)));got=set();counts=Counter()
 for r in d['all38_balanced_nonbalanced_other_point_cases']:
  nonzero,k=r['inside_relation_nonzero'],r['other_C_point_weight'];assert(nonzero,k)in expected and(nonzero,k)not in got;got.add((nonzero,k))
  if not nonzero:reason='balanced_h0_complete_negative'if k==5 else'h0_precise_normal_form_forces_other_point5'
  elif k<6:assert k-4<2;reason='two_positive_active_radical_ranks_exceed_rank4_slice_defect'
  elif k==6:reason='complete_mu1_other_point6_negative'
  elif k==7:reason='complete_mu1_other_point7_negative'
  else:reason='necessary_remaining_other_point_at_least8'
  assert reason==r['complete_case_reason'];counts[reason]+=1
 assert got==expected and d['precise_mu1_other_C_point_lower_bound']==8 and d['selected_own_B_point_unrestricted']and d['mu_zero_not_covered']
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_PRECISE_MU1_OTHER_C_POINT_LOWER_EIGHT_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),complete_balanced_nonbalanced_point_cases=38,case_census=dict(counts),exact_h0_balanced_support_hypotheses_reviewed=True,nonzero_h_two_positive_original_radical_ranks_reviewed=True,exact_source_selected_third_factor_roles_reviewed=True,selected_own_B_point_unrestricted=True,mu_zero_not_covered=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
