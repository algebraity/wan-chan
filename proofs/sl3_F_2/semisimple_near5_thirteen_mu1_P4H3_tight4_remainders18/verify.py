"""Precise P4/H3 own-four remainder ranks and outside common kernels.

Necessary full-factor conditions, not a completion exclusion. Formal
polynomial products retain squares. Alpha and beta remain independent.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c',
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_central_hyperplane_ten_center_profiles_F2/data.json':'c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026',
 'pencil_capacity18/data.json':'478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 s=importlib.util.spec_from_file_location('tight4_three_remainders_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 geom=read(P/'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json')['all28_actual_semisimple_domain_records']
 pm={tuple(r['points']):r for r in read(P/'pencil_capacity18/data.json')['pencils']}
 # This ordinary polynomial assertion is stronger than evaluating at F2 points.
 formal=[]
 for a,c in product(range(4),repeat=2):
  poly=A.polynomial_product(A.linear_polynomial(a),A.linear_polynomial(c))
  assert (not poly)==(a==0 or c==0)
  formal.append({'first_linear_bits':a,'second_linear_bits':c,'ordinary_exponent_pairs':sorted(map(list,poly))})
 records=[];hist=Counter();members=0
 for ctx in geom:
  x=ctx['SEM_input'];W=ctx['W_basis'];ws=A.span(W);N=ctx['AnnW_basis'];ns=A.span(N);D=ctx['full_middle_image_D_basis'];ds=A.span(D);ell=ctx['point_one_quotient_zero_covector']
  assert len(ds)==8 and ds&ns=={0} and all(not A.dot(d,x)for d in ds)
  planes=[]
  for alpha in sorted(ds-{0}):
   HH=A.basis(w for w in ws if not A.dot(alpha,w));assert len(HH)==3 and x in A.span(HH)
   uu=[]
   for w in HH:
    if w not in A.span([x]+uu):uu.append(w)
   assert len(uu)==2
   nonzero=A.image(*uu);assert nonzero
   outputs=A.span(A.image(u,w)for u,w in product(uu,W));assert outputs==ds
   planes.append({'annx_W_line_full_section':alpha,'kernel_three_space_basis':HH,
      'quotient_two_plane_basis':uu,'actual_nonzero_full_cross_output':nonzero,
      'nonzero_output_coordinate':next(i for i in range(8)if nonzero>>i&1),
      'full_output_image_basis':A.basis(outputs)})
  assert len(planes)==7
  sy=[]
  for y in sorted(ws-{0,x}):
   if A.rank(A.rows(y))!=4:continue
   Y=A.basis(A.span(D+A.rows(y)));assert len(Y)==5
   assert all(not A.dot(q,x)for q in Y)
   assert any(A.dot(d,y)for d in D)
   assert len(A.span(Y)&ns)==4
   sy.append({'kernel_input_y':y,'actual_rank4_matrix_rows':A.rows(y),
              'exact_full_BR_CR_span_Sy_basis':Y,'N_intersection_basis':A.basis(A.span(Y)&ns)})
  assert len(sy)==9 and len({tuple(sorted(A.span(z['exact_full_BR_CR_span_Sy_basis'])))for z in sy})==9
  triples=[];ch=Counter()
  for alpha in sorted(ds-{0}):
   for s0,e0 in product(sorted(ell^d for d in ds),repeat=2):
    ss=A.basis([alpha,s0,e0]);r=len(ss);assert r in(2,3)
    ker={w for w in ws if all(not A.dot(q,w)for q in ss)};assert x not in ker
    rr={'alpha_section':alpha,'A_P4_section_s':s0,'A_I0_section_e':e0,'outside_A_restriction_rank':r,
        'common_kernel_points':sorted(ker),'full_N_lifts_per_section':16}
    if r==2:
     ps=tuple(sorted(ker-{0}));assert len(ps)==3 and pm[ps]['rank']>=8
     rr.update(outcome='SIX_REMAINDER_TERMS_BELOW_AVOIDING_PENCIL',pencil_floor=pm[ps]['rank'],pencil_witness=pm[ps]['witness']);ch['rank2_pencil']+=1
    else:
     y=next(iter(ker-{0}));rk=A.rank(A.rows(y));dd=next(d for d in ds if A.dot(d,y));assert rk in(4,6)
     rr.update(kernel_input_y=y,actual_point_rank=rk,full_D_evaluation_one_witness=dd)
     if rk==6:
      rr['outcome']='TIGHT_SIX_WOULD_ANNIHILATE_NONZERO_D_EVALUATION';ch['rank6_point']+=1
     else:
      rr['outcome']='RANK7_OUTSIDE_A_AND_COMMON_BR_CR_EXACT_FIVE';ch['rank4_retained']+=1
    triples.append(rr)
  assert ch=={'rank2_pencil':112,'rank6_point':120,'rank4_retained':216}
  domains=[]
  for ps in A.planes(ns):
   E=A.basis(ps);S=A.basis(D+E);assert len(E)==2 and len(S)==5
   domains.append({'N_plane_basis':E,'full_AR_upper_domain_basis':S})
  assert len(domains)==35
  # Every full subspace D+E with E dimension <=2 extends to a listed plane.
  es=[{0}]+[A.span([n])for n in sorted(ns-{0})]+[A.span(A.basis(ps))for ps in A.planes(ns)]
  extension_census=Counter()
  for ee in es:
   extensions=[j for j,v in enumerate(domains)if ee<=A.span(v['N_plane_basis'])]
   er=A.rank(ee);assert len(extensions)=={0:35,1:7,2:1}[er]
   extension_census[er]+=1
  assert extension_census=={0:1,1:15,2:35}
  records.append({'SEM_input':x,'W_basis':W,'full_D_basis':D,'AnnW_basis':N,
    'all7_plane_formal_and_full_image_certificates':planes,
    'all9_rank4_kernel_output_domains':sy,'all448_outside_A_restriction_triples':triples,
    'outside_A_triple_census':dict(ch),'all35_independent_AR_upper_domains':domains,
    'all_lower_AR_ranks_covered':[3,4,5]})
  hist.update(ch)
 # Conditional K|E rank2 at the high canonical central hyperplane.
 high=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')['canonical_profile_classes3'][1]
 E=high['E_basis'];assert E==[5,64,128]
 highrows=[]
 for i,rec in enumerate(high['all_necessary_ten_term_first_profiles']):
  first=[q for q,n in enumerate(rec['first_counts_q1_to7'],1)for _ in range(n)]
  K=[q for q in first if A.dot(q,2)];assert len(K)==4 and A.rank(K)==2
  ker=[v for v in range(1,8)if all(not A.dot(q,v)for q in K)];assert ker==[3]
  u=A.lin(E,3);assert u==69 and A.rank(A.rows(u))==4
  weight=sum(A.dot(q,3)for q in first)
  highrows.append({'ten_profile_index':i,'K_E_rank':2,'K_E_kernel_input':u,'full_B_point_weight_at_kernel':weight,
       'outcome':'TIGHT_B4_LEAVES_A_KERNEL_POINT_WEIGHT_AT_MOST2_CONTRADICTION'if weight==4 else'RETAINED_FOR_FURTHER_COMPLETION'})
 assert [r['ten_profile_index']for r in highrows if r['full_B_point_weight_at_kernel']==4]==[0,2,5]
 return {'scope':'Precise P4/H3 beta(x)0 with selected B(x)4: allthree fullR6 spans<=5, outsideA rank7/kernelR4, exact BR=CR=Sy. Necessary cover, not a full point7 negative.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  'ordinary_two_variable_products16':formal,'all28_actual_tight4_remainder_covers':records,
  'full_R_rank_upper_in_all_three_modes':5,'full_R_output_D_contained_in_all_three_modes':True,
  'outside_A_full_rank':7,'outside_C_full_ranks_retained':[7,8],
  'outside_C_rank7_forces_same_kernel_and_AR_BR_CR_common_Sy':True,
  'outside_A_restriction_global_census':dict(hist),'alpha_beta_choices_independent':True,
  'rank2_K_on_E_conditional_forces_allthree_R_spans_common_Su_and_y_equals_u':True,
  'high_canonical_six_ten_profiles':highrows,'high_profiles_directly_excluded':[0,2,5],
  'all_full_factor_lifts_and_zero_projected_factors_retained':True,'no_selected_G_rank_assumption':True,
  'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_TIGHT4_THREE_REMAINDER_RANKS_AND_KERNELS_PASS','source_sha256':sha(H/'verify.py'),
  'data_sha256':sha(H/'data.json'),'actual_inputs':28,'outside_A_triples':12544,'common_output_domains':252,
  'independent_AR_upper_domains':980,'direct_high_profile_negatives':[0,2,5],'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
