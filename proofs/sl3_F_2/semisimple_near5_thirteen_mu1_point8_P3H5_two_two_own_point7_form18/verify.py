"""Exact remaining point domain and all three original B7 H/G branches."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_obstruction18':('71a3aaebaedec0a0c101903345ef99f1ff114d9e2313ca91bb280a782d1d6776','853926468f03770d10869768947ee2425edfcd6273f053adbbb7f45d6c123093'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18':('5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271','987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e','6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 out=[]
 for v in vs:
  for b in out:v=min(v,v^b)
  if v:out.append(v);out.sort(reverse=True)
 return out
def lin(bs,z):
 out=0
 for i,b in enumerate(bs):
  if z>>i&1:out^=b
 return out
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('B7_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('B7_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 remaining=[dict(selected_B_point=k,original_H_point_weight=h,original_G_point_weight=g)for k,h,g in product(range(7,13),(0,2,3,4),range(1,9))if h+g==k];assert len(remaining)==17
 numer=[]
 for a,c in product(range(1,5),repeat=2):
  valid=8+a+c<=11
  rec=dict(active_A_W_rank=a,active_C_W_rank=c,seven_term_actual_rank4_Sylvester_allows=valid)
  if valid:assert a*c<=2;rec['h0_active_small_product_rank_upper']=a*c;rec['h0_total_small_product_rank_upper']=a*c+1
  numer.append(rec)
 assert[(r['active_A_W_rank'],r['active_C_W_rank'])for r in numer if r['seven_term_actual_rank4_Sylvester_allows']]==[(1,1),(1,2),(2,1)]
 HH=set(range(5,10));GG=set(range(10,18));sup=[];cc=Counter()
 for ks in combinations(sorted(HH|GG),7):
  K=set(ks);hs=K&HH;gs=K&GG;h=len(hs);g=len(gs);cc[str(h)]+=1
  if h in(1,5):reason='excluded_original_H_kernel_point_word'
  elif h==0:reason='active_small_pair_rank_at_most2_plus_one_below4'
  else:assert(h,g)in((2,5),(3,4),(4,3));reason='retained_exact_original_H_G_branch'
  sup.append(dict(original_B7_active_slots=list(ks),original_active_H_slots=sorted(hs),original_active_G_slots=sorted(gs),original_inactive_R_slots=sorted(GG-gs),h=h,g=g,reason=reason,active_C_rank1_would_leave_at_most_five_fullcross_products=(h in(2,3,4))))
 assert len(sup)==1716 and cc=={'0':8,'1':140,'2':560,'3':700,'4':280,'5':28}
 # Every abstract H map is represented by the quotient F2^5/code; all full
 # physical S lifts and all nonzero beta quotient functionals remain free.
 codes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(range(1,32),2)});assert len(codes)==155
 codecases=[];betacases=[];hc=Counter();wc=Counter()
 for C in codes:
  allsupport=0
  for c in C:allsupport|=c
  nounit=all(c.bit_count()!=1 for c in C);fullsupport=allsupport==31;allowed=fullsupport and nounit and all(c.bit_count()!=5 for c in C)
  codecases.append(dict(full_original_H_kernel=list(C),full_coordinate_support=fullsupport,no_unit_word=nounit,allowed_prior_H_code=allowed))
  if not allowed:continue
  rows=basis(r for r in range(32)if all(not dot(r,c)for c in C));assert len(rows)==3
  ah=[sum(((row>>i)&1)<<j for j,row in enumerate(rows))for i in range(5)];assert all(ah)and len(basis(ah))==3
  assert {z for z in range(32)if not lin(ah,z)}==set(C)
  for beta,h in product(range(1,8),C[1:]):
   wt=h.bit_count();assert wt in(2,3,4);active=[ah[i]for i in range(5)if h>>i&1];inactive=[ah[i]for i in range(5)if not(h>>i&1)];ew=sum(dot(a,beta)<<i for i,a in enumerate(ah));activee=ew&h;ar=len(basis(active));assert ar==wt-1
   rec=dict(full_H_kernel=list(C),canonical_full_AH_quotient_coordinates=ah,beta_coordinates=beta,original_H_point_word=h,active_H_count=wt,full_active_AH_rank=ar,original_AH_W_beta_word=ew)
   if wt==2:
    assert active[0]==active[1];allowed_diff=activee==0
    rec.update(rho_equals_beta_impossible=True,rho_different_beta_requires_active_H_W_zero=True,rho_different_beta_compatible=allowed_diff)
    if allowed_diff:assert len(basis(inactive))==3 and lin(inactive,7)==active[0]and ew.bit_count()==2;rec.update(inactive_AH_is_full_S_basis=True,full_repeated_active_AH_in_L=True,H_A_W_zero_count=3)
   elif wt==3:rec.update(rho_equals_beta_retained=True,rho_different_beta_compatible=(activee==0),rho_different_beta_active_full_plane_is_L=(activee==0))
   else:assert ar==3 and activee.bit_count()in(2,4);rec.update(rho_equals_beta_forced=True)
   betacases.append(rec);wc[str(wt)]+=1
  hc['allowed_codes']+=1
 assert hc['allowed_codes']==25 and len(betacases)==525 and wc=={'2':70,'3':210,'4':245}
 # Elementary product and original first zero-budget necessities in h2/g5.
 h2=[]
 for am,cm in product(range(32),repeat=2):
  both=(am&cm).bit_count();valid=both in(2,4)and am.bit_count()>=3
  h2.append(dict(five_active_G_A_rho_word=am,five_active_G_C_gamma_word=cm,active_small_pair_product_weight=both,positive_even_product_support=both in(2,4),three_H_A_zeros_plus_active_G_A_zeros_within_budget=(3+5-am.bit_count()<=5),both_simple_necessities_allow=valid))
 assert len(h2)==1024
 W=span([1,4,64,128]);D=span([1,4,128]);physical=[]
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  assert len(ub)==2;vq=[1,4,128]
  third=span(im(u,w)for u,w in product(U,W));middle=span(sum(A.tr(u,1<<j,w)<<j for j in range(8))for u,w in product(U,W));assert third==middle==D
  rows=[sum(A.tr(u,1<<j,w)<<(3*i+k)for i,u in enumerate(ub)for k,w in enumerate(vq))for j in range(8)];K=span(rows);rankones={sum(((a>>i)&1)*((c>>k)&1)<<(3*i+k)for i in range(2)for k in range(3))for a,c in product(range(1,4),range(1,8))};assert len(K)==8 and len(basis(K&rankones))==2
  for rho in sorted(D-{0}):
   if rho==beta:continue
   T={u for u in U if not dot(rho,u)};tb=basis(sorted(T));assert len(tb)==2 and 64 in T
   tt=span(im(t,w)for t,w in product(T,W));assert len(tt)==4
   q=next(t for t in sorted(T)if t not in(0,64));pairrank=len(basis(A.rows(q)))+len(basis(A.rows(q^64)));assert pairrank in(8,10,12)
   physical.append(dict(physical_beta=beta,physical_rho=rho,physical_U_basis=[64]+ub,full_actual_U_W_third_image_basis=basis(sorted(third)),full_actual_U_W_middle_image_basis=basis(sorted(middle)),actual_small_U_W_pair_image_basis=basis(rows),rankone_span_dimension=2,physical_T_basis=tb,actual_T_W_full_image_basis=basis(sorted(tt)),actual_T_W_ordinary_rank=2,physical_T_non_x_pair_representative=q,actual_T_paired_matrix_rank_sum=pairrank))
 assert len(physical)==42
 tradeoffs=[dict(original_R_terms=n,local_ordinary_rank=4,local_full_retained_image_rank=3,projected_pair_rank_lower=4,provided_full_retained_span_upper=n-1)for n in(4,5)];assert tradeoffs[0]['provided_full_retained_span_upper']==3 and tradeoffs[1]['provided_full_retained_span_upper']==4
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Exact remaining selected B point7..12 and all B7 h2g5/h3g4/h4g3 original support necessities; no B7 negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all17_remaining_selected_point_and_H_G_weight_cases=remaining,all16_positive_active_rank_Sylvester_cases=numer,all1716_original_B7_support_cases=sup,B7_H_count_census=dict(cc),all155_full_H_kernel_cases=codecases,all525_original_H_beta_point_cases=betacases,H_beta_case_weight_census=dict(wc),all1024_h2_active_G_two_line_support_cases=h2,all42_physical_beta_rho_U_T_blocks=physical,separate_full_middle_and_full_third_local_cross_tradeoffs=tradeoffs,actual_transport_coefficients=cells,
  selected_B_point_range=[7,12],B7_ordered_active_A_C_W_ranks=[1,2],B7_support_pairs=[[2,5],[3,4],[4,3]],h4_inactive_R5_full_B_rank=4,h4_inactive_R5_full_C_rank_range=[3,4],h3_rho_beta_inactive_R4_full_B_C_spans_D3=True,h2_rho_different_beta_and_active_AH_in_L=True,
  no_R_only_U_V_V_block_assumed=True,no_zero_original_A_R_U_inferred_from_two_different_crosses=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B7_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_POINT7_EXACT_ORIGINAL_SUPPORT_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_support_cases=1716,H_beta_cases=525,remaining_selected_point_range=[7,12],seconds=time.monotonic()-st,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
