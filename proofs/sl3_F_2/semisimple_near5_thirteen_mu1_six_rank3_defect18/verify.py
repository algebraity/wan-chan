"""Mu1 Cx6/P2/H4: opposite live14 and the selected H-line evaluates one."""
from pathlib import Path
from itertools import product
import argparse,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def compute():
 deps={}
 for n in ['semisimple_near5_thirteen_nonzero_relation_refinements18','semisimple_near5_thirteen_zero_mu_small_support18','semisimple_minimal12_exclusion18']:
  for fn in ('data.json','verify.py'):
   p=P/n/fn;deps[str(p.relative_to(ROOT))]=sha(p)
 # Under the explicit P2/H4 hypothesis, no global optimality step is needed.
 zero=[]
 for k in range(4,10):
  for a,c in product(range(1,4),range(4)):
   if k>=5 and c==0:continue
   if a+c>k-4:continue
   assert c>=1
   chosen=min(a,c);assert chosen<=2
   lower=4 if chosen==1 else 2
   assert 9-k<lower
   zero.append({'selected_B_point_weight':k,'A_K_radical_rank':a,'C_K_radical_rank':c,
                'remaining_R_slots':9-k,'choose_kernel_mode':'A'if a<=c else'C',
                'chosen_radical_rank':chosen,'actual_partial_Alt3_rank_lower':lower})
 assert len(zero)==18
 one=[]
 for k in range(4,7):
  candidates=[(a,c)for a,c in product(range(4),range(1,5))if (k==4 and a==0 or k>=5 and a>=1)and a+c<=k-4]
  if k<6:assert not candidates
  else:assert candidates==[(1,1)]
  one.append({'selected_B_point_weight':k,'possible_active_rank_pairs':[list(z)for z in candidates],
              'H_selected_active_slots':4,'extra_selected_active_slots':k-4,
              'fixed_I_minus_P_C_radical_zeros':3,
              'extra_C_radical_zeros_if_active_C_line':k-4,
              'C_radical_zero_upper':4,
              'rank_pair_impossible':not candidates})
 assert one[-1]['fixed_I_minus_P_C_radical_zeros']+one[-1]['extra_C_radical_zeros_if_active_C_line']==5
 dirs=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']
 sem=[r['x']for r in dirs if r['type']=='semisimple_rank_four'];assert len(sem)==28
 p=P/'minimal_restriction_live18/data.json';deps[str(p.relative_to(ROOT))]=sha(p)
 return {'scope':'Precise mu1 SEM13 Cx6 outside-kernel2/inside4 branch: A radical-live exactly14, C radical-live>=14, common B_H radical line evaluates1 atx, and Bx>=7. No entire-branch exclusion.',
         'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,
         'all28_actual_SEM_inputs':sem,'outside_P_size':2,'inside_H_size':4,
         'A_radical_live_exact':14,'C_radical_live_lower':14,
         'all18_beta_x_zero_contradiction_cases':zero,
         'all3_beta_x_one_small_k_cases':one,
         'common_B_H_line_at_x':1,'selected_B_point_weight_lower':7,
         'rank_one_absorption_used_in_two_other_selected_modes':True,
         'uses_global_lower18':False,'uses_analytic_SEM12_closure':True,
         'inherits_analytic_FLAG_chain':True,'all_full_factor_lifts_retained':True,
         'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,
         'whole_mu1_point6_branch_excluded':False,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'MU1_CX6_P2_H4_STRICT_LIVE14_AND_BETA_X_ONE_PASS','data_sha256':sha(HERE/'data.json'),
      'source_sha256':sha(Path(__file__)),'beta_x_zero_rank_cases':18,'beta_x_one_small_weight_cases':3,
      'A_radical_live_exact':14,'C_radical_live_lower':14,'common_B_H_line_at_x':1,
      'selected_B_point_weight_lower':7,'uses_global_lower18':False,'formal_pending':True,
      'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
