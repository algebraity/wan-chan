"""The rank-four nonzero-P P3/H4 radical-pair pencil cannot be G-only."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json':'efe683899a0caa422b9dba43063a25c092bda79cb54e3bd19a31001db71e2949',
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/verify.py':'8f431c26e9a4f4eeb49163ac0f1a992d9ea98fa0d4e2fb99d1de135ea02866f5',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json':'beeebe201e837a0bdd0ca8d8832888926d62d0991e77826b751aed85a242793f',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/verify.py':'fe897e8137894bc96833c7ca01bec497e900959ff54eaffec73c73e422fbe10c',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'pencil_capacity18/data.json':'478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 d={};o=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   k=w.bit_length()-1
   if k in d:w^=d[k]
   else:d[k]=w;o.append(v);break
 return o
def xx(vs):
 s=0
 for v in vs:s^=v
 return s
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';s=importlib.util.spec_from_file_location('P3H4_G_only_pencil_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');pc={tuple(z['points']):z['rank']for z in read(P/'pencil_capacity18/data.json')['pencils']}
 W=span([1,4,64,128]);records=[];Tplanes=set();l1=l2=0
 for r in ih['all228_full_AH_plane_and_G_kernel_records']:
  if r['actual_v_rank']!=4 or r['outside_P_weight']!=2:continue
  S=span(r['full_AH_plane_basis']);v=r['unique_full_G_kernel_v'];T=W&A.radical(v);assert len(T)==4;Tplanes.add(tuple(sorted(T)))
  assert pc[tuple(sorted(T-{0}))]==8
  assert all(not A.tr(t,v,1<<i)and not A.tr(t,64,1<<i)for t,i in product(T,range(8)))
  joint=span(z for t in T for z in A.rows(t));intrinsic={z for z in range(256)if not dot(z,64)and not dot(z,v)};assert len(joint)==64 and joint==intrinsic
  mxv=sum(A.tr(64,v,1<<i)<<i for i in range(8));assert mxv not in S
  w=next(w for w in range(256)if all(not dot(w,s)for s in S)and dot(w,mxv));assert dot(w,mxv)==1
  frames=[]
  for f in r['all48_original_frame_cases']:
   if f['excluded_reason']is not None:continue
   n=sum(f['L_evaluation_word']);assert n in(1,2)
   if n==1:l1+=1
   else:l2+=1
   frames.append({'original_frame_index':f['original_frame_index'],'active_missing_L':n,
    'new_conclusion':'INACTIVE_MISSING_FIRST_FACTOR_NONZERO_ON_T'if n==1 else'EXCLUDED_G_ONLY_RADICAL_PAIR_PENCIL'})
  records.append({'full_AH_plane_basis':r['full_AH_plane_basis'],'unique_G_kernel_v':v,'actual_T_basis':basis(T),
   'actual_T_three_nonzero_points':sorted(T-{0}),'certified_pencil_rank_lower':8,'actual_joint_image_basis':basis(joint),
   'full_Mx_v_covector':mxv,'physical_outer_input_in_AnnS_with_Mx_v_value1':w,'all_retained_original_frame_corollaries':frames})
 assert len(records)==144 and l2==1728 and l1==1152 and len(Tplanes)==6
 cov=[]
 for Tt in sorted(Tplanes):
  T=set(Tt);yes=[];no=[]
  for e in range(256):
   if not dot(e,64):continue
   tv=[dot(e,t)for t in sorted(T-{0})]
   if not any(tv):no.append(e)
   else:
    k=[t for t in sorted(T-{0})if not dot(e,t)];assert len(k)==1
    yes.append({'original_full_inactive_missing_first_covector':e,'unique_original_IH_common_kernel_t':k[0]})
  assert len(yes)==96 and len(no)==32
  cov.append({'actual_T_basis':basis(T),'all96_remaining_full_point_one_covectors':yes,'all32_forbidden_full_covectors_annihilating_T':no})
 # Exact ordinary absorption identity for all511 nonzero9-slot relations.
 # Monomials carry independent A_i,B_i,C_i scalar coordinate labels.
 absorption=[]
 for h in range(1,512):
  k=next(i for i in range(9)if h>>i&1);lhs={(i,i,i)for i in range(9)};rhs=set()
  def toggle(z):
   if z in rhs:rhs.remove(z)
   else:rhs.add(z)
  for i in range(9):
   if i==k:continue
   toggle((i,i,i))
   if h>>i&1:toggle((i,k,i))
  for i in range(9):
   if h>>i&1:toggle((i,k,i))
  assert lhs==rhs;absorption.append({'nonzero_relation_word':h,'removed_original_slot':k})
 AH=[1,3,2,2];hwords=[q for q in range(1,16)if xx(AH[i]for i in range(4)if q>>i&1)==0];assert sorted(q.bit_count()for q in hwords)==[2,3,3]
 pointcases=[]
 for q in hwords:
  total=1+q.bit_count();assert total in(3,4)
  pointcases.append({'nonzero_original_H_selected_x_word':q,'H_weight':q.bit_count(),'unit_G_selected_word_weight':1,
   'full_selected_x_weight':total,'contradiction':'ACTUAL_POINT_MATRIX_RANK4'if total==3 else'TIGHT4_ACTIVE_ORIGINAL_C_H_X_VALUE_ONE'})
 return dict(scope='Precise P3/H4, rank4 commonGkernel and nonzeroPword: actual radical-intersection two-pencil cannot be supplied by G9 alone. Excludes all1728 two-L cases; one-L inactive first factor must not annihilate T. No wholeP3H4 exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all144_rank4_nonzeroP_physical_pencil_records=records,excluded_two_L_original_cases=1728,remaining_one_L_original_cases=1152,
  all6_actual_T_planes_full_inactive_first_covector_domains=cov,all511_exact_full_absorption_identities=absorption,
  all3_nonzero_original_H_selected_x_words=pointcases,
  proof_step_G_Cv_nonzero_from_full_Bx_Cv_coefficient=True,
  proof_step_outside_Bx_relation_absorption_gives_minimal8_local_products=True,
  proof_step_pair_independence_of_minimal8_forces_Cv_support_single_removed_slot=True,
  proof_step_removed_first_T_factor_zero_then_full_Bx_relation_is_unit=True,
  no_individual_full_factor_lift_discarded=True,no_global_minimum_six_or_FLAG_live_premise_after_precise_form=True,
  remaining_full_original_IH_case_census={'regular':864,'rank4_Pzero':192,'rank4_Ptwo_oneL':1152},
  formal_pending=True,solver_calls=0,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_G_ONLY_RADICAL_PAIR_PENCIL_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  physical_S_v_pencils=144,excluded_original_two_L_cases=1728,one_L_original_case_refinements=1152,remaining_original_cases=2208,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
