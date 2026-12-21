"""Full original C_R rank at most5 using the actual R-only U×U/U×W blocks."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_form18':('5adbf006dc4edebfb206e2ff4c9dd214b9a1c704b86a308a8e9a8e0199a6a38b','20dfd22dd90c65768a846daec2bf240608f962814abcf096b8484585442e571b'),
 'alternating_2x3x3_rankone_extensions_F2':('585abb21b6439ffe52a38c199eec14ca8c68bed9e0c51e6b30deacfb1218189f','df147894e5e78054cb0b611be7507fbfe3ca468cade9cdc4e099b150878123ae')}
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
def pair(a,b):return sum(((a>>i)&1)*((b>>j)&1)<<(3*i+j)for i in range(2)for j in range(3))
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 s=importlib.util.spec_from_file_location('C6_graph',gp);DG=importlib.util.module_from_spec(s);s.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 s=importlib.util.spec_from_file_location('C6_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 W=span([1,4,64,128]);D=span([1,4,128]);small=[];rpall={pair(a,b)for a,b in product(range(1,4),range(1,8))};assert len(rpall)==21
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(u,beta)};assert len(U)==8 and 64 in U
  ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  assert len(ub)==2;wb=[1,4,128]
  rows=[sum(A.tr(u,w,1<<j)<<(3*i+k)for i,u in enumerate(ub)for k,w in enumerate(wb))for j in range(8)];K=span(basis(rows));assert len(K)==8
  rp=sorted(K&rpall);assert len(basis(rp))==2
  fullthird=basis(im(u,w)for u,w in product(U,W));assert span(fullthird)==D
  uuthird=basis(im(u,v)for u,v in product(U,U));assert len(uuthird)==1
  witness=next((u,v,j)for u,v,j in product(sorted(U),sorted(U),range(8))if A.tr(u,v,1<<j))
  assert A.tr(witness[0],witness[1],1<<witness[2])==1
  small.append(dict(physical_beta_W_covector=beta,physical_U_basis=[64]+ub,physical_W_mod_x_basis=wb,actual_U_W_pair_image_basis=basis(rows),all_rankone_points_in_pair_image=rp,rankone_span_dimension=2,actual_full_third_image_basis=fullthird,actual_U_U_full_third_image_basis=uuthird,positive_literal_U_U_coefficient_witness=list(witness),cross_ordinary_rank_lower4=True))
 assert len(small)==7
 linear=[]
 for a,b in product(range(8),repeat=2):
  positive=[z for z in range(8)if dot(a,z)and dot(b,z)]
  if a and b:assert positive
  else:assert not positive
  linear.append(dict(first_linear_form=a,second_linear_form=b,pointwise_product_identically_zero=not positive,one_original_restriction_zero=not(a and b),positive_diagonal_witness=(positive[0]if positive else None)))
 assert sum(r['pointwise_product_identically_zero']for r in linear)==15
 numeric=[]
 for c,p in product(range(3,7),range(4,7)):
  allowed=c+p-6<=3
  if allowed:assert c<=5
  numeric.append(dict(full_original_C_R_rank=c,original_projected_pair_span=p,actual_third_image_rank=3,six_slot_Sylvester_allows=allowed))
 # The pinned preceding exact form already carries all28 transport maps.
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0;physical=[]
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  for case in small:
   u,v,j=case['positive_literal_U_U_coefficient_witness'];tu,tv,tz=lin(fw,u),lin(fw,v),fw[j];assert A.tr(tu,tv,tz)==1
   uthird=span(im(lin(fw,u0),lin(fw,w0))for u0,w0 in product(span(case['physical_U_basis']),W));assert len(uthird)==8
   physical.append(dict(SEM_center=tr['SEM_center'],transported_U_basis=[lin(fw,u0)for u0 in case['physical_U_basis']],transported_W_basis=[lin(fw,w0)for w0 in [1,4,64,128]],positive_actual_U_U_V_witness=[tu,tv,tz],actual_full_third_image_basis=basis(uthird)))
 assert cells==14336 and len(physical)==196
 return dict(scope='Necessary B6 original R6 full third span between3and5 containing actual D3; no B6 exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all7_canonical_actual_U_W_and_U_U_certificates=small,all64_linear_form_product_cases=linear,all12_six_term_rank_tradeoff_cases=numeric,all196_actual_center_U_certificates=physical,actual_transport_coefficients=cells,
  full_original_C_R_rank_lower3=True,full_original_C_R_rank_upper5=True,actual_D3_contained_in_full_original_C_R_span=True,unknown_original_full_C_N_lifts_retained=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B6_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_POINT6_FULL_ORIGINAL_C_R_UPPER5_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_physical_U_cases=196,linear_form_cases=64,seconds=time.monotonic()-st,selected_B6_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
