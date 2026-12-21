"""Actual SEM hyperplane action rank >=6, and zero-mu weight-nine exclusion.

No solver: complete length-five first-code covers, tight full matrix-image
domains, and 48-bit linear separating functionals only.
"""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent
ACTUAL=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
APIN='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
s=importlib.util.spec_from_file_location('owned_actual_sem_action',ACTUAL)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
FIRSTS=list(combinations_with_replacement(range(1,8),5))
assert len(FIRSTS)==462
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(bs):return A.span(bs)
def rank(bs):return A.rank(bs)
def dot(a,b):return A.dot(a,b)
def lin(bs,u):return A.lin(bs,u)
def basis(vs):return A.basis(vs)
def intersection(bs,cs):return basis(span(bs)&span(cs))
def membership(gs,t):
 piv={}
 for g in gs:
  while g:
   k=g.bit_length()-1
   if k in piv:g^=piv[k]
   else:piv[k]=g;break
 r=t
 for k in sorted(piv,reverse=True):
  if r>>k&1:r^=piv[k]
 if not r:return None
 h=1<<(r.bit_length()-1)
 for k in sorted(piv):
  if dot(h,piv[k]):h|=1<<k
 assert dot(h,t)and all(not dot(h,g)for g in gs)
 return h
def generators(first,domains):
 gs=[]
 for q,ds in zip(first,domains):
  for b,c in product(ds,repeat=2):
   m=sum(((b>>i&1)*(c>>j&1))<<(4*i+j)for i,j in product(range(4),repeat=2))
   gs.append(sum(m<<(16*k)for k in range(3)if q>>k&1))
 return gs
def scalar_profile_exhaustion():
 profiles=[]
 for p,q in product(range(1,4),range(1,5)):
  if p+q<=5 and q>=3:profiles.append([p,q])
 assert profiles==[[1,3],[1,4],[2,3]]
 return {'before_inherited_q3_exclusion':profiles,'after_inherited_q3_exclusion':[[1,4]],
         'remaining_G_slots':4,'actual_partial_volume_rank_lower':4,
         'G_full_C_columns_forced_into_actual_output_space_D3':True,
         'remaining_I_slots_on_action_restriction':5,'actual_action_rank_lower':6}
def compute():
 assert sha(ACTUAL)==APIN
 dirs=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']
 sems=[r for r in dirs if r['type']=='semisimple_rank_four'];assert len(sems)==28
 records=[];census=Counter();duals=pairings=firstfail=0
 for sr in sems:
  x=sr['x'];W=sr['radical_basis'];ws=span(W);assert len(ws)==16 and x in ws
  assert rank(A.rows(x))==4
  assert ws=={v for v in range(256)if all(not dot(q,v)for q in A.rows(x))}
  D=basis([A.image(a,b)for a,b in product(W,repeat=2)]);assert len(D)==3
  KD={v for v in range(256)if all(not dot(d,v)for d in D)};assert len(KD)==32 and ws&KD=={0,x}
  O=[]
  for v in sorted(KD):
   if v not in span(W+O):O.append(v)
  assert len(O)==4 and span(W+O)==set(range(256)) and span(O)<=KD
  coord={lin(W,z):z for z in range(16)};xc=coord[x];es=[]
  for alpha in range(1,16):
   if dot(alpha,xc):continue
   E=basis({w for w in ws if not dot(alpha,coord[w])});assert len(E)==3 and x in span(E)
   target=sum(dot(A.image(e,b),c)<<(16*i+4*j+k)for i,e in enumerate(E)for j,b in enumerate(O)for k,c in enumerate(O))
   ms={v:[sum(dot(A.image(lin(E,v),b),c)<<j for j,c in enumerate(O))for b in O]for v in range(1,8)}
   ranks={v:rank(rs)for v,rs in ms.items()};hist=Counter(ranks.values())
   assert hist in({2:5,4:2},{2:3,4:4});census[tuple(sorted(hist.items()))]+=1
   assert sum(ranks.values())in(18,22)
   failures=[];leaves=[]
   for index,first in enumerate(FIRSTS):
    weights={v:sum(dot(q,v)for q in first)for v in range(1,8)}
    bad=next((v for v in range(1,8)if weights[v]<ranks[v]),None)
    if bad is not None:
     failures.append(bad);firstfail+=1;continue
    failures.append(0)
    # Every point-valid list has no selected rank-two/weight-three slice.
    assert all(not(ranks[v]==2 and weights[v]==3)for v in range(1,8))
    tight=[v for v in range(1,8)if weights[v]==ranks[v]]
    domains=[[1,2,4,8]for _ in first]
    for v in tight:
     for t,q in enumerate(first):
      if dot(q,v):domains[t]=intersection(domains[t],ms[v])
    # Explicit full-domain membership: every active vector lies in each
    # required tight matrix image, and every such vector is retained.
    for t,q in enumerate(first):
     expected={b for b in range(16)if all(b in span(ms[v])for v in tight if dot(q,v))}
     assert span(domains[t])==expected
    gs=generators(first,domains);f=membership(gs,target);assert f is not None and 0<f<1<<48
    assert dot(f,target)and all(not dot(f,g)for g in gs)
    leaves.append({'first_multiset_index':index,'fixed_first':list(first),
                   'tight_input_coordinates':tight,'full_opposite_slot_domains':domains,
                   'separator48':f,'full_slot_matrix_generator_count':len(gs)})
    duals+=1;pairings+=len(gs)
   expected_count=4 if hist=={2:5,4:2}else 0
   assert len(leaves)==expected_count and failures.count(0)==expected_count
   es.append({'line_alpha_on_W':alpha,'hyperplane_basis3':E,'target48':target,
              'all7_action_slice_rows4':{str(v):ms[v]for v in range(1,8)},
              'all7_action_slice_ranks':{str(v):ranks[v]for v in range(1,8)},
              'point_matrix_rank_sum':sum(ranks.values()),
              'all462_point_failure_witnesses_or_zero':failures,
              'all_point_valid_first_cases':leaves})
  assert len(es)==7
  records.append({'SEM_input':x,'W_basis':W,'full_D3_output_basis':D,
                  'four_input_basis_in_kerD_complementary_to_W':O,'all7_hyperplane_action_obstructions':es})
 assert census=={((2,5),(4,2)):84,((2,3),(4,4)):112}
 assert duals==336 and firstfail==196*462-336
 deps={str(ACTUAL.relative_to(ROOT)):APIN}
 for n in ['semisimple_near5_thirteen_zero_mu_large_support18','semisimple_near5_thirteen_zero_mu_small_support18','semisimple_minimal12_exclusion18']:
  for fn in ('data.json','verify.py'):
   p=P/n/fn;deps[str(p.relative_to(ROOT))]=sha(p)
 p=P/'minimal_restriction_live18/data.json';deps[str(p.relative_to(ROOT))]=sha(p)
 return {'scope':'All196 actual SEM hyperplane action restrictions have ordinary rank>=6; composes reviewed large-support normal form to exclude precise zero-mu Cx9.',
         'field':'F2','source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,
         'all462_nonzero_first_multisets_length5':[list(q)for q in FIRSTS],
         'all28_actual_SEM_records':records,'total_action_restrictions':196,
         'rank_census_counts':{'five_rank2_two_rank4':84,'three_rank2_four_rank4':112},
         'first_multiset_point_failure_count':firstfail,'linear_negative_cases':duals,
         'dual_generator_pairings':pairings,'branch_composition':scalar_profile_exhaustion(),
         'core_lower_bound_uses_SEM12_closure':False,'zero_mu_branch_exclusion_uses_SEM12_closure':True,
         'inherits_analytic_FLAG_chain_only_in_branch_composition':True,
         'all_zero_and_repeated_factors_retained':True,'global_minimum_six_assumed':False,
         'uses_global_lower18':False,'requires_rank_one_minor_leaf':False,'solver_calls':0,
         'formal_pending':True,'whole_zero_mu_branch_excluded':False,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ACTUAL196_HYPERPLANE_ACTION_RANK6_AND_ZERO_MU_POINT9_OBSTRUCTION_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
      'actual_SEM_inputs':28,'hyperplane_action_restrictions':196,
      'complete_first_multisets_per_action':462,'first_point_failures':d['first_multiset_point_failure_count'],
      'linear_separators':336,'dual_generator_pairings':d['dual_generator_pairings'],
      'zero_mu_other_point9_excluded':True,'core_uses_SEM12_closure':False,
      'branch_uses_analytic_SEM12_closure':True,'solver_calls':0,'formal_pending':True,
      'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
