"""Full middle-factor domains after active K compression, own weights six to eight."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def basis(A,vs):
 out=[]
 for q in sorted(vs):
  if A.rank(out+[q])>len(out):out.append(q)
 return out
def spaces(A,vs,n):
 return sorted({tuple(sorted(A.span(cs)))for cs in combinations(sorted(vs-{0}),n)if A.rank(cs)==n})
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('compressed_middle_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 cls=read(P/'alternating_three_rankone_superspaces_F2/data.json')['space_records']
 P5=[r for r in cls if r['dimension']==5 and r['rankone_spanned']];assert len(P5)==7
 shared=[]
 for r in P5:
  pts=r['nonzero_rankone_matrices'];assert len(pts)==6 and len({q['left']for q in pts})==len({q['right']for q in pts})==6
  shared.append({'quotient_basis':r['quotient_basis'],'all6_rankone_points':pts,'first_factors_distinct':True})
 cases=[]
 for k in(6,7,8):
  for p,q in product(range(1,4),repeat=2):
   if p+q>k-4:continue
   n=2+p*q+(10-k);ub=n-2;strong=n-3
   cases.append({'selected_x_weight':k,'active_A_W_rank':p,'active_C_W_rank':q,
    'remaining_original_R_slots':10-k,'K_basis_pair_columns':p*q,'total_compressed_columns':n,
    'full_middle_span_upper':ub,'full_middle_span_minimum_D_plus_dv':4,
    'independent_H_second_factors_stronger_upper':strong,
    'independent_H_second_factors_excluded':strong<4,
    'general_case_excluded':ub<4})
 assert len(cases)==10
 geom=read(P/'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json')['all28_actual_semisimple_domain_records'];records=[];domains=0;cells=0
 ALT=A.span([10,68,160])
 for g in geom:
  x=g['SEM_input'];W=g['W_basis'];D=A.span(g['full_middle_image_D_basis']);N=A.span(g['AnnW_basis']);assert len(D)==8 and len(N)==16 and D&N=={0}
  U=[]
  for w in W:
   if w not in A.span([x]+U):U.append(w)
  mats=[]
  for z in range(8):
   m=sum(A.tau(U[i],1<<z,U[j])<<(3*i+j)for i,j in product(range(3),repeat=2));assert m in ALT;mats.append(m);cells+=9
  assert A.span(mats)==ALT and A.span([A.image(a,c)for a,c in product(U,repeat=2)])==D
  p2=spaces(A,N,2);p3=spaces(A,N,3);assert len(p2)==35 and len(p3)==15
  dvrec=[]
  for dv in sorted(N-{0}):
   e2=[set(e)for e in p2 if dv in e];e3=[set(e)for e in p3 if dv in e];assert len(e2)==len(e3)==7
   dd={'nonzero_full_dv':dv,'exact_rank4_middle_domain_basis':basis(A,D|{0,dv}),
    'all7_rank5_upper_domains':[{'N_plane_basis':basis(A,e),'full_middle_domain_basis':basis(A,D|e)}for e in e2],
    'all7_rank6_upper_domains':[{'N_three_space_basis':basis(A,e),'full_middle_domain_basis':basis(A,D|e)}for e in e3]}
   assert len(dd['exact_rank4_middle_domain_basis'])==4
   for e in[{0,dv}]+e2:
    assert sum(e<=f for f in e2)==(7 if len(e)==2 else 1)
   for e in[{0,dv}]+e2+e3:
    assert sum(e<=f for f in e3)=={2:7,4:3,8:1}[len(e)]
   dvrec.append(dd);domains+=14
  assert len(dvrec)==15
  records.append({'SEM_input':x,'W_basis':W,'common_quotient_basis':U,'full_D_basis':basis(A,D),
   'AnnW_basis':basis(A,N),'actual8_outer_slice_matrices_equal_Alt3_span':mats,
   'all15_full_dv_domain_records':dvrec})
 assert len(records)==28 and domains==5880 and cells==2016
 return {'scope':'Precise P4/H3 own6/7/8: seven or eight compressed AC rank-one columns force small full middle spans containing D and dv. Complete necessary upper domains, no new whole point negative.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'all10_positive_active_rank_cases':cases,'all7_P5_shared_first_factor_obstructions':shared,
 'all28_actual_full_middle_domain_covers':records,'full_rank5_or6_upper_domains':domains,
 'actual_full_middle_slice_coefficients':cells,
 'own6_middle_span_upper':5,'own7_middle_span_upper':5,'own8_middle_span_upper':6,
 'all_original_full_B_R_columns_b_and_weighted_K_coefficients_in_common_domain':True,
 'original_individual_B_K_columns_not_claimed_in_compressed_span':True,
 'all_full_middle_coefficient_lifts_and_zero_projected_pairs_retained':True,
 'dv_nonzero_and_in_N_forces_span_at_least4':True,
 'independent_H_second_factors_force_pair_rank_at_least6':True,
 'outside_C_rank8_implies_independent_H_second_factors':True,
 'no_selected_G_rank_bound_or_own4_premise':True,'no_optimality_or_global_minimum6':True,
 'uses_analytic_SEM_live13_for_positive_active_rank':True,
 'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_ACTIVE_COMPRESSED_FULL_MIDDLE_DOMAINS_PASS','source_sha256':sha(H/'verify.py'),
 'data_sha256':sha(H/'data.json'),'active_rank_cases':10,'actual_centers':28,
 'full_middle_upper_domains':5880,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
