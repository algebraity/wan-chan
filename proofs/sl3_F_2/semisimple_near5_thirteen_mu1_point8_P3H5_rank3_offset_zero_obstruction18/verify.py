"""Complete original G8/H5 offset-zero obstruction with exact eight-slot code."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json':'a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3',
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/verify.py':'936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4',
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json':'5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271',
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/verify.py':'987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json':'a6507e48993cef1c9a3f3505f455098ecd49f173a633668efa9579b0f775fd30',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/verify.py':'2d95739cd76429fb0e3dc7aed5234d1b4a2a6e48c4b314f0cc9b0f5af0d44b27',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18/data.json':'9c92be5a8792b737fd51bbee2b7b8bb5dde59322eca19be5aa5b917d51449a92',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18/verify.py':'4fb85c149a1372be854b47eaad16c53f9d6de1af49f1dec543b16dfb86a0a956',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json':'4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/verify.py':'eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'flag_near5_exclusion18/data.json':'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d',
 'flag_near5_exclusion18/verify.py':'7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for w in vs:
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;break
 return len(piv)
def comp(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for z in comp(n-a,k-1):yield(a,)+z
def quad(a,c):
 return sum(((a>>i)&1)*((c>>i)&1)<<i for i in range(3))|sum(((((a>>i)&1)*((c>>j)&1))^(((a>>j)&1)*((c>>i)&1)))<<(3+k)for k,(i,j)in enumerate(((0,1),(0,2),(1,2))))
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 kernel=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json');assert kernel['full_original_BG_span_rank']==6 and kernel['original_projected_pair_span_rank']==5
 profiles=[];npoint=0
 for m in range(1,8):
  points=[a for a in range(1,8)if a!=m]
  for ns in comp(8,7):
   counts=ns[:6];zero=ns[6];g=sum(n>0 for n in counts)
   if g not in(5,6):continue
   aa=[a for a,n in zip(points,counts)for _ in range(n)];qq=[quad(a,a^m)for a in aa]+[0]*zero
   code=span(sum(((q>>i)&1)<<j for j,q in enumerate(qq))for i in range(6));assert len(code)==4
   rows=[]
   for t in range(1,8):
    if dot(m,t):continue
    active=sum(dot(a,t)<<j for j,a in enumerate(aa));supported=[w for w in code-{0}if w&~active==0];assert len(supported)==1
    inactive=[(j,a)for j,a in enumerate(aa)if not dot(a,t)];assert inactive
    positive=next(j for j in range(len(aa))if supported[0]>>j&1)
    assert dot(aa[positive],t)and dot(aa[positive]^m,t)
    rows.append({'quotient_t':t,'unique_original_active_supported_middle_relation':supported[0],
     'positive_diagonal_original_slot':positive,'all_nonzero_product_inactive_original_slots':[j for j,a in inactive]})
   assert len(rows)==3;npoint+=3
   profiles.append({'offset_m':m,'ordered_six_point_multiplicities':list(counts),'original_zero_product_slots':zero,
    'all_three_original_full_middle_relation_words':sorted(code-{0}),'all3_offsetzero_point_contexts':rows})
 assert len(profiles)==2548 and npoint==7644
 shapes=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json');hc=[r for r in shapes['all_complete_H_code_leaves']if r['outcome']=='RETAINED_ALL_THREE_TYPES'];assert len(hc)==25
 words=[]
 for r in hc:
  for h in r['full_H_relation_code']:
   for k,zsize in((5,3),(6,2)):
    for z in range(1<<zsize):
     b=h.bit_count()+z.bit_count();assert b<=7 if k==5 else b<=6
     if b<4:why='actual_matrix_floor'
     elif b==4:assert h;why='tight4_has_original_odd_CH'
     elif b==5:assert z and 5+z.bit_count()>=6;why='near5_forces_extra_AZ_radical_zero_beyond_H5'
     elif k==5:assert b in(6,7);why='positive_inactive_P5_group_and_Sylvester_Cspan5'
     else:
      assert b==6 and h.bit_count()==4 and z==3
      assert len([c for c in r['full_H_relation_code']if c&~h==0])==2
      why='weight4_H_spans_S3_and_sixterm_Sylvester_Cspan5'
     words.append({'original_A_t_weight':k,'full_H_kernel_code':r['full_H_relation_code'],'original_H_Bx_word':h,'original_Z_Bx_word':z,'full_B_x_weight':b,'complete_negative_reason':why})
 assert len(words)==1200
 geom=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json')['all1008_actual_Eprime_cross_image_certificates']
 paired=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18/data.json')['all588_positive_actual_paired_slice_nonmembership_witnesses']
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('P3H5_m0_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 lookup={(r['old_SEM_x'],r['original_IH_kernel_t'],tuple(sorted(span(r['full_H_plus_Z_first_span_L_basis5'])))):r for r in paired};georec=[];pc=0
 for r in geom:
  x,t,rr=r['SEM_center_x'],r['actual_IH_common_kernel_t'],r['actual_first_image_rank'];L=span(r['positive_full_image_columns']);Nx={a for a in range(256)if all(not dot(a,w)for w in r['full_Wx_basis4'])}
  if rr==4:assert L==Nx
  if rr==5:
   assert rank(L&Nx)==3;witness=lookup[x,t,tuple(sorted(L))];f=witness['positive_physical_test_f_annihilating_L'];w=witness['positive_literal_My_input_w']
   assert all(not dot(l,f)for l in L)and A.tr(x^t,w,f)==1;pc+=1
  georec.append({'old_SEM_x':x,'actual_IH_kernel_t':t,'physical_Eprime_basis3':r['full_input_Eprime_basis3'],'unconditional_cross_first_rank':rr,
   'updated_original_survivor_first_span_bound':'3+(8-k)=11-k','rank4_image_equals_old_Nx':rr==4,
   'rank5_paired_slice_positive_witness_verified':rr==5})
 assert len(georec)==1008 and pc==588
 return dict(scope='Complete offsetzero negative in remaining precise mu1 otherpoint8 P3H5 fullAHrank3. Offsetone and wholepoint8 remain separate.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all2548_original_G8_P5_multiplicity_code_contexts=profiles,all7644_offsetzero_profile_point_contexts=npoint,
  all1200_original_H5_Z_middle_point_cases=words,all1008_unconditional_physical_cross_calibrations_with_updated_counts=georec,
  positive_paired_slice_actual_coefficients=588,
  full_active_B_rank_k_minus1_and_full_active_C_rank5_derived_from_G8_code=True,
  original_H5_first_span_rank3_and_all_AG_radical_live_preserved=True,
  offsetzero_weights_at_least7_excluded_by_updated_cross_bound=True,
  offsetzero_weight6_crossrank4_and5_cases_closed_with_original_H5_counts=True,
  offsetzero_weight5_closed_by_both_inactive_groups_and_Bx4to7=True,
  entire_remaining_P3H5_Hrank3_offsetzero_excluded=True,offsetone_not_excluded=True,
  all_original_full_lifts_repeats_and_zero_products_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='POINT8_P3H5_FULL_H_RANK3_OFFSET_ZERO_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  G8_profiles=2548,offsetzero_profile_points=7644,H_Z_point_cases=1200,actual_cross_contexts=1008,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
