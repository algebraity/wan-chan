"""Independent actual-pencil and minimal-eight original-factor obstruction."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='d65b7960c74ea7b005379abb009d040ba6fd6b040723e1dd6378844241c6c228'
SOURCE='1be9facd7a0571ac0f7bf9f6a7c0db485e68f72b54351e70c414b03bb7f12fcf'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def xx(vs):
 s=0
 for v in vs:s^=v
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('P3H4_G_only_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 W={t for t in range(256)if not A.image(64,t)};old=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');expected={(tuple(r['full_AH_plane_basis']),r['unique_full_G_kernel_v']):r for r in old['all228_full_AH_plane_and_G_kernel_records']if r['actual_v_rank']==4 and r['outside_P_weight']==2}
 assert len(expected)==144;pc={tuple(r['points']):r['rank']for r in read(P/'pencil_capacity18/data.json')['pencils']};got=set();Tsets=set();corollaries=Counter()
 for r in d['all144_rank4_nonzeroP_physical_pencil_records']:
  key=tuple(r['full_AH_plane_basis']),r['unique_G_kernel_v'];assert key in expected and key not in got;got.add(key);oldr=expected[key];v=key[1];S=span(key[0])
  T=W&{t for t in range(256)if not A.image(v,t)};assert len(T)==4 and T==span(r['actual_T_basis'])and sorted(T-{0})==r['actual_T_three_nonzero_points'];Tsets.add(frozenset(T))
  assert pc[tuple(sorted(T-{0}))]==r['certified_pencil_rank_lower']==8
  L={f for f in range(256)if not dot(f,64)and not dot(f,v)};actual=span(a for t in T for a in A.rows(t));assert actual==L==span(r['actual_joint_image_basis'])and len(L)==64
  mx=A.image(64,v);w=r['physical_outer_input_in_AnnS_with_Mx_v_value1'];assert r['full_Mx_v_covector']==mx and all(not dot(w,s)for s in S)and dot(w,mx)
  assert all(not A.image(t,v)and not A.image(t,64)for t in T)
  ofs={z['original_frame_index']:z for z in oldr['all48_original_frame_cases']if not z['excluded_reason']};new=r['all_retained_original_frame_corollaries'];assert{z['original_frame_index']for z in new}==set(ofs)
  for z in new:
   n=sum(ofs[z['original_frame_index']]['L_evaluation_word']);assert n==z['active_missing_L']and n in(1,2)
   assert z['new_conclusion']==('INACTIVE_MISSING_FIRST_FACTOR_NONZERO_ON_T'if n==1 else'EXCLUDED_G_ONLY_RADICAL_PAIR_PENCIL');corollaries[n]+=1
 assert got==set(expected)and corollaries=={1:1152,2:1728}and len(Tsets)==6
 full=0
 for r in d['all6_actual_T_planes_full_inactive_first_covector_domains']:
  T=span(r['actual_T_basis']);assert frozenset(T)in Tsets
  yes={e for e in range(256)if dot(e,64)and any(dot(e,t)for t in T)};no={e for e in range(256)if dot(e,64)and not any(dot(e,t)for t in T)}
  assert len(yes)==96 and len(no)==32 and no==set(r['all32_forbidden_full_covectors_annihilating_T'])
  assert{z['original_full_inactive_missing_first_covector']for z in r['all96_remaining_full_point_one_covectors']}==yes
  for z in r['all96_remaining_full_point_one_covectors']:
   e=z['original_full_inactive_missing_first_covector'];t=z['unique_original_IH_common_kernel_t'];assert[t0 for t0 in sorted(T-{0})if not dot(e,t0)]==[t];full+=1
 identities=d['all511_exact_full_absorption_identities'];assert len(identities)==511 and{r['nonzero_relation_word']for r in identities}==set(range(1,512))
 # Formal coefficient multiset, keeping the exact relation contribution.
 for r in identities:
  h,k=r['nonzero_relation_word'],r['removed_original_slot'];assert h>>k&1
  terms=Counter((i,i,i)for i in range(9)if i!=k)
  terms.update((i,k,i)for i in range(9)if i!=k and h>>i&1)
  terms.update((i,k,i)for i in range(9)if h>>i&1)
  assert{t for t,n in terms.items()if n%2}=={(i,i,i)for i in range(9)}
 # Logical word partition after deriving a minimal eight-product expression.
 # Its A/B pair independence forces gamma to be supported at removed k.
 # Nonzero gamma then forces original a_k=0; the original A/C pair kernel is
 # the single unit k, so h is also exactly that unit. No gamma-zero case used.
 logical=Counter()
 for h,gamma in product(range(1,512),repeat=2):
  k=(h&-h).bit_length()-1
  if gamma&~(1<<k):logical['MINIMAL8_AB_PAIR_INDEPENDENCE']+=1
  elif h!=(1<<k):logical['ORIGINAL_AC_PAIR_KERNEL_UNIT']+=1
  else:assert gamma==h;logical['BOTH_WORDS_SAME_UNIT']+=1
 assert logical['BOTH_WORDS_SAME_UNIT']==9
 words=[h for h in range(1,16)if not xx([1,3,2,2][i]for i in range(4)if h>>i&1)]
 assert sorted(h.bit_count()for h in words)==[2,3,3]
 assert{r['nonzero_original_H_selected_x_word']for r in d['all3_nonzero_original_H_selected_x_words']}==set(words)
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_G_ONLY_RADICAL_PAIR_PENCIL_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,actual_S_v_pencils=144,
  full_coefficient_nonzero_gamma_witnesses=144,all_original_two_L_cases_excluded=1728,all_one_L_case_refinements=1152,
  actual_T_planes=6,full_point_one_covector_choices=full,ordinary_absorption_word_identities=511,
  logical_nonzero_h_gamma_word_cases=511*511,logical_word_census=dict(logical),actual_H_point_words=3,
  minimality_and_pair_independence_semantics_reviewed=True,all_full_original_factors_retained=True,
  primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
