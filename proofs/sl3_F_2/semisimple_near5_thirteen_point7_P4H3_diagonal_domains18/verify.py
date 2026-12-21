"""P4/H3 full diagonal identity and complete rank-stratified domains.

This is a NECESSARY cover. No low-selected-rank branch is excluded.
All scalar polynomials are ordinary formal polynomials, including squares.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
P=HERE.parent
ROOT=P.parents[1]
PINNED={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_central_hyperplane_ten_center_profiles_F2/data.json':'c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026',
 'semisimple_central_hyperplane_ten_center_profiles_F2/verify.py':'939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'minimal_restriction_live18/data.json':'d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482',
}

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def plus(*ps):
 out={}
 for p in ps:
  for m,v in p.items():out[m]=out.get(m,0)^v
 return {m:v for m,v in out.items()if v}
def vector_vars(start,n):return {(start+i,):1<<i for i in range(n)}
def times_scalar(s,p):
 out={}
 for m,v in s.items():
  for n,w in p.items():
   mon=tuple(sorted(m+n));out[mon]=out.get(mon,0)^(v*w)
 return {m:v for m,v in out.items()if v}
def tensor(a,b,c):
 return sum(b<<(8*(4*i+k))for i in range(4)for k in range(4)if a>>i&1 and c>>k&1)
def tensor_poly(a,b,c):
 out={}
 for m,u in a.items():
  for n,v in b.items():
   for o,w in c.items():
    mon=tuple(sorted(m+n+o));out[mon]=out.get(mon,0)^tensor(u,v,w)
 return {m:v for m,v in out.items()if v}

def formal_identity():
 # Independent full forms: alpha,c,d,h1,h2 in W*, b,B1,B2,B3 full V*.
 alpha=vector_vars(0,4);c=vector_vars(4,4);d=vector_vars(8,4)
 h1=vector_vars(12,4);h2=vector_vars(16,4);b=vector_vars(20,8)
 B=[vector_vars(28+8*j,8)for j in range(3)]
 z=[{(52+j,):1}for j in range(3)]
 dv=plus(*(times_scalar(zj,bj)for zj,bj in zip(z,B)))
 I=plus(*(tensor_poly(plus(c,d,times_scalar(zj,alpha)),bj,c)for zj,bj in zip(z,B)),
        tensor_poly(plus(c,d),plus(*B),c))
 H=plus(tensor_poly(alpha,plus(b,dv),h1),tensor_poly(alpha,b,h2))
 rhs=plus(tensor_poly(alpha,dv,plus(c,h1)),tensor_poly(alpha,b,plus(h1,h2)))
 assert plus(I,H)==rhs
 assert any(len(m)!=len(set(m))for m in tensor_poly(c,B[0],c)) # raw squares cancel only by the circuit identity
 return {'independent_raw_parameters':55,'output_format':[4,8,4],
         'I_nonzero_monomial_coefficients':len(I),'H_nonzero_monomial_coefficients':len(H),
         'combined_nonzero_monomial_coefficients':len(rhs),
         'ordinary_formal_powers_retained':True,'identity_coefficientwise':True}

def subspaces(n):
 # Repeated closure under adjoining a vector, no catalogue completeness oracle.
 levels=[{(0,)}]
 for d in range(n):
  nxt=set()
  for ss in levels[-1]:
   s=set(ss)
   for v in range(1,1<<n):
    if v not in s:nxt.add(tuple(sorted(s|{w^v for w in s})))
  levels.append(nxt)
 return sorted((s for lev in levels for s in lev),key=lambda s:(len(s),s))

def compute():
 for rel,pin in PINNED.items():assert sha(P/rel)==pin,rel
 sp=importlib.util.spec_from_file_location('diagonal_domain_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
 A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 actual=read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')['all28_actual_SEM_records']
 direction={r['x']:r for r in read(P/'minimal_restriction_live18/data.json')['directions']}
 center=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')['actual196_center_weight_bounds']
 upper={(r['SEM_input'],tuple(sorted(A.span(r['central_E_basis'])))):r['center_weight_upper']for r in center}
 ss4=subspaces(4);ss5=subspaces(5)
 assert Counter(len(s)for s in ss4)=={1:1,2:15,4:35,8:15,16:1}
 assert len(ss5)==374
 quotient_surjective={s for s in ss5 if any(v&16 for v in s)}
 assert len(quotient_surjective)==307
 assert min(A.rank(A.rows(v))for v in range(1,256))==4
 forms=[]
 for h in range(1,8):
  pp=[[a,c]for a,c in product(range(4),repeat=2)if not ((h&1)*((a&1)*(c&1))^((h>>1&1)*(((a&1)*(c>>1))^((a>>1)*(c&1))))^((h>>2&1)*((a>>1)*(c>>1))))]
  hr=A.rank([h&3,((h>>1)&1)|((h>>1)&2)])
  assert len(pp)==(12 if hr==1 else 10)
  mats=[sum(((a>>i&1)*(c>>j&1))<<(2*i+j)for i,j in product(range(2),repeat=2))for a,c in pp]
  assert A.rank(mats)==3
  topbasis=A.basis(mats)
  lifts=[sum(((m>>(2*i+j))&1)<<(7*i+j)for i,j in product(range(2),repeat=2))for m in topbasis]
  lifts += [1<<(7*i+j)for i,j in product(range(7),repeat=2)if i>=2 or j>=2]
  piv={}
  for v in lifts:
   while v:
    k=v.bit_length()-1
    if k not in piv:piv[k]=v;break
    v^=piv[k]
  assert len(lifts)==len(piv)==48
  forms.append({'symmetric_matrix_bits_s2_st_t2':h,'matrix_rank':hr,'all_projected_factor_pairs':pp,
                'projected_product_span_dimension':3,'full_Annx_preimages_per_factor_projection':32,
                'full_7_by_7_product_span_dimension':48})
 assert Counter(f['matrix_rank']for f in forms)=={1:3,2:4}
 records=[];contexts=[];beta_contexts=[];total_membership=0
 for ar in actual:
  x=ar['SEM_input'];W=ar['W_basis'];U=ar['quotient_basis'];D=A.basis(A.span(ar['three_full_output_covectors']))
  ws=A.span(W);N=A.basis(A.span(A.rows(x)));ns=A.span(N)
  assert A.rank(D)==3 and len(A.span(D)&ns)==1
  assert A.rank([sum(A.dot(d,w)<<j for j,w in enumerate(W))for d in D])==3
  assert {w for w in ws if all(not A.dot(d,w)for d in D)}=={0,x}
  ell=next(q for q in range(256)if A.dot(q,x)and all(not A.dot(q,u)for u in U))
  candidates=[v for v in range(1,256)if v not in ws and all(not A.dot(d,v)for d in D)]
  assert len(candidates)==30
  low=[]
  for v in candidates:
   hb=A.basis(q for q in range(256)if not A.dot(q,v))
   assert len(hb)==7 and all(not A.dot(d,v)for d in D)
   assert A.rank([sum(A.dot(q,w)<<j for j,w in enumerate(W))for q in hb])==4
   low.append({'kernel_input':v,'actual_type':direction[v]['type'],'point_matrix_rank':A.rank(A.rows(v)),
               'full_selected_factor_hyperplane_basis':hb})
  assert Counter(z['point_matrix_rank']for z in low)=={4:12,6:18}
  spans=[];qkeys=set()
  for es in ss4:
   E=A.basis(A.lin(N,z)for z in es);eseen=A.span(E)
   cosets=sorted({min(n^e for e in eseen)for n in ns})
   for n0 in cosets:
    S=A.basis(D+E+[ell^n0]);s=A.span(S);r=len(S)
    assert r==4+len(E) and s&ns==eseen
    assert A.rank([sum(A.dot(q,w)<<j for j,w in enumerate(W))for q in S])==4
    vp=[v for v in candidates if all(not A.dot(q,v)for q in S)]
    assert len(vp)==(1<<(8-r))-1
    quot=tuple(sorted({z for z in range(32)if A.lin(N,z&15)^((z>>4)*ell)in s}))
    assert quot in quotient_surjective;qkeys.add(quot)
    constructed={d^e^((ell^n0)*t)for d in A.span(D)for e in eseen for t in range(2)}
    for q in range(256):
     assert (q in s)==(q in constructed);total_membership+=1
    spans.append({'selected_full_rank':r,'N_intersection_basis':E,'transverse_N_coset_representative':n0,
                  'exact_full_selected_span_basis':S,'all_nonzero_common_kernel_inputs':vp})
  assert len(spans)==307 and qkeys==quotient_surjective
  assert Counter(z['selected_full_rank']for z in spans)=={4:16,5:120,6:140,7:30,8:1}
  for alpha in range(1,8):
   H=A.basis(A.lin(U,z)for z in range(8)if not A.dot(alpha,z))
   assert len(H)==2
   middle=A.basis(A.image(h,w)for h in H for w in W)
   assert A.span(middle)==A.span(D)
   # Literal coefficients of the ACTUAL formal diagonal, retaining squares.
   for z in W:
    assert A.image(z,z)==0
   for z,w in product(W,repeat=2):assert A.image(z,w)==A.image(w,z)
   pre=[[]for _ in range(4)]
   for q in range(256):
    if not A.dot(q,x):pre[sum(A.dot(q,h)<<i for i,h in enumerate(H))].append(q)
   assert all(len(v)==32 for v in pre)
   assert sorted(q for pp in pre for q in pp)==[q for q in range(256)if not A.dot(q,x)]
   contexts.append({'SEM_input':x,'alpha_quotient_bits':alpha,'actual_ker_alpha_quotient_plane_basis':H,
                    'actual_middle_output_image_basis':middle,'full_Annx_factor_preimages':pre})
  for beta in range(1,8):
   EH=A.basis([x]+[A.lin(U,z)for z in range(8)if not A.dot(beta,z)])
   cap=upper[(x,tuple(sorted(A.span(EH))))]
   beta_contexts.append({'SEM_input':x,'beta_quotient_bits':beta,'central_E_basis':EH,
                         'selected_point_upper':cap,
                         'selected_point_weights_retained_after_direct_5_exclusion':[k for k in range(4,cap+1)if k!=5]})
  records.append({'SEM_input':x,'W_basis':W,'quotient_basis':U,'full_middle_image_D_basis':D,
                  'AnnW_basis':N,'point_one_quotient_zero_covector':ell,
                  'all307_exact_full_span_strata':spans,'all30_lower_rank_hyperplanes':low})
 assert len(records)==28 and len(contexts)==len(beta_contexts)==196
 assert Counter(c['selected_point_upper']for c in beta_contexts)=={8:84,4:84,6:28}
 # A diagonal-coefficient triple in a two-dimensional kernel always has a nonzero relation.
 k2=A.span([1,2]);relations=0
 for p,q,r in product(k2,repeat=3):
  hs=[h for h in range(1,8)if A.lin([p,q,r],h)==0]
  assert hs;relations+=len(hs)
 # Linear-algebra/product control: rank7 can have three independent diagonal rows.
 # This is deliberately not an actual tensor decomposition.
 BB=[1,2,4,8,24,40,72,1,2,4]
 rr=[(1<<0)^(1<<7),(1<<1)^(1<<8),(1<<2)^(1<<9)]
 assert A.rank(BB)==7 and A.rank(rr)==3
 assert all(A.lin(BB,r)==0 for r in rr)
 assert not any(A.lin(rr,h)==0 for h in range(1,8))
 return {'data_revision':2,'scope':'Precise SEM13 mu1 Cx7 P4/H3 beta(x)=0: necessary full-coordinate diagonal and complete domain cover; not a negative theorem.',
         'source_sha256':sha(HERE/'verify.py'),
         'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINNED.items()},
         'formal_full_double_W_identity':formal_identity(),
         'all28_actual_semisimple_domain_records':records,
         'all196_alpha_contexts':contexts,'all196_independent_beta_center_contexts':beta_contexts,
         'alpha_and_beta_choices_are_independent':True,'all7_rank8_bilinear_domains':forms,
         'exact_full_span_rank_census_per_input':{'4':16,'5':120,'6':140,'7':30,'8':1},
         'complete_compact_disjunction':{'selected_full_rank_at_most7':30,'selected_full_rank8':7},
         'full_span_membership_checks':total_membership,'rank8_kernel_triples_checked':64,
         'rank8_relation_incidence_count':relations,
         'rank7_three_independent_diagonal_rows_linear_control':{'selected_columns':BB,'coefficient_rows':rr,'actual_tensor_algorithm':False},
         'direct_selected_point5_excluded_by_two_positive_active_ranks':True,
         'selected_point4_forces_both_opposite_W_live13_with_crosszero_full_u0':True,
         'rank_at_most7_branches_retained_and_open':True,'rank8_not_assumed':True,
         'all_full_selected_lifts_and_zero_quotient_factors_retained':True,
         'analytic_SEM12_closure_used_only_for_global_SEM_live13_support_cuts':True,
         'uses_global_optimality':False,'global_minimum_six_assumed':False,
         'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}

def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(HERE/'data.json')
 out={'status':'P4H3_DIAGONAL_AND_COMPLETE_DOMAINS_PASS','source_sha256':sha(HERE/'verify.py'),
      'data_sha256':sha(HERE/'data.json'),'actual_SEM_inputs':28,'alpha_contexts':196,
      'exact_full_spans':28*307,'low_rank_hyperplanes':28*30,'rank8_forms_per_alpha':7,
      'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

if __name__=='__main__':main()
