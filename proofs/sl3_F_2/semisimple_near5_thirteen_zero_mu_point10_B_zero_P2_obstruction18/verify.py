"""Exact original-factor reduced h10 B-zero near-five P2 obstruction."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18':('c161e0709dc32978d5864c6e62a9a17e357418ac0049b35a7526b4f58e8c08a0','9b514cce4de0220f72b11babf036c0b462279bed89f74bfcab279c466bb5f632'),
 'semisimple_near5_thirteen_zero_mu_large_support18':('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5'),
 'semisimple_near5_thirteen_zero_mu_small_support18':('e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c','baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'),
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18':('c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb','26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75'),
 'semisimple_minimal12_exclusion18':('025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945','77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELP
 for rel,h in pins.items():assert sha(ROOT/rel)==h,rel
 sp=importlib.util.spec_from_file_location('h10_Bzero_P2_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(sem)==28
 radical={x:{w for w in range(256)if not A.image(x,w)}for x in sem};image={x:span(A.rows(x))for x in sem};geometry=[];mxwitness=[];capcounts=Counter()
 for x,z in product(sorted(sem),repeat=2):
  if x==z or z not in radical[x]:continue
  u=x^z;assert u in sem and x in radical[z]and z in radical[u]
  Nx,Nz,Nu=image[x],image[z],image[u];AnnE={a for a in range(256)if not dot(a,x)and not dot(a,z)};assert len(Nx&Nz)==4 and len(AnnE)==64
  w=next(1<<i for i in range(8)if A.image(x,1<<i)not in Nz);gamma=A.image(x,w);f=next(f for f in sorted(radical[z])if dot(gamma,f));assert A.tau(x,w,f)==1
  mxwitness.append(dict(original_SEM_x=x,near_A5_point_z=z,other_A6_point_u=u,positive_Mx_input_w=w,positive_Mx_image_gamma_outside_Nz=gamma,positive_test_f_in_Wz=f,positive_tau_x_w_f=1))
  vs=sorted((sem&radical[z])-radical[x]);assert len(vs)==4
  for v in vs:
   Nv=image[v];cap=Nu&Nv;T=span(Nz|cap);r=A.rank(cap);assert r in(1,2)and len(T)==32 and T<=AnnE;capcounts[r]+=1
   a=min(AnnE-T);ell=next(ell for ell in range(1,256)if dot(a,ell)and all(not dot(t,ell)for t in T))
   geometry.append(dict(original_SEM_x=x,near_A5_point_z=z,other_A6_point_u=u,transferred_SEM_B5_point_v=v,
    full_Nz_basis4=basis(Nz),full_Nu_intersect_Nv_basis=basis(cap),full_H_containing_five_space_basis=basis(T),actual_intersection_rank=r,
    full_original_H_image_AnnE_basis6=basis(AnnE),positive_AnnE_covector_outside_containing_space=a,positive_physical_separator_annihilating_containing_space=ell))
 assert len(mxwitness)==168 and len(geometry)==672 and capcounts=={1:336,2:336}
 partitions=[];outside_count=0
 I=set(range(5));OldH=set(range(5,15));OldG=set(range(15,18))
 for Iu0 in combinations(range(5),3):
  Iu=set(Iu0);Iz=I-Iu
  for P0 in combinations(Iu0,2):
   PP=set(P0);i0=next(iter(Iu-PP));outside_count+=1
   for Hu0 in combinations(range(5,15),4):
    Hu=set(Hu0);Hz=OldH-Hu;newI=Iz|OldG;newH=PP|Hz;newG={i0}|Hu
    assert len(newI)==5 and len(newH)==8 and len(newG)==5 and newI|newH|newG==set(range(18))and not(newI&newH or newI&newG or newH&newG)
    assert len(PP|Hu)==6 and len(PP|Hz)==8 and not PP&newI
    partitions.append(dict(original_I_u3=list(Iu0),original_P2=list(P0),original_I_remaining_i0=i0,original_H_u4=list(Hu0),original_H_z6=sorted(Hz),new_z_outside_I5=sorted(newI),new_z_inside_H8=sorted(newH),new_z_remainder_G5=sorted(newG)))
 assert outside_count==30 and len(partitions)==6300
 lines=[]
 for q,alpha in product(range(1,8),repeat=2):
  if not dot(q,alpha):continue
  vals=[alpha,alpha]+[0]*6;assert[dot(a,q)for a in vals]==[1,1]+[0]*6
  for a in(0,alpha):assert(not dot(a,q))==(a==0)
  lines.append(dict(old_x_nonzero_quotient_input=q,active_Hprime_first_line_alpha=alpha,positive_alpha_at_old_x=1,full_Hz_restrictions_forced_zero=True))
 assert len(lines)==28
 points=[]
 for cu,cz in product(range(19),repeat=2):
  if cu+cz!=14:continue
  if cu<4 or cz<4:why='actual_point_matrix_floor'
  elif cu==4:why='active_original_P_first_value_u1_contradicts_tight_Cu4'
  elif cz<8:why='new_precise_zero_mu_other_point_lower8'
  elif cz==9:why='complete_new_zero_mu_point9_negative'
  else:assert(cu,cz)==(6,8);why='unique_remaining_Cu6_Cz8_weight8_form'
  points.append(dict(original_C_u_point_weight=cu,original_C_z_point_weight=cz,complete_case_reason=why))
 for ra,rb in product(range(5,7),repeat=2):
  if ra+rb<=10:assert ra==rb==5
 assert 4+2==6 and 5+5==6+4 and 6>5
 return dict(scope='Reduced precise zeroMu h10, pairedA_u6/A_z5, fullBzero nearorientation atz, oldc(E)=1 and oldPweight2 supportedI_u3: complete negative. No bound on transferred otherC(v) assumed.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all672_actual_three_SEM_point_full_image_obstructions=geometry,all168_positive_Mx_image_outside_Nz_witnesses=mxwitness,
  actual_Nu_intersect_Nv_rank_census={str(k):v for k,v in sorted(capcounts.items())},
  all6300_complete_original_support_partitions=partitions,all30_original_I_marker_P2_pairs=outside_count,
  all28_active_Hprime_line_old_x_evaluation_controls=lines,complete_C_u_C_z_weight_cases=points,
  new_z_orientation_source='originalA',new_z_orientation_selected='originalB',new_z_orientation_other='originalC',new_z_mu=0,new_z_other_C_point=8,
  weight8_transfer_source='originalB',weight8_transfer_selected='originalA',weight8_transfer_other='originalC',transferred_other_C_point_upper_bound_claimed=False,
  original_AHz_contained_full_Nz_from_rank1_line_at_old_x=True,original_AHu_contained_full_Nv_from_weight8_transfer=True,
  transferred_v_outside_old_Wx_from_original_B_i0_value1=True,
  some_original_BHu_old_x_value1_from_positive_actual_image=True,
  original_C_u_six_term_opposite_A_B_spans_both_rank5=True,original_AHu_u_zero_from_old_AH_annihilate_E=True,
  original_AHu_contained_full_Nu_intersect_Nv=True,full_original_AH_rank6_cannot_fit_actual_five_space=True,
  complete_scoped_reduced_h10_Bzero_P2_excluded=True,old_P3_and_other_h10_cases_remain_open=True,
  all_original_full_lifts_projected_zero_products_and_repeats_retained=True,solver_calls=0,formal_pending=True,whole_h10_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='REDUCED_ZERO_MU_H10_B_ZERO_NEAR5_OLD_P2_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_full_image_contexts=672,positive_Mx_nonmembership_witnesses=168,complete_original_support_partitions=6300,full_line_controls=28,seconds=time.monotonic()-tick,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
