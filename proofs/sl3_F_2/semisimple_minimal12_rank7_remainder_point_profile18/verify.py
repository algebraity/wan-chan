"""Rank7 common-remainder point-profile calibration; exact binary supports, no solver."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual_packed',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():
 ns=['semisimple_minimal12_rank7_common_remainder_span18/data.json',
     'minimal_restriction_live18/data.json','flag_near5_tight_four_obstruction18/data.json',
     'semisimple_minimal12_tight4_obstruction18/data.json',
     'semisimple_near5_thirteen_balanced_point_lower8_18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in ns}|{str(HELPER.relative_to(ROOT)):HP}
def compute():
 assert sha(HELPER)==HP
 parent=json.loads((P/'semisimple_minimal12_rank7_common_remainder_span18/data.json').read_text())
 assert sha(P/'semisimple_minimal12_rank7_common_remainder_span18/data.json')=='243fc889578984cf62568831fb6bf9118f10efd981c8c3bf7452d60d6d61e77e'
 actual=[];seen=set();types=Counter()
 for g in parent['all336_rank7_common_span_records']:
  x,v,U=g['SEM_input'],g['rank7_kernel_input'],g['outside_common_kernel_U_basis']
  assert len(U)==A.rank(U)==2
  rows={r['common_U_kernel_point_y']:r for r in g['all6_active_A_lines']}
  assert set(rows)==A.span(U)-{0}
  for y,r in sorted(rows.items()):
   key=(x,v,y);assert key not in seen;seen.add(key)
   Sy=A.span(r['common_full_R_span_basis']);AnnY=A.span(A.rows(y))
   assert A.rank(A.rows(y))==4 and len(Sy)==32 and len(AnnY)==16
   assert AnnY<=Sy and {a for a in Sy if not A.dot(a,y)}==AnnY
   assert {A.dot(a,y)for a in Sy}=={0,1}
   assert all(not A.dot(a,x)and not A.dot(a,v)for a in Sy)
   flag=not any(A.mul(A.mat(y),A.mat(y)));kind='FLAG'if flag else'SEM';types[kind]+=1
   assert y in A.radical(x)and x!=y and x^y
   actual.append({'SEM_input':x,'selected_rank7_kernel_input':v,'common_point_y':y,
                  'point_type':kind,'point_rank':4,'other_paired_point_rank':A.rank(A.rows(x^y)),
                  'common_full_R_span_basis':r['common_full_R_span_basis']})
 assert len(actual)==1008 and types=={'FLAG':336,'SEM':672}
 # All six-slot outer supports satisfying point floors and the tight4 implications.
 outer=[]
 for a,c in product(range(64),repeat=2):
  if a.bit_count()<4 or c.bit_count()<4:continue
  if a.bit_count()==4 and a&c:continue
  if c.bit_count()==4 and a&c:continue
  assert a.bit_count()>=5 and c.bit_count()>=5;outer.append([a,c])
 assert len(outer)==49
 survivors=[]
 for a,c in outer:
  for b in range(1,64):
   # Near5 + full rank-five opposite active map forces B=0 there.
   if a.bit_count()==5 and a&b:continue
   if c.bit_count()==5 and c&b:continue
   # A nonzero full R column forbids a unit vector in either full-column kernel.
   if (b&c).bit_count()==1 or (b&a).bit_count()==1:continue
   # The B relation a*c must evaluate to zero at y.
   if (a&c&b).bit_count()%2:continue
   survivors.append({'a6':a,'b6':b,'c6':c})
 assert len(survivors)==37
 near=[r for r in survivors if r['a6']!=63 or r['c6']!=63]
 assert len(near)==6 and all(r['a6']==r['c6']==(63^r['b6'])and r['b6'].bit_count()==1 for r in near)
 paired=[]
 for r in near:
  kk=[k for k in range(7)if k+1>=4 and 7-k>=4];assert kk==[3]
  paired.append(dict(r,selected_K_y_count=3,selected_y_weight=4,selected_x_plus_y_weight=4))
 all6=[r for r in survivors if r['a6']==r['c6']==63]
 assert len(all6)==31 and all(r['b6'].bit_count()in(2,4,6)for r in all6)
 repeated=[r for r in all6 if r['b6'].bit_count()==2];assert len(repeated)==15
 final=[r for r in all6 if r['b6'].bit_count()in(4,6)];assert len(final)==16
 selected=[]
 for r in final:
  w=r['b6'].bit_count()
  for k in range(64):
   by=w+k.bit_count();bz=w+6-k.bit_count()
   if by<4 or bz<4:continue
   if by in(4,5):
    # Each selected-active R column has both opposite y evaluations one;
    # tight4/near5 cannot annihilate y on an opposite active block.
    assert w>=4 and r['b6']!=0
    continue
   selected.append({'b_R_y6':r['b6'],'b_K_y6':k,'selected_y_weight':by,'selected_x_plus_y_weight':bz})
 assert len(selected)==919 and all(r['selected_y_weight']>=6 for r in selected)
 return {'scope':'SEM12 own6 plus selected full J rank7; common y has opposite weights6, selected>=6, R first XOR0, B_R(y)weight4or6; not branch exclusion',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),'all1008_actual_point_records':actual,
         'all49_outer_support_pairs_after_tight4':outer,'all37_nonunit_kernel_support_candidates':survivors,
         'all6_near5_patterns_excluded_by_actual_point4_theorems':paired,
         'all15_weight2_patterns_excluded_by_minimal_pair_independence':repeated,
         'all16_final_remainder_support_patterns':final,'all919_necessary_selected_K_R_y_supports':selected,
         'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,
         'full_rank8_selected_branch_covered':False,'solver_calls':0,'whole_rank7_branch_excluded':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_RANK7_COMMON_POINT_PROFILE_PARITY_PASS','source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'actual_point_records':1008,'complete_outer_support_pairs':49,'complete_nonunit_support_patterns':37,'near5_support_patterns_excluded':6,'weight2_duplicate_pair_patterns_excluded':15,'final_remainder_point_patterns':16,'selected_K_R_support_patterns':919,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'whole_rank7_branch_excluded':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
