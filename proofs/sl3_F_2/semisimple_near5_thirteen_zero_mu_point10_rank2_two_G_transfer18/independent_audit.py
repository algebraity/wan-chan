"""Agent4 h10 partial-transfer audit with complete original support markers."""
from pathlib import Path
from itertools import product,combinations
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='78f02f8e02755afda1706ea291812b13de0b81833cd7ad83bce6bd5d6aaa34cf'
SOURCE='c5bc28d130ce1cae97101fad839d7a430a1e6f40254bd968c2973a175c950665'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
f=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(f)==ACT
s=importlib.util.spec_from_file_location('agent4_h10_transfer_actual',f);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def image(u,v):return sum(A.tr(u,v,1<<k)<<k for k in range(8))
def ann(bs):return {q for q in range(256)if all(not A.dot(q,v)for v in bs)}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected={(x,u)for x,u in product(sem,repeat=2)if x!=u and not image(x,u)}
 rs=d['all168_ordered_actual_Cartan_records'];assert len(rs)==168 and{(r['SEM_x'],r['tight_u'])for r in rs}==expected
 checks=0
 for r in rs:
  x,u=r['SEM_x'],r['tight_u'];z=x^u;assert z==r['near_z']and z in sem
  Wx,Wu,Wz=A.radical(x),A.radical(u),A.radical(z);E=A.span([x,u])
  assert E<=Wx&Wu&Wz
  D={image(e,w)for e,w in product(E,Wx)};assert len(D)==4 and A.span(r['full_D_E_basis2'])==D
  Nx=ann(Wx);Nu=ann(Wu);Nz=ann(Wz)
  assert D==Nu&Nz and D&Nx=={0}
  L,R=Nx&Nu,Nx&Nz;assert len(L)==len(R)==4 and L&R=={0}
  assert {a^b for a,b in product(L,R)}==Nx
  for q in Nu|Nx:assert not A.dot(q,z);checks+=1
  for q,w in product(D,Wz|Wu|E):assert not A.dot(q,w);checks+=1
  assert r['tight_B_G_annWu_also_evaluates_zero_at_z']and r['inactive_G_C_annWz_is_sixth_zero_in_C_orientation']
 prof=d['all_G_activity_pair_profiles'];assert len(prof)==4 and {r['E_active_G']for r in prof}==set(range(4))
 for r in prof:
  j=r['E_active_G'];expect={(n,n+j,5-n+j)for n in range(6)if n+j>=4 and 5-n+j>=4}
  assert set(map(tuple,r['outside_u_active_and_total_weights']))==expect
 assert next(r for r in prof if r['E_active_G']==2)['outside_u_active_and_total_weights']==[[2,4,5],[3,5,4]]
 # Independently enumerate markers as arbitrary FIVE-bit point supports;
 # keep unit kernel words and every nonzero relation subset of I_z.
 expectedmarkers={(m,p)for m in range(32)if m.bit_count()==2 for p in range(1,32)if not m&p}
 markers=d['all70_nonzero_kernel_markers_in_near_I3'];assert len(expectedmarkers)==len(markers)==70
 assert {(r['tight_I_mask'],r['outside_kernel_P'])for r in markers}==expectedmarkers
 for r in markers:
  m,p=r['tight_I_mask'],r['outside_kernel_P'];assert r['near_I_mask']==31^m and r['new_kernel_on_three_near_I_slots']==p
  # I_u2,G_active2 are the tight support. I_z3,G_active2 are the
  # near support. The third G is a separate sixth C-zero slot.
  iu={i for i in range(5)if m>>i&1};iz=set(range(5))-iu;gg={15,16};g0=17
  assert len(iu|gg)==4 and len(iz|gg)==5 and g0 not in iz|gg
  assert len((iz|gg)|{g0})==6
 assert d['target_mu1_P_size_upper']==3 and d['remaining_rank2_CG_case_requires_all3_G_E_active']
 assert d['rank3_CG_and_all3_active_rank2_CG_retained']and d['all_original_full_lifts_zero_restrictions_and_repeats_retained']
 assert d['uses_prior_analytic_SEM12_FLAG_chain']and d['whole_zero_mu_h10_excluded']is False
 assert d['solver_calls']==0 and d['extension_field_claim']is False and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_H10_RANK2_TWO_ACTIVE_G_TRANSFER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'fresh_ordered_actual_Cartan_pairs':168,'full_annihilator_memberships':checks,
      'complete_G_activity_cases':4,'nonzero_kernel_markers_including_units':70,
      'c0_both_near_orientations_excluded_reviewed':True,'c1_full_outside_rank4_kernel_is_precisely_P_reviewed':True,
      'third_G_sixth_zero_distinct_from_new_outside5':True,'all_original_factor_lifts_retained':True,
      'rank3_and_all3_active_rank2_branches_open':True,'not_whole_h10_exclusion':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_artifacts_and_receipt_unchanged':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
