"""Necessary actual image-plane constraints for a regular full G kernel."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PINNED={'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
        'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def load_actual():
 f=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(f)==ACT
 sp=importlib.util.spec_from_file_location('P4H3_actual_kernel',f);a=importlib.util.module_from_spec(sp);sp.loader.exec_module(a);return a

def compute():
 A=load_actual();deps={str((P/'sem12_three_FLAG4_obstruction18/independent_audit.py').relative_to(ROOT)):ACT}
 for rel,pin in PINNED.items():assert sha(P/rel)==pin;deps[str((P/rel).relative_to(ROOT))]=pin
 old=json.loads((P/'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json').read_text())
 X=64;WB=[1,4,64,128];W=A.span(WB);N=A.span(A.rows(X));D=A.span([1,4,128])
 def image(v,w):return sum(A.tr(v,w,1<<i)<<i for i in range(8))
 assert D==A.span([image(w,z)for w in WB for z in WB])and len(D)==8
 perp={v for v in range(256)if all(not A.dot(d,v)for d in D)}
 candidates=sorted(perp-W);assert len(candidates)==30 and perp==A.span([2,8,16,32,X])
 records=[];types=Counter();regular={}
 for v in candidates:
  r=A.rank(A.rows(v));inter=sorted(A.radical(v)&W)
  typ='REG'if r==6 else'FLAG'if not any(A.mul(A.mat(v),A.mat(v)))else'SEM';types[typ]+=1
  rec={'input':v,'actual_rank':r,'type':typ,'radical_intersection_W':inter}
  if r==6:
   assert len(inter)==2 and inter[1]!=X
   assert A.rank([image(v,w)for w in WB])==3
   tests=[]
   for alpha in sorted(D-{0}):
    H=sorted(w for w in W if not A.dot(alpha,w));im=sorted({image(v,w)for w in H})
    assert len(H)==8 and X in H and len(im)in(4,8)
    tests.append({'alpha_section':alpha,'kernel_H_points':H,'actual_image_points':im,'image_rank':A.rank(im)})
   rec['all7_actual_H_images']=tests;regular[v]=rec
  records.append(rec)
 assert types=={'FLAG':6,'SEM':6,'REG':18}
 frames=old['all840_unordered_P4_outside_B_frames'];assert len(frames)==840
 outcomes=[];hist=Counter();affine_truths=0
 for fi,f in enumerate(frames):
  B=f['outside_B_columns_i0_P1_P2_P3_P4'];U=f['actual_dual_columns_u0_u1_u2_u3']
  assert A.rank(B[:4])==4 and xor(B[1:])==0 and A.rank(B[1:])==3
  v0=next(v for v in N if all(A.dot(v,b)for b in B[:4]))
  pair=[v0,v0^X];assert all(all(A.dot(v,b)for b in B)for v in pair)
  # These are all30 candidate inputs where ALL five outside factors act.
  assert {v for v in candidates if all(A.dot(v,b)for b in B)}==set(pair)
  assert A.rank(A.rows(pair[0]))==A.rank(A.rows(pair[1]))
  row={'outside_frame_index':fi,'all_I_active_candidate_pair':pair,'candidate_rank':A.rank(A.rows(v0))}
  if row['candidate_rank']!=6:
   row['regular_kernel_status']='NO_REGULAR_KERNEL_ALL_I_PAIR_IS_RANK4';hist['rank4_pair']+=1
  else:
   target=A.span([U[0],image(X,v0)]);assert len(target)==4
   possibilities=[]
   for alpha in sorted(D-{0}):
    H={w for w in W if not A.dot(alpha,w)};im={image(v0,w)for w in H}
    if im!=target:continue
    assert {image(v0^X,w)for w in H}==target
    truths=[]
    for w in sorted(H):
     coeff=next(z for z in range(4)if A.lin([U[0],xor(U[1:])],z)==image(v0,w))
     truths.append({'H_input':w,'A_I0_value':coeff&1,'A_P4_value':coeff>>1})
    # Each constrained covector retains all32 full lifts: H has dimension3.
    first={a for a in range(256)if all(A.dot(a,t['H_input'])==t['A_I0_value']for t in truths)}
    second={a for a in range(256)if all(A.dot(a,t['H_input'])==t['A_P4_value']for t in truths)}
    assert len(first)==len(second)==32 and all(A.dot(a,X)for a in first|second)
    assert A.rank([sum(t['A_I0_value']<<j for j,t in enumerate(truths)),sum(t['A_P4_value']<<j for j,t in enumerate(truths))])==2
    affine_truths+=len(truths)
    possibilities.append({'alpha_section':alpha,'actual_common_image_plane':sorted(target),
                          'forced_two_covector_restrictions':truths,'full_lifts_each':32})
   assert len(possibilities)<=1
   row['all_allowed_alpha_cases']=possibilities
   row['regular_kernel_status']='UNIQUE_ALPHA_NECESSARY_ONLY'if possibilities else'NO_ACTUAL_IMAGE_PLANE_MATCH'
   hist['unique_alpha'if possibilities else'no_alpha']+=1
  outcomes.append(row)
 assert hist=={'rank4_pair':336,'no_alpha':288,'unique_alpha':216}and affine_truths==1728
 # All 32 possible outside evaluations obey the circuit parity. At rank6
 # at least4 I columns are necessary, leaving only P4 or allI support.
 masks=[m for m in range(32)if (m>>1).bit_count()%2==0]
 high=[m for m in masks if m.bit_count()>=4];assert high==[30,31]
 maps=old['all28_actual_SEM_transports'];sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(maps)==28 and {r['SEM_input']for r in maps}==sems
 for r in maps:
  fw,iv=r['full_input_forward_images8'],r['full_input_inverse_images8'];assert A.lin(fw,X)==r['SEM_input']
  assert A.rank(fw)==A.rank(iv)==8 and all(A.lin(iv,A.lin(fw,v))==A.lin(fw,A.lin(iv,v))==v for v in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)
 return {'scope':'Necessary regular full-B_G-kernel constraints in the precise mu1 point7 P4/H3 full form; no completion exclusion.',
         'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,
         'canonical_x':X,'canonical_W_basis':WB,'actual_partial_output_D_basis':[1,4,128],
         'all30_D_perp_outside_W_candidates':records,'candidate_type_census':dict(types),
         'complete_outside_evaluation_masks':masks,'rank6_possible_outside_support_masks':high,
         'all840_frame_kernel_cases':outcomes,'frame_case_census':dict(hist),
         'all28_actual_SEM_transports':maps,'actual_transport_coefficients':14336,
         'forced_restriction_truth_entries':affine_truths,'all_full_lifts_of_each_restriction':32,
         'regular_kernel_pairs_only_in_216_frames':True,'regular_kernel_alpha_unique_if_present':True,
         'no_BG_span_rank_or_nonregular_kernel_exclusion':True,'all_G_full_factors_remain_unfixed':True,
         'uses_global_optimality_after_precise_form_hypotheses':False,'physical_coordinate_GL_normalization':False,
         'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}

def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');args=p.parse_args();d=compute()
 if args.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'P4H3_REGULAR_FULL_G_KERNEL_NECESSARY_IMAGE_CONSTRAINT_PASS','data_sha256':sha(HERE/'data.json'),
      'source_sha256':sha(HERE/'verify.py'),'frame_case_census':d['frame_case_census'],'actual_candidates':30,
      'regular_candidates':18,'all_full_lifts_retained':True,'formal_pending':True,'global_rank_claim':None,
      'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
