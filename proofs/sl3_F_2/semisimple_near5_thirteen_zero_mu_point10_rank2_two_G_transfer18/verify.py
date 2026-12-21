"""A two-active-G rank-two-output h10 branch transfers to mu one."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PIN={
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_near5_thirteen_zero_mu_point11_rank2_form18/data.json':'7498ea1270178266fc823544d5acfd149907add010333c5c85db667113dd6db0',
 'semisimple_near5_thirteen_zero_mu_point11_rank2_form18/verify.py':'db341ff90dbdc8253cfdbf8c786b5ee8451fc97782ec1131a74d484fe2660ce6',
 'semisimple_near5_thirteen_zero_mu_point10_FLAG_obstruction18/data.json':'bbcf4f3ac1804efb18d1cd1d6926add235b73552fcc5e2198cb4b906602e9c74',
 'semisimple_near5_thirteen_zero_mu_point10_FLAG_obstruction18/verify.py':'7fd668bc247efda562348c827321ca47305076f59ae66df2503c203878386161',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('h10_two_G_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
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
 sem=[x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)];assert len(sem)==28
 records=[]
 for x in sem:
  Wx=basis(A.radical(x));Nx=ann(Wx)
  for u in sem:
   if u==x or u not in A.span(Wx):continue
   z=x^u;Wu=basis(A.radical(u));Wz=basis(A.radical(z));E=[x,u]
   assert z in sem and rank(A.rows(u))==rank(A.rows(z))==4
   D=A.span([image(e,w)for e,w in product(E,Wx)])
   assert len(D)==4 and D<=ann(Wu)&ann(Wz)and all(not A.dot(c,e)for c,e in product(D,E))
   assert A.span(E)<=A.span(Wu)and A.span(E)<=A.span(Wz)
   assert ann(Wu)&ann(Wz)==D and Nx&D=={0}
   L,Rp=Nx&ann(Wu),Nx&ann(Wz);assert len(L)==len(Rp)==4 and L&Rp=={0}and A.span(list(L|Rp))==Nx
   records.append({'SEM_x':x,'tight_u':u,'near_z':z,'full_D_E_basis2':basis(D),
    'tight_B_G_annWu_also_evaluates_zero_at_z':all(not A.dot(b,z)for b in ann(Wu)),
    'inactive_G_C_annWz_is_sixth_zero_in_C_orientation':True})
 assert len(records)==168
 paired=[]
 for j in range(4):
  good=[(n,n+j,5-n+j)for n in range(6)if n+j>=4 and 5-n+j>=4]
  paired.append({'E_active_G':j,'outside_u_active_and_total_weights':[list(q)for q in good]})
 assert not paired[0]['outside_u_active_and_total_weights']and not paired[1]['outside_u_active_and_total_weights']
 assert paired[2]['outside_u_active_and_total_weights']==[[2,4,5],[3,5,4]]
 markers=[]
 for iu in combinations(range(5),2):
  mask=sum(1<<i for i in iu);iz=31^mask
  for p in range(1,32):
   if p&mask:continue
   assert p&iz==p
   markers.append({'tight_I_mask':mask,'near_I_mask':iz,'outside_kernel_P':p,'new_kernel_on_three_near_I_slots':p})
 assert len(markers)==70
 return {'scope':'Precise zero-mu h10 Cartan-kernel branch with fullCG rank2 and two E-active G terms transfers to precise mu1; c(u)=0 is impossible.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'all168_ordered_actual_Cartan_records':records,
  'all_G_activity_pair_profiles':paired,'all70_nonzero_kernel_markers_in_near_I3':markers,
  'c_at_tight_u_zero_outcome':'B_ZERO_GIVES_MU0_AT_MOST6_CONTRADICTION_OR_C_ZERO_GIVES_SIX_WZ_ZEROS',
  'c_at_tight_u_one_outcome':'PRECISE_MU1_AT_z_WITH_OUTSIDE_KERNEL_INSIDE_THREE_I_SLOTS',
  'target_mu1_P_size_upper':3,'remaining_rank2_CG_case_requires_all3_G_E_active':True,
  'rank3_CG_and_all3_active_rank2_CG_retained':True,'all_original_full_lifts_zero_restrictions_and_repeats_retained':True,
  'uses_prior_analytic_SEM12_FLAG_chain':True,'solver_calls':0,'formal_pending':True,'whole_zero_mu_h10_excluded':False,
  'global_rank_claim':None,'global_certified_interval':[18,19],'extension_field_claim':False}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ZERO_MU_H10_RANK2_OUTPUT_TWO_ACTIVE_G_TRANSFER_PASS_LEAN_PENDING','data_sha256':sha(H/'data.json'),
  'verifier_sha256':sha(H/'verify.py'),'ordered_actual_pairs':168,'kernel_marker_cases':70,'c_zero_subcase_excluded':True,
  'c_one_subcase_transfers_to_mu1':True,'whole_h10_excluded':False,'solver_calls':0,'formal_pending':True,
  'global_rank_claim':None,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
