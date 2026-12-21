"""Complete original offset-one frontier after the common-point exclusions."""
from pathlib import Path
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18':('c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe','6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_one_tight4_obstruction18':('aa711d5a52a904e0f93e34ebad861bf2ffd6c28c8159ec40978f48100c942387','e80f43fe325a1ce084e6f0a84ce8c27b783785efed25d6c6e082865704858826'),
 'semisimple_near5_thirteen_mu1_P3H4_sem_point5_obstruction18':('0796aec4dea7c488c341f7f0eab932472c15530851b1333a9d9096c54aa5e09c','4577771ac48c4bc70c5265acd6a81c57571652b374a4766f550e1c2f6231eedb'),
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18':('efe683899a0caa422b9dba43063a25c092bda79cb54e3bd19a31001db71e2949','8f431c26e9a4f4eeb49163ac0f1a992d9ea98fa0d4e2fb99d1de135ea02866f5'),
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 out={0}
 for v in vs:out|={v^w for w in tuple(out)}
 return out
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELP
 for rel,pin in pins.items():assert sha(ROOT/rel)==pin,rel
 spec=importlib.util.spec_from_file_location('offset1_frontier_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json')
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
 W=span([1,4,64,128]);records=[];count=Counter();vframes=set()
 for r in ih['all228_full_AH_plane_and_G_kernel_records']:
  if r['outside_P_weight']:continue
  v=r['unique_full_G_kernel_v'];T={t for t in W if t and not A.image(v,t)}
  assert len(T)==3
  for fr in r['all48_original_frame_cases']:
   if fr['excluded_reason']:continue
   fi=fr['original_frame_index'];vframes.add((v,fi));frame=frames[fi]
   U=frame['actual_dual_columns_U'];B=frame['outside_B_columns_two_missing_then_P3']
   for t in sorted(T):
    Nt=span(A.rows(t));assert A.rank(A.rows(t))==4
    kind='SEM'if A.mm(A.M[t],A.M[t])==A.M[t]else'FLAG'
    bi=[i for i,b in enumerate(B)if b in Nt];cl=[j for j,c in enumerate(U[:2])if c in Nt]
    assert len(bi)==1 and bi[0]in[2,3,4]
    assert len(cl)==(1 if kind=='SEM'else 0)
    bword=next(w for w in range(256)if A.lin(A.rows(t),w)==B[bi[0]])
    cword=None if not cl else next(w for w in range(256)if A.lin(A.rows(t),w)==U[cl[0]])
    records.append(dict(common_G_kernel_v=v,original_frame_index=fi,actual_common_IH_point_t=t,t_type=kind,
     unique_original_B_I_zero_on_Wt_index=bi[0],full_B_I_column=B[bi[0]],positive_Nt_B_image_coordinates=bword,
     original_C_L_zero_on_Wt_indices=cl,full_C_L_column=None if not cl else U[cl[0]],positive_Nt_C_image_coordinates=cword,
     all_other_original_B_I_columns_outside_Nt=[i for i in range(5)if i not in bi],
     all_other_original_C_L_columns_outside_Nt=[j for j in range(2)if j not in cl]))
    count[kind]+=1
 assert len(vframes)==192 and len(records)==576 and count=={'FLAG':192,'SEM':384}
 assert 4+1>18-14 and 4+1==18-13
 return dict(scope='Complete necessary preciseP3H4 frontier: offset0 unchanged; offset1 only original zeroP kernel, SEMt, A(t)=4,c(t)=d(t)=1. BothB/C exact13live with distinct known extra outside zeros. Not a wholebranch exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all576_zero_P_original_frame_commonpoint_memberships=records,zero_P_original_frame_kernel_cases=192,
  zero_P_FLAG_commonpoint_cases_excluded_by_extra_B_zero=192,remaining_zero_P_SEM_commonpoint_domain_cases=384,
  remaining_offset_one_commonpoint_type='SEM',remaining_offset_one_A_t=4,remaining_offset_one_c_t=1,remaining_offset_one_d_t=1,
  remaining_offset_one_both_original_B_C_radical_live_exact13=True,
  extra_original_B_zero_slot_is_P_with_original_C_t_one=True,extra_original_C_zero_slot_is_L=True,
  extra_B_and_C_zero_slots_are_distinct=True,all_N_lifts_zero_products_repeats_retained=True,
  offset_zero_SEM_A_t_weights=[5,6,7,8,9],offset_zero_FLAG_A_t_weights=[6,7,8,9],
  projected_zero_product_may_have_either_outer_factor_zero=True,
  solver_calls=0,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSET_ONE_COMPLETE_REMAINING_ZERO_P_SEM_TIGHT4_FORM_PASS',
  source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_frame_point_cases=576,
  FLAG_cases_excluded=192,SEM_domain_cases_retained=384,solver_calls=0,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
