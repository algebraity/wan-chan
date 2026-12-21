"""Full original higher-other-point first-line obstruction by joint images."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_double_line_obstruction18':('6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358','713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c'),
 'semisimple_near5_thirteen_nonzero_relation_refinements18':('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a'),
 'alternating_three_rank5_F2':('526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52','9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70')}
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
def lin(vs,z):
 v=0
 for i,a in enumerate(vs):
  if z>>i&1:v^=a
 return v
def minor(rows,n):
 ii=[];bs=[]
 for i,r in enumerate(rows):
  if r not in span(bs):ii.append(i);bs.append(r)
  if len(ii)==n:break
 assert len(ii)==n
 cols=[sum(((rows[i]>>j)&1)<<k for k,i in enumerate(ii))for j in range(8)];jj=[];bs=[]
 for j,c in enumerate(cols):
  if c not in span(bs):jj.append(j);bs.append(c)
  if len(jj)==n:break
 assert len(jj)==n
 square=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii];assert len(span(square))==1<<n
 return {'row_indices':ii,'column_indices':jj,'literal_nonzero_minor_rows':square,'minor_size':n}
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('high_firstline_graph',gp);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 spec=importlib.util.spec_from_file_location('high_firstline_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 W=set(A.radical(64));spaces=[]
 for n in(2,3):
  tt=sorted({tuple(sorted(span(vs)))for vs in combinations(sorted(W-{0}),n)if len(span(vs))==1<<n and 64 not in span(vs)})
  assert len(tt)==(28 if n==2 else 8);spaces.extend((n,T)for T in tt)
 maps=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all28_actual_SEM_transports'];actual=[];census=Counter();cells=0
 for tr in maps:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input'];assert lin(fw,64)==x
  assert all(lin(bw,lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  for n,T in spaces:
   tb=[lin(fw,t)for t in basis(T)];rows=[r for t in tb for r in A.rows(t)];J=span(rows);rank=len(basis(J));assert rank>=(6 if n==2 else 7)and all(not dot(r,x)for r in J)
   if n==3:assert rank==7 and J=={z for z in range(256)if not dot(z,x)}
   actual.append({'SEM_center_x':x,'physical_T_dimension':n,'physical_T_basis':tb,'actual_joint_middle_image_basis':basis(J),'actual_joint_image_rank':rank,'positive_full_joint_image_minor':minor(rows,6 if n==2 else 7)})
   census[str(n)+'_'+str(rank)]+=1
 assert len(actual)==1008 and census=={'2_6':168,'2_7':616,'3_7':224}and cells==14336
 assert min(len(basis(A.rows(v)))for v in range(1,256))==4
 support=[]
 for p,h in product(range(1,6),range(1,14)):
  if p+h<9:continue
  if h>5:why='active_first_line_gives_too_many_original_AH_radical_zeros'
  else:
   assert(p,h)in((4,5),(5,4),(5,5));td=p-2;joint=6 if td==2 else 7;lower=joint+1;upper=11-h;assert lower>upper
   why='actual_common_IH_T_joint_image_plus_xodd_BG_exceeds_G9_or_G8_Sylvester_bound'
  rec={'original_P_weight':p,'original_H_weight':h,'other_C_point_weight':p+h,'complete_negative_reason':why}
  if h<=5:rec.update(original_common_IH_T_dimension_lower=p-2,full_BG_rank_upper=11-h,full_BG_rank_lower=(7 if p==4 else 8))
  support.append(rec)
 assert len(support)==40
 return dict(scope='Precise mu1 otherpointC>=9 cannot have active original first radical rank1; arbitrary full lifts retained, point8 separate.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all1008_actual_avoiding_T_joint_images_and_positive_minors=actual,joint_image_census=dict(census),actual_transport_coefficient_checks=cells,
  all40_higher_other_point_original_support_cases=support,direct_original_first_line_common_kernel_without_shared_d_assumption=True,
  original_G_only_double_W_cancellation_uses_full_P_middle_sum=True,full_original_H_first_span_at_most3_derived=True,
  full_BG_radical_restriction_rank4_derived_from_actual_point_floor=True,full_BG_upper_g_minus2_derived_from_ordinary_Alt3_rank5=True,
  complete_precise_mu1_higher_other_point_active_first_line_excluded=True,point8_not_excluded_here=True,
  direct_mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  all_original_full_factors_lifts_repeats_and_projected_zeros_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_MU1_HIGH_OTHER_POINT_ACTIVE_FIRST_LINE_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_avoiding_joint_image_contexts=1008,higher_point_support_cases=40,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
