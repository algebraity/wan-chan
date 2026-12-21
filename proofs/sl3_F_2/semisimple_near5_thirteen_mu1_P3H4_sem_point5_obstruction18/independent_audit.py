"""Independent full-coordinate Cartan transfer and complete own4/5 review."""
from pathlib import Path
from itertools import product,combinations,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DP='0796aec4dea7c488c341f7f0eab932472c15530851b1333a9d9096c54aa5e09c';VP='4577771ac48c4bc70c5265acd6a81c57571652b374a4766f550e1c2f6231eedb';HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def det(rows,cols):return sum(all((rows[i]>>cols[p[i]])&1 for i in range(len(cols)))for p in permutations(range(len(cols))))&1
def image(A,a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DP and sha(H/'verify.py')==VP;d=read(H/'data.json')
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP;s=importlib.util.spec_from_file_location('SEM5_independent_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 groups=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts'];checks=0;dg=hashlib.sha256()
 for r in groups:
  m=r['offset_m'];aa=[a for a,n in zip([a for a in range(1,8)if a!=m],r['multiplicities_at_ordered_six_points'])for _ in range(n)]
  for t in range(1,8):
   if not dot(m,t):continue
   for code in r['all_three_full_B_relation_words']:
    j=next(j for j,a in enumerate(aa)if code>>j&1 and not dot(a,t));dg.update(bytes([m,t,j]));checks+=1
 assert checks==70560 and dg.hexdigest()==d['code_witness_digest']
 sem={x for x in range(1,256)if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected={(x,t)for x in sem for t in sem-{x}if not image(A,x,t)};assert len(expected)==168;seen=set()
 for r in d['all168_actual_SEM_Cartan_cross_images']:
  x,t=r['old_SEM_x'],r['new_SEM_t'];assert(x,t)in expected and(x,t)not in seen;seen.add((x,t));Wx=A.radical(x);Wt=A.radical(t);E=span([x,t]);AnnE={c for c in range(256)if all(not dot(c,e)for e in E)}
  assert span(r['old_Wx_basis'])==Wx and span(r['new_Wt_basis'])==Wt
  ims=[image(A,b,c)for b,c in r['literal_cross_image_input_pairs6']];assert ims==r['full_cross_first_image_basis6']and span(ims)==AnnE and det(ims,r['positive6minor_columns'])==1
  assert all(image(A,b,c)in AnnE for b,c in product(Wx,Wt))
 assert seen==expected
 AH=[1,3,2,2];code={w for w in range(1,16)if not xx(AH[i]for i in range(4)if w>>i&1)};assert code==set(d['all3_old_H_relation_words'])and sorted(w.bit_count()for w in code)==[2,3,3]
 cases=d['all32_new_mu_support_cases'];assert {(r['new_outside_kernel_weight'],r['new_mu'],r['new_inside_H_weight'])for r in cases}==set(product(range(2,6),range(2),range(4)))
 for r in cases:
  p,mu,h=r['new_outside_kernel_weight'],r['new_mu'],r['new_inside_H_weight'];assert r['new_third_point_weight']==mu*p+h
  if r['complete_case_reason'].startswith('P5_H3'):assert(p,mu,h)==(5,1,3)
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');keys=set();p0expected=set()
 for r in ih['all228_full_AH_plane_and_G_kernel_records']:
  if r['outside_P_weight']:continue
  v=r['unique_full_G_kernel_v'];T=A.radical(64)&A.radical(v)
  for fr in r['all48_original_frame_cases']:
   if fr['excluded_reason']is None:
    for t in T&sem:p0expected.add((r['fullspan_index'],fr['original_frame_index'],v,t))
 for r in d['all384_old_zeroP_extra_CL_Nt_membership_witnesses']:
  key=(r['fullspan_index'],r['old_frame_index'],r['common_G_kernel_v'],r['new_SEM_t']);assert key in p0expected and key not in keys;keys.add(key)
  U=frames[r['old_frame_index']]['actual_dual_columns_U'];c=U[r['extra_original_CL_index']];assert c==r['full_CL_covector']and c in span(A.rows(r['new_SEM_t']))
  assert A.lin(A.rows(r['new_SEM_t']),r['positive_Nt_image_coordinates8'])==c
 assert keys==p0expected and len(keys)==384
 partitions=d['all252_original_support_partitions'];seenpart=set();own4=0
 for r in partitions:
  K=set(r['original_A_t_active_K5']);Z=set(r['remaining_old_G_Z4']);Hp=set(r['new_inside_H3']);h=r['remaining_old_H_slot'];I=set(range(5));key=(tuple(sorted(K)),tuple(sorted(Hp)));assert key not in seenpart;seenpart.add(key)
  assert len(K)==5 and len(Z)==4 and K|Z==set(range(9,18));assert len(Hp)==3 and Hp|{h}==set(range(5,9));assert not xx(AH[j-5]for j in Hp)
  assert set(r['new_C_t5_source_Kprime'])==Z|{h} and set(range(18))-(Z|{h})-(K|Hp)==I
  for act in combinations(Z|{h},4):
   nz=len(set(act)&Z);assert nz>=3 and 5+4-nz<=6;own4+=1
 assert len(seenpart)==252 and own4==1260
 orientations=d['all2_own5_zero_opposite_orientations'];assert {r['zero_opposite']for r in orientations}=={'old_A','old_B'}
 oldA=next(r for r in orientations if r['zero_opposite']=='old_A');assert oldA['new_mu']==0 and oldA['new_other_weight']==8 and oldA['new_G_is_old_I']and oldA['original_old_C_I_x_word']==[0,0,1,1,1]
 oldB=next(r for r in orientations if r['zero_opposite']=='old_B');assert oldB['full_G_middle_rank_upper']==5
 out=dict(status='INDEPENDENT_P3H4_OFFSET1_SEM_POINT5_COMPLETE_OBSTRUCTION_PASS',subject_data_sha256=DP,subject_verifier_sha256=VP,audit_sha256=sha(H/'independent_audit.py'),
  positive_code_witnesses=checks,actual_Cartan_pairs=168,p0_extra_zero_cases=384,complete_support_partitions=252,own4_full_rank_cases=1260,own5_orientation_cases=2,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
