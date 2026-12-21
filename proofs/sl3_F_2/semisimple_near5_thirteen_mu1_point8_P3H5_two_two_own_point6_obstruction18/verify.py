"""Full original R6 quotient-cross obstruction, with positive 96-coordinate dual certificates."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_R_lifts18':('cd6870ab0782930490d9761e2650b008754194de721d8bf0016315e61ceb260d','a0d645276b42d91889c6cdf528c2d7a27e1b3ab74cef138f50ea91da603a98e2'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_form18':('5adbf006dc4edebfb206e2ff4c9dd214b9a1c704b86a308a8e9a8e0199a6a38b','20dfd22dd90c65768a846daec2bf240608f962814abcf096b8484585442e571b'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point5_obstruction18':('4b83aa5799933f5d594c6ced259d527cfb5c1540dd6ec3cb101a76f07b03d8c5','51bbfe5a42e807236a4ebfa23a8119273639a0f694e1a234813f717b267ba077')}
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
def coords(bs):return{lin(bs,z):z for z in range(1<<len(bs))}
def contradiction(cols,target):
 piv={}
 for k in range(96):
  row=sum(((c>>k)&1)<<i for i,c in enumerate(cols));rhs=target>>k&1;mask=1<<k
  while row:
   j=row.bit_length()-1
   if j in piv:r,h,m=piv[j];row^=r;rhs^=h;mask^=m
   else:piv[j]=(row,rhs,mask);break
  else:
   if rhs:
    assert mask and dot(mask,target)==1 and all(dot(mask,c)==0 for c in cols)
    return mask
 raise AssertionError('A purported universally inconsistent original system is consistent')
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('K2_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('K2_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 rd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_R_lifts18/data.json');fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');gs=[g for g in fd['all7840_full_original_S_c_physical_geometries']if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'and g['actual_effective_pair_image_rank']==5];assert len(gs)==240
 wb=[1,4,64,128];records=[];counts=Counter();certcells=0
 def tensor(aa,bb,cc,ab,tb):return sum((sum(dot(a,u)*dot(b,v)*dot(c,t)for a,b,c in zip(aa,bb,cc))&1)<<(24*i+6*j+k)for i,u in enumerate(ab)for j,v in enumerate(wb)for k,t in enumerate(tb))
 for ri,frame in enumerate(rd['all972_complete_original_R_full_lift_families']):
  g=gs[frame['old_geometry_index']];ab=g['physical_AnnS_mod_x_basis'];aa=frame['full_reconstructed_original_A_R'];bb=frame['full_reconstructed_original_B_R'];ds=frame['unique_original_C_D_parts']
  L=span(g['original_C_L_plane_basis']);anL=[u for u in range(256)if all(not dot(l,u)for l in L)];Q=span(im(64,u)for u in anL);assert len(Q)==4
  assert span(im(64,u)for u in span([64]+ab))==Q
  aq={u for u in range(256)if all(not dot(q,u)for q in Q)};tb=basis(sorted(aq));assert len(tb)==6 and span(wb)<=aq
  actual=sum(A.tr(u,v,t)<<(24*i+6*j+k)for i,u in enumerate(ab)for j,v in enumerate(wb)for k,t in enumerate(tb));baseR=tensor(aa,bb,ds,ab,tb)
  gens=[[z>>(8*i)&255 for i in range(6)]for z in frame['complete_full_C_family_generators48']];colsR=[tensor(aa,bb,cc,ab,tb)for cc in gens];assert len(colsR)in(4,8)
  target=actual^baseR;cert=contradiction(colsR,target);assert dot(cert,target)==1 and all(not dot(cert,c)for c in colsR)
  counts['systems']+=1;counts['inconsistent']+=1;counts['variables_'+str(len(colsR))]+=1;counts['coefficient_rank_'+str(len(basis(colsR)))]+=1;certcells+=len(colsR)+1
  records.append(dict(original_R_frame_index=ri,full_original_exceptional_third_image_Q_basis=basis(sorted(Q)),physical_AnnS_mod_x_basis=ab,physical_middle_W_basis=wb,physical_third_AnnQ_basis=tb,actual_full96_tensor_coefficients=actual,full_original_R_D_part_tensor=baseR,all_full96_original_C_N_variable_columns=colsR,original_total_parameter_count=len(colsR),actual_full96_affine_target=target,positive_nonzero_coefficient_equation_XOR_mask=cert,positive_original_equation_indices=[j for j in range(96)if cert>>j&1],all_variable_columns_have_zero_certificate_pairing=True,actual_target_has_certificate_pairing_one=True))
 assert counts['systems']==counts['inconsistent']==972 and counts['variables_8']==900 and counts['variables_4']==72 and len(records)==972
 assert certcells==8460
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Complete selected Bpoint6 obstruction in preciseSEM13mu1point8P3H5active22 through exact full original R6 quotient cross; B>=7 with predecessors, no whole branch/globalclaim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  complete_linear_system_census=dict(counts),all972_positive_full_original_coefficient_inconsistency_certificates=records,direct_positive_certificate_pairing_checks=certcells,actual_transport_coefficients=cells,
  original_K_third_support_Q_eliminated_only_by_actual_AnnQ_restriction=True,all_full_original_C_N_lifts_retained=True,invisible_full_original_A_K_S_and_B_K_N_lifts_unrestricted=True,selected_B6_excluded=True,selected_B_point_lower7_with_predecessors=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_SELECTED_POINT6_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_original_equation_inconsistency_certificates=972,seconds=time.monotonic()-st,selected_B_point_lower7_with_predecessors=True,whole_P3H5_branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
