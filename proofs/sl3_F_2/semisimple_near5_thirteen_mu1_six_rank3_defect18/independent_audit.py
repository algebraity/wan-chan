"""Independent generic support-table and full two-slot absorption checks."""
from pathlib import Path
from itertools import product
import hashlib,json,time,importlib.util
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='3dc13b77ad5b4755695ae743556049ba931c571a97be3793e2062a2ba2fbb548';SOURCE='d7ac10005114631a4f18ef5d19e25112fe999fcebc8f005508ae7578feac83d4'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 t=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 s=importlib.util.spec_from_file_location('independent_actual_mu1_rank3',ap);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(d['all28_actual_SEM_inputs'])==28 and set(d['all28_actual_SEM_inputs'])==sem
 zs=d['all18_beta_x_zero_contradiction_cases'];keys=[(r['selected_B_point_weight'],r['A_K_radical_rank'],r['C_K_radical_rank'])for r in zs]
 expected={(k,a,c)for k,a,c in product(range(4,10),range(1,4),range(4))if (k<5 or c>=1)and a+c<=k-4}
 assert len(zs)==len(set(keys))==18 and set(keys)==expected
 for r in zs:
  k,a,c=r['selected_B_point_weight'],r['A_K_radical_rank'],r['C_K_radical_rank'];assert a>=1 and c>=1
  chosen=a if r['choose_kernel_mode']=='A'else c
  assert chosen==r['chosen_radical_rank']==min(a,c)and chosen in(1,2)
  lower={1:4,2:2}[chosen]
  assert r['actual_partial_Alt3_rank_lower']==lower and r['remaining_R_slots']==9-k<lower
 os=d['all3_beta_x_one_small_k_cases'];assert [r['selected_B_point_weight']for r in os]==[4,5,6]
 for r in os:
  k=r['selected_B_point_weight'];pos={(a,c)for a,c in product(range(4),range(1,5))if a+c<=k-4 and(a==0 if k==4 else a>=1)}
  assert {tuple(x)for x in r['possible_active_rank_pairs']}==pos
  assert (not pos)==r['rank_pair_impossible']and r['extra_selected_active_slots']==k-4
  assert r['fixed_I_minus_P_C_radical_zeros']==3 and r['C_radical_zero_upper']==4
  if k==6:assert pos=={(1,1)} and 3+r['extra_C_radical_zeros_if_active_C_line']==5>4
 # Distinct formal factors: ordinary2-slot full pair absorption, before
 # imposing the restricted equality. Uses only linear distribution.
 # a1*b*c1 + a2*b*c2 = a2*b*(c1+c2)+(a1+a2)*b*c1.
 left={(0,2,3),(1,2,4)};rhs=set()
 for mon in[(1,2,3),(1,2,4),(0,2,3),(1,2,3)]:
  if mon in rhs:rhs.remove(mon)
  else:rhs.add(mon)
 assert rhs==left
 scalar=0
 for a1,a2,b,c1,c2 in product((0,1),repeat=5):
  assert(a1*b*c1)^(a2*b*c2)==(a2*b*(c1^c2))^((a1^a2)*b*c1)
  assert(a1*b*c1)^(a2*b*c2)==((a1^a2)*b*c2)^(a1*b*(c1^c2));scalar+=1
 assert d['A_radical_live_exact']==d['C_radical_live_lower']==14 and d['common_B_H_line_at_x']==1 and d['selected_B_point_weight_lower']==7
 assert not d['uses_global_lower18']and not d['whole_mu1_point6_branch_excluded']and d['uses_analytic_SEM12_closure']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_MU1_CX6_P2_H4_STRICT_LIVE14_BETA1_AND_BX7_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'complete_zero_beta_rank_cases':18,'complete_beta_one_small_weight_cases':3,'formal_two_slot_absorption_identities':2,'two_slot_scalar_full_factor_checks':scalar,'actual_SEM_points':28,'strict_A_live':14,'strict_C_live_lower':14,'beta_x':1,'B_point_weight_lower':7,'explicit_P2_H4_hypothesis_no_optimality_needed':True,'other_mu1_cases_open':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-t}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
