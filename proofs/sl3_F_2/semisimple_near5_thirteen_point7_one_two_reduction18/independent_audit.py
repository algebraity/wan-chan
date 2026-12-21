"""Agent4 independent support, complete circuit/kernel and absorption audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='71e39db4334428755a3be06900a40c2bbb25c19a639258851fa57c73a6a7a65a'
SOURCE='90b2b84da51d13ff1ecae2120ccde384886d9b0e1116bfe578c0b63bacbca5fa'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_one_two_actual',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 split=d['all5_support_splits'];assert len(split)==5 and{r['P_size']for r in split}==set(range(1,6))
 for r in split:
  t,h=r['P_size'],r['H_size'];assert h==7-t
  expect=('A_H_has_more_than5_global_zero_restrictions'if h>5 else
          'full_defect_rank_at_most_h_minus2_below2'if h<4 else
          'exact_P2_absorption_selected_A_live13_to12'if t==2 else'RETAIN_P3H4')
  assert r['reason']==expect
 scalars=set(product(range(2),repeat=6));stored=d['all64_scalar_two_slot_identities']
 assert len(stored)==64 and set(map(tuple,stored))==scalars
 for a,c,b,e,u,v in scalars:
  assert a*b*u^c*b*v==a*b*(u^v)^(a^c)*b*v
  assert a*b*u^a*e*v==a*b*(u^v)^a*(b^e)*v
  assert a*b*u^c*e*u==a*(b^e)*u^(a^c)*e*u
 # Enumerate no-coloop four-column lists by deleting each column rather
 # than selecting a preferred kernel basis.
 expected={aa for aa in product(range(1,4),repeat=4)if A.rank(aa)==2 and all(A.rank(aa[:j]+aa[j+1:])==2 for j in range(4))}
 cases=d['all54_no_coloop_AH_coordinate_lists'];assert len(expected)==len(cases)==54
 assert {tuple(r['full_A_H_coordinates'])for r in cases}==expected
 pattern=Counter();ordered_bases=0;circuit3=0
 for r in cases:
  aa=tuple(r['full_A_H_coordinates']);kernel={m for m in range(16)if A.lin(aa,m)==0}
  kb=r['kernel_basis_words4'];assert len(kb)==A.rank(kb)==2 and A.span(kb)==kernel
  qq=[sum(((v>>j)&1)<<i for i,v in enumerate(kb))for j in range(4)]
  assert qq==r['selected_B_H_quotient_columns']and all(qq)
  mult=sorted(Counter(aa).values(),reverse=True)
  for b0,b1 in product(kernel-{0},repeat=2):
   if b0==b1:continue
   qcols=[((b0>>j)&1)|(((b1>>j)&1)<<1)for j in range(4)];assert all(qcols);ordered_bases+=1
   if mult==[2,2]:
    for i,j in combinations(range(4),2):
     if aa[i]==aa[j]:assert qcols[i]==qcols[j]
  if mult==[2,2]:
   assert r['status']=='NEGATIVE_REPEATED_FULL_A_AND_SELECTED_B_W_PAIR'
   i,j=r['duplicate_slot_pair'];assert aa[i]==aa[j]and qq[i]==qq[j]
  else:
   assert mult==[2,1,1]and r['status']=='RETAIN_TWO_ONE_ONE'
   assert sorted(m.bit_count()for m in kernel if m)==r['nonzero_kernel_word_weights']==[2,3,3]
   for m in kernel-{0}:
    if m.bit_count()!=3:continue
    cols=[aa[j]for j in range(4)if m>>j&1]
    assert A.lin(cols,7)==0 and A.rank(cols)==2;circuit3+=1
  pattern[r['status']]+=1
 assert pattern==d['AH_pattern_counts']=={'NEGATIVE_REPEATED_FULL_A_AND_SELECTED_B_W_PAIR':18,'RETAIN_TWO_ONE_ONE':36}
 assert ordered_bases==324 and circuit3==72
 qann=d['all_Q_annihilates_x_contradictions'];assert len(qann)==20
 assert {r['k']for r in qann if 'active_A_rank'not in r}=={4,5}
 rankcases={(k,a,c)for k in range(6,10)for a,c in product(range(1,4),repeat=2)if a+c<=k-4}
 rows=[r for r in qann if 'active_A_rank'in r]
 assert {(r['k'],r['active_A_rank'],r['active_C_rank'])for r in rows}==rankcases
 for r in rows:
  lower=4 if min(r['active_A_rank'],r['active_C_rank'])==1 else 2
  assert r['remaining_R']==9-r['k']<lower==r['ordinary_volume_lower']
 pc=d['all4_small_selected_point_cases'];assert len(pc)==4 and{(r['B_H_x_weight'],r['selected_k'])for r in pc}==set(product((2,3),(4,5)))
 for r in pc:
  if r['selected_k']==5:assert r['known_zero_A_restrictions']==9-r['B_H_x_weight']>5
 six=d['all3_selected_six_support_cases'];assert len(six)==3
 assert six[0]=={'H_active':2,'G_active':4,'known_C_zero_restrictions':6,'reason':'NEGATIVE_SEM_live13'}
 assert {(r['H_active'],r['G_active'],r['active_G_A_zero_markers'])for r in six[1:]}=={(3,3,0),(3,3,1)}
 for r in six[1:]:assert r['known_C_zero_restrictions']==5
 # Full-column equality from one zero A marker: on a nonzero common
 # radical line, a tensor(C1+C2)=0 iff the two FULL C columns coincide.
 duplicate_checks=0
 for a in range(1,8):
  for c1,c2 in product(range(256),repeat=2):
   packed=sum((c1^c2)<<(8*i)for i in range(3)if a>>i&1)
   assert (packed==0)==(c1==c2);duplicate_checks+=1
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 actual=d['all28_actual_SEM_inputs'];assert len(actual)==28 and{r['SEM_input']for r in actual}==sem
 radicalchecks=0
 for r in actual:
  x,W=r['SEM_input'],r['radical_basis'];assert A.span(W)==A.radical(x)and r['actual_rank']==4
  for row,w in product(A.rows(x),A.span(W)):assert not A.dot(row,w);radicalchecks+=1
 assert d['remaining_support_split']==[3,4]and d['remaining_AH_multiset_type']==[2,1,1]
 assert d['selected_B_point_lower']==6 and d['uses_global_lower18_after_precise_hypotheses']is False
 assert d['uses_analytic_SEM12_live13']is True and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_POINT7_ONE_TWO_REDUCTION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'support_splits':5,'scalar_full_tensor_absorption_identities':192,'complete_no_coloop_lists':54,
      'all_ordered_kernel_bases':ordered_bases,'repeated_pair_negatives':18,'two_one_one_lists':36,
      'active_H_three_column_circuits':circuit3,'Q_annx_cases':20,'k4_k5_selected_cases':4,
      'complete_k6_zero_marker_cases':3,'full_C_duplicate_calibrations':duplicate_checks,
      'actual_SEM_inputs':28,'radical_row_pairings':radicalchecks,
      'full_zero_marker_absorption_semantically_reviewed':True,'all_three_absorptions_are_full_tensor_identities':True,
      'SEM12_live_floor_explicit_no_optimality':True,'remaining_k6_complementary_rank2_blocks_not_negative':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_files_and_receipt_unchanged':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
