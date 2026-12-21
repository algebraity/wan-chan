"""Agent2 independent literal audit; no subject verifier import or execution."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from functools import reduce
from operator import xor
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;P=HERE.parent
DPIN='1118385630789ad276d57bd6f8a8d4b22e509822db6b1ed9ba7b4326deb225a7'
VPIN='b744f0edad32810962755e29dbdf509cff1cdc014e55f79381357d964506a884'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DPIN and sha(HERE/'verify.py')==VPIN
 f=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 assert sha(f)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 sp=importlib.util.spec_from_file_location('different_actual_3x3',f);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((HERE/'data.json').read_text());x=64;W=A.span([1,4,64,128]);N=A.span(A.rows(x));D=A.span([A.image(u,v)for u in W for v in W])
 vs=sorted(v for v in range(1,256)if v not in W and all(not A.dot(q,v)for q in D))
 assert vs==[r['input']for r in d['all30_D_perp_outside_W_candidates']]
 actual={};reg={}
 for r in d['all30_D_perp_outside_W_candidates']:
  v=r['input'];rk=A.rank(A.rows(v));rad={w for w in range(256)if not A.image(v,w)}
  assert rk==r['actual_rank'] and sorted(rad&W)==r['radical_intersection_W']
  m=A.lin(A.BS,v);typ='REG'if rk==6 else'FLAG'if not A.mul(m,m)else'SEM'
  assert typ==r['type'];actual[v]=typ
  if rk!=6:continue
  assert len(rad&W)==2 and x not in rad
  hh={}
  for z in r['all7_actual_H_images']:
   alpha=z['alpha_section'];H={w for w in W if not A.dot(alpha,w)};im={A.image(v,w)for w in H}
   assert sorted(H)==z['kernel_H_points'] and sorted(im)==z['actual_image_points'] and A.rank(im)==z['image_rank']
   assert len(im)in(4,8);hh[alpha]=(H,im)
  assert set(hh)==D-{0};reg[v]=hh
 assert Counter(actual.values())=={'FLAG':6,'SEM':6,'REG':18}
 circuits=[p for p in combinations(sorted(N-{0}),4)if reduce(xor,p)==0 and A.rank(p)==3]
 rebuilt=[]
 for pp in circuits:
  for b0 in sorted(N-A.span(pp)):
   B=[b0]+list(pp);bs=B[:4];inverse={A.lin(bs,u):u for u in range(16)}
   U=[sum((inverse[A.image(x,1<<i)]>>j&1)<<i for i in range(8))for j in range(4)]
   rebuilt.append((B,U))
 assert len(rebuilt)==840;hist=Counter();truths=0;liftchecks=0
 for rec,(B,U)in zip(d['all840_frame_kernel_cases'],rebuilt):
  assert rec['outside_frame_index']==sum(hist.values())
  vv=[v for v in vs if all(A.dot(b,v)for b in B)]
  assert set(vv)==set(rec['all_I_active_candidate_pair'])and len(vv)==2
  v=rec['all_I_active_candidate_pair'][0];rk=A.rank(A.rows(v));assert rk==rec['candidate_rank']
  if rk==4:
   assert rec['regular_kernel_status']=='NO_REGULAR_KERNEL_ALL_I_PAIR_IS_RANK4';hist['rank4_pair']+=1;continue
  target=A.span([U[0],A.image(x,v)]);chosen=[]
  for alpha,(H,im)in reg[v].items():
   if im==target:chosen.append(alpha)
  stored=rec['all_allowed_alpha_cases'];assert chosen==[q['alpha_section']for q in stored] and len(chosen)<=1
  hist['unique_alpha'if chosen else'no_alpha']+=1
  for q in stored:
   H,im=reg[v][q['alpha_section']];assert sorted(target)==q['actual_common_image_plane']
   coeff={A.lin([U[0],reduce(xor,U[1:])],z):z for z in range(4)};rows=q['forced_two_covector_restrictions']
   assert [r['H_input']for r in rows]==sorted(H)
   for t in rows:
    val=coeff[A.image(v,t['H_input'])]
    assert val&1==t['A_I0_value']and val>>1==t['A_P4_value'];truths+=1
   for key in ['A_I0_value','A_P4_value']:
    lifts=[a for a in range(256)if all(A.dot(a,t['H_input'])==t[key]for t in rows)]
    assert len(lifts)==32 and all(A.dot(a,x)for a in lifts);liftchecks+=256
 assert hist==Counter(d['frame_case_census'])=={'rank4_pair':336,'no_alpha':288,'unique_alpha':216}
 assert truths==1728
 masks=[z for z in range(32)if (z>>1).bit_count()%2==0];assert masks==d['complete_outside_evaluation_masks']
 assert [z for z in masks if z.bit_count()>=4]==d['rank6_possible_outside_support_masks']==[30,31]
 maps=d['all28_actual_SEM_transports'];assert len(maps)==28
 for m in maps:
  fw=m['full_input_forward_images8'];iv=m['full_input_inverse_images8']
  assert A.lin(fw,x)==m['SEM_input']
  assert all(A.lin(fw,A.lin(iv,v))==A.lin(iv,A.lin(fw,v))==v for v in range(256))
  assert A.span(A.lin(fw,v)for v in W)=={w for w in range(256)if not A.image(m['SEM_input'],w)}
  for i,j,k in product(range(8),repeat=3):assert A.dot(A.image(fw[i],fw[j]),fw[k])==A.dot(A.image(1<<i,1<<j),1<<k)
 out={'status':'INDEPENDENT_REGULAR_G_KERNEL_PASS','subject_source_sha256':VPIN,'subject_data_sha256':DPIN,
      'audit_source_sha256':sha(HERE/'independent_audit.py'),'literal_frames_rebuilt':840,'physical_candidates':30,
      'forced_truths':truths,'full_lift_membership_tests':liftchecks,'actual_transport_coefficients':14336,
      'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
