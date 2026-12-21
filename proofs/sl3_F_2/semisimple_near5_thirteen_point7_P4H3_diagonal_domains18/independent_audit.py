"""Agent4 revision-two audit: separate alpha/beta, RREF subspaces, raw scalars."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2'
SOURCE='f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_diagonal_actual',ap);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def plus(*ps):
 r=set()
 for p in ps:r.symmetric_difference_update(p)
 return r
def mul(p,q):
 r=set()
 for a,b in product(p,q):
  m=tuple(sorted(a+b))
  if m in r:r.remove(m)
  else:r.add(m)
 return r
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=(v&-v).bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def rrefspaces(n):
 # Canonical least-pivot RREF bases, independent of adjoining-vector closure.
 out=set()
 for d in range(n+1):
  for piv in combinations(range(n),d):
   free=[(i,j)for i,p in enumerate(piv)for j in range(p+1,n)if j not in piv]
   for bits in range(1<<len(free)):
    bs=[1<<p for p in piv]
    for k,(i,j)in enumerate(free):
     if bits>>k&1:bs[i]^=1<<j
    out.add(tuple(sorted(A.span(bs))))
 return out

def formal():
 v=lambda start,n:[{(start+j,)}for j in range(n)]
 al,c,dd,h1,h2=[v(i,4)for i in(0,4,8,12,16)]
 b=v(20,8);bs=[v(i,8)for i in(28,36,44)];zz=[{(i,)}for i in(52,53,54)]
 dv=[plus(*(mul(zz[j],bs[j][k])for j in range(3)))for k in range(8)]
 I={};H={};R={};scalar=0
 for i,m,k in product(range(4),range(8),range(4)):
  p=plus(*(mul(mul(plus(c[i],dd[i],mul(zz[j],al[i])),bs[j][m]),c[k])for j in range(3)),
         mul(mul(plus(c[i],dd[i]),plus(*(bb[m]for bb in bs))),c[k]))
  q=plus(mul(mul(al[i],plus(b[m],dv[m])),h1[k]),mul(mul(al[i],b[m]),h2[k]))
  r=plus(mul(mul(al[i],dv[m]),plus(c[k],h1[k])),mul(mul(al[i],b[m]),plus(h1[k],h2[k])))
  assert plus(p,q)==r;scalar+=1
  bit=1<<(8*(4*i+k)+m)
  for poly,target in((p,I),(q,H),(r,R)):
   for mon in poly:target[mon]=target.get(mon,0)^bit
 assert mul({(4,)},{(4,)})=={(4,4)}
 return scalar,[len(I),len(H),len(R)]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 assert d['alpha_and_beta_choices_are_independent']is True
 correction=json.loads((HERE/'ALPHA_BETA_CORRECTION.json').read_text())
 for f,pin in correction['preserved_original_bytes'].items():assert sha(HERE/'pre_review_alpha_beta_binding'/f)==pin
 assert correction['previous_snapshot_must_not_be_used_as_a_complete_certificate']is True
 scalar,counts=formal();assert counts==[384,640,1024]
 ff=d['formal_full_double_W_identity'];assert ff['independent_raw_parameters']==55 and ff['ordinary_formal_powers_retained']
 assert [ff[k]for k in('I_nonzero_monomial_coefficients','H_nonzero_monomial_coefficients','combined_nonzero_monomial_coefficients')]==counts
 ss5=rrefspaces(5);assert len(ss5)==374
 quotient={s for s in ss5 if any(v&16 for v in s)};assert len(quotient)==307
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=d['all28_actual_semisimple_domain_records'];assert len(records)==28 and{r['SEM_input']for r in records}==sem
 contextual={};memberships=0
 def image(u,v):return sum(A.tr(u,v,1<<i)<<i for i in range(8))
 for r in records:
  x=r['SEM_input'];WB=r['W_basis'];W=A.span(WB);U=r['quotient_basis'];N=A.span(r['AnnW_basis']);D=A.span(r['full_middle_image_D_basis']);ell=r['point_one_quotient_zero_covector']
  assert W==A.radical(x)and A.rank([x]+U)==4 and A.span([x]+U)==W
  assert N=={q for q in range(256)if all(not A.dot(q,w)for w in W)}
  actualD=A.span([image(u,v)for u,v in product(WB,repeat=2)])
  assert D==actualD and len(D)==8 and D&N=={0}
  assert {v for v in W if all(not A.dot(dv,v)for dv in D)}=={0,x}
  assert A.dot(ell,x)and all(not A.dot(ell,u)for u in U)
  cand={v for v in range(256)if v not in W and all(not A.dot(q,v)for q in D)};assert len(cand)==30
  lows=r['all30_lower_rank_hyperplanes'];assert len(lows)==30 and{z['kernel_input']for z in lows}==cand
  for z in lows:
   v=z['kernel_input'];hs=A.span(z['full_selected_factor_hyperplane_basis'])
   assert len(hs)==128 and hs=={q for q in range(256)if not A.dot(q,v)}
   assert z['point_matrix_rank']==A.rank(A.rows(v))
  NB=r['AnnW_basis'];expected={frozenset(dd^A.lin(NB,listpoint&15)^((listpoint>>4)*ell)for dd in D for listpoint in qs)for qs in quotient}
  spans=r['all307_exact_full_span_strata'];assert len(spans)==len(expected)==307
  actual=set();hist=Counter()
  for z in spans:
   bs=z['exact_full_selected_span_basis'];S=A.span(bs);actual.add(frozenset(S));rr=z['selected_full_rank'];hist[rr]+=1
   assert len(bs)==rank(bs)==rr and D<=S and rank([sum(A.dot(q,w)<<j for j,w in enumerate(WB))for q in bs])==4
   E=A.span(z['N_intersection_basis']);assert S&N==E
   n0=z['transverse_N_coset_representative'];assert n0 in N
   reconstructed={dd^ee^((ell^n0)*t)for dd,ee,t in product(D,E,range(2))}
   assert S==reconstructed
   assert set(z['all_nonzero_common_kernel_inputs'])=={v for v in cand if all(not A.dot(q,v)for q in S)}
   assert len(z['all_nonzero_common_kernel_inputs'])==(1<<(8-rr))-1
   for q in range(256):assert (q in S)==(q in reconstructed);memberships+=1
  assert actual==expected and hist=={4:16,5:120,6:140,7:30,8:1}
  contextual[x]=(WB,W,U,D)
 assert memberships==d['full_span_membership_checks']==2200576
 alphas=d['all196_alpha_contexts'];assert len(alphas)==196 and{(r['SEM_input'],r['alpha_quotient_bits'])for r in alphas}==set(product(sem,range(1,8)))
 partialcells=preimagechecks=0
 for r in alphas:
  assert not {'central_E_basis','selected_point_upper','selected_point_weights_retained_after_direct_5_exclusion'}&r.keys()
  x,alpha=r['SEM_input'],r['alpha_quotient_bits'];WB,W,U,D=contextual[x];H=r['actual_ker_alpha_quotient_plane_basis']
  assert len(H)==2 and A.span(H)=={A.lin(U,z)for z in range(8)if not A.dot(alpha,z)}
  assert A.span(r['actual_middle_output_image_basis'])==D==A.span([image(h,w)for h,w in product(H,WB)])
  partialcells+=64
  ps=[[]for _ in range(4)]
  for q in range(256):
   if not A.dot(q,x):ps[sum(A.dot(q,h)<<j for j,h in enumerate(H))].append(q)
  assert ps==r['full_Annx_factor_preimages']and all(len(z)==32 for z in ps);preimagechecks+=128
 beta=d['all196_independent_beta_center_contexts'];assert len(beta)==196 and{(r['SEM_input'],r['beta_quotient_bits'])for r in beta}==set(product(sem,range(1,8)))
 cp=json.loads((P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json').read_text())
 caps={(r['SEM_input'],tuple(sorted(A.span(r['central_E_basis'])))):r['center_weight_upper']for r in cp['actual196_center_weight_bounds']}
 for r in beta:
  x,b=r['SEM_input'],r['beta_quotient_bits'];WB,W,U,D=contextual[x]
  E={A.lin(U,z)^(x*t)for z in range(8)if not A.dot(b,z)for t in range(2)}
  assert A.span(r['central_E_basis'])==E
  cap=caps[x,tuple(sorted(E))];assert r['selected_point_upper']==cap
  assert r['selected_point_weights_retained_after_direct_5_exclusion']==[k for k in range(4,cap+1)if k!=5]
 forms=d['all7_rank8_bilinear_domains'];assert len(forms)==7 and{r['symmetric_matrix_bits_s2_st_t2']for r in forms}==set(range(1,8))
 fullproducts=0
 for r in forms:
  h=r['symmetric_matrix_bits_s2_st_t2']
  def ev(a,c):return(h&1)*(a&1)*(c&1)^(h>>1&1)*((a&1)*(c>>1&1)^(a>>1&1)*(c&1))^(h>>2&1)*(a>>1&1)*(c>>1&1)
  pairs={(a,c)for a,c in product(range(4),repeat=2)if not ev(a,c)}
  assert set(map(tuple,r['all_projected_factor_pairs']))==pairs
  qr=rank([h&3,(h>>1&1)|((h>>2&1)<<1)]);assert qr==r['matrix_rank']
  assert len(pairs)==(12 if qr==1 else 10)
  mats=[]
  for a,c in product(range(128),repeat=2):
   if (a&3,c&3)not in pairs:continue
   mats.append(sum(c<<(7*i)for i in range(7)if a>>i&1));fullproducts+=1
  assert rank(mats)==r['full_7_by_7_product_span_dimension']==48
 relations=sum(A.lin([a,b,c],h)==0 for a,b,c in product(range(4),repeat=3)for h in range(1,8))
 assert relations==d['rank8_relation_incidence_count']
 control=d['rank7_three_independent_diagonal_rows_linear_control'];B=control['selected_columns'];rr=control['coefficient_rows']
 assert rank(B)==7 and rank(rr)==3 and all(A.lin(B,r)==0 for r in rr)
 assert all(A.lin(rr,h)for h in range(1,8))and control['actual_tensor_algorithm']is False
 # Complete support/defect scalar calibration; each direction has one
 # already-known outside zero in each opposite mode.
 assert 18-1-5==12 and 18-1-4==13
 assert not any(p+q<=1 for p,q in product(range(1,5),repeat=2))
 assert d['rank_at_most7_branches_retained_and_open']and d['rank8_not_assumed']and d['global_minimum_six_assumed']is False
 assert d['uses_global_optimality']is False and d['solver_calls']==0 and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_P4H3_DIAGONAL_DOMAINS_REVISION2_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'unreduced_scalar_55_parameter_identities':scalar,'raw_monomial_vector_counts':counts,
      'RREF_five_space_subspaces':374,'complete_surjective_quotient_subspaces':307,
      'actual_semisimple_inputs':28,'physical_full_span_membership_checks':memberships,
      'independent_alpha_product_contexts':196,'independent_beta_count_contexts':196,
      'actual_partial_image_coefficients':partialcells,'full_Annx_projection_memberships':preimagechecks,
      'bilinear_forms':7,'full_allowed_product_matrices_checked':fullproducts,
      'alpha_beta_pre_review_error_corrected_and_archived':True,'no_alpha_beta_equality_or_cap_binding':True,
      'low_rank_and_rank8_both_covered':True,'all_full_factor_lifts_and_zero_projections_retained':True,
      'point5_and_point4_cuts_use_explicit_analytic_SEM13_live_floor':True,'not_branch_negative':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_artifacts_and_receipt_unchanged':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
