"""Zero-mu h11/activeA rank2: Cartan4/5 pair and optional mu1 transfer."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual_zero_mu_h11_rank2',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={w^v for w in tuple(ss)}
 return bs
def ann(vs):return{c for c in range(256)if all(not A.dot(c,w)for w in vs)}
def image(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def compute():
 par=P/'semisimple_near5_thirteen_zero_mu_large_support18/data.json';assert sha(par)=='20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030'
 parent=json.loads(par.read_text());pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 records=[]
 for r in parent['all28_actual_SEM_records']:
  x=r['SEM_input'];W=r['W_basis'];wx=A.span(W);nx=ann(wx)
  planes={tuple(sorted((x,u,x^u)))for u in wx-{0,x}}
  allowed=[ps for ps in planes if pm[ps]['rank']<=7];assert len(allowed)==3
  for ps in sorted(allowed):
   assert pm[ps]['rank']==6
   for u in sorted(set(ps)-{x}):
    z=x^u;wu,wz=A.radical(u),A.radical(z);E={0,x,u,z};nu,nz=ann(wu),ann(wz)
    assert A.rank(A.rows(u))==A.rank(A.rows(z))==4 and A.mul(A.mat(u),A.mat(u))==A.mat(u)and A.mul(A.mat(z),A.mat(z))==A.mat(z)
    assert wu&wz==E and len(nu)==len(nz)==16
    D=basis([image(a,b)for a,b in product([x,u],W)]);assert len(D)==2 and A.span(D)==nu&nz
    assert A.span(D)&nx=={0}and len(nx&nu)==len(nx&nz)==4 and (nx&nu)&(nx&nz)=={0}
    assert A.span(basis(nx&nu)+basis(nx&nz))==nx
    assert A.span(basis(nx&nz)+D)==nz and A.span(basis(nx&nu)+D)==nu
    actual=[image(u,w)for w in W];assert A.span(actual)==A.span(D)
    records.append({'SEM_input':x,'W_basis':W,'tight_A_point_u':u,'near_A_point_z':z,'Cartan_plane_pencil_floor':6,'Cartan_pencil_witness':pm[ps]['witness'],'full_partial_CG_output_basis2':D,'full4_first_partial_output_covectors':actual,'actual_u_radical_basis':basis(wu),'actual_z_radical_basis':basis(wz),'AnnWx_inter_AnnWu_basis2':basis(nx&nu),'AnnWx_inter_AnnWz_basis2':basis(nx&nz),'full_BG_span_if_cu_one':D,'new_selected_B_radical_live_if_cu_one':13,'new_near5_mu_if_cu_one':1})
 assert len(records)==168
 scalar=[]
 for g,k in product(range(3),range(6)):
  a,b=k+g,5-k+g
  if min(a,b)>=4:scalar.append({'G_active_at_both':g,'outside_I_active_at_first':k,'paired_A_weights':[a,b]})
 assert scalar==[{'G_active_at_both':2,'outside_I_active_at_first':2,'paired_A_weights':[4,5]},{'G_active_at_both':2,'outside_I_active_at_first':3,'paired_A_weights':[5,4]}]
 masks=[]
 for f in range(32):
  if f.bit_count()!=2:continue
  for p in range(1,32):
   if p&f:continue
   assert p.bit_count()<=3
   masks.append({'outside_A_tight_support_mask':f,'outside_B_kernel_mask':p,'outside_A_near_support_mask':31^f})
 assert len(masks)==70
 deps={str(ACT.relative_to(ROOT)):sha(ACT),str(par.relative_to(ROOT)):sha(par),str((par.parent/'verify.py').relative_to(ROOT)):sha(par.parent/'verify.py'),str((P/'pencil_capacity18/data.json').relative_to(ROOT)):sha(P/'pencil_capacity18/data.json')}
 return {'scope':'Precisezero-mu h11 withactiveA_Hradicalrank2 forcesCartanA4/5 pair, fullCG=D_E2; outsidec(u)1 transfersnearA_z5 to mu1 withselectedB_Wz13. No h11negative.','source_sha256':sha(Path(__file__)),'immutable_dependencies':deps,'all168_ordered_actual_Cartan_pairs':records,'all2_paired_support_scalar_cases':scalar,'all70_outside_marker_cases_if_cu_one_including_units':masks,'original_full_factor_lifts_zeros_repeats_retained':True,'fullCG_rank_exact':2,'paired_A_point_weights':[4,5],'outside_common_c_at_u_not_forced':True,'conditional_mu1_transfer_only_if_cu_one':True,'uses_global_optimality':False,'whole_zero_mu_h11_excluded':False,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19]}
def main():
 t=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ZERO_MU_H11_RANK2_CARTAN4_5_AND_CONDITIONAL_MU1_TRANSFER_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'ordered_actual_Cartan_pairs':168,'paired_support_cases':2,'outside_marker_cases_if_cu_one':70,'whole_h11_excluded':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-t};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
