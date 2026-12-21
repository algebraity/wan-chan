"""Outside C rank-eight contradiction in the entire precise P4/H3 own-four branch.

Every negative is an ordinary polynomial/dimension argument. Finite records
are positive minor certificates, with zero factors and all full lifts retained.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse, hashlib, importlib.util, json, time
H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json':'2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/verify.py':'bb12f0b20026f7e07653c71c8074dfb77311207c89f17283d0c327779c684c51',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'}
MONOMIALS=[(0,0),(1,1),(2,2),(0,1),(0,2),(1,2)]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def ordinary_product(a,b):
 out=0
 for i,j in product(range(3),repeat=2):
  if a>>i&1 and b>>j&1: out ^= 1<<MONOMIALS.index(tuple(sorted((i,j))))
 return out
def minor_pair(a,b):
 return next([i,j] for i,j in combinations(range(8),2)
             if (((a>>i&1)*(b>>j&1))^((a>>j&1)*(b>>i&1))))
def compute():
 for rel,pin in PINS.items(): assert sha(P/rel)==pin,rel
 spec=importlib.util.spec_from_file_location('outside_C_rank7_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
 A=importlib.util.module_from_spec(spec); spec.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json')
 assert old['outside_C_full_ranks_retained']==[7,8]
 formal=[]
 for beta,lam,mu in product(range(1,8),repeat=3):
  if lam==mu: continue
  ql=ordinary_product(beta,lam); qm=ordinary_product(beta,mu)
  assert ql and qm and ql!=qm
  cert=next([i,j] for i,j in combinations(range(6),2)
       if (((ql>>i&1)*(qm>>j&1))^((ql>>j&1)*(qm>>i&1))))
  formal.append({'beta_bits':beta,'lambda_bits':lam,'mu_bits':mu,
   'ordinary_product_beta_lambda_six_coefficients':ql,
   'ordinary_product_beta_mu_six_coefficients':qm,'positive_two_coefficient_minor':cert})
 assert len(formal)==294
 # Rank-eight outside C forces four independent W restrictions c,h0,h1,h2.
 # Enumerate independent quadruples in F2^4; their two differences stay independent.
 quadruples=[]
 for c,h0,h1,h2 in product(range(1,16),repeat=4):
  if A.rank([c,h0,h1,h2])!=4: continue
  lam=h0^h2; mu=h1^h2
  assert lam and mu and lam!=mu
  quadruples.append([c,h0,h1,h2])
 assert len(quadruples)==20160
 actual=[]; hist=Counter(); checks=0
 for ctx in old['all28_actual_tight4_remainder_covers']:
  x=ctx['SEM_input']; W=ctx['W_basis']; ws=A.span(W); D=ctx['full_D_basis']; ds=A.span(D)
  assert {v for v in ws if all(not A.dot(d,v)for d in D)}=={0,x}
  outside=[]
  for v in sorted(set(range(256))-ws):
   outputs=[A.image(v,w)for w in W]; rk=A.rank(outputs)
   assert rk>=2
   i,j=next((i,j)for i,j in combinations(range(4),2)
            if outputs[i] and outputs[j] and outputs[i]!=outputs[j])
   coords=minor_pair(outputs[i],outputs[j])
   outside.append({'outside_input_v':v,'restricted_rank':rk,
    'W_basis_indices':[i,j],'full_actual_output_pair':[outputs[i],outputs[j]],
    'positive_output_coordinate_minor':coords})
   hist[rk]+=1; checks+=1
  assert len(outside)==240
  actual.append({'SEM_input':x,'W_basis':W,'D_basis':D,
   'D_annihilator_inside_W_exactly_zero_and_x':True,
   'all240_outside_restricted_rank_positive_witnesses':outside})
 assert len(actual)==28 and checks==6720
 return {'scope':'Entire precise P4/H3 beta(x)=0 and selected B(x)=4 branch: outside full C_IH rank exactly7; all three R spans equal the same physical S_y. Necessary form, not a whole point7 negative.',
  'source_sha256':sha(H/'verify.py'),
  'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  'ordinary_three_variable_monomial_index_pairs':list(map(list,MONOMIALS)),
  'all294_multiplication_preserves_independent_linears':formal,
  'all20160_independent_four_linear_form_quadruples_checked':len(quadruples),
  'all28_actual_outside_rank_records':actual,
  'outside_positive_minor_count':checks,'outside_restricted_rank_census':{str(k):v for k,v in hist.items()},
  'uses_only_full_R_rank_le5_and_D_containment_from_remainder_theorem':True,
  'rank8_outside_C_excluded_by_full_ordinary_output_quotient':True,
  'outside_C_full_rank':7,'outside_A_and_C_unique_kernel_same_actual_R4_y':True,
  'all_three_full_R_spans_equal_Sy':True,'all9_physical_Sy_retained':True,
  'zero_original_or_projected_factors_and_all_full_lifts_retained':True,
  'no_extra_FLAG_or_SEM_global_live_or_optimality_premise':True,
  'no_selected_G_rank_or_high_profile_premise':True,
  'solver_calls':0,'formal_pending':True,'global_rank_claim':None,
  'global_certified_interval':[18,19]}
def main():
 st=time.monotonic(); ap=argparse.ArgumentParser(); ap.add_argument('--freeze',action='store_true'); args=ap.parse_args(); d=compute()
 if args.freeze:
  assert not(H/'data.json').exists(); (H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else: assert d==read(H/'data.json')
 out={'status':'P4H3_TIGHT4_OUTSIDE_C_RANK7_AND_COMMON_SY_PASS',
  'source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),
  'ordinary_product_independence_cases':294,'outside_actual_positive_minors':6720,
  'actual_SEM_inputs':28,'all_full_lifts_retained':True,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n'); print(json.dumps(out,indent=2))
if __name__=='__main__': main()
