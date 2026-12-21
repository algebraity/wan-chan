"""Zero-mu h10 reduces to mu1 or45 full-output domains per SEM."""
from pathlib import Path
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PIN={
 'semisimple_near5_thirteen_zero_mu_point10_rank2_complete_transfer18/data.json':'b8fe26a708dbb2de1e618f90bed6edb4ffc6908e481aa99604164f19c0486cea',
 'semisimple_near5_thirteen_zero_mu_point10_rank2_complete_transfer18/verify.py':'5c0b06d270ec36aead050589d426e4c145ab42f87cc437ad7d49fa7d50333c0f',
 'semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/data.json':'2f6edc08e581d5be31472407a5a6cdb8e7ff35b552d91ecb4fbc87731c9d6026',
 'semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/verify.py':'e5bdf1f55b238f1fb50ae8f541d0679a2514d4f8f556dee6c30bd78576fb0210',
 'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json':'774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57',
 'semisimple_near5_thirteen_zero_mu_point10_domains18/verify.py':'813e2b25194f07511ec2d6addb67029a4d807b60401c78414a70af1cfdd986a7',
 'semisimple_near5_thirteen_zero_mu_point10_FLAG_obstruction18/data.json':'bbcf4f3ac1804efb18d1cd1d6926add235b73552fcc5e2198cb4b906602e9c74',
 'semisimple_near5_thirteen_zero_mu_point10_FLAG_obstruction18/verify.py':'7fd668bc247efda562348c827321ca47305076f59ae66df2503c203878386161',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('h10_frontier_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def compute():
 deps={str(ACT.relative_to(R)):APIN}
 for rel,h in PIN.items():assert sha(P/rel)==h;deps[str((P/rel).relative_to(R))]=h
 old=json.loads((P/'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json').read_text());records=[];retained=transferred=0
 for sr in old['all28_actual_SEM_records']:
  x=sr['SEM_input'];planes=[]
  for er in sr['all7_active_kernel_planes']:
   if er['plane_type']!='SEM_SEM':continue
   u=er['chosen_u'];z=x^u;E=[x,u];keep=[];move=[]
   assert u!=x and z!=x
   for c in er['all31_full_CG_superspaces']:
    S=c['full_CG_three_space_basis'];annE=all(not A.dot(v,e)for v in S for e in E)
    if annE:
     keep.append({'full_CG_three_space_basis':S,'remaining_first_G_E_active':[True,True,True],
                  'all_full_CG_columns_independent':True})
    else:
     witness=next(v for v in A.span(S)if A.dot(v,u));assert A.dot(witness,z)and not A.dot(witness,x)
     move.append({'full_CG_three_space_basis':S,'nonzero_full_S_point_evaluation_witness':witness,
                  'transfer':'AT_THE_FORCED_A5_CARTAN_POINT_C_ZERO_IS_IMPOSSIBLE_AND_B_ZERO_HAS_NONZERO_OUTSIDE_WORD'})
   assert len(keep)==15 and len(move)==16
   planes.append({'Cartan_E_points':er['points'],'other_SEM_inputs':[u,z],'retained_full_CG_domains15':keep,
                  'domains16_transferred_to_precise_mu1':move});retained+=15;transferred+=16
  assert len(planes)==3;records.append({'SEM_input':x,'all3_Cartan_plane_domain_reductions':planes})
 assert len(records)==28 and retained==1260 and transferred==1344
 counts=[]
 for n in range(1,5):
  weights=[n+3,8-n];tight=4 in weights
  counts.append({'I_u_active':n,'paired_A_weights':weights,'if_S_not_annE':
    'TIGHT4_CONTRADICTION_FULL_ACTIVE_C_POINT_NONZERO'if tight else'NEAR5_FORCES_PRECISE_MU1'})
 return {'scope':'Every precise zero-mu h10 instance either transfers to precise mu1 or has fullCG rank3, all3G E-active and spanCG annihilatesE, with45 domains perSEM.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'all28_actual_frontier_records':records,
  'three_active_G_all_paired_point_cases':counts,'canonical_domains_before':93,'canonical_domains_retained':45,
  'canonical_domains_transferred_to_mu1':48,'actual_retained_domains':1260,'actual_domains_transferred_to_mu1':1344,
  'rank2_CG_transfers_to_mu1_predecessor_explicit':True,'two_active_G_transfers_to_mu1_predecessor_explicit':True,
  'remaining_full_CG_columns_rank':3,'remaining_G_E_activity':3,'remaining_CG_span_annihilates_E':True,
  'all_full_output_lifts_retained':True,'uses_prior_analytic_SEM12_FLAG_chain':True,
  'mu1_target_remains_open':True,'whole_zero_mu_h10_excluded':False,'solver_calls':0,'formal_pending':True,
  'global_rank_claim':None,'global_certified_interval':[18,19],'extension_field_claim':False}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ZERO_MU_H10_REDUCED_TO_MU1_OR_45_FULL_OUTPUT_DOMAINS_PASS_LEAN_PENDING','data_sha256':sha(H/'data.json'),
  'verifier_sha256':sha(H/'verify.py'),'SEM_inputs':28,'canonical_domains_retained':45,'canonical_domains_transferred':48,
  'actual_retained':1260,'actual_transferred':1344,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
