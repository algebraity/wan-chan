"""Necessary original H3/G-middle7 form in point8 P3/H5 active-(2,2)."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),
 'semisimple_near5_thirteen_nonzero_relation_refinements18':('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 'semisimple_near5_thirteen_mu1_active_first_rank2_18':('115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963','1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42'),
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def ann(S):return {v for v in range(256)if all(not dot(v,s)for s in S)}
def lin(bs,z):
 v=0
 for i,b in enumerate(bs):
  if z>>i&1:v^=b
 return v
def quotient(v,S):return min(v^s for s in S)
def minor(rows,n,width=8):
 ii=[];bs=[]
 for i,r in enumerate(rows):
  if r not in span(bs):ii.append(i);bs.append(r)
  if len(ii)==n:break
 assert len(ii)==n
 cols=[sum(((rows[i]>>j)&1)<<k for k,i in enumerate(ii))for j in range(width)];jj=[];bs=[]
 for j,c in enumerate(cols):
  if c not in span(bs):jj.append(j);bs.append(c)
  if len(jj)==n:break
 assert len(jj)==n
 sq=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii];assert len(span(sq))==1<<n
 return dict(row_indices=ii,column_indices=jj,positive_minor_rows=sq,minor_size=n)
def digest(x):return hashlib.sha256(json.dumps(x,separators=(',',':'),sort_keys=True).encode()).hexdigest()
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('p3h5_22_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('p3h5_22_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
 W=set(A.radical(64));N=span(A.rows(64));D=span([1,4,128]);annx=ann([64]);ad=ann(D)
 assert len(W)==16 and len(N)==16 and ad&W=={0,64}
 # Literal cross tensor: ordinary rank>=4 although each flattening has rank<=3.
 crosses=[];wb=[1,4,64,128];cb=[1,4,128]
 for beta in range(1,16):
  if dot(beta,4):continue
  U={lin(wb,w)for w in range(16)if not dot(beta,w)};assert len(U)==8 and 64 in U
  ub=[];spn={0,64}
  for u in sorted(U):
   if u not in spn:ub.append(u);spn=span([64]+ub)
  assert len(ub)==2 and spn==U
  rows=[sum(A.tr(a,1<<j,c)<<(3*i+k)for i,a in enumerate(ub)for k,c in enumerate(cb))for j in range(8)]
  R=span(rows);assert len(R)==8
  points=sorted({sum(((a>>i)&1)*((c>>k)&1)<<(3*i+k)for i in range(2)for k in range(3))for a in range(1,4)for c in range(1,8)})
  assert len(points)==21;rp=sorted(set(points)&R);assert len(rp)==3 and len(span(rp))==4
  mids=span(im(a,c)for a in ub for c in cb);assert mids==D
  crosses.append(dict(original_H_beta_W_coordinates=beta,physical_U_basis=[64]+ub,effective_U_mod_x_basis=ub,effective_W_mod_x_basis=cb,actual_middle_pair_image_basis=basis(R),all_nonzero_rankone_points_in_actual_image=rp,rankone_point_span_dimension=2,actual_middle_image_basis=basis(mids),ordinary_rank_lower4=True))
 assert len(crosses)==7
 # All full AH3 spaces with exact AH intersection N = original C_L plane.
 Llist=sorted({tuple(sorted(span([a,b])))for a,b in combinations(sorted(N-{0}),2)});assert len(Llist)==35
 Klist=sorted({tuple(sorted(span([a,b])))for a,b in combinations(sorted(ad-{0}),2)if 64 not in span([a,b])});assert len(Klist)==140
 vv=sorted(ad-{0,64});vdata={v:dict(k=im(v,64),Q=span(im(v,w)for w in W))for v in vv}
 assert len(vv)==30 and all(d['Q']<=N for d in vdata.values())
 spaces=[];cover=Counter();witness_census=Counter();rank0=[];casekeys=[];Lrecords=[]
 for LL in Llist:
  L=set(LL);ss=sorted({tuple(sorted(span(list(L)+[u])))for u in annx-N});assert len(ss)==28
  for SS in ss:
   S=set(SS);assert len(S)==8 and S&N==L and len(basis(ann(S)))==5
   spaces.append(dict(original_C_L_plane_basis=basis(L),full_original_AH_S_basis=basis(S),literal_AnnS_basis=basis(ann(S))))
  vrecords={};good={}
  for v,vd in vdata.items():
   qspace=span(list(L)+[vd['k']]);k=quotient(vd['k'],L)
   rec=dict(v=v,actual_Mx_v=vd['k'],actual_Mv_W_image_basis=basis(vd['Q']),quotient_k_mod_L=k)
   if not vd['Q']<=qspace:
    w=next(w for w in sorted(W)if im(v,w)not in qspace);u=next(u for u in sorted(ann(qspace))if A.tr(u,v,w))
    assert all(not dot(u,q)for q in qspace)and A.tr(u,v,w)==1
    rec.update(reason='original_common_C_P_W_quotient_image_fail',positive_full_coefficient=[u,v,w,1])
   else:rec.update(reason='passes_original_P_W_necessary_equation');good[v]=rec
   vrecords[v]=rec;witness_census[rec['reason']]+=1
  li=len(Lrecords);Lrecords.append(dict(original_C_L_plane_basis=basis(L),all30_actual_v_necessary_equations=[vrecords[v]for v in vv]))
  for KK in Klist:
   nz=sorted(set(KK)-{0});ks=span(quotient(im(v,64),L)for v in nz);kr=len(basis(ks))
   if kr>=2:kind='shared_original_c_plus_d_forbids_rank2_k_map';w=None
   elif any(v not in good for v in nz):w=next(v for v in nz if v not in good);kind=vrecords[w]['reason']
   else:
    assert kr==0
    jr=[r for v in basis(KK)for r in A.rows(v)];assert len(basis(jr))>=6
    kind='zero_P_on_K_actual_joint_first_image_exceeds_AL2_plus_AH3'
    rank0.append(dict(L_index=li,physical_K_basis=basis(KK),actual_joint_first_image_basis=basis(span(jr)),positive_rank6_minor=minor(jr,6),original_first_image_upper=5));w=None
   cover[kind]+=1;casekeys.append([li,list(KK),kind,w])
 assert len(spaces)==980 and len(Lrecords)==35 and sum(cover.values())==4900 and len(rank0)==8
 assert cover=={'shared_original_c_plus_d_forbids_rank2_k_map':2240,'original_common_C_P_W_quotient_image_fail':2652,'zero_P_on_K_actual_joint_first_image_exceeds_AL2_plus_AH3':8}
 # Quadratic evaluation detects the same original c+d, retaining zero and nonzero forms.
 quad=[]
 for k,l in product(range(1,32),range(32)):
  vals=[dot(k,w)*dot(k^l,w)for w in range(32)]
  assert (not any(vals))==(k==l)
  if k!=l:quad.append([k,l,next(w for w,x in enumerate(vals)if x)])
 assert len(quad)==961
 # Authenticate all simultaneous physical transports, not independent mode normalization.
 transports=[];cells=0
 for t in read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all28_actual_SEM_transports']:
  fw,bw=t['full_input_forward_images8'],t['full_input_inverse_images8'];x=t['SEM_input'];assert lin(fw,64)==x
  assert all(lin(bw,lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  transports.append(dict(SEM_center=x,full_input_forward_images8=fw,full_input_inverse_images8=bw,all980_S_and140_K_domains_transport_bijectively=True,all7_actual_cross_cases_transport=True))
 assert len(transports)==28 and cells==14336
 assert min(len(basis(A.rows(v)))for v in range(1,256))==4
 return dict(scope='Necessary full AH rank3, AH radical line, full BG rank7 and projected U-by-W G pair span4 in precise point8 P3H5 active(2,2); not an exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  canonical_SEM_center=64,canonical_W_basis=wb,canonical_N_basis=basis(N),canonical_cross_middle_D_basis=basis(D),
  full_original_AH_contains_exact_original_C_L_plane=True,full_original_AH_rank=3,original_AH_radical_restriction_rank=1,original_AH_beta_at_x=0,
  full_shared_AP_CP_U_d_c_formulas_derived_from_actual_two_slices=True,missing_original_A_L_lifts_retained=True,
  all7_actual_cross_ordinary_rank4_positive_classifications=crosses,full_original_BG_rank_upper7=True,original_BG_radical_restriction_rank4_derived=True,
  all140_physical_K_bases=[basis(K)for K in Klist],all980_physical_AH_S_spaces=spaces,all35_original_C_L_planes_and1050_actual_v_witnesses=Lrecords,
  complete4900_L_K_case_census=dict(cover),complete4900_L_K_cover_digest=digest(casekeys),actual_v_witness_census=dict(witness_census),
  all8_remaining_zero_P_actual_joint_first_image_positive_rank6_cases=rank0,all28_AH_lifts_per_L_retained_in_each_case=True,all961_formal_quadratic_nonzero_witnesses=quad,
  all28_actual_simultaneous_transports=transports,actual_transport_coefficient_checks=cells,
  full_original_BG_rank7_necessary=True,original_projected_U_by_W_G_pair_span_exact4=True,projected_zero_and_repeated_products_retained=True,
  direct_mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  complete_P3H5_two_two_exclusion=False,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_FULL_BG_RANK7_NECESSARY_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),full_AH_spaces=980,full_K_planes=140,full_L_K_cases=4900,actual_v_witnesses=1050,remaining_positive_joint6_contexts=8,seconds=time.monotonic()-st,exclusion=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
