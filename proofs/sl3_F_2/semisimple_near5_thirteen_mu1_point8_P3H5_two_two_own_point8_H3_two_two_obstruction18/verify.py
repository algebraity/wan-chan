"""Complete d=0/1/2 split and full original R3 AnnQ obstruction for B8 H3 A2/C2."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'G_C_line_six_obstruction18':('5ec7c2f2ba697663f5fa3fe84ca37bf36108776333e4f0d06a53e041e415cb16','37c05fc33b1062c77dc96a22808d68ac4d38dc38f977137507d4dc01ed6c40d0'),
 PRE+'own_point7_D_remainders_obstruction18':('0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a','38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60')}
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
def basis(vs):
 out=[];ss={0}
 for v in sorted(vs):
  if v not in ss:out.append(v);ss=span(out)
 return out
def pair(a,c,n):return sum(c<<(n*i)for i in range(4)if a>>i&1)
def certificate(cols,target):
 piv={}
 for k in range(96):
  row=sum((c>>k&1)<<i for i,c in enumerate(cols));rhs=target>>k&1;mask=1<<k
  while row:
   j=row.bit_length()-1
   if j in piv:r,h,m=piv[j];row^=r;rhs^=h;mask^=m
   else:piv[j]=(row,rhs,mask);break
  else:
   if rhs:
    assert dot(mask,target)==1 and all(not dot(mask,c)for c in cols);return mask
 raise AssertionError('The relaxed original full-N family is consistent')
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H3_22_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8H3_22_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rt[z.bit_length()-1])]
 get=lambda n:read(P/(PRE+n)/'data.json');fd=get('full_cross_form18');allg=fd['all7840_full_original_S_c_physical_geometries'];D=span([1,4,128]);N=span([2,8,16,32]);WB=[1,4,64,128];W=span(WB);NB=[2,8,16,32];geometry=[];contexts=[];excluded=[];frames=[];records=[];counts=Counter();r1={pair(a,c,2):(a,c)for a in range(1,16)for c in range(1,4)};packed={}
 def pack(m,c):
  if(m,c)not in packed:packed[m,c]=sum(c<<(6*j)for j in range(16)if m>>j&1)
  return packed[m,c]
 def term(a,b,c,zb):return pack(pair(a,b,4),sum(dot(c,z)<<j for j,z in enumerate(zb)))
 def mt(m,c,zb):return pack(m,sum(dot(c,z)<<j for j,z in enumerate(zb)))
 for gi,g in enumerate(allg):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  counts['all_universal_fullcross_geometries']+=1;ab=g['physical_AnnS_mod_x_basis'];S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));tb0=basis(t for t in span(g['physical_T_basis'])if not dot(beta,t));assert len(tb0)==2
  images=[table[a][t]for a,t in product(ab,tb0)];J=span(images);need=span(images+[beta]);rec=dict(prior_physical_geometry_index=gi,beta=beta,physical_first_AnnS_mod_x_basis=ab,physical_R_only_third_T0_basis=tb0,all_actual_full_middle_images8=images,actual_J_rank=rank(images),actual_J_plus_required_beta_rank=rank(images+[beta]))
  if len(need)>4:
   cols=images+[beta];selected=[]
   for j,v in enumerate(cols):
    if rank([cols[k]for k in selected]+[v])>len(selected):selected.append(j)
    if len(selected)==3:break
   coords=next(js for js in combinations(range(8),3)if rank(sum((cols[i]>>j&1)<<k for k,j in enumerate(js))for i in selected)==3);square=[[cols[i]>>j&1 for j in coords]for i in selected];assert rank(sum(v<<j for j,v in enumerate(row))for row in square)==3
   rec.update(reason='positive_J_plus_required_beta_rank_at_least3_above_original_BR2',positive_actual_or_required_beta_column_indices=selected,positive_full_middle_coordinate_indices=list(coords),positive_literal_three_by_three_minor=square);geometry.append(rec);counts['positive_J_plus_beta_rank3_exclusions']+=1;continue
  assert len(J)==4 and beta in J and len(need)==4;rec['reason']='retained_exact_original_BR_plane_equals_actual_J';geometry.append(rec);ci=len(contexts);rows=[sum((v>>j&1)<<k for k,v in enumerate(images))for j in range(8)];K=span(rows);assert len(K)==4 and rank(K&r1.keys())==1
  Es={tuple(sorted(span(list(K)+[p])))for p in r1.keys()-K};good=sorted([sorted(set(e)&r1.keys())for e in Es if rank(set(e)&r1.keys())==3]);assert len(good)==4
  Q=span(table[a][64]for a in ab);assert len(Q)==4 and Q<=N;zb=basis(z for z in range(256)if all(not dot(q,z)for q in Q));assert len(zb)==6;nq=[];qs=set(Q)
  for n in NB:
   if n not in qs:nq.append(n);qs=span(list(Q)+nq)
  assert len(nq)==2;wg=next(w for w in sorted(W)if dot(beta,w));actual=sum(dot(table[a][w],z)<<(24*i+6*j+k)for i,a in enumerate(ab)for j,w in enumerate(WB)for k,z in enumerate(zb));actualM=sum(dot(table[a][w],wg)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))
  context=dict(physical_context_index=ci,prior_physical_geometry_index=gi,beta=beta,physical_first_AnnS_mod_x_basis=ab,physical_R_only_T0_basis=tb0,actual_original_R_middle_plane=sorted(J),actual_projected_middle_rows8=rows,intrinsic_rankone_points=sorted(K&r1.keys()),all_four_rankone_generated_pair_extensions=[dict(full_pair_space=sorted(span(p)),all_rankone_points=p)for p in good],actual_intrinsic_Q_basis=basis(Q),physical_third_AnnQ_basis=zb,all_common_K_N_mod_Q_generators=nq,physical_beta_one_W_input=wg);contexts.append(context);counts['complete_exact_BR_geometry_contexts']+=1;counts['all_rankone_generated_E3_extensions']+=len(good)
  for ei,ros in enumerate(good):
   for ps in combinations(ros,3):
    if rank(ps)!=3:continue
    counts['complete_original_R3_pair_bases']+=1;co={lin(ps,z):z for z in range(8)};aa,ct=map(list,zip(*(r1[p]for p in ps)));bb=[sum((co[row]>>i&1)<<j for j,row in enumerate(rows))for i in range(3)];assert span(bb)==J
    if any(not any(dot(b,w)for w in WB)for b in bb):
     j=next(j for j,b in enumerate(bb)if not any(dot(b,w)for w in WB));excluded.append(dict(physical_context_index=ci,rankone_extension_index=ei,original_pair_basis=list(ps),full_original_B_R=bb,original_selected_R_slot_with_zero_W_restriction=j,all_four_selected_W_values=[dot(bb[j],w)for w in WB]));counts['positive_original_selected_B_W_zero_exclusions']+=1;continue
    bc=[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in bb];lifts=[[c for c in sorted(D)if sum(dot(c,t)<<j for j,t in enumerate(tb0))==v]for v in ct];assert all(len(v)==2 for v in lifts)
    for cc in product(*lifts):
     fi=len(frames);M=actualM^lin([pair(a,b,4)if dot(c,wg)else 0 for a,b,c in zip(aa,bc,cc)],7);target=actual^lin([term(a,b,c,zb)for a,b,c in zip(aa,bc,cc)],7)^mt(M,beta,zb);cols=[term(a,b,n,zb)for a,b in zip(aa,bc)for n in NB]+[mt(M,n,zb)for n in nq];assert len(cols)==14;mask=certificate(cols,target)
     frames.append(dict(original_R_frame_index=fi,physical_context_index=ci,rankone_extension_index=ei,original_pair_basis=list(ps),original_A_R_AnnS_coordinates=aa,full_original_B_R=bb,original_C_R_D_parts=list(cc),known_original_K_beta_coefficient_matrix16=M,all12_original_R_C_N_bits_free=True,all_original_A_R_full_S_shifts_free=True));records.append(dict(original_R_frame_index=fi,all14_full96_original_R_C_N_and_common_K_N_variable_columns=cols,full96_actual_affine_target=target,positive_nonzero_original_equation_XOR_mask=mask,coefficient_rank=rank(cols),augmented_rank=rank(cols+[target])));assert records[-1]['augmented_rank']==records[-1]['coefficient_rank']+1;counts['positive_complete_original_R3_full_N_inconsistencies']+=1
 assert counts=={'all_universal_fullcross_geometries':1152,'positive_J_plus_beta_rank3_exclusions':1116,'complete_exact_BR_geometry_contexts':36,'all_rankone_generated_E3_extensions':144,'complete_original_R3_pair_bases':288,'positive_original_selected_B_W_zero_exclusions':180,'positive_complete_original_R3_full_N_inconsistencies':864}
 split=[dict(active_original_small_product_rank=0,reason='original_R3_cannot_span_required_pair_fourspace'),dict(active_original_small_product_rank=1,reason='original_R3_quotient_basis_reads_full_BR_in_D_then_generic_positive_D_core'),dict(active_original_small_product_rank=2,gamma_different_beta_reason='literal_actual_quotient_rank3_above_provided_quotient2',gamma_equals_beta_reason='full_BR_rank2_contains_beta_and_complete_original_R3_AnnQ_cover')]
 bg=get('G_rank7_form18');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==(unit[i][j]>>k&1);cells+=1
 assert cells==14336
 return dict(scope='Complete B8H3G5activeW(A,C)22 exclusion byallproductrankbranches andpositivefullR3AnnQcover insidepreciseP3H5active22; no wholeB8/global.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,complete_original_active_product_rank_split=split,all1152_complete_original_middle_plane_geometry_cases=geometry,all36_complete_original_R3_physical_contexts=contexts,all180_positive_original_selected_B_W_zero_cases=excluded,all864_complete_original_R3_frames=frames,all864_positive_original_full_N_inconsistency_certificates=records,complete_obstruction_census=dict(counts),original_K_first_AnnS_span_rank4_from_intrinsic_P2_plus_full_U_restriction=True,original_K_full_C_span_rank3_by_actual_rank2_five_term_Sylvester=True,all_original_R_C_N_parameters=12,all_common_K_N_mod_Q_parameters=2,no_optional_small_P4_or_extra_residual_filter=True,no_historical_B7_Hcount_assumed_in_generic_D_core=True,all_original_first_S_shifts_and_invisible_K_lifts_retained=True,zero_repeated_R_products_excluded_only_by_actual_local_minimal_rank3=True,actual_transport_coefficients=cells,complete_B8_H3_A2C2_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_B8_H3_A2C2_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_full_middle_rank3_geometry_exclusions=1116,complete_original_R3_frames=864,positive_full_N_contradiction_certificates=864,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,complete_B8_H3_A2C2_excluded=True,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
