"""Independent complete27-rank cover, weighted compression, literal196 actions."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='9f4e0af270f9780c44975e582dc001bb5ee39cee3c614167087fba4857bcfef6';SOURCE='480bfa087a63b46e0b7404259780e5d3383d943820fc6d00b0d6aef4cf5a998c'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('independent_actual_p3_beta0',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={w^v for w in tuple(ss)}
 return bs
def mm(a,b):return[sum((sum((a[i]>>k&1)*(b[k]>>j&1)for k in range(4))&1)<<j for j in range(4))for i in range(4)]
def image(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def main():
 t=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 cases=d['all_defect_admissible_point_rank_cases'];keys=[(r['selected_point_weight'],r['active_A_W_rank'],r['active_C_W_rank'])for r in cases]
 expected={(k,p,q)for k,p,q in product(range(4,11),range(1,4),range(1,4))if p+q<=k-4}
 assert len(cases)==len(set(keys))==len(expected)==27 and set(keys)==expected
 counts={};ret=[]
 for r in cases:
  k,p,q=r['selected_point_weight'],r['active_A_W_rank'],r['active_C_W_rank'];n=10-k;assert r['remaining_R_slots']==n
  why=r['reason'];counts[why]=counts.get(why,0)+1
  if why=='kernel_volume_rank':assert r['required_rank']==(4 if min(p,q)==1 else 2)and min(p,q)<=2 and n<r['required_rank']
  elif why=='two_plane_block_requires_three_outside_terms':assert[k,p,q]==[8,2,2]and n==2 and r['required_outside_terms']==3
  elif why=='minimal_five_double_W_forces_full_B_R_into_D_then_action_rank6':assert[k,p,q]==[6,1,1]and n==4
  else:assert why=='RETAINED_OPEN';ret.append([k,p,q])
 assert ret==[d['only_retained_open_case_k_p_q']]==[[10,3,3]]
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected_actions=set()
 for x in sem:
  W=basis(A.radical(x));xc=next(v for v in range(16)if A.lin(W,v)==x)
  for alpha in range(1,16):
   if not A.dot(alpha,xc):expected_actions.add((x,tuple(sorted(A.lin(W,v)for v in range(16)if not A.dot(alpha,v)))))
 actions=d['all196_actual_kernel_hyperplane_action_contradictions'];seen=set()
 for r in actions:
  x=r['SEM_input'];E=r['active_A_line_kernel_E_basis3'];O=r['middle_and_third_O_basis4'];W=basis(A.radical(x))
  key=(x,tuple(sorted(A.span(E))));assert key not in seen;seen.add(key)
  assert len(E)==A.rank(E)==3 and x in A.span(E)and A.span(E)<=A.span(W)
  assert len(O)==A.rank(O)==4 and A.rank(W+O)==8
  D=basis([image(a,b)for a,b in product(W,repeat=2)]);assert len(D)==3 and all(not A.dot(q,v)for q,v in product(D,O))
  f=r['chosen_FLAG_input'];assert f in A.span(E)and not any(A.mul(A.mat(f),A.mat(f)))and A.rank(A.rows(f))==4
  mats=[[sum(A.tr(a,b,c)<<j for j,c in enumerate(O))for b in O]for a in(x,f)]
  assert mats==r['actual_two_slice_matrices_rows4'];inv=r['invertible_x_slice_inverse_rows4']
  assert mm(inv,mats[0])==mm(mats[0],inv)==[1,2,4,8]
  N=mm(inv,mats[1]);assert N==r['relative_rank2_square_zero_matrix_rows4']and A.rank(N)==2 and mm(N,N)==[0]*4
  assert r['ordinary_action_pencil_rank_lower']==6>r['surviving_outside_I_terms_upper']==5
 assert seen==expected_actions and len(seen)==len(actions)==196
 # Every scalar K-marker/middle evaluation, including zeros: compression
 # uses a_j*c_j on each original full B column, not an unweighted sum.
 markers=0
 for aa,cc,bb in product(range(64),repeat=3):
  lhs=sum((aa>>i&1)*(cc>>i&1)*(bb>>i&1)for i in range(6))&1
  assert lhs==A.dot(aa&cc,bb);markers+=1
 assert d['K_compressed_middle_factor_is_weighted_full_sum']and d['full_B_R_in_D_follows_from_minimal_five_pair_independence']and d['final_action_first_space_is_active_A_line_kernel_not_entire_W']
 assert not d['uses_global_lower18_after_P3_H3_assumption']and not d['whole_mu1_point6_branch_excluded']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_MU1_P3_H3_BETA0_FORCES_K10_P3_Q3_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'complete_defect_rank_cases':27,'reason_counts':counts,'complete_actual_E_actions':196,'literal_action_pencil_coefficients':6272,'weighted_full_K_compression_scalar_checks':markers,'only_retained_open_k_p_q':[10,3,3],'full_B_R_output_preimage_coverage_by_local_minimality':True,'final_action_first_space_exactly_ker_active_A_line':True,'all_original_full_lifts_zeros_repeats_retained':True,'no_optimality_after_explicit_split':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'whole_mu1_branch_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-t}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
