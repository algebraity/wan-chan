"""High central-profile3 full translations and ordinary output diagonal."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json':'2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b',
'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/verify.py':'bb12f0b20026f7e07653c71c8074dfb77311207c89f17283d0c327779c684c51',
'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
'flag_near5_exclusion18/data.json':'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d',
'flag_near5_exclusion18/verify.py':'7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 s=importlib.util.spec_from_file_location('high_profile_translation_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json');records=[];identities=0;trials=0;pairs=0
 for ctx in old['all28_actual_tight4_remainder_covers']:
  x=ctx['SEM_input'];W=ctx['W_basis'];ws=A.span(W);D=A.span(ctx['full_D_basis']);N=A.span(ctx['AnnW_basis'])
  flags=[y for y in sorted(ws-{0,x})if not A.mul(A.lin(A.BS,y),A.lin(A.BS,y))]
  assert len(flags)==3
  for y in flags:
   assert A.rank(A.rows(y))==4
   L=A.basis(q for q in D if not A.dot(q,y));assert len(L)==2
   l1,l2=L
   for w in ws:
    assert A.image(y,w)==(A.dot(l1,w)*l2)^(A.dot(l2,w)*l1);identities+=1
   rad_y={v for v in range(256)if not A.image(y,v)}
   AnnWy={q for q in range(256)if all(not A.dot(q,v)for v in rad_y)}
   assert len(AnnWy)==16 and A.rank(list(AnnWy)+list(D))==5
   models=[]
   for hb,ab,bb in product(range(4),range(1,4),range(1,4)):
    aa,hc=hb&1,hb>>1
    # Ordinary s^2, s*t, t^2 coefficient vectors. No Boolean quotient.
    rpoly=((1^aa)*l2)|((hc*l2^aa*l1)<<8)|(((1^hc)*l1)<<16)
    scalar=((ab&1)*(bb&1))|((((ab&1)*(bb>>1))^((ab>>1)*(bb&1)))<<1)|(((ab>>1)*(bb>>1))<<2)
    matching=[]
    for delta in range(256):
     rhs=(delta if scalar&1 else 0)|((delta if scalar&2 else 0)<<8)|((delta if scalar&4 else 0)<<16)
     if rhs==rpoly:matching.append(delta)
     trials+=1
    if matching:
     assert hb and ab!=bb and ab^bb==hb and matching==[A.lin(L,hb)]
     delta=matching[0];hlifts=sorted(delta^n for n in N&AnnWy)
     assert len(hlifts)==4 and all(h in AnnWy and all(A.dot(h,w)==A.dot(delta,w)for w in W)for h in hlifts)
     chpairs=[[c,c^delta]for c in range(256)if A.dot(c,x)]
     assert len(chpairs)==128 and all(A.dot(c,x)and A.dot(e,x)for c,e in chpairs);pairs+=len(chpairs)
     models.append({'h_W_bits':hb,'alpha_L_bits':ab,'beta_L_bits':bb,
                    'full_dC_CH1_plus_CH2':delta,'all4_full_translation_h_lifts':hlifts,
                    'all128_full_CH1_CH2_pairs':chpairs})
   assert len(models)==6
   records.append({'SEM_input':x,'FLAG_kernel_y':y,'W_basis':W,'full_rank2_image_basis_L':L,
                   'full_image_is_alternating_L_wedge':True,'all6_diagonal_factorizations':models})
 assert len(records)==84 and identities==1344 and trials==774144 and pairs==64512
 words=[]
 for q in range(64):
  if not q or q.bit_count()%2:outcome='NONZERO_EVEN_WORD_REQUIRED'
  elif q.bit_count()==2:outcome='COMMON_FULL_A_B_PAIR_MERGE_REDUCES_SELECTED_SEM_LIVE_TO12'
  else:assert q.bit_count()in(4,6);outcome='RETAINED'
  words.append({'C_R_y_word':q,'weight':q.bit_count(),'outcome':outcome})
 assert Counter(r['weight']for r in words if r['outcome']=='RETAINED')=={4:15,6:1}
 return {'scope':'Remaining high central P4/H3 profile3: full A_R=B_R+h, C_R six-circuit, complete full-output diagonal constraints. Necessary normal form, no whole point7 negative.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'canonical_ten_profile_index':3,'canonical_ten_first_counts':[4,0,2,0,2,0,2],
 'all84_actual_SEM_FLAG_pair_records':records,'full_output_alternating_identities':identities,
 'ordinary_diagonal_comparisons':trials,'all64_remainder_point_words':words,
 'outside_C_rank7_forces_point_word_all6':True,'outside_C_rank8_retains_point_word_weight4_or6':True,
 'translation_and_CH_differences_are_full_covectors':True,
 'h_plus_dC_in_full_N_intersection_AnnWy_dimension':2,'all_full_CH_pair_preimages':pairs,
 'uses_analytic_FLAG_no5_only_to_force_A_y6':True,'uses_analytic_SEM12_only_for_exact_full_two_term_merge':True,
 'no_global_optimality_or_minimum6_premise':True,'all_original_full_factor_lifts_retained':True,
 'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_HIGH_PROFILE_FULL_TRANSLATION_DIAGONAL_PASS','source_sha256':sha(H/'verify.py'),
 'data_sha256':sha(H/'data.json'),'actual_SEM_FLAG_pairs':84,'full_diagonal_factorizations':504,
 'ordinary_coefficient_comparisons':774144,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
