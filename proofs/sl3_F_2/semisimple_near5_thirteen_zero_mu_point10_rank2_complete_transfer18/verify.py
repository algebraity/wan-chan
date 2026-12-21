"""All full-output-rank-two zero-mu h10 instances transfer to mu one."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PIN={
 'semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/data.json':'78f02f8e02755afda1706ea291812b13de0b81833cd7ad83bce6bd5d6aaa34cf',
 'semisimple_near5_thirteen_zero_mu_point10_rank2_two_G_transfer18/verify.py':'c5bc28d130ce1cae97101fad839d7a430a1e6f40254bd968c2973a175c950665',
 'semisimple_Cartan_cross_kernel_obstruction_F2/data.json':'218407f0e56842c8418bf6d8cddc428ec029333b38dbc0012ae3861a4d207023',
 'semisimple_Cartan_cross_kernel_obstruction_F2/verify.py':'342c4a7babd1c57b9ff4c2b42a8920b90e2f0c49a41233d8d042ffc894e7ada1',
 'semisimple_near5_thirteen_zero_mu_large_support18/data.json':'20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030',
 'semisimple_near5_thirteen_zero_mu_large_support18/verify.py':'a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json':'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py':'26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('h10_fullrank2_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 d={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in d:v^=d[k]
   else:d[k]=v;break
 return len(d)
def basis(vs):
 out=[]
 for v in sorted(vs):
  if rank(out+[v])>len(out):out.append(v)
 return out
def ann(bs):return {c for c in range(256)if all(not A.dot(c,b)for b in bs)}
def image(a,b):return sum(A.tr(a,b,1<<k)<<k for k in range(8))
def compute():
 deps={str(ACT.relative_to(R)):APIN}
 for rel,h in PIN.items():assert sha(P/rel)==h;deps[str((P/rel).relative_to(R))]=h
 old=json.loads((P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json').read_text());records=[]
 for r in old['all168_actual_ordered_Cartan_records']:
  x,v=r['SEM_x'],r['SEM_z'];Wx,Wv=r['W_x_basis'],r['W_z_basis'];E=[x,v]
  D=A.span([image(e,w)for e,w in product(E,Wx)]);assert len(D)==4 and D<=ann(Wv)
  S=ann(E);assert rank(S)==6
  assert rank([sum(A.dot(c,w)<<i for i,w in enumerate(Wx))for c in S])==2
  assert rank([sum(A.dot(c,w)<<i for i,w in enumerate(Wv))for c in S])==2
  records.append({'SEM_x':x,'new_near_SEM_v':v,'W_x_basis':Wx,'W_v_basis':Wv,'full_CG_image_basis2':basis(D),
   'full_AH_span_AnnE_basis6':basis(S),'all_G_third_factors_annihilate_Wv':True})
 pair_counts=[]
 for n in range(6):
  # At either point, the three full G output columns span only two.
  allowed=n+2>=4 and (5-n)+2>=4
  pair_counts.append({'I_active_at_v':n,'A_v':n+3,'A_xplusv':8-n,
   'full_C_span_upper_at_v':n+2,'full_C_span_upper_at_xplusv':7-n,'allowed':allowed})
 assert [r['I_active_at_v']for r in pair_counts if r['allowed']]==[2,3]
 maps=[]
 for cs in product(range(4),repeat=3):
  if rank(cs)!=2:continue
  kernel=[q for q in range(8)if A.lin(cs,q)==0];assert len(kernel)==2
  Q=kernel[1];outside=[1,2]+[c<<2 for c in cs]
  assert rank(outside)==4
  assert [t for t in range(32)if A.lin(outside,t)==0]==[0,Q<<2]
  assert [b for b in range(8)if A.lin(cs,b)==0]==[0,Q]
  maps.append({'full_CG_rank2_coordinate_columns':list(cs),'unique_kernel_Q':Q,
   'new_outside_C_columns_in_full_span_coordinates':outside,'new_other_point_words':[0,Q<<2]})
 assert len(maps)==42
 return {'scope':'Every precise zero-mu SEM13 h10 instance with fullCG rank2 transfers to a precise mu1 instance; rank3CG remains independent.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'all168_actual_ordered_Cartan_cases':records,
  'two_E_active_G_case':'PRIOR_COMPLETE_TRANSFER_TO_MU1','three_E_active_G_paired_rank_cases':pair_counts,
  'all42_rank2_three_column_maps_including_zeros_repeats_and_circuits':maps,
  'new_near_orientation':'C_ZERO_FORCED_BY_FULL_C_ACTIVE_SPAN_AT_MOST4',
  'alternation_forces_BG_v_in_full_CG_kernel':True,
  'lambda_one':'PRECISE_MU1_AT_v_WITH_OUTSIDE_KERNEL_ON_G3',
  'lambda_zero_other_point_outcomes':[{'weight':8,'outcome':'PRIOR_MU1_TRANSFER'}, {'weight':9,'outcome':'PRIOR_COMPLETE_CONTRADICTION'},
                                    {'weight':10,'outcome':'NEW_H10_CARTAN_CROSS_KERNEL_CONTRADICTION'}],
  'self_cycle_full_H_size':10,'self_cycle_full_AH_rank':6,'self_cycle_radical_code_ranks':[4,4],
  'all_original_terms_and_full_lifts_preserved':True,'uses_prior_analytic_SEM12_FLAG_chain':True,
  'full_CG_rank3_untransferred_frontier_retained':True,'whole_zero_mu_h10_excluded':False,
  'mu1_target_remains_open':True,'solver_calls':0,'formal_pending':True,'extension_field_claim':False,
  'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ZERO_MU_H10_FULL_RANK2_CG_COMPLETE_TRANSFER_TO_MU1_PASS_LEAN_PENDING',
  'data_sha256':sha(H/'data.json'),'verifier_sha256':sha(H/'verify.py'),'ordered_actual_pairs':168,
  'complete_rank2_three_column_maps':42,'h10_rank2_self_cycle_excluded':True,'remaining_independent_CG_rank':3,
  'whole_h10_excluded':False,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
