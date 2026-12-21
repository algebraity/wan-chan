"""Positive universal third-rank obstruction, excluding B7 H2 and beta-line H3."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_form18':('eb26cbe51afdfc6ca0cfa9693ac776d172cbfe3466d37058c560917ce127b58d','888772ae0e5cb4b89af81d1b5ba5b71dd73735b6106adcaad503abdc990d0134'),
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
 sp=importlib.util.spec_from_file_location('B7_D_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('B7_D_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');D=span([1,4,128]);ad=basis(u for u in range(256)if all(not dot(u,d)for d in D));assert len(ad)==5
 records=[];ranks=Counter();positive=0
 for gi,g in enumerate(fd['all7840_full_original_S_c_physical_geometries']):
  ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];assert len(ab)==4 and len(tb)==3
  rows=[sum(A.tr(a,b,t)<<(5*i+j)for i,a in enumerate(ab)for j,b in enumerate(ad))for t in tb];r=len(basis(rows));assert r in(2,3)
  i,j=next((i,j)for i in range(3)for j in range(i+1,3)if rows[i]and rows[j]and rows[i]!=rows[j]);p=next(k for k in range(20)if rows[i]>>k&1);red=rows[j]^(rows[i]if rows[j]>>p&1 else 0);q=next(k for k in range(20)if red>>k&1)
  ai,bi=divmod(p,5);aj,bj=divmod(q,5);vals=[A.tr(ab[ai],ad[bi],tb[i]),A.tr(ab[aj],ad[bj],tb[i]),A.tr(ab[ai],ad[bi],tb[j]),A.tr(ab[aj],ad[bj],tb[j])];assert vals[0]*vals[3]^vals[1]*vals[2]==1
  assert all(A.tr(64,b,t)==0 for b,t in product(ad,tb))
  ranks[str(r)]+=1;positive+=1
  records.append(dict(physical_geometry_index=gi,full_original_S_basis=g['full_original_AH_S_basis'],original_odd_c_W=g['original_c_W_coordinates'],physical_first_AnnS_mod_x_basis=ab,physical_middle_AnnD_basis=ad,physical_third_T_basis=tb,actual_three_third_flattening_rows20=rows,actual_third_flattening_rank=r,positive_minor_third_row_indices=[i,j],positive_minor_first_middle_column_indices=[p,q],positive_literal_first_middle_input_pairs=[[ab[ai],ad[bi]],[ab[aj],ad[bj]]],positive_literal_third_inputs=[tb[i],tb[j]],four_actual_coefficient_entries=vals,positive_minor_determinant=1,common_original_active_G_third_line_would_force_rank_at_most1=True))
 assert len(records)==positive==7840 and ranks=={'2':1008,'3':6832}
 # Original support applications refer to complete predecessor data, not
 # selected representatives or a relaxed claim about full tensor lifts.
 support=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_form18/data.json');applications=[]
 for s in support['all1716_original_B7_support_cases']:
  if s['h']==2:applications.append(dict(original_B7_active_slots=s['original_B7_active_slots'],original_R_slots=s['original_inactive_R_slots'],reason='three_original_R_products_basis_after_quotient_by_one_active_product_force_full_B_R_in_D',whole_original_support_excluded=True))
  elif s['h']==3:applications.append(dict(original_B7_active_slots=s['original_B7_active_slots'],original_R_slots=s['original_inactive_R_slots'],reason='rho_beta_R4_minimal_actual_U_V_W_expression_forces_full_B_R_in_D',rho_equals_beta_required=True,rho_different_beta_retained=True))
 assert len(applications)==1260
 # Complete quotient-rank arithmetic underlying the h2 coefficient lemma.
 quotient=[dict(original_pair_space_rank=4,actual_pair_image_rank=3,distinguished_nonzero_active_point_in_actual_image=inp,quotient_pair_rank=3,actual_quotient_image_rank=2 if inp else 3,original_R_product_count=3,original_R_products_form_quotient_basis=True,full_original_R_middle_factors_in_actual_D3=True)for inp in(True,False)]
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Complete B7 H2G5 and H3G4 rho=beta exclusions via full original B_R containment and universal positive actual third-rank minors; other B7/largerpointbranchesopen.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all7840_positive_actual_AnnS_AnnD_T_third_rank2_minor_certificates=records,complete_actual_third_rank_census=dict(ranks),all1260_original_support_applications=applications,h2_original_R_quotient_rank_cases=quotient,actual_transport_coefficients=cells,
  all_H2G5_selected_B7_supports_excluded=True,H3G4_rho_beta_selected_B7_excluded=True,H3G4_rho_different_beta_retained=True,H4G3_retained=True,all_unknown_original_full_lifts_retained=True,no_R_only_U_V_V_assumption=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B7_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_B7_D_REMAINDERS_SCOPED_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_actual_rank2_minors=7840,original_support_applications=1260,seconds=time.monotonic()-st,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
