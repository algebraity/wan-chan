"""Precise point-seven active-rank(1,2) support and circuit reduction."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PINNED={
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':'849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':'6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 for rel,pin in PINNED.items():assert sha(P/rel)==pin
 sp=importlib.util.spec_from_file_location('one_two_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
 A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 support=[]
 for t in range(1,6):
  h=7-t
  if h>5:reason='A_H_has_more_than5_global_zero_restrictions'
  elif h-2<2:reason='full_defect_rank_at_most_h_minus2_below2'
  elif t==2:reason='exact_P2_absorption_selected_A_live13_to12'
  else:assert(t,h)==(3,4);reason='RETAIN_P3H4'
  support.append({'P_size':t,'H_size':h,'reason':reason})
 identities=[]
 for a1,a2,b1,b2,c1,c2 in product(range(2),repeat=6):
  same_b=a1*b1*c1 ^ a2*b1*c2
  rewrite=a1*b1*(c1^c2) ^ (a1^a2)*b1*c2
  assert same_b==rewrite
  same_a=a1*b1*c1 ^ a1*b2*c2
  rewrite2=a1*b1*(c1^c2) ^ a1*(b1^b2)*c2
  assert same_a==rewrite2
  same_c=a1*b1*c1 ^ a2*b2*c1
  rewrite3=a1*(b1^b2)*c1 ^ (a1^a2)*b2*c1
  assert same_c==rewrite3
  identities.append([a1,a2,b1,b2,c1,c2])
 AHcases=[];counter=Counter()
 for aa in product(range(1,4),repeat=4):
  if A.rank(aa)!=2:continue
  rel=[m for m in range(16)if A.lin(aa,m)==0]
  kb=A.basis(rel);assert len(kb)==2
  qq=[sum((r>>j&1)<<i for i,r in enumerate(kb))for j in range(4)]
  if not all(qq):continue
  mult=sorted(Counter(aa).values(),reverse=True)
  if mult==[2,2]:
   pair=next([i,j]for i in range(4)for j in range(i+1,4)if aa[i]==aa[j])
   assert qq[pair[0]]==qq[pair[1]]
   kind='NEGATIVE_REPEATED_FULL_A_AND_SELECTED_B_W_PAIR'
   extra={'duplicate_slot_pair':pair}
  else:
   assert mult==[2,1,1]
   assert sorted(r.bit_count()for r in rel if r)==[2,3,3]
   kind='RETAIN_TWO_ONE_ONE';extra={'nonzero_kernel_word_weights':[2,3,3]}
  counter[kind]+=1
  AHcases.append({'full_A_H_coordinates':list(aa),'kernel_basis_words4':kb,
                  'selected_B_H_quotient_columns':qq,'status':kind,**extra})
 assert dict(counter)=={'NEGATIVE_REPEATED_FULL_A_AND_SELECTED_B_W_PAIR':18,
                        'RETAIN_TWO_ONE_ONE':36}
 qannx=[]
 for k in range(4,10):
  if k==4:qannx.append({'k':k,'reason':'positive_A_K_W_contradicts_tight4'});continue
  if k==5:qannx.append({'k':k,'reason':'positive_C_defect_else_oriented_mu0_h5_negative'});continue
  for a,c in product(range(1,4),repeat=2):
   if a+c>k-4:continue
   m=min(a,c);assert m<=2
   lower=4 if m==1 else 2
   assert 9-k<lower
   qannx.append({'k':k,'active_A_rank':a,'active_C_rank':c,
                 'remaining_R':9-k,'ordinary_volume_lower':lower,
                 'reason':'K_opposite_kernel_leaves_too_few_R'})
 pointcases=[]
 for m in [2,3]:
  pointcases.append({'B_H_x_weight':m,'selected_k':4,'reason':'active_C_H_x1_contradicts_tight4'})
  zeros=4+5-m;assert zeros>5
  pointcases.append({'B_H_x_weight':m,'selected_k':5,'known_zero_A_restrictions':zeros,
                     'reason':'near5_forces_A_K_W_zero_global_zero_budget_negative'})
 six=[]
 for m in [2,3]:
  zeros=2+6-m
  if zeros>5:six.append({'H_active':m,'G_active':6-m,'known_C_zero_restrictions':zeros,'reason':'NEGATIVE_SEM_live13'})
  else:
   assert m==3
   for azero in [0,1]:
    six.append({'H_active':3,'G_active':3,'active_G_A_zero_markers':azero,
                'known_C_zero_restrictions':5,
                'reason':'NEGATIVE_full_C_duplicate_selected_A_absorption' if azero else
                         'RETAIN_full_H_A_and_active_G_C_three_circuits'})
 actual=[]
 for r in read(P/'semisimple_near5_thirteen_zero_mu_small_support18/data.json')['all28_actual_SEM_records']:
  x,W=r['SEM_input'],r['W_basis']
  assert A.rank(A.rows(x))==4
  assert all(not A.dot(A.image(x,v),w)for v,w in product(range(256),A.span(W)))
  actual.append({'SEM_input':x,'radical_basis':W,'actual_rank':4})
 return {'scope':'Precise mu1 point7 active-rank(1,2) forces P3H4, no2+2 H type, selected Bx>=6; Bx6 has two complementary fullrank2 circuit blocks. Not a point7 exclusion.',
         'source_sha256':sha(HERE/'verify.py'),
         'immutable_dependencies':{str((P/p).relative_to(ROOT)):v for p,v in PINNED.items()},
         'all5_support_splits':support,'all64_scalar_two_slot_identities':identities,
         'all54_no_coloop_AH_coordinate_lists':AHcases,'AH_pattern_counts':dict(counter),
         'all_Q_annihilates_x_contradictions':qannx,'all4_small_selected_point_cases':pointcases,
         'all3_selected_six_support_cases':six,'all28_actual_SEM_inputs':actual,
         'P2H5_excluded_by_full_two_slot_absorption':True,
         'remaining_support_split':[3,4],'remaining_AH_multiset_type':[2,1,1],
         'selected_B_point_lower':6,'uses_analytic_SEM12_live13':True,
         'uses_global_lower18_after_precise_hypotheses':False,
         'all_full_lifts_zero_repeats_retained_until_derived_rank_exclusions':True,
         'solver_calls':0,'formal_pending':True,'global_rank_claim':None,
         'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(HERE/'data.json')
 out={'status':'MU1_POINT7_ONE_TWO_REDUCTION_PASS','source_sha256':sha(HERE/'verify.py'),
      'data_sha256':sha(HERE/'data.json'),'support_splits':5,'AH_coordinate_lists':54,
      'two_plus_two_pair_negatives':18,'remaining_two_one_one_lists':36,
      'selected_B_point_lower':6,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
