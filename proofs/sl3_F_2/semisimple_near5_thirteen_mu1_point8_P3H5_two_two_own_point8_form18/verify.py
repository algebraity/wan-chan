"""Complete original B8 support reduction and exact H2/R2 physical necessities."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point7_obstruction18':('895317c6bab02850c926b25a19770e28d3722a8f313d595f089d9f6d1de30175','72a315f36ccea3dbb1a29c87c6947267a8acefff4bd231ad9433489c92f33ad0'),
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 PRE+'own_point7_D_remainders_obstruction18':('0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a','38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60'),
 PRE+'own_point7_distinct_full_obstruction18':('9bcc7ed04f34ad7356f648f4871ffaab225a65a4bb4315eaaf5a04aba5d108a0','ddfc9999131704bca585cb71df22830d1ce311f7fe67ae52cbfc04d4567d13cb')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(vs,z):
 out=0
 for i,v in enumerate(vs):
  if z>>i&1:out^=v
 return out
def basis(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return list(piv.values())
def rank(vs):return len(basis(vs))
def span(vs):
 ss={0}
 for v in basis(vs):ss|={v^w for w in tuple(ss)}
 return ss
def outer(a,c):return(c if a&1 else 0)^((c<<3)if a&2 else 0)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8_form_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8_form_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)]
 rowtab=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rowtab[i][b]=rowtab[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rowtab[z.bit_length()-1])]
 get=lambda name:read(P/(PRE+name)/'data.json')
 assert get('own_point7_obstruction18')['selected_B_point_range']==[8,12]
 assert get('own_point7_distinct_full_obstruction18')['generic_original_K4_two_line_configuration_excluded']
 support=[];counts=Counter();retained=[];rankpairs=[(a,c)for a,c in product(range(1,4),repeat=2)if a+c<=4]
 assert len(rankpairs)==6
 for active in combinations(range(5,18),8):
  ah=sorted(set(active)&set(range(5,10)));ak=sorted(set(active)&set(range(10,18)));rr=sorted(set(range(10,18))-set(ak));h=len(ah);g=len(ak);counts['h'+str(h)+'_g'+str(g)]+=1;cases=[]
  if h in(1,5):reason='reviewed_original_H_kernel_has_no_point_word_of_this_weight'
  elif h==0:reason='all_original_G_active_actual_small_first2_third3_force_full6_plus7_above_eight_term_rank4_upper12'
  else:
   assert h in(2,3,4);reason='positive_original_active_W_ranks_sum_at_most_four'
   for a,c in rankpairs:
    if c==1:why='odd_active_H_third_line_forces_at_least_four_zero_G_cross_products'
    elif(a,c)==(1,2):why={2:'small_active_one_line_plus_original_R2_below_pair_span4',3:'rho_beta_rank4_count_or_rho_different_R3_quotient_full_B_in_D',4:'rho_beta_original_R4_minimal_full_B_in_D'}[h]
    elif h==4 and(a,c)==(2,2):why='generic_original_K4_nonzero_first_U_and_third_W_lines_obstruction'
    else:
     assert(a,c)in((1,3),(2,2));why='retained_necessary_case';retained.append(dict(original_B8_active_slots=list(active),h=h,g=g,active_first_W_rank=a,active_third_W_rank=c,original_R_slots=rr))
    cases.append(dict(active_first_W_rank=a,active_third_W_rank=c,reason=why,excluded=why!='retained_necessary_case'))
  support.append(dict(original_B8_active_slots=list(active),original_active_H_slots=ah,original_active_G_slots=ak,original_inactive_R_slots=rr,h=h,g=g,reason=reason,complete_positive_active_rank_cases=cases))
 assert len(support)==1287 and len(retained)==2030 and counts=={'h5_g3':56,'h4_g4':350,'h3_g5':560,'h2_g6':280,'h1_g7':40,'h0_g8':1}
 casecounts=Counter((r['h'],r['active_first_W_rank'],r['active_third_W_rank'])for r in retained)
 assert casecounts=={(2,1,3):280,(3,1,3):560,(4,1,3):350,(2,2,2):280,(3,2,2):560}
 W=span([1,4,64,128]);D=span([1,4,128]);N=span([2,8,16,32]);VQ=[1,4,128];Gammas=sorted({tuple(sorted(span([a,b])))for a,b in combinations(D-{0},2)});assert len(Gammas)==7
 local=[];localcache={}
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  assert len(ub)==2
  images=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(images))for j in range(8)];K=span(rows);bc=sum(dot(beta,w)<<j for j,w in enumerate(VQ));r1={outer(a,c)for a in(1,2,3)for c in range(1,8)}
  assert len(K)==8 and K&r1=={outer(a,bc)for a in(1,2,3)}and rank(images)==3 and span(images)==D
  localcache[beta]=(ub,images)
  for rho,Gamma in product((1,2,3),Gammas):
   PK=span(outer(rho,sum(dot(gam,w)<<j for j,w in enumerate(VQ)))for gam in Gamma);assert len(PK)==4
   qr=rank(list(K)+list(PK))-2;Dp=span(lin(images,f)for f in range(64)if all(not dot(q,f)for q in PK));inside=beta in Gamma
   assert qr==(2 if inside else 3)and rank(Dp)==qr and Dp<=D
   q=lin(ub,next(z for z in(1,2,3)if not dot(rho,z)));Dq=span(table[q][w]for w in W);assert len(Dq)==4
   if inside:assert Dp==Dq
   local.append(dict(beta=beta,physical_U_mod_x_basis=ub,rho_U_coordinates=rho,even_third_Gamma_plane=list(Gamma),beta_in_Gamma=inside,actual_small_middle_pair_rows8=rows,actual_small_rankone_points=sorted(K&r1),actual_quotient_middle_rank=qr,actual_full_middle_quotient_image=sorted(Dp),physical_first_kernel_q=q,actual_minimal_q_W_V_full_D_plane=sorted(Dq),H2_original_R2_possible_only_if_beta_in_Gamma=inside))
 assert len(local)==147 and sum(r['beta_in_Gamma']for r in local)==63
 fd=get('full_cross_form18');geoms=fd['all7840_full_original_S_c_physical_geometries'];d=get('own_point7_D_remainders_obstruction18');prior=d['all7840_positive_actual_AnnS_AnnD_T_third_rank2_minor_certificates'];geometry=[];gc=Counter();rho_records=[];rc=Counter()
 for gi,(g,r)in enumerate(zip(geoms,prior)):
  ab=g['physical_AnnS_mod_x_basis'];ad=r['physical_middle_AnnD_basis'];tb=g['physical_T_basis'];S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));rows=[sum(dot(table[a][b],t)<<(5*i+j)for i,a in enumerate(ab)for j,b in enumerate(ad))for t in tb]
  assert rows==r['actual_three_third_flattening_rows20'];ar=rank(rows);rec=dict(physical_geometry_index=gi,full_original_S_basis=g['full_original_AH_S_basis'],original_odd_c_W=g['original_c_W_coordinates'],physical_first_AnnS_mod_x_basis=ab,physical_middle_AnnD_basis=ad,physical_third_T_basis=tb,beta=beta,actual_three_third_flattening_rows20=rows,actual_third_rank=ar)
  if ar==3:
   cols=[]
   for j in range(20):
    v=sum((row>>j&1)<<i for i,row in enumerate(rows))
    if rank([sum((row>>k&1)<<i for i,row in enumerate(rows))for k in cols]+[v])>len(cols):cols.append(j)
    if len(cols)==3:break
   square=[[dot(table[ab[c//5]][ad[c%5]],t)for c in cols]for t in tb];assert rank(sum(v<<j for j,v in enumerate(row))for row in square)==3
   rec.update(reason='positive_actual_third_rank3_above_two',positive_third_rank3_first_middle_column_indices=cols,positive_literal_three_by_three_minor=square);gc['rank3_positive_minor_excluded']+=1
  else:
   assert ar==2;Gcode=span(sum((row>>i&1)<<j for j,row in enumerate(rows))for i in range(20));co={sum(dot(v,t)<<j for j,t in enumerate(tb)):v for v in D};Gamma={co[z]for z in Gcode};assert len(Gamma)==4
   rec['forced_original_even_third_Gamma_plane']=sorted(Gamma)
   if beta not in Gamma:
    t=next(t for t in span(tb)if all(not dot(gam,t)for gam in Gamma)and dot(beta,t));assert all(not dot(table[a][b],t)for a,b in product(ab,ad))
    rec.update(reason='positive_beta_outside_forced_actual_Gamma',physical_third_input_t=t,positive_beta_value_one=1,all20_actual_coefficients_at_t_zero=True);gc['rank2_beta_outside_Gamma_excluded']+=1
   elif g['reason']!='retained_complete_original_pair_space_and_kernel_domain':rec['reason']='excluded_by_reviewed_universal_fullcross_domain';gc['rank2_beta_inside_but_prior_domain_excluded']+=1
   else:
    rec['reason']='retained_H2_firstline_physical_geometry';gc['retained_physical_geometry']+=1;ub,images=localcache[beta];v=next(t for t in span(tb)-{0}if all(not dot(gam,t)for gam in Gamma));J=span(table[a][v]for a in ab)
    for rho in(1,2,3):
     q=lin(ub,next(z for z in(1,2,3)if not dot(rho,z)));Dq=span(table[q][w]for w in W);nr=dict(physical_geometry_index=gi,rho_U_coordinates=rho,physical_first_kernel_q=q,full_original_R_B_and_C_plane=sorted(Dq),physical_R_only_third_T0_input=v,actual_full_middle_image=sorted(J))
     if not J<=Dq:
      a=next(a for a in ab if table[a][v]not in Dq);b=next(b for b in range(256)if all(not dot(y,b)for y in Dq)and dot(table[a][v],b));assert dot(table[a][b],v)==1
      nr.update(reason='positive_original_R_middle_image_outside_necessary_Dq',physical_first_input=a,physical_middle_input=b,positive_actual_coefficient_one=1,all_original_R_middle_values_zero=True);rc['positive_middle_image_failure']+=1
     else:nr['reason']='retained_complete_original_R2_necessary_geometry';rc['retained_rank_'+str(rank(J))]+=1
     rho_records.append(nr)
  geometry.append(rec)
 assert len(geometry)==7840 and gc=={'rank3_positive_minor_excluded':6832,'rank2_beta_outside_Gamma_excluded':576,'rank2_beta_inside_but_prior_domain_excluded':144,'retained_physical_geometry':288}
 assert len(rho_records)==864 and rc=={'positive_middle_image_failure':396,'retained_rank_1':270,'retained_rank_2':198}
 transports=get('G_rank7_form18')['all28_actual_simultaneous_transports'];cells=0
 for tr in transports:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==(unit[i][j]>>k&1);cells+=1
 assert cells==14336
 return dict(scope='Complete original B8 support reduction tofivecases and exactH2A1C3R2necessities inpreciseSEM13mu1 otherC8 P3H5active22; notwholeB8negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all1287_original_B8_supports=support,original_B8_H_G_support_census=dict(counts),all2030_remaining_original_support_and_rank_cases=retained,remaining_five_case_census=[dict(h=h,active_A_W_rank=a,active_C_W_rank=c,original_support_count=n)for(h,a,c),n in sorted(casecounts.items())],all147_literal_small_quotient_calibrations=local,all7840_complete_H2_firstline_physical_cases=geometry,H2_firstline_physical_case_census=dict(gc),all864_H2_firstline_rho_U_cases=rho_records,H2_firstline_rho_case_census=dict(rc),H2_R_full_B_and_C_are_same_literal_Dq_plane=True,H2_R_first_values_at_q_both_one=True,H2_R_full_C_N_lifts_forced_zero_only_by_actual_minimal_matrix=True,firstline_H2_K_first_AnnS_rank=3,firstline_H2_K_full_C_rank_range=[4,5],firstline_H3_K_first_AnnS_rank=3,firstline_H3_K_full_C_rank=4,firstline_H4_K_first_AnnS_rank=2,firstline_H4_K_full_C_rank=4,firstline_active_K_third_W_plane_rank=2,all_A1C2_cases_excluded=True,H4_A2C2_excluded_by_generic_K4_nonzero_lines=True,all_unknown_original_lifts_zero_products_repeats_retained=True,no_B7_H_count_assumed_in_generic_D_core=True,actual_transport_coefficients=cells,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='PRECISE_P3H5_TWO_TWO_SELECTED_B8_COMPLETE_SUPPORT_REDUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_B8_supports=1287,remaining_support_rank_cases=2030,H2_firstline_retained_physical_geometries=288,H2_firstline_retained_rho_cases=468,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
