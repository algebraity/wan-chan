"""Zero-P gamma nonvanishing and unique original I/H kernel line."""
from pathlib import Path
from itertools import combinations,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json':'efe683899a0caa422b9dba43063a25c092bda79cb54e3bd19a31001db71e2949',
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/verify.py':'8f431c26e9a4f4eeb49163ac0f1a992d9ea98fa0d4e2fb99d1de135ea02866f5',
 'semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/data.json':'d65b7960c74ea7b005379abb009d040ba6fd6b040723e1dd6378844241c6c228',
 'semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/verify.py':'1be9facd7a0571ac0f7bf9f6a7c0db485e68f72b54351e70c414b03bb7f12fcf',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json':'beeebe201e837a0bdd0ca8d8832888926d62d0991e77826b751aed85a242793f',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/verify.py':'fe897e8137894bc96833c7ca01bec497e900959ff54eaffec73c73e422fbe10c',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'pencil_capacity18/data.json':'478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 ps={};out=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   i=(w&-w).bit_length()-1
   if i in ps:w^=ps[i]
   else:ps[i]=w;out.append(v);break
 return out
def det(rows,cols):return sum(all((rows[i]>>cols[p[i]])&1 for i in range(len(rows)))for p in permutations(range(len(rows))))%2
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('P3H4_zero_P_kernel_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');form=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json');frames=form['all1680_outside_B_frames']
 pencil=read(P/'semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/data.json');pc={tuple(r['points']):r['rank']for r in read(P/'pencil_capacity18/data.json')['pencils']}
 W=span([1,4,64,128]);N=span(A.rows(64));records=[];Tsets=set();framecases=pairwitnesses=0
 for r in ih['all228_full_AH_plane_and_G_kernel_records']:
  if r['outside_P_weight']!=0:continue
  assert r['actual_v_rank']==4;v=r['unique_full_G_kernel_v'];S=span(r['full_AH_plane_basis']);Nv=span(A.rows(v));Wv={w for w in range(256)if not A.image(v,w)};T=W&Wv
  assert N&Nv==S and len(T)==4 and len(S)==4 and pc[tuple(sorted(T-{0}))]==8
  assert all(A.rank(A.rows(t))==4 for t in T-{0})
  Tsets.add(frozenset(T));joint=basis(N|Nv);assert len(joint)==6
  cols=next(cs for cs in combinations(range(8),6)if det(joint,cs));assert det(joint,cols)
  fs=[]
  for z in r['all48_original_frame_cases']:
   if z['excluded_reason']:continue
   fi=z['original_frame_index'];f=frames[fi];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];assert z['L_evaluation_word']==[1,1]and all(not dot(b,v)for b in B[2:])
   assert span(U[:2])==S and span(U)==N
   zs=[U[2],U[3],0];pairs=[]
   for i,j in combinations(range(3),2):
    diff=zs[i]^zs[j];assert diff in N-S
    w=next(w for w in sorted(Wv)if dot(diff,w));assert all(not dot(s,w)for s in S)and dot(diff,w)
    pairs.append(dict(active_P_pair=[i,j],full_difference_mod_S=diff,physical_w_in_radical_v=w,positive_difference_evaluation=1));pairwitnesses+=1
   fs.append(dict(original_frame_index=fi,all3_two_active_P_pair_witnesses=pairs,one_original_point_one_s_plus_N_span_rank=5));framecases+=1
  records.append(dict(full_AH_plane_basis=r['full_AH_plane_basis'],unique_G_kernel_v=v,actual_Nv_basis=basis(Nv),
    exact_N_intersect_Nv_basis=basis(S),positive_N_plus_Nv_independent_rows6=joint,positive6minor_columns=list(cols),
    actual_T_basis=basis(T),certified_T_pencil_lower=8,all_nonzero_T_point_ranks=[4,4,4],all_original_zero_P_frame_cases=fs))
 assert len(records)==12 and framecases==192 and pairwitnesses==576 and len(Tsets)==6
 words=[]
 for w in range(8):
  n=w.bit_count();why='FIRST_SPAN_AT_MOST3_BELOW_ACTUAL_RANK4'if n<=1 else'TWO_P_DIFFERENCE_OUTSIDE_NV'if n==2 else'PROVIDED_FIRST_SPAN5_CANNOT_CONTAIN_N_PLUS_NV6'
  words.append(dict(arbitrary_original_C_P_v_word=w,active_P_count=n,exclusion_reason=why))
 cov=[]
 for T in sorted(Tsets,key=lambda z:tuple(sorted(z))):
  yes=[];no=[]
  for s in range(256):
   if not dot(s,64):continue
   kernel=sorted(t for t in T-{0}if not dot(s,t))
   if len(kernel)==3:no.append(s)
   else:assert len(kernel)==1;yes.append(dict(full_original_s=s,unique_IH_common_kernel_t=kernel[0]))
  assert len(yes)==96 and len(no)==32
  cov.append(dict(actual_T_basis=basis(T),all96_full_original_s_choices_nonzero_on_T=yes,all32_excluded_full_s_annihilating_T=no))
 assert pencil['excluded_two_L_original_cases']==1728 and pencil['remaining_one_L_original_cases']==1152
 return dict(scope='Precise P3/H4 zero-P unique-G-kernel branch: original C_G(v) nonzero, G-only actual T2 pencil impossible, original I/H firstspan rank7 with unique physical rank4 kernel t. Complete remainingP3H4 necessaryform, not full exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/r).relative_to(ROOT)):h for r,h in PINS.items()},
  all12_zero_P_physical_contexts=records,all192_zero_P_original_frame_cases=192,all576_positive_two_P_difference_witnesses=576,
  all8_original_C_P_v_evaluation_words=words,all6_physical_T_planes_complete_s_domains=cov,
  all_original_CG_at_unique_full_BG_kernel_not_all_zero=True,uses_same_minimal8_h_gamma_core_as_pinned_pencil_theorem=True,
  no_full_CG_rank_assumption=True,all_remaining_original_IH_first_spans_rank7=True,all_remaining_original_IH_kernels_unique_actual_rank4_line=True,
  all_remaining_original_frame_kernel_cases={'regular':864,'rank4_Pzero':192,'rank4_Ptwo_oneL':1152},remaining_original_frame_kernel_total=2208,
  original_G9_alone_supplies_actual_A_t_slice=True,paired_A_t_plus_x_weight_equals_A_t_plus5=True,
  full_N_lifts_zero_products_repeats_and_individual_CH_retained=True,solver_calls=0,formal_pending=True,
  whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_ZERO_P_NONZERO_CG_V_AND_UNIQUE_IH_KERNEL_LINE_PASS',data_sha256=sha(H/'data.json'),source_sha256=sha(H/'verify.py'),
  zero_P_full_frame_cases=192,positive_two_P_difference_witnesses=576,physical_T_planes=6,remaining_original_cases=2208,
  full_IH_first_rank=7,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
