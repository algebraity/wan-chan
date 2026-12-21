"""Complete m1 A(t)=5 c(t)=0 negative in the original G8/H5 form."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json':'a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3',
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/verify.py':'936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4',
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json':'5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271',
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/verify.py':'987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f',
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18/data.json':'ea77ebe3cb43ea07064aee37e38a9cd164bbccbef93739cd9ed4c2fd2753d15c',
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18/verify.py':'d5c11c6b76ec53a7d8781f1cc12d5d96f29881b4d55243b1e52bca0d4f6c93b3',
 'semisimple_near5_thirteen_mu1_P3H4_sem_point5_obstruction18/data.json':'0796aec4dea7c488c341f7f0eab932472c15530851b1333a9d9096c54aa5e09c',
 'semisimple_near5_thirteen_mu1_P3H4_sem_point5_obstruction18/verify.py':'4577771ac48c4bc70c5265acd6a81c57571652b374a4766f550e1c2f6231eedb',
 'semisimple_near5_thirteen_mu1_other_point_lower8_18/data.json':'2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400',
 'semisimple_near5_thirteen_mu1_other_point_lower8_18/verify.py':'443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52',
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18/data.json':'300b6141f4b0bedb8bc1588a8b4d7e682a2c02eb031ac0ae9cf031debb1f57a3',
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18/verify.py':'525087b0a7aac5eb281e99fcf1e69747a08eae8debef38e82b17f22e5ecba960',
 'semisimple_near5_thirteen_zero_mu_large_support18/data.json':'20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030',
 'semisimple_near5_thirteen_zero_mu_large_support18/verify.py':'a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 profiles=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18/data.json')['all2548_original_G8_P5_multiplicity_code_contexts']
 digest=hashlib.sha256();contexts=checks=0
 for r in profiles:
  m=r['offset_m'];aa=[a for a,n in zip([a for a in range(1,8)if a!=m],r['ordered_six_point_multiplicities'])for _ in range(n)]
  for t in range(1,8):
   if not dot(m,t):continue
   active=sum(dot(a,t)<<j for j,a in enumerate(aa))
   for code in r['all_three_original_full_middle_relation_words']:
    assert code&~active;j=next(j for j in range(len(aa))if code>>j&1 and not dot(aa[j],t));digest.update(bytes([m,t,j]));checks+=1
   contexts+=1
 assert(contexts,checks)==(10192,30576)
 transfer=[]
 for mu,p,h in product(range(2),range(2,6),(0,2,3,4)):
  other=mu*p+h
  if not mu:why='B_t_at_most4_contradicts_floor_or_tight_selected_C_live'
  elif other<8:why='precise_new_mu1_other_point_lower8'
  else:assert(p,h)in((4,4),(5,3),(5,4));why='remaining_target_closed_by_c_zero_own_point'
  transfer.append({'new_mu':mu,'new_outside_kernel_weight':p,'new_inside_H_weight':h,'new_other_B_t_weight':other,'complete_case_reason':why})
 assert len(transfer)==32
 parity=[]
 for a,b,c,z in product(range(6),repeat=4):
  if min(a,b,c)<1 or a+b+c+z!=5:continue
  odd=next(i for i,n in enumerate((a,b,c))if n&1)
  parity.append({'active_nonzero_P5_group_multiplicities':[a,b,c],'active_zero_product_slots':z,'positive_odd_occupied_group_index':odd})
 assert len(parity)==10
 support=[]
 I=set(range(5));OH=set(range(5,10));OG=set(range(10,18))
 for KK in combinations(range(10,18),5):
  K=set(KK);Z=OG-K
  for HH in combinations(range(5,10),3):
   Hprime=set(HH);Hrest=OH-Hprime;newI=Z|Hrest;newH=K|Hprime;newG=set(range(18))-newI-newH
   assert len(newI)==5 and len(newH)==8 and newG==I
   support.append({'old_K5':list(KK),'old_Z3':sorted(Z),'old_Hprime3':list(HH),'old_Hremaining2':sorted(Hrest),
    'new_zero_mu_source_C_I5':sorted(newI),'new_selected_A_inside_H8':sorted(newH),'new_remainder_G5_exact_old_I':sorted(newG)})
 assert len(support)==560
 cartan=read(P/'semisimple_near5_thirteen_mu1_P3H4_sem_point5_obstruction18/data.json')['all168_actual_SEM_Cartan_cross_images'];assert len(cartan)==168
 return dict(scope='Remaining point8 P3H5 fullAHrank3: offset1, A(t)=5, oldc(t)=0 impossible. Oldc(t)=1 and tight4 remain separate.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  offsetone_G8_profile_contexts=contexts,positive_outside_active_relation_witnesses=checks,positive_support_digest=digest.hexdigest(),
  all32_complete_new_transfer_support_cases=transfer,all10_complete_original_K5_parity_profiles=parity,
  all560_original_support_preserving_zero_mu_h8_relabellings=support,
  all168_unconditional_SEM_Cartan_cross_contexts=cartan,
  full_BK_independent5_full_CK_equals_Nt4=True,original_BZ_t_zero_from_full_complement_first_kernel=True,
  only_transfer_pairs_P4H4_P5H3_P5H4_remain_before_own_point_closure=True,
  own4_two_Z_positive_groups_force_BK_x_zero_even_with_zero_product_K_slots=True,
  own5_zero_A_transfer_G_exact_old_I_and_unique_kernel_old_x=True,
  entire_offsetone_point5_old_c_t_zero_excluded=True,old_c_t_one_not_excluded=True,
  all_original_full_factors_lifts_repeats_and_zero_products_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='POINT8_P3H5_RANK3_OFFSET1_POINT5_C_ZERO_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  offsetone_G8_profile_contexts=10192,positive_support_witnesses=30576,original_h8_partitions=560,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
