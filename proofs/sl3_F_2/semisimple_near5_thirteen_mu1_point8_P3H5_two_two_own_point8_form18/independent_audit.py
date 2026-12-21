"""Independent full-original selected-B8 support and physical R2-domain audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'
DATA='76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7'
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def span(vs):
 out={0}
 for v in vs:out|={v^w for w in tuple(out)}
 return out
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def basis(vs):
 out=[]
 for v in sorted(set(vs),reverse=True):
  if rank(out+[v])>len(out):out.append(v)
 return out
def ann(vs):return{z for z in range(256)if all(not dot(v,z)for v in vs)}
def outer(a,c):return xor(c<<(3*i)for i in range(2)if a>>i&1)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')}
 assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
 G,A=load('B8_independent_graph',gp),load('B8_independent_actual',ap)
 image=lru_cache(None)(A.image);tau=lambda a,b,c:dot(image(a,b),c)
 pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 # Scope-relevant predecessor peers are separately authenticated. Their
 # outputs are not imported as code or confused with mathematical premises.
 peers={
 'own_point7_obstruction18':('e7ced6ba95ec6207a3c103517bd69a88798b6ff194bc34cd6c203fd9d1aaa332','0a7cd9fb939c026e00340c4436c6b28cfbcb60f0f3166cf09a96866e6cb21a58'),
 'own_point7_D_remainders_obstruction18':('c799796879856c4cd70dc6575a4502d8877d68b7addab9e04da446a976e572c4','5aa912d388f3784eb800847d22fc5358ef30d271caf40a9d9dcdc2e90a550424'),
 'own_point7_distinct_full_obstruction18':('0efbd6696ba5a8d3fc82313cbdec33e9d083d7bce9e563df11493796b0d0f410','d13867d48844e1443a1d860193228ddba4169631f6f18428bfafd1964f9e2613')}
 for n,(s,h)in peers.items():
  q=P/(PRE+n);r=read(q/'independent_audit.json')
  assert sha(q/'independent_audit.py')==s and sha(q/'independent_audit.json')==h and r['audit_source_sha256']==s
  assert r['subject_source_sha256']==sha(q/'verify.py')and r['subject_data_sha256']==sha(q/'data.json')and r['status'].endswith('PASS')and r['global_rank_claim']is None
 assert read(P/(PRE+'own_point7_obstruction18')/'data.json')['selected_B_point_range']==[8,12]
 support={tuple(r['original_B8_active_slots']):r for r in d['all1287_original_B8_supports']};allslots=set(combinations(range(5,18),8))
 assert set(support)==allslots and len(allslots)==1287
 pairs={(a,c)for a,c in product(range(1,5),repeat=2)if 4+a+4+c<=8+4};assert pairs=={(1,1),(1,2),(1,3),(2,1),(2,2),(3,1)}
 retained=set();counts=Counter();excluded=Counter()
 for slots in allslots:
  r=support[slots];hs=set(slots)&set(range(5,10));ks=set(slots)&set(range(10,18));R=sorted(set(range(10,18))-ks);h,g=len(hs),len(ks);counts[f'h{h}_g{g}']+=1
  assert(r['h'],r['g'])==(h,g)and r['original_active_H_slots']==sorted(hs)and r['original_active_G_slots']==sorted(ks)and r['original_inactive_R_slots']==R
  if h in(1,5):assert r['reason']=='reviewed_original_H_kernel_has_no_point_word_of_this_weight'and not r['complete_positive_active_rank_cases'];continue
  if h==0:
   assert r['reason']=='all_original_G_active_actual_small_first2_third3_force_full6_plus7_above_eight_term_rank4_upper12'and not r['complete_positive_active_rank_cases'];assert 6+7>8+4;continue
  assert h in(2,3,4)and r['reason']=='positive_original_active_W_ranks_sum_at_most_four'
  rs={(z['active_first_W_rank'],z['active_third_W_rank']):z for z in r['complete_positive_active_rank_cases']};assert set(rs)==pairs
  for (a,c),z in rs.items():
   keep=(a,c)in((1,3),(2,2))and not(h==4 and(a,c)==(2,2))
   assert z['excluded']==(not keep)
   if keep:
    assert z['reason']=='retained_necessary_case';retained.add((slots,h,g,a,c,tuple(R)))
   else:
    excluded[h,a,c]+=1
    if c==1:assert z['reason']=='odd_active_H_third_line_forces_at_least_four_zero_G_cross_products'and 8-g<6
    elif(a,c)==(1,2):
     assert z['reason']=={2:'small_active_one_line_plus_original_R2_below_pair_span4',3:'rho_beta_rank4_count_or_rho_different_R3_quotient_full_B_in_D',4:'rho_beta_original_R4_minimal_full_B_in_D'}[h]
    else:assert(h,a,c)==(4,2,2)and z['reason']=='generic_original_K4_nonzero_first_U_and_third_W_lines_obstruction'
 assert dict(counts)==d['original_B8_H_G_support_census']=={'h0_g8':1,'h1_g7':40,'h2_g6':280,'h3_g5':560,'h4_g4':350,'h5_g3':56}
 assert len(retained)==2030 and retained=={(tuple(r['original_B8_active_slots']),r['h'],r['g'],r['active_first_W_rank'],r['active_third_W_rank'],tuple(r['original_R_slots']))for r in d['all2030_remaining_original_support_and_rank_cases']}
 rc=Counter((h,a,c)for slots,h,g,a,c,R in retained);assert rc=={(2,1,3):280,(3,1,3):560,(4,1,3):350,(2,2,2):280,(3,2,2):560}
 assert {(r['h'],r['active_A_W_rank'],r['active_C_W_rank']):r['original_support_count']for r in d['remaining_five_case_census']}==dict(rc)
 W=span((1,4,64,128));N=span((2,8,16,32));D=span((1,4,128));Wbasis=(1,4,64,128);Dnon=D-{0};GammaPlanes={tuple(sorted(span((a,b))))for a,b in combinations(Dnon,2)}
 localkeys=set();ubeta={};incidences=0
 for r in d['all147_literal_small_quotient_calibrations']:
  beta,rho,Gamma=r['beta'],r['rho_U_coordinates'],set(r['even_third_Gamma_plane']);ub=r['physical_U_mod_x_basis'];U={u for u in W if not dot(beta,u)}
  assert beta in Dnon and rho in(1,2,3)and tuple(sorted(Gamma))in GammaPlanes and span([64]+ub)==U and len(ub)==2
  if beta in ubeta:assert ubeta[beta]==ub
  ubeta[beta]=ub;key=(beta,rho,tuple(sorted(Gamma)));assert key not in localkeys;localkeys.add(key)
  ims=[image(u,w)for u,w in product(ub,(1,4,128))];rows=[sum((v>>j&1)<<k for k,v in enumerate(ims))for j in range(8)]
  assert rows==r['actual_small_middle_pair_rows8']and span(ims)==D
  K=span(rows);betac=sum(dot(beta,w)<<j for j,w in enumerate((1,4,128)));rankone={outer(a,c)for a,c in product(range(1,4),range(1,8))}
  assert len(K)==8 and K&rankone=={outer(a,betac)for a in(1,2,3)}==set(r['actual_small_rankone_points'])
  pk=span(outer(rho,sum(dot(gam,w)<<j for j,w in enumerate((1,4,128))))for gam in Gamma)
  qr=rank(list(K)+list(pk))-2;dqout=span(lin(ims,f)for f in range(64)if all(not dot(p,f)for p in pk));inside=beta in Gamma
  assert qr==(2 if inside else 3)==r['actual_quotient_middle_rank']and set(r['actual_full_middle_quotient_image'])==dqout and dqout<=D
  q=lin(ub,next(z for z in(1,2,3)if not dot(rho,z)));Dq=span(image(q,w)for w in Wbasis)
  assert q==r['physical_first_kernel_q']and Dq==set(r['actual_minimal_q_W_V_full_D_plane'])and len(Dq)==4
  assert r['beta_in_Gamma']==r['H2_original_R2_possible_only_if_beta_in_Gamma']==inside
  if inside:assert dqout==Dq;incidences+=1
 assert len(localkeys)==147 and incidences==63
 # Generate every full S3 independently from its N-plane and all N shifts.
 Lplanes={tuple(sorted(span((a,b))))for a,b in combinations(N-{0},2)};assert len(Lplanes)==35
 allS={tuple(sorted(span(list(Lp)+[beta+n])))for Lp,beta,n in product(Lplanes,Dnon,N)};assert len(allS)==980
 allkeys={(S,c)for S,c in product(allS,range(16))if c&4};seen=set();geocount=Counter();retainedgeo={};pos3=0;posbeta=0
 fullcross=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
 gmap={i:g for i,g in enumerate(fullcross)};physical=d['all7840_complete_H2_firstline_physical_cases'];assert len(physical)==7840
 for r in physical:
  gi=r['physical_geometry_index'];g=gmap[gi];S=span(r['full_original_S_basis']);c=r['original_odd_c_W'];key=(tuple(sorted(S)),c);assert key in allkeys and key not in seen;seen.add(key)
  assert S==span(g['full_original_AH_S_basis'])and c==g['original_c_W_coordinates']
  ab=r['physical_first_AnnS_mod_x_basis'];ad=r['physical_middle_AnnD_basis'];tb=r['physical_third_T_basis'];AS=ann(S);AD=ann(D);T={t for t in W if not dot(lin(Wbasis,c),t)}
  assert len(ab)==4 and span(ab+[64])==AS and len(ad)==5 and span(ad)==AD and len(tb)==3 and span(tb)==T and 64 not in T
  beta=next(b for b in Dnon if any((b^n)in S for n in N));assert beta==r['beta']
  rows=[sum(tau(a,b,t)<<(5*i+j)for i,a in enumerate(ab)for j,b in enumerate(ad))for t in tb]
  assert rows==r['actual_three_third_flattening_rows20']
  # Descending complete physical annihilator bases give an independent
  # flattening with a different first and middle coordinate system.
  ownab,ownad=basis(AS),basis(AD);codes={sum(tau(a,b,t)<<j for j,t in enumerate(tb))for a,b in product(ownab,ownad)}
  ar=rank(codes);assert ar==rank(rows)==r['actual_third_rank']
  if ar==3:
   cols=r['positive_third_rank3_first_middle_column_indices'];square=[[tau(ab[j//5],ad[j%5],t)for j in cols]for t in tb]
   assert square==r['positive_literal_three_by_three_minor']and rank(sum(v<<j for j,v in enumerate(row))for row in square)==3
   assert r['reason']=='positive_actual_third_rank3_above_two';geocount['rank3_positive_minor_excluded']+=1;pos3+=1
  else:
   assert ar==2;Gcode=span(codes);Gamma={gam for gam in D if sum(dot(gam,t)<<j for j,t in enumerate(tb))in Gcode};assert len(Gamma)==4 and Gamma==set(r['forced_original_even_third_Gamma_plane'])
   if beta not in Gamma:
    t=r['physical_third_input_t'];assert t in T and dot(beta,t)==1 and all(not dot(gam,t)for gam in Gamma)and all(tau(a,b,t)==0 for a,b in product(ownab,ownad))
    assert r['reason']=='positive_beta_outside_forced_actual_Gamma';geocount['rank2_beta_outside_Gamma_excluded']+=1;posbeta+=1
   elif g['reason']!='retained_complete_original_pair_space_and_kernel_domain':
    assert r['reason']=='excluded_by_reviewed_universal_fullcross_domain';geocount['rank2_beta_inside_but_prior_domain_excluded']+=1
   else:
    assert r['reason']=='retained_H2_firstline_physical_geometry';geocount['retained_physical_geometry']+=1;retainedgeo[gi]=(beta,AS,T,Gamma)
 assert seen==allkeys and dict(geocount)==d['H2_firstline_physical_case_census']=={'rank3_positive_minor_excluded':6832,'rank2_beta_outside_Gamma_excluded':576,'rank2_beta_inside_but_prior_domain_excluded':144,'retained_physical_geometry':288}
 rhokeys=set();rhocount=Counter();newbasisqkeys=set()
 for r in d['all864_H2_firstline_rho_U_cases']:
  gi,rho=r['physical_geometry_index'],r['rho_U_coordinates'];assert gi in retainedgeo and rho in(1,2,3)and(gi,rho)not in rhokeys;rhokeys.add((gi,rho))
  beta,AS,T,Gamma=retainedgeo[gi];ub=ubeta[beta];q=lin(ub,next(z for z in(1,2,3)if not dot(rho,z)));assert q==r['physical_first_kernel_q'];newbasisqkeys.add((gi,min(q,q^64)))
  Dq=span(image(q,w)for w in Wbasis);assert Dq==set(r['full_original_R_B_and_C_plane'])and len(Dq)==4
  t=r['physical_R_only_third_T0_input'];T0={z for z in T if all(not dot(gam,z)for gam in Gamma)};assert T0=={0,t}and t
  J=span(image(a,t)for a in basis(AS));assert J==set(r['actual_full_middle_image'])
  if J<=Dq:
   assert r['reason']=='retained_complete_original_R2_necessary_geometry';rhocount['retained_rank_'+str(rank(J))]+=1
  else:
   a,b=r['physical_first_input'],r['physical_middle_input'];assert a in AS and b in ann(Dq)and tau(a,b,t)==1
   assert r['reason']=='positive_original_R_middle_image_outside_necessary_Dq';rhocount['positive_middle_image_failure']+=1
 assert len(rhokeys)==len(newbasisqkeys)==864 and dict(rhocount)==d['H2_firstline_rho_case_census']=={'positive_middle_image_failure':396,'retained_rank_1':270,'retained_rank_2':198}
 cells=0
 for tr in read(P/(PRE+'G_rank7_form18')/'data.json')['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert tau(fw[i],fw[j],fw[k])==tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==d['actual_transport_coefficients']==14336
 assert d['H2_R_full_B_and_C_are_same_literal_Dq_plane']and d['H2_R_first_values_at_q_both_one']and d['H2_R_full_C_N_lifts_forced_zero_only_by_actual_minimal_matrix']
 assert(d['firstline_H2_K_first_AnnS_rank'],d['firstline_H2_K_full_C_rank_range'],d['firstline_H3_K_first_AnnS_rank'],d['firstline_H3_K_full_C_rank'],d['firstline_H4_K_first_AnnS_rank'],d['firstline_H4_K_full_C_rank'])==(3,[4,5],3,4,2,4)
 assert d['firstline_active_K_third_W_plane_rank']==2 and d['all_A1C2_cases_excluded']and d['H4_A2C2_excluded_by_generic_K4_nonzero_lines']and d['no_B7_H_count_assumed_in_generic_D_core']
 assert not d['selected_B8_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None and not d['production_admitted']and d['formal_pending']
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_SELECTED_B8_SUPPORT_AND_R2_NECESSARY_DOMAIN_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),original_B8_supports=1287,retained_original_support_rank_records=2030,remaining_support_rank_types=5,literal_beta_rho_Gamma_quotient_cases=147,beta_in_Gamma_quotient_rank2_cases=63,independently_generated_full_original_S_spaces=980,complete_physical_S_c_cases=7840,positive_actual_third_rank3_minors=pos3,positive_beta_incidence_separators=posbeta,prior_domain_exclusions=144,retained_H2_firstline_geometries=288,all_rho_and_physical_q_cases=864,positive_full_middle_image_separators=396,retained_H2_R2_cases=468,retained_rank1_cases=270,retained_rank2_cases=198,actual_transport_coefficients=cells,separate_original_full_B_R_then_C_R_minimality_bridge_checked=True,no_selected_B7_count_assumed_in_generic_leaves=True,all_zero_products_repeats_and_unresolved_full_lifts_retained=True,subject_verifier_not_imported=True,primary_bytes_preserved=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
