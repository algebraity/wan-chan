"""Independent original selected-B7 support, H-code and physical-block review."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='eb26cbe51afdfc6ca0cfa9693ac776d172cbfe3466d37058c560917ce127b58d'
SOURCE='888772ae0e5cb4b89af81d1b5ba5b71dd73735b6106adcaad503abdc990d0134'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def lin(vs,z):
 r=0
 for i,v in enumerate(vs):
  if z>>i&1:r^=v
 return r
def main():
 start=time.monotonic();before={f:sha(H/f)for f in('data.json','verify.py','verification.json','dependency_graph.py')}
 assert before['data.json']==DATA and before['verify.py']==SOURCE;d=read(H/'data.json')
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
 assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 A,G=load('B7_independent_actual',ap),load('B7_independent_graph',gp)
 pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 expected={(k,h,g)for k,h,g in product(range(7,13),(0,2,3,4),range(1,9))if k==h+g}
 assert expected=={(r['selected_B_point'],r['original_H_point_weight'],r['original_G_point_weight'])for r in d['all17_remaining_selected_point_and_H_G_weight_cases']}and len(expected)==17
 allowed=[]
 for r in d['all16_positive_active_rank_Sylvester_cases']:
  a,c=r['active_A_W_rank'],r['active_C_W_rank'];assert r['seven_term_actual_rank4_Sylvester_allows']==(a+c<=3)
  if a+c<=3:
   allowed.append((a,c));assert r['h0_active_small_product_rank_upper']==a*c and r['h0_total_small_product_rank_upper']==a*c+1<4
 assert sorted(allowed)==[(1,1),(1,2),(2,1)]
 support={tuple(r['original_B7_active_slots']):r for r in d['all1716_original_B7_support_cases']};assert len(support)==1716
 counts=Counter()
 for ks in combinations(range(5,18),7):
  r=support[ks];hs=set(ks)&set(range(5,10));gs=set(ks)&set(range(10,18));h,g=len(hs),len(gs);counts[str(h)]+=1
  assert r['original_active_H_slots']==sorted(hs)and r['original_active_G_slots']==sorted(gs)
  assert r['original_inactive_R_slots']==sorted(set(range(10,18))-gs)and(r['h'],r['g'])==(h,g)
  reason=('excluded_original_H_kernel_point_word'if h in(1,5)else'active_small_pair_rank_at_most2_plus_one_below4'if h==0 else'retained_exact_original_H_G_branch')
  assert r['reason']==reason and r['active_C_rank1_would_leave_at_most_five_fullcross_products']==(h in(2,3,4))
 assert dict(counts)==d['B7_H_count_census']
 codes={tuple(sorted(span([a,b])))for a,b in combinations(range(1,32),2)};assert len(codes)==155
 stored={tuple(r['full_original_H_kernel']):r for r in d['all155_full_H_kernel_cases']};assert set(stored)==codes
 retained=set()
 for C in codes:
  r=stored[C];full=(sum(1<<i for i in range(5)if any(c>>i&1 for c in C))==31);nounit=all(c.bit_count()!=1 for c in C)
  good=full and nounit and 31 not in C
  assert(r['full_coordinate_support'],r['no_unit_word'],r['allowed_prior_H_code'])==(full,nounit,good)
  if good:retained.add(C)
 assert len(retained)==25
 beta_keys=set();weights=Counter()
 for r in d['all525_original_H_beta_point_cases']:
  C=tuple(r['full_H_kernel']);ah=r['canonical_full_AH_quotient_coordinates'];b=r['beta_coordinates'];h=r['original_H_point_word'];wt=h.bit_count()
  assert C in retained and 1<=b<=7 and h in C and h
  assert (C,b,h)not in beta_keys;beta_keys.add((C,b,h));weights[str(wt)]+=1
  assert rank(ah)==3 and all(ah)and {z for z in range(32)if not lin(ah,z)}==set(C)
  active=[a for i,a in enumerate(ah)if h>>i&1];inactive=[a for i,a in enumerate(ah)if not(h>>i&1)]
  ew=sum(dot(a,b)<<i for i,a in enumerate(ah));ae=ew&h
  assert r['active_H_count']==wt and r['full_active_AH_rank']==rank(active)==wt-1 and r['original_AH_W_beta_word']==ew
  if wt==2:
   assert active[0]==active[1]and r['rho_equals_beta_impossible']and r['rho_different_beta_requires_active_H_W_zero']
   assert r['rho_different_beta_compatible']==(ae==0)
   if ae==0:
    assert rank(inactive)==3 and lin(inactive,7)==active[0]and ew.bit_count()==2
    assert r['inactive_AH_is_full_S_basis']and r['full_repeated_active_AH_in_L']and r['H_A_W_zero_count']==3
  elif wt==3:assert r['rho_equals_beta_retained']and r['rho_different_beta_compatible']==(ae==0)and r['rho_different_beta_active_full_plane_is_L']==(ae==0)
  else:assert wt==4 and rank(active)==3 and ae.bit_count()in(2,4)and r['rho_equals_beta_forced']
 assert len(beta_keys)==525 and dict(weights)==d['H_beta_case_weight_census']
 assert len(d['all1024_h2_active_G_two_line_support_cases'])==1024
 for r in d['all1024_h2_active_G_two_line_support_cases']:
  a,c=r['five_active_G_A_rho_word'],r['five_active_G_C_gamma_word'];both=(a&c).bit_count()
  assert r['active_small_pair_product_weight']==both and r['positive_even_product_support']==(both in(2,4))
  assert r['three_H_A_zeros_plus_active_G_A_zeros_within_budget']==(a.bit_count()>=3)
  assert r['both_simple_necessities_allow']==(both in(2,4)and a.bit_count()>=3)
 W=span([1,4,64,128]);D=span([1,4,128]);physical=set();pair_census=Counter()
 rankones={sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(2)for j in range(3))for a,c in product(range(1,4),range(1,8))}
 for r in d['all42_physical_beta_rho_U_T_blocks']:
  beta,rho=r['physical_beta'],r['physical_rho'];assert beta in D-{0}and rho in D-{0,beta}and(beta,rho)not in physical;physical.add((beta,rho))
  U={u for u in W if not dot(beta,u)};T={u for u in U if not dot(rho,u)}
  ub=r['physical_U_basis'];tb=r['physical_T_basis'];assert span(ub)==U and len(U)==8 and span(tb)==T and len(T)==4
  assert span(A.image(u,w)for u,w in product(U,W))==D
  assert span(sum(A.tau(u,1<<j,w)<<j for j in range(8))for u,w in product(U,W))==D
  assert span(r['full_actual_U_W_third_image_basis'])==D and span(r['full_actual_U_W_middle_image_basis'])==D
  image=span(A.image(t,w)for t,w in product(T,W));assert len(image)==4 and span(r['actual_T_W_full_image_basis'])==image and r['actual_T_W_ordinary_rank']==2
  q=r['physical_T_non_x_pair_representative'];assert q in T-{0,64};rr=rank(A.rows(q))+rank(A.rows(q^64));assert rr==r['actual_T_paired_matrix_rank_sum'];pair_census[rr]+=1
  K=span(r['actual_small_U_W_pair_image_basis']);assert len(K)==8 and rank(K&rankones)==r['rankone_span_dimension']==2
 assert len(physical)==42
 for r in d['separate_full_middle_and_full_third_local_cross_tradeoffs']:
  n=r['original_R_terms'];assert n in(4,5)and r['local_ordinary_rank']==r['projected_pair_rank_lower']==4 and r['local_full_retained_image_rank']==3 and r['provided_full_retained_span_upper']==n-1
 cells=0;bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==d['actual_transport_coefficients']==14336
 assert d['no_R_only_U_V_V_block_assumed']and d['no_zero_original_A_R_U_inferred_from_two_different_crosses']
 assert d['selected_B_point_range']==[7,12]and not d['selected_B7_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_EXACT_SELECTED_B7_ORIGINAL_SUPPORT_FORM_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),remaining_point_H_G_weights=17,original_support_cases=1716,full_H_kernel_codes=155,retained_H_codes=25,original_H_beta_cases=525,h2_two_line_support_cases=1024,actual_physical_U_T_blocks=42,actual_T_paired_rank_census=dict(pair_census),actual_transport_coefficients=cells,separate_actual_crosses_kept_separate=True,no_unjustified_original_first_zero_from_two_crosses=True,all_full_lifts_and_zero_k_independence_retained=True,primary_bytes_preserved=True,subject_verifier_not_imported=True,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
