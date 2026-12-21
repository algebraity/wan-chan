"""Complete positive original R2/full-third obstruction for B8 H2 A1/C3."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e','6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 v=0
 for i,b in enumerate(bs):
  if z>>i&1:v^=b
 return v
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def span(vs):
 ss={0}
 for v in vs:
  if v not in ss:ss|={v^w for w in tuple(ss)}
 return ss
def outer(a,c):return(c if a&1 else 0)^((c<<3)if a&2 else 0)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H2_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8H2_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rt[z.bit_length()-1])]
 fd=read(P/(PRE+'own_point8_form18')/'data.json');assert fd['firstline_H2_K_first_AnnS_rank']==3 and fd['firstline_H2_K_full_C_rank_range']==[4,5]
 geoms=fd['all7840_complete_H2_firstline_physical_cases'];rs=[r for r in fd['all864_H2_firstline_rho_U_cases']if r['reason']=='retained_complete_original_R2_necessary_geometry'];assert len(rs)==468
 WB=[1,4,64,128];VQ=[1,4,128];W=span(WB);ranks={q:rank([table[q][1<<j]for j in range(8)])for q in W-{0}};bybeta={r['beta']:r['physical_U_mod_x_basis']for r in fd['all147_literal_small_quotient_calibrations']};r1={outer(a,c)for a in(1,2,3)for c in range(1,8)}
 geomcases=[];contexts=[];basisrecords=[];badpairs=[];badres=[];firstfamilies=[];positive=[];counts=Counter()
 for r in rs:
  gi=r['physical_geometry_index'];g=geoms[gi];q=r['physical_first_kernel_q'];rho=r['rho_U_coordinates'];Dq=set(r['full_original_R_B_and_C_plane']);Gamma=g['forced_original_even_third_Gamma_plane'];v=r['physical_R_only_third_T0_input'];ub=bybeta[g['beta']];tb=g['physical_third_T_basis'];counts['initial_retained_geometry_rho_cases']+=1
  if all(not dot(gam,q)for gam in Gamma):
   assert v in(q,q^64)and all(not dot(c,v)for c in Dq);a=next(a for a in g['physical_first_AnnS_mod_x_basis']if table[a][v]);b=next(1<<j for j in range(8)if table[a][v]>>j&1);assert dot(table[a][b],v)==1
   geomcases.append(dict(physical_geometry_index=gi,rho_U_coordinates=rho,reason='positive_actual_coefficient_while_all_original_R_C_T0_values_zero',physical_first_input=a,physical_middle_input=b,physical_third_T0_input=v,positive_actual_coefficient_one=1,full_necessary_R_C_plane=sorted(Dq),all_necessary_R_C_values_zero=True));counts['positive_zero_R_third_geometry_contradictions']+=1;continue
  rank_sum=ranks[q]+ranks[q^64]
  if rank_sum>8:
   assert rank_sum//2-2>2;geomcases.append(dict(physical_geometry_index=gi,rho_U_coordinates=rho,reason='positive_universal_paired_A_required_weight_above_two',physical_first_kernel_q=q,actual_rank_q=ranks[q],actual_rank_q_plus_x=ranks[q^64],forced_original_G_A_weight_two=2,necessary_paired_first_weight_lower=rank_sum//2-2));counts['positive_paired_A_geometry_contradictions']+=1;continue
  assert rank_sum==8;ef=[];ss=span([64]+ub)
  for e in g['physical_first_AnnS_mod_x_basis']:
   if e not in ss:ef.append(e);ss=span([64]+ub+ef)
  assert len(ef)==2;ab=ub+ef;qco=next(z for z in(1,2,3)if lin(ub,z)==q);assert not dot(rho,qco)
  smallimgs=[table[u][w]for u,w in product(ub,VQ)];smallrows=[sum((z>>j&1)<<k for k,z in enumerate(smallimgs))for j in range(8)];smallK=span(smallrows);Es=sorted({tuple(sorted(span(list(smallK)+[p])))for p in r1-smallK if rank(span(list(smallK)+[p])&r1)==4});assert len(Es)==3
  cGamma={sum(dot(gam,w)<<j for j,w in enumerate(VQ))for gam in Gamma};PK=span(outer(rho,c)for c in cGamma);assert len(PK)==4
  ci=len(contexts);context=dict(physical_context_index=ci,prior_physical_geometry_index=gi,beta=g['beta'],rho_U_coordinates=rho,physical_first_kernel_q=q,physical_U_mod_x_basis=ub,physical_first_completing_E_basis=ef,physical_first_AnnS_mod_x_basis=ab,physical_T_basis=tb,physical_R_only_T0_input=v,full_original_R_B_and_C_plane=sorted(Dq),forced_original_even_K_Gamma_plane=Gamma,all_three_permitted_small_pair_fourspaces=[list(e)for e in Es]);contexts.append(context);geomcases.append(dict(physical_geometry_index=gi,rho_U_coordinates=rho,reason='retained_complete_original_R2_profile_context',physical_context_index=ci));counts['complete_refined_geometry_rho_contexts']+=1
  assert rank([table[q][w]for w in WB])==2 and span(table[q][w]for w in WB)==Dq
  for bb in combinations(sorted(Dq-{0}),2):
   cs=[cc for cc in permutations(sorted(Dq-{0}),2)if all(table[q][w]==lin(cc,sum(dot(b,w)<<j for j,b in enumerate(bb)))for w in WB)];assert len(cs)==1;cc=cs[0]
   assert all(not dot(c,q)for c in cc)and rank(bb)==rank(cc)==2;bi=len(basisrecords);basisrecords.append(dict(full_basis_pair_index=bi,physical_context_index=ci,full_original_R_B=list(bb),full_original_R_C=list(cc),both_original_R_A_values_at_q_one=True));counts['complete_full_R_B_C_basis_pairs']+=1
   for au in product([a for a in(1,2,3)if dot(a,qco)],repeat=2):
    counts['complete_original_R_U_profiles']+=1;rp=[outer(a,sum(dot(c,w)<<j for j,w in enumerate(VQ)))for a,c in zip(au,cc)]
    if not any(all(p in E for p in rp)for E in Es):
     witnesses=[]
     for E in Es:
      j=next(j for j,p in enumerate(rp)if p not in E);psi=next(f for f in range(1,64)if all(not dot(f,e)for e in E)and dot(f,rp[j]));witnesses.append(dict(original_R_slot=j,original_R_product=rp[j],permitted_small_pair_fourspace=list(E),positive_separating_functional6=psi))
     badpairs.append(dict(physical_context_index=ci,full_basis_pair_index=bi,original_R_A_U_coordinates=list(au),all_three_positive_pair_space_separators=witnesses));counts['positive_small_pair_space_profile_exclusions']+=1;continue
    residual=[row^lin(rp,sum((b>>j&1)<<i for i,b in enumerate(bb)))for j,row in enumerate(smallrows)]
    if any(row not in PK for row in residual):
     j=next(j for j,row in enumerate(residual)if row not in PK);row=residual[j];psi=next(f for f in range(1,64)if all(not dot(f,p)for p in PK)and dot(f,row));badres.append(dict(physical_context_index=ci,full_basis_pair_index=bi,original_R_A_U_coordinates=list(au),physical_full_middle_coordinate=j,actual_R_subtracted_small_row6=row,necessary_common_first_Gamma_plane=sorted(PK),positive_separating_functional6=psi));counts['positive_small_common_first_Gamma_exclusions']+=1;continue
    tcols=[b if dot(c,v)else 0 for b,c in zip(bb,cc)];solutions={}
    for z in range(4):solutions.setdefault(lin(tcols,z),[]).append(z)
    targets=[table[e][v]for e in ef];assert all(t in solutions for t in targets);counts['complete_original_T0_first_lift_families']+=1;familyid=len(firstfamilies);firstfamilies.append(dict(first_lift_family_index=familyid,physical_context_index=ci,full_basis_pair_index=bi,original_R_A_U_coordinates=list(au),original_full_middle_T0_columns=tcols,actual_full_middle_targets=targets,all_original_e0_first_words=solutions[targets[0]],all_original_e1_first_words=solutions[targets[1]],all_original_A_R_full_S_shifts_free=True))
    for e0,e1 in product(*(solutions[t]for t in targets)):
     aa=[a|((e0>>j&1)<<2)|((e1>>j&1)<<3)for j,a in enumerate(au)];columns=[table[a][w]^lin(cc,sum(((aa[j]>>i&1)*dot(bb[j],w))<<j for j in range(2)))for i,a in enumerate(ab)for w in WB];assert rank(columns)==6
     chosen=[]
     for k,col in enumerate(columns):
      if rank([columns[j]for j in chosen]+[col])>len(chosen):chosen.append(k)
      if len(chosen)==6:break
     coords=next(js for js in combinations(range(8),6)if rank(sum((columns[i]>>j&1)<<k for k,j in enumerate(js))for i in chosen)==6);square=[[columns[i]>>j&1 for j in coords]for i in chosen];assert rank(sum(bit<<j for j,bit in enumerate(row))for row in square)==6
     positive.append(dict(original_R_first_control_index=len(positive),physical_context_index=ci,full_basis_pair_index=bi,first_lift_family_index=familyid,original_R_A_AnnS_coordinates=aa,actual_R_subtracted_full_third_columns16=columns,positive_physical_first_middle_pair_indices=chosen,positive_full_third_coordinate_indices=list(coords),positive_literal_six_by_six_minor=square,positive_determinant_one=True,necessary_original_K_full_third_span_upper5=5,positive_actual_full_third_image_lower6=6,all_original_R_full_S_first_shifts_free=True));counts['positive_complete_original_K_full_third_rank6_contradictions']+=1
 assert counts=={'initial_retained_geometry_rho_cases':468,'positive_zero_R_third_geometry_contradictions':288,'positive_paired_A_geometry_contradictions':108,'complete_refined_geometry_rho_contexts':72,'complete_full_R_B_C_basis_pairs':216,'complete_original_R_U_profiles':864,'positive_small_pair_space_profile_exclusions':144,'positive_small_common_first_Gamma_exclusions':360,'complete_original_T0_first_lift_families':360,'positive_complete_original_K_full_third_rank6_contradictions':1224}
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==(unit[i][j]>>k&1);cells+=1
 assert cells==14336
 return dict(scope='Complete B8H2G6activeW(A,C)13 original-factor exclusion insidepreciseP3H5active22; notwholeB8/branch/global.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all468_complete_original_geometry_rho_cases=geomcases,all72_complete_original_R2_contexts=contexts,all216_complete_original_R_B_C_basis_pairs=basisrecords,all144_positive_original_small_pair_space_exclusions=badpairs,all360_positive_original_common_first_Gamma_exclusions=badres,all360_complete_original_T0_first_lift_families=firstfamilies,all1224_positive_original_K_full_third_rank6_minors=positive,complete_obstruction_census=dict(counts),no_old_cross_rank_search_filter_used=True,no_K_basis_or_invisible_original_lift_filter=True,no_R_only_U_V_V_assumption=True,full_original_R_B_and_C_fixed_only_by_proved_actual_two_term_matrix=True,all_original_R_first_S_shifts_and_K_lifts_retained=True,actual_transport_coefficients=cells,complete_B8_H2_A1C3_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_B8_H2_A1C3_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_geometry_rho_cases=468,positive_actual_zero_vs_one_cases=288,positive_paired_A_cases=108,complete_original_R_first_controls=1224,positive_actual_full_third_rank6_minors=1224,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,complete_B8_H2_A1C3_excluded=True,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
