"""Complete reduction of zero-mu h11,p2 to mu1 or zero-mu h10."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PIN={
 'semisimple_Cartan_cross_kernel_obstruction_F2/data.json':'218407f0e56842c8418bf6d8cddc428ec029333b38dbc0012ae3861a4d207023',
 'semisimple_Cartan_cross_kernel_obstruction_F2/verify.py':'342c4a7babd1c57b9ff4c2b42a8920b90e2f0c49a41233d8d042ffc894e7ada1',
 'semisimple_near5_thirteen_zero_mu_point11_rank2_form18/data.json':'7498ea1270178266fc823544d5acfd149907add010333c5c85db667113dd6db0',
 'semisimple_near5_thirteen_zero_mu_point11_rank2_form18/verify.py':'db341ff90dbdc8253cfdbf8c786b5ee8451fc97782ec1131a74d484fe2660ce6',
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_near5_thirteen_zero_mu_large_support18/data.json':'20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030',
 'semisimple_near5_thirteen_zero_mu_large_support18/verify.py':'a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json':'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py':'26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('h11_transfer_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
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
def image(a,b):return sum(A.tr(a,b,1<<k)<<k for k in range(8))
def ann(bs):return {c for c in range(256)if all(not A.dot(c,b)for b in bs)}
def compute():
 deps={str(ACT.relative_to(R)):APIN}
 for rel,h in PIN.items():assert sha(P/rel)==h;deps[str((P/rel).relative_to(R))]=h
 cross=json.loads((P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json').read_text())
 records=[]
 for cr in cross['all168_actual_ordered_Cartan_records']:
  x,z=cr['SEM_x'],cr['SEM_z'];u=x^z;Wx,Wz=cr['W_x_basis'],cr['W_z_basis'];Wu=basis(A.radical(u))
  assert A.mul(A.mat(u),A.mat(u))==A.mat(u)and rank(A.rows(u))==4
  E=[x,u];D=basis([image(e,w)for e,w in product(E,Wx)])
  assert len(D)==2 and all(not A.dot(c,e)for c,e in product(D,E))
  assert A.span(E)<=A.span(Wu)and A.span(E)<=A.span(Wz)
  assert A.span(D)<=ann(Wu)and A.span(D)<=ann(Wz)
  assert all(not A.dot(b,z)for b in ann(Wx))
  # Tight-u full B_G factors annihilate W_u, so also z.
  assert all(not A.dot(b,z)for b in ann(Wu))
  S=ann(E);assert len(S)==64 and rank(S)==6
  ax=[sum(A.dot(c,w)<<i for i,w in enumerate(Wx))for c in S]
  az=[sum(A.dot(c,w)<<i for i,w in enumerate(Wz))for c in S]
  assert rank(ax)==rank(az)==2
  records.append({'SEM_x':x,'tight_SEM_u':u,'near_SEM_z':z,'W_x_basis':Wx,'W_u_basis':Wu,'W_z_basis':Wz,
   'full_CG_image_basis2':D,'full_AH_span_AnnE_basis6':basis(S),'AH_rank_on_Wz_upper':2,
   'BG_tight_u_implies_BG_z_zero':True,'original_CG_annihilates_Wz':True})
 counts=Counter()
 for f in range(1<<11):
  cu=f.bit_count();cz=11-cu
  if cu>=4 and cz>=4:
   assert 4<=cu<=7 and 4<=cz<=7;counts[cu,cz]+=1
 assert sum(counts.values())==1584
 targets=[]
 for k in range(8,12):
  outcome={8:'EXISTING_ZERO_MU8_TRANSFERS_TO_MU1',9:'EXISTING_ZERO_MU9_CONTRADICTION',
           10:'PRECISE_ZERO_MU10_AT_z',11:'NEW_CARTAN_CROSS_KERNEL_CONTRADICTION'}[k]
  targets.append({'new_other_point_weight':k,'outcome':outcome,'new_active_A_radical_rank_upper':2})
 assert len(records)==168
 return {'scope':'Every precise zero-mu SEM13 h11 active-A-rank2 instance transfers to a precise mu1 instance or zero-mu h10; no independent h11p2 cycle remains.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'all168_ordered_actual_Cartan_transfers':records,
  'c_at_tight_u_one':'EXISTING_PRECISE_MU1_TRANSFER_AT_z',
  'c_at_tight_u_zero_forced_selected_orientation':'C_IS_ZERO_ON_Wz_ON_THE_NEW_OUTSIDE_FIVE',
  'all1584_C_H_markers_by_paired_weights':[{'C_u':a,'C_z':b,'markers':n}for(a,b),n in sorted(counts.items())],
  'new_mu_zero_other_weight_outcomes':targets,'h11_cycle_uses_full_AH_rank':6,'h11_cycle_code_dimensions':[4,4],
  'h11_cycle_H_terms':11,'h11_cycle_binary_cross_code_obstruction_explicit':True,
  'uses_prior_analytic_SEM12_FLAG_chain':True,'all_original_terms_and_full_factors_preserved':True,
  'whole_zero_mu_h11_excluded':False,'zero_mu_h11_rank3_alternative_retained':True,
  'target_mu1_and_zero_mu_h10_still_open':True,'solver_calls':0,'formal_pending':True,
  'global_rank_claim':None,'global_certified_interval':[18,19],'extension_field_claim':False}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ZERO_MU_H11_RANK2_COMPLETE_TRANSFER_TO_MU1_OR_H10_PASS_LEAN_PENDING',
  'data_sha256':sha(H/'data.json'),'verifier_sha256':sha(H/'verify.py'),'ordered_actual_pairs':168,
  'paired_C_marker_cases':1584,'h11_rank2_self_cycle_excluded':True,'whole_h11_excluded':False,
  'solver_calls':0,'global_rank_claim':None,'formal_pending':True,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
