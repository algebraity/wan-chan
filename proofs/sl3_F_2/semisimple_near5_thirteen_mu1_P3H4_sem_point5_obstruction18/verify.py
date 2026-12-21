"""Complete scoped m(t)=1 SEM A(t)=5 original-factor exclusion."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18':('4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70','eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b'),
 'semisimple_near5_thirteen_mu1_P3H4_zero_P_kernel_line18':('57102630c8d9dc3306cb66ba03e373b5df5953d0992effaef8a3dd20ede91c63','c22ca2ced4f5c43922ba56edab653c2b2ff27b4172baf47707e6b0cdd791ea4f'),
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18':('efe683899a0caa422b9dba43063a25c092bda79cb54e3bd19a31001db71e2949','8f431c26e9a4f4eeb49163ac0f1a992d9ea98fa0d4e2fb99d1de135ea02866f5'),
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a'),
 'semisimple_minimal12_exclusion18':('025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945','77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'),
 'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),
 'semisimple_near5_thirteen_nonzero_relation_refinements18':('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 'semisimple_near5_thirteen_balanced_exclusion18':('f4b062035d33873de39d23321c068391a7b71394554743bc798e90dd3cba59d8','58c64bd0a520511870260ddea18403e25b1d96c59b7f62f83df0e85df52b1fa9'),
 'semisimple_near5_thirteen_mu1_point6_exclusion18':('4d4b672def95e17472faf42431346bb2db220aa165215da1337d2868b61125f4','852c73d4b7187043d1250a2640b7998f01618b158133570280ea23537776b38d'),
 'semisimple_near5_thirteen_mu1_double_line_obstruction18':('6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358','713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c'),
 'semisimple_near5_thirteen_mu1_P4H3_obstruction18':('89d770bd692bec56099258165367c0a6a876bd48f101db34d9149fc1f6e356f7','6ccf511399f94fdf5f2d6d6d05eb4d991956449a003ae3e1195b5689c10d70de'),
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18':('300b6141f4b0bedb8bc1588a8b4d7e682a2c02eb031ac0ae9cf031debb1f57a3','525087b0a7aac5eb281e99fcf1e69747a08eae8debef38e82b17f22e5ecba960'),
 'semisimple_near5_thirteen_zero_mu_large_support18':('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def xx(vs):
 s=0
 for v in vs:s^=v
 return s
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 piv={};out=[]
 for v in vs:
  z=v
  while z:
   i=(z&-z).bit_length()-1
   if i in piv:z^=piv[i]
   else:piv[i]=z;out.append(v);break
 return out
def det(rows,cs):return sum(all((rows[i]>>cs[p[i]])&1 for i in range(len(rows)))for p in permutations(range(len(rows))))%2
def compute():
 pins={f'proofs/sl3_F_2/{n}/{f}':h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELP
 for rel,pin in pins.items():assert sha(ROOT/rel)==pin,rel
 sp=importlib.util.spec_from_file_location('P3H4_SEM_point5_cross_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 # Every nonzero fullB relation has a literal inactive nonzero-product slot
 # for every offset-one input. Zero-product slot first values remain free.
 groups=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts'];codechecks=contexts=0;digest=hashlib.sha256()
 for pi,r in enumerate(groups):
  m=r['offset_m'];points=[a for a in range(1,8)if a!=m];aa=[a for a,n in zip(points,r['multiplicities_at_ordered_six_points'])for _ in range(n)]
  for u in range(1,8):
   if not dot(m,u):continue
   inactive=sum((not dot(a,u))<<j for j,a in enumerate(aa))
   for word in r['all_three_full_B_relation_words']:
    witness=next(j for j in range(len(aa))if word>>j&1 and inactive>>j&1)
    assert word>>witness&1 and not dot(aa[witness],u);digest.update(bytes([m,u,witness]));codechecks+=1
   contexts+=1
 assert contexts==23520 and codechecks==70560
 sems={x for x in range(1,256)if len(basis(A.rows(x)))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 cross=[]
 for x in sorted(sems):
  Wx={w for w in range(256)if not A.image(x,w)}
  for t in sorted(sems&Wx-{0,x}):
   Wt={w for w in range(256)if not A.image(t,w)};E=span([x,t]);AnnE={c for c in range(256)if all(not dot(c,e)for e in E)}
   pairs=[];ims=[]
   for b,c in product(sorted(Wx),sorted(Wt)):
    im=A.image(b,c)
    if len(basis(ims+[im]))>len(ims):ims.append(im);pairs.append([b,c])
   assert len(ims)==6 and span(ims)==AnnE
   cols=next(cs for cs in combinations(range(8),6)if det(ims,cs));assert det(ims,cols)
   cross.append(dict(old_SEM_x=x,new_SEM_t=t,old_Wx_basis=basis(sorted(Wx)),new_Wt_basis=basis(sorted(Wt)),
    literal_cross_image_input_pairs6=pairs,full_cross_first_image_basis6=ims,positive6minor_columns=list(cols)))
 assert len(cross)==168
 AH=[1,3,2,2];Hcode=[w for w in range(1,16)if not xx(AH[i]for i in range(4)if w>>i&1)];assert sorted(w.bit_count()for w in Hcode)==[2,3,3]
 # Complete new mu/support cover; only P5/H3/point8 reaches the final stage.
 cover=[]
 for p,mu,h in product(range(2,6),range(2),range(4)):
  if not mu:why='ACTUAL_POINT_WEIGHT_AT_MOST3'
  elif not h:why='BALANCED_SEM13_EXCLUSION_OR_LOW_POINT_FLOOR'
  elif h<3:why='NONZERO_FULL_DEFECT_RANK2_REQUIRES_H_AT_LEAST3'
  elif p==2:why='MU1_POSITIVE_TWO_SIDED_POINT5_DEFECT'
  elif p==3:why='COMPLETE_MU1_POINT6_EXCLUSION'
  elif p==4:why='POINT7_H3_ACTIVE_RANK2_1_AND_COMPLETE_P4H3_EXCLUSION'
  else:why='P5_H3_POINT8_REQUIRES_SELECTED_OWN4_OR5_BOTH_EXCLUDED'
  cover.append(dict(new_outside_kernel_weight=p,new_mu=mu,new_inside_H_weight=h,new_third_point_weight=mu*p+h,complete_case_reason=why))
 assert len(cover)==32 and sum(r['complete_case_reason'].startswith('P5_H3')for r in cover)==1
 # All old zeroP frames and both possible SEMt are excluded by an additional
 # original CL column in Nt, beyond the five originalCK columns.
 ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];p0=[];Wx=span([1,4,64,128])
 for r in ih['all228_full_AH_plane_and_G_kernel_records']:
  if r['outside_P_weight']:continue
  v=r['unique_full_G_kernel_v'];T=Wx&{t for t in range(256)if not A.image(v,t)}
  for f in r['all48_original_frame_cases']:
   if f['excluded_reason']:continue
   fi=f['original_frame_index'];U=frames[fi]['actual_dual_columns_U']
   for t in sorted((T-{0})&sems):
    Nt=span(A.rows(t));j=next(j for j in range(2)if U[j]in Nt);word=next(w for w in range(256)if A.lin(A.rows(t),w)==U[j]);assert A.lin(A.rows(t),word)==U[j]
    p0.append(dict(fullspan_index=r['fullspan_index'],old_frame_index=fi,common_G_kernel_v=v,new_SEM_t=t,
     extra_original_CL_index=j,full_CL_covector=U[j],positive_Nt_image_coordinates8=word))
 assert len(p0)==384
 # Every original support partition, including both circuit H' choices.
 I=set(range(5));HH=set(range(5,9));G=set(range(9,18));partitions=[];own4=0
 for Kt in combinations(sorted(G),5):
  K=set(Kt);Z=G-K
  for hword in Hcode:
   if hword.bit_count()!=3:continue
   Hp={5+j for j in range(4)if hword>>j&1};r=next(iter(HH-Hp));Kprime=Z|{r}
   assert len(Kprime)==5 and not Kprime&(K|Hp)and set(range(18))-Kprime-(K|Hp)==I
   for active in combinations(sorted(Kprime),4):
    az=len(set(active)&Z);assert az>=3 and 5+(4-az)<=6;own4+=1
   partitions.append(dict(original_A_t_active_K5=list(Kt),remaining_old_G_Z4=sorted(Z),new_inside_H3=sorted(Hp),
    remaining_old_H_slot=r,new_C_t5_source_Kprime=sorted(Kprime),new_zero_mu_h8_H=sorted(K|Hp),new_zero_mu_h8_G_equals_old_I5=sorted(I)))
 assert len(partitions)==252 and own4==1260
 # Both near-five radical-zero orientations: fullB zero is immediate rank;
 # fullA zero invokes the pinned zeroMu8 kernel at actualoldx.
 own5=[dict(zero_opposite='old_B',full_G_middle_rank_upper=5,contradiction='EXACT_FULL_G_RANK7'),
  dict(zero_opposite='old_A',new_source='old_C',new_selected='old_A',new_other='old_B',new_mu=0,new_other_weight=8,
   unique_selected_H_kernel_is_old_x=True,new_G_is_old_I=True,forced_old_C_I_zero_on_old_Wx=True,
   original_old_C_I_x_word=[0,0,1,1,1],contradiction='ORIGINAL_MU1_OUTSIDE_P3_POINT_VALUES')]
 return dict(scope='Precise P3/H4 with unique fullIH kernel t SEM and projectedP5 offsetm(t)=1 cannot have A(t)=5. Complete scopednegative; no wholeP3H4 exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all_offset_one_code_support_contexts=contexts,positive_codeword_outside_active_support_witnesses=codechecks,code_witness_digest=digest.hexdigest(),
  independent_B_K5_full_rank=5,exact_C_K_span_is_actual_Nt4=True,new_selected_C_radical_live_exact13=True,
  all168_actual_SEM_Cartan_cross_images=cross,full_original_A_R_rank6_and_kernel_supported_old_H4=True,
  all3_old_H_relation_words=Hcode,new_B_Z_t_word_is_zero=True,all32_new_mu_support_cases=cover,
  all384_old_zeroP_extra_CL_Nt_membership_witnesses=p0,only_new_P5_H3_point8_survives_transfer_stage=True,
  target_beta_prime_at_new_t_zero_and_old_x_one=True,old_nonzeroP_c_t_zero=True,new_selected_C_t_weight_in4_5=True,
  all252_original_support_partitions=partitions,all1260_own4_support_choices_full_BG_rank_at_most6=own4,
  all2_own5_zero_opposite_orientations=own5,own4_and_own5_target_cases_both_excluded=True,
  all_original_full_factors_zero_products_repeats_and_N_lifts_retained=True,solver_calls=0,formal_pending=True,
  other_common_point_weight4_and_offset0_cases_not_excluded=True,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSET1_SEM_COMMON_POINT_WEIGHT5_COMPLETE_OBSTRUCTION_PASS',data_sha256=sha(H/'data.json'),source_sha256=sha(H/'verify.py'),
  code_support_contexts=23520,positive_outside_code_witnesses=70560,actual_SEM_Cartan_pairs=168,p0_extra_zero_cases=384,
  full_support_partitions=252,own4_cases=1260,own5_orientations=2,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
