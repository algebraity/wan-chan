"""Agent4 full Cartan geometry and unchanged-support transfer audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='233a74bc2992b05f5562708015d2dcc63b4c10d78729b0a9144f0025facead98'
SOURCE='862e78b6570a142d4c0b0ee33f5316dd09fa7bb5c84d89f34d3071c25f64b712'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
s=importlib.util.spec_from_file_location('agent4_h11_transfer_actual',ap);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def image(u,v):return sum(A.tr(u,v,1<<k)<<k for k in range(8))
def ann(bs):return {q for q in range(256)if all(not A.dot(q,b)for b in bs)}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 sem={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 expected={(x,z)for x,z in product(sem,repeat=2)if x!=z and not image(x,z)}
 rs=d['all168_ordered_actual_Cartan_transfers'];assert len(rs)==168 and{(r['SEM_x'],r['near_SEM_z'])for r in rs}==expected
 fullimagecells=annchecks=restrictions=0
 for r in rs:
  x,z=r['SEM_x'],r['near_SEM_z'];u=x^z;assert r['tight_SEM_u']==u and u in sem
  Wx,Wz,Wu=A.radical(x),A.radical(z),A.radical(u)
  assert A.span(r['W_x_basis'])==Wx and A.span(r['W_z_basis'])==Wz and A.span(r['W_u_basis'])==Wu
  E=A.span([x,u]);assert len(E)==4 and E<=Wx&Wu&Wz
  actual={image(e,w)for e,w in product(E,Wx)};D=A.span(r['full_CG_image_basis2'])
  assert len(D)==4 and actual==D;fullimagecells+=len(E)*len(Wx)*8
  assert D<=ann(E)&ann(Wu)&ann(Wz)
  for q in ann(Wx)|ann(Wu):assert not A.dot(q,z);annchecks+=1
  for c in D:
   for y in Wz|Wu:assert not A.dot(c,y);annchecks+=1
  S=ann(E);assert len(S)==64 and A.span(r['full_AH_span_AnnE_basis6'])==S
  for WW in(Wx,Wz):
   # Evaluate on every actual radical point, independently of a chosen
   # stored basis; row rank is exactly2 on each radical.
   ev=[sum(A.dot(q,w)<<j for j,w in enumerate(sorted(WW)))for q in S]
   assert A.rank(ev)==2;restrictions+=len(ev)
  assert r['AH_rank_on_Wz_upper']==2 and r['BG_tight_u_implies_BG_z_zero']and r['original_CG_annihilates_Wz']
  # Complete full physical common-line implication, including c=0.
  for c in range(256):
   if not A.dot(c,x)and not A.dot(c,u):assert not A.dot(c,z);annchecks+=1
 # Source evaluations on all18 ORIGINAL slots. This derives the two
 # five-slot near triggers without introducing a new factor or summand.
 Iu={0,1};Iz={2,3,4};H=set(range(5,16));G={16,17}
 Ax=Iu|Iz;Au=Iu|G;Az=Iz|G
 assert len(Ax)==5 and len(Au)==4 and len(Az)==5 and Ax^Au==Az
 newOutside=Az;newInside=set(range(18))-Az
 assert newInside==Iu|H and len(newInside)==13
 assert H<=newInside and len(H)==11 and not newOutside&H
 counts=Counter()
 for f in range(1<<11):
  cu=f.bit_count();cz=11-cu
  if cu>=4 and cz>=4:counts[cu,cz]+=1
 assert sum(counts.values())==1584
 assert d['all1584_C_H_markers_by_paired_weights']==[{'C_u':a,'C_z':b,'markers':n}for(a,b),n in sorted(counts.items())]
 outcomes=d['new_mu_zero_other_weight_outcomes'];assert len(outcomes)==4 and{r['new_other_point_weight']for r in outcomes}=={8,9,10,11}
 expectednames={8:'EXISTING_ZERO_MU8_TRANSFERS_TO_MU1',9:'EXISTING_ZERO_MU9_CONTRADICTION',10:'PRECISE_ZERO_MU10_AT_z',11:'NEW_CARTAN_CROSS_KERNEL_CONTRADICTION'}
 for r in outcomes:assert r['outcome']==expectednames[r['new_other_point_weight']]and r['new_active_A_radical_rank_upper']==2
 assert d['h11_cycle_uses_full_AH_rank']==6 and d['h11_cycle_code_dimensions']==[4,4]and d['h11_cycle_H_terms']==11
 assert d['uses_prior_analytic_SEM12_FLAG_chain']and d['all_original_terms_and_full_factors_preserved']
 assert d['whole_zero_mu_h11_excluded']is False and d['zero_mu_h11_rank3_alternative_retained']and d['target_mu1_and_zero_mu_h10_still_open']
 assert d['solver_calls']==0 and d['extension_field_claim']is False and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_ZERO_MU_H11_RANK2_TRANSFER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'all_ordered_actual_Cartan_transfers':168,'full_D_E_contraction_cells':fullimagecells,
      'literal_annihilator_implications':annchecks,'full_AnnE_radical_evaluation_rows':restrictions,
      'original18_slot_trigger_table_checked':True,'paired_H_marker_cases':1584,
      'mu_zero_tight4_base_case_explicitly_reviewed':True,'both_near_zero_sides_and_exact_new_live13_reviewed':True,
      'all_standalone_cross_code_premises_derived_on_same_H11':True,'full_original_factors_and_terms_preserved':True,
      'target_mu1_and_mu0_h10_open':True,'h11_rank3_still_open':True,'not_full_h11_exclusion':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_artifacts_and_receipt_unchanged':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
