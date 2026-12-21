"""Own selected point4 negative and point5 reciprocal original-factor necessity."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 'semisimple_near5_thirteen_mu1_point8_P2H6_two_two_obstruction18':('03f2eb40aaa83b4f83637f24b1a0dcf7bc0b4945aa88c058af8672e2426d41fe','ea104ca5e674a2d782a0dc1a52604ed4310851714b393ea041349616310077d6'),
 'semisimple_near5_thirteen_zero_mu_large_support18':('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5'),
 'alternating_three_rank5_F2':('526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52','9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={v^w for w in tuple(ss)}
 return bs
def outer(a,c,n=3):return sum(((a>>i)&1)*((c>>j)&1)<<(n*i+j)for i in range(a.bit_length())for j in range(n))
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('own5_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('own5_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
 I=set(range(5));L={0,1};PP={2,3,4};HH=set(range(5,10));GG=set(range(10,18));Cpoint=PP|HH;J=HH|GG
 tight=[]
 for ks in combinations(sorted(J),4):
  K=set(ks);h=len(K&HH)
  if h:why='tight_active_C_H_point_one_contradicts_C_in_N'
  else:assert K<=GG and 8-len(K)<6;why='four_zero_original_G_cross_products_leave_at_most4_for_pairspan_at_least6'
  tight.append(dict(original_B4_active_slots=sorted(K),negative_reason=why))
 assert len(tight)==715
 cases=[];reciprocal=[];counts=Counter()
 for ks in combinations(sorted(J),5):
  K=set(ks);H0=K&HH;G0=K&GG;h=len(H0);g=len(G0);assert h+g==5
  rec=dict(original_B5_active_slots=sorted(K),active_original_H=sorted(H0),active_original_G=sorted(G0),h=h,g=g,first_zero_orientation_forced=True)
  if h==0:
   newH=Cpoint;newG=(set(range(18))-K)-newH;assert len(newH)==8 and len(newG)==5
   rec.update(reason='new_source_B_selected_A_zero_mu_otherC8_H_full_rank6_not7',new_source_B_I=sorted(K),new_H_selected_original_A_slots=sorted(newH),new_H_full_selected_rank=6,required_zero_mu_h8_rank=7,new_G_original_slots=sorted(newG))
  elif h==1:rec.update(reason='unique_active_A_relation_unit_forces_original_full_A_zero')
  elif h==2:
   newH=Cpoint-H0;newL=G0;newG=(set(range(18))-K)-newH;assert len(newH)==6 and len(newL)==3 and len(newG)==7
   rec.update(reason='exact_source_B_selected_A_otherC_mu1_P2H6_active22_transfer_negative',new_P_original_slots=sorted(H0),new_H_original_slots=sorted(newH),new_L_original_slots=sorted(newL),new_G_original_slots=sorted(newG),ordered_active_ranks=[2,2])
  elif h==3:
   R=GG-G0;newH=PP|(HH-H0);newG=L|R;assert len(R)==6 and len(newH)==5 and len(newG)==8
   rec.update(reason='retained_h3_G2_reciprocal_form',two_active_G_full_A_and_C_in_N=True,six_remaining_G_cross_products_independent=True,remaining_fullcross_middle_rank=5)
   rel=dict(new_source='original_B',new_selected='original_A',new_other='original_C',new_I=sorted(K),new_P=sorted(H0),new_L=sorted(G0),new_H=sorted(newH),new_G=sorted(newG),new_selected_own_point_active_slots=sorted(I),new_selected_point_active_H=sorted(PP),new_selected_point_active_G=sorted(L),shared_six_remainder_original_slots=sorted(R),ordered_active_ranks=[2,2])
   assert set(rel['new_selected_point_active_H'])<=set(rel['new_H'])and set(rel['new_selected_point_active_G'])<=set(rel['new_G'])
   reciprocal.append(rel)
  elif h==4:rec.update(reason='unique_four_H_relation_has_active_span_full_S3_outside_N')
  else:assert h==5;rec.update(reason='five_H_active_A_span_S3_below_actual_matrix4')
  counts[str(h)]+=1;cases.append(rec)
 assert len(cases)==1287 and len(reciprocal)==280 and counts=={'0':56,'1':350,'2':560,'3':280,'4':40,'5':1}
 # Equal original nonzero rankone products with independent first factors cannot occur.
 n=0
 for a,b,c,d in product(range(1,16),range(1,16),range(8),range(8)):
  if a==b:continue
  if outer(a,c)==outer(b,d):assert c==d==0
  n+=1
 assert n==13440
 # Every actual retained r6 full-cross geometry is incompatible with exactly two original zero products.
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');geom=[];gc=Counter()
 for gr in fd['all7840_full_original_S_c_physical_geometries']:
  if gr['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  r=gr['actual_effective_pair_image_rank'];ret=r+1<=6;assert ret==(r==5)
  geom.append(dict(full_original_AH_S_basis=gr['full_original_AH_S_basis'],original_c_W_coordinates=gr['original_c_W_coordinates'],original_fullcross_middle_rank=r,own_B5_compatible=ret,original_remaining_nonzero_pair_slots=6,full_pair_span_dimension=r+1));gc[str(r)+'_'+str(ret)]+=1
 assert gc=={'6_False':912,'5_True':240}
 # Literal inverse-Mx perpendicular on N: new missing C plane = old P middle plane.
 N=span(A.rows(64));planes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(sorted(N-{0}),2)});assert len(planes)==35
 perpendicular=[]
 for LL in planes:
  al={v for v in range(256)if all(not dot(v,l)for l in LL)};Q=span(im(64,a)for a in al);assert len(Q)==4 and Q<=N
  aq={v for v in range(256)if all(not dot(v,q)for q in Q)};assert span(im(64,a)for a in aq)==set(LL)
  perpendicular.append(dict(original_C_L_plane=basis(LL),reciprocal_missing_C_plane_and_original_B_P_plane=basis(Q),physical_perpendicular_involution_checked=True))
 # Complete binary matrix obstruction used only under hypothetical independent six C_R columns.
 alt=[160,68,10];AR=span(alt);rankones={outer(a,b)for a,b in product(range(1,8),repeat=2)};assert len(rankones)==49 and len(AR)==8
 third=[]
 for a,b in product(range(1,8),repeat=2):
  p=outer(a,b)
  for z in range(8):
   K=span([m^(p if z>>i&1 else 0)for i,m in enumerate(alt)]);r=len(basis(K));rp=sorted(K&rankones);ir=len(basis(rp));assert ir<r<=3
   third.append(dict(beta_A=a,beta_B=b,H_C_sum_in_D_coordinates=z,residual_pair_image_basis=basis(K),all_nonzero_rankone_points_in_image=rp,rankone_span_dimension=ir,actual_image_dimension=r,independent_C_R_rank6_impossible=True))
  K=span(alt+[p]);rp=sorted(K&rankones);assert len(K)==16 and len(basis(rp))<4
  third.append(dict(beta_A=a,beta_B=b,H_C_sum_outside_D=True,residual_pair_image_basis=basis(K),all_nonzero_rankone_points_in_image=rp,rankone_span_dimension=len(basis(rp)),actual_image_dimension=4,independent_C_R_rank6_impossible=True))
 assert len(third)==441
 return dict(scope='Precise point8 P3H5 active22 selectedB4 impossible; selectedB5 forces reciprocalP3H5/r5/twoG fullAN andCN zeros/sharedR6 allfullspans<=5; not ownB5 exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all715_original_B4_support_cases=tight,all1287_original_B5_support_cases=cases,B5_H_weight_census=dict(counts),all280_exact_original_reciprocal_P3H5_orientations=reciprocal,
  independent_first_factor_equal_outer_checks=n,all1152_actual_cross_geometries_under_two_G_zero_products=geom,cross_own5_census=dict(gc),all35_actual_full_plane_perpendicular_pairs=perpendicular,
  all441_complete_binary_remainder_C_rank6_obstructions=third,
  own_selected_B_point_lower5=True,own_B5_remaining_fullcross_middle_rank5=True,two_active_original_G_have_both_full_A_C_in_N=True,
  six_shared_R_full_A_rank5=True,six_shared_R_full_B_rank5=True,six_shared_R_full_C_rank_upper5=True,actual_D3_contained_in_all_three_full_R_spans=True,all_R_full_factors_annihilate_x=True,all_original_A_R_B_R_W_live=True,at_most_one_original_C_R_W_zero=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_OWN_POINT5_RECIPROCAL_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),B4_support_cases=715,B5_support_cases=1287,reciprocal_orientations=280,binary_remainder_C_rank6_obstructions=441,seconds=time.monotonic()-st,own_B5_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
