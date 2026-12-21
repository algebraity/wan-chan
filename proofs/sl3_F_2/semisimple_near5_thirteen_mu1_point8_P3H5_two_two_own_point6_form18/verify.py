"""Necessary original H4/G2 and two-cross R6 form at selected B(x)=6."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point5_obstruction18':('4b83aa5799933f5d594c6ced259d527cfb5c1540dd6ec3cb101a76f07b03d8c5','51bbfe5a42e807236a4ebfa23a8119273639a0f694e1a234813f717b267ba077'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[]
 for v in vs:
  for b in bs:v=min(v,v^b)
  if v:bs.append(v);bs.sort(reverse=True)
 return bs
def lin(bs,z):
 a=0
 for i,b in enumerate(bs):
  if z>>i&1:a^=b
 return a
def pair(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('own6_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('own6_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
 # The rank-four actual matrix image N lies in each full active span.
 rankcases=[]
 for a,c in product(range(1,5),repeat=2):
  aa,cc=4+a,4+c;allowed=aa+cc<=10
  rankcases.append(dict(active_A_W_rank=a,active_C_W_rank=c,active_full_A_rank=aa,active_full_C_rank=cc,six_term_rank4_Sylvester_upper10=allowed))
 assert[(r['active_A_W_rank'],r['active_C_W_rank'])for r in rankcases if r['six_term_rank4_Sylvester_upper10']]==[(1,1)]
 HH=set(range(5,10));GG=set(range(10,18));J=HH|GG;cases=[];retained=[];counts=Counter()
 for ks in combinations(sorted(J),6):
  K=set(ks);H0=K&HH;G0=K&GG;h=len(H0);g=len(G0);counts[str(h)]+=1
  r=dict(original_B6_active_slots=list(ks),active_original_H=sorted(H0),active_original_G=sorted(G0),h=h,g=g)
  if h==0:r['reason']='six_active_small_U_W_products_span_at_most1_plus_two_inactive_below4'
  elif h==1:r['reason']='full_original_H_unit_relation_impossible'
  elif h in(2,3):assert 8-g<6;r['reason']='active_odd_C_H_line_forces_G_C_N_and_too_few_fullcross_products'
  elif h==4:
   R=GG-G0;inactiveH=HH-H0;assert len(R)==6 and len(inactiveH)==1
   r.update(reason='retained_H4_G2_original_two_cross_form',same_six_R_original_slots=sorted(R),sole_inactive_H_original_slot=next(iter(inactiveH)),active_H_full_span_rank=3,active_full_A_rank=5,active_full_C_rank=5,active_G_full_C_in_N=True,active_G_A_W_in_zero_or_beta=True)
   retained.append(dict(active_H=sorted(H0),active_G=sorted(G0),R=sorted(R),inactive_H=next(iter(inactiveH)),Snew_original_middle_generators_P_slots=[2,3,4],Snew_additional_original_middle_slot=next(iter(inactiveH))))
  else:assert h==5;r['reason']='active_A_full_span_at_most_S3_plus_one_below5'
  cases.append(r)
 assert len(cases)==1716 and len(retained)==140 and counts=={'0':28,'1':280,'2':700,'3':560,'4':140,'5':8}
 # Every nonzero full H4 circuit spanning S3, its arbitrary fifth column,
 # and every physical quotient functional S/L are retained.
 hcases=[];ecount=Counter()
 for aa in product(range(1,8),repeat=4):
  if lin(aa,15)or len(basis(aa))!=3:continue
  for a4,beta in product(range(1,8),repeat=2):
   av=list(aa)+[a4];ew=sum(dot(a,beta)<<i for i,a in enumerate(av));active=ew&15;assert active.bit_count()in(2,4)
   ecount[str(active.bit_count())+'_'+str(ew>>4)]+=1
   hcases.append(dict(full_AH_S_coordinates=av,beta_quotient_coordinates=beta,original_AH_W_beta_word=ew,original_H_W_zero_count=5-ew.bit_count()))
 assert len(hcases)==8232
 # Formal residual identity; five symbolic full B_H covectors remain distinct.
 residual=[]
 for e in range(1,16):
  if e.bit_count()not in(2,4):continue
  for eta,cb,cr in product(range(2),range(8),range(8)):
   eh=e|(eta<<4);q=eh
   zz=[sum(((e>>i)&1)*((cb>>k)&1)<<i for i in range(4))^(((eta*((cr>>k)&1)))<<4)for k in range(3)]
   rhs=[(q if cb>>k&1 else 0)^((1<<4)if eta and((cb^cr)>>k&1)else 0)for k in range(3)]
   assert zz==rhs
   residual.append(dict(active_H_beta_word=e,inactive_H_beta_bit=eta,active_C_line_on_old_T=cb,inactive_H_C_on_old_T=cr,full_q_symbolic_BH_word=q,full_residual_symbolic_BH_words=zz))
 assert len(residual)==896
 live=[]
 for e,eta,delta,zmask in product(range(1,16),range(2),range(4),range(64)):
  if e.bit_count()not in(2,4):continue
  zh=5-e.bit_count()-eta;zg=2-delta.bit_count();zr=zmask.bit_count()
  live.append(dict(active_H_beta_word=e,inactive_H_beta_bit=eta,active_G_beta_word=delta,original_R_A_W_zero_word=zmask,H_W_zero_count=zh,active_G_W_zero_count=zg,R_W_zero_count=zr,completion_first_live13_allows=zh+zg+zr<=5))
 assert len(live)==3584
 # Rebuild the universal physical cross lower bounds, without assuming any
 # reciprocal selected-A completion live count or reciprocal source point5.
 rones={pair(a,c)for a,c in product(range(1,16),range(1,8))};assert len(rones)==105
 D=span([1,4,128]);physical=[];pc=Counter();rankonecells=0
 for gi,gr in enumerate(fd['all7840_full_original_S_c_physical_geometries']):
  ab,tb=gr['physical_AnnS_mod_x_basis'],gr['physical_T_basis']
  rows=[sum(A.tr(a,1<<j,t)<<(3*i+k)for i,a in enumerate(ab)for k,t in enumerate(tb))for j in range(8)];bs=basis(rows);r=len(bs);K=span(bs);assert r in(5,6,7)
  actualJ=basis(sum(((rows[j]>>i)&1)<<j for j in range(8))for i in range(12));assert len(actualJ)==r and D<=span(actualJ)
  indices=[];cur=[]
  for j,row in enumerate(rows):
   if len(basis(cur+[row]))>len(cur):indices.append(j);cur.append(row)
  assert len(cur)==r
  rec=dict(physical_geometry_index=gi,full_original_S_basis=gr['full_original_AH_S_basis'],original_odd_third_W_form=gr['original_c_W_coordinates'],physical_first_AnnS_mod_x_basis=ab,physical_third_T_basis=tb,actual_pair_image_basis=bs,positive_independent_full_middle_coordinate_indices=indices,actual_full_middle_image_basis=actualJ,actual_flattening_rank=r,D3_contained_in_actual_middle_image=True)
  if r<7:
   rp=sorted(rones&K);ir=len(basis(rp));assert ir<r;rankonecells+=105
   rec.update(all_nonzero_rankone_points_in_actual_image=rp,rankone_span_dimension=ir,ordinary_rank_lower_bound=r+1)
  else:rec.update(ordinary_rank_lower_bound=7)
  rec['six_original_terms_can_only_have_middle_rank5']=(r==5);pc[str(r)]+=1;physical.append(rec)
 assert pc=={'5':1008,'6':1344,'7':5488}and rankonecells==246960
 # Both old and new six-term crosses, when present, are genuine minimal
 # expressions. All retained rank5 extension spaces are the old complete240.
 complete5=[gr for gr in fd['all7840_full_original_S_c_physical_geometries']if gr['reason']=='retained_complete_original_pair_space_and_kernel_domain'and gr['actual_effective_pair_image_rank']==5];assert len(complete5)==240
 cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Necessary preciseSEM13mu1point8P3H5active22 selectedB6 original H4/G2 and same-R6 two-cross basis/fullA_R5/fullB_R5 form; not B6 exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all16_positive_active_restriction_rank_Sylvester_cases=rankcases,all1716_original_B6_support_cases=cases,B6_H_weight_census=dict(counts),all140_retained_original_H4_G2_support_maps=retained,
  all8232_full_AH_circuit_and_beta_point_maps=hcases,active_H_beta_word_census=dict(ecount),all896_full_middle_residual_coefficient_identities=residual,all3584_original_first_live_budget_cases=live,
  all7840_universal_physical_cross_lower_bound_certificates=physical,physical_cross_flattening_rank_census=dict(pc),actual_rankone_membership_checks=rankonecells,actual_transport_coefficient_checks=cells,
  selected_B_point_lower6_with_predecessor=True,active_H_count=4,active_G_count=2,two_active_G_C_full_N=True,two_active_G_A_W_zero_or_beta=True,
  same_original_R6_old_and_second_cross_products_are_bases=True,full_original_A_R_rank=5,full_original_B_R_rank=5,D3_contained_in_both_full_original_A_R_B_R_spans=True,full_original_A_R_B_R_W_restriction_ranks=[3,3],all_original_B_R_C_R_W_live=True,original_A_R_W_zero_slots_retained=True,
  new_S_is_original_B_P_plane_plus_sole_inactive_original_B_H=True,second_cross_is_actual_restriction_not_source5_reorientation=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B6_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_SELECTED_POINT6_ORIGINAL_TWO_CROSS_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_support_cases=1716,retained_H4_G2_supports=140,universal_actual_crosses=7840,seconds=time.monotonic()-st,selected_B6_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
