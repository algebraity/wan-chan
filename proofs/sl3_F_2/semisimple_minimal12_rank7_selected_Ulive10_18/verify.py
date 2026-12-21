"""Rank-seven selected-pencil support cover and varying absorption identities."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,hashlib,json,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
spec=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def toggle(s,v):
 if v in s:s.remove(v)
 else:s.add(v)
def deps():
 ns=['semisimple_minimal12_rank7_Ulive18/data.json',
     'semisimple_minimal12_rank7_Ulive10_18/data.json',
     'semisimple_minimal12_inside_full_rank18/data.json',
     'semisimple_minimal12_tight4_obstruction18/data.json',
     'semisimple_near5_thirteen_balanced_point_lower8_18/data.json',
     'flag_near5_tight_four_obstruction18/data.json',
     'minimal_restriction_live18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in ns}|{str(HELPER.relative_to(ROOT)):HELPER_PIN}
def compute():
 assert sha(HELPER)==HELPER_PIN
 previous=json.loads((P/'semisimple_minimal12_rank7_Ulive10_18/data.json').read_text())
 dr={r['x']:r for r in json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']}
 geometry=[];types=Counter()
 for r in previous['all336_outside_quotient_geometries']:
  x,v=r['sem_input'],r['rank7_kernel_input'];U=A.span(r['U_basis']);Wv=A.radical(v)
  assert len(U)==4 and len(Wv)==16 and U<=Wv and A.rank(A.rows(v))==4
  assert A.span(r['W_v_basis'])==Wv
  AU={q for q in range(256)if all(not A.dot(q,u)for u in U)}
  AV={q for q in range(256)if all(not A.dot(q,u)for u in Wv)}
  assert A.span(r['AnnU_basis'])==AU and A.span(r['restriction_kernel_basis'])==AV
  assert len(AU)==64 and len(AV)==16 and AV<=AU
  projs={sum(A.dot(q,w)<<i for i,w in enumerate(r['W_v_basis']))for q in AU}
  assert len(projs)==4 and r['restriction_rank']==2
  assert all(A.tr(u,v,1<<j)==0 and A.tr(u,x,1<<j)==0 for u in U for j in range(8))
  vv=A.mul(A.mat(v),A.mat(v));kind='FLAG'if not any(vv)else'SEM'
  if kind=='SEM':assert vv==A.mat(v) and dr[v]['restriction_rank_lower']==12
  else:assert dr[v]['restriction_rank_lower']==13
  types[kind]+=1
  geometry.append(dict(r,rank4_kernel_type=kind,selected_own_Wv_live_lower=13,
                       own_floor_dependency='SEM_tight4_obstruction'if kind=='SEM'else'FLAG_restriction13',
                       balanced_five_dependency='SEM13_balanced_lower8'if kind=='SEM'else'FLAG_5_4_5_obstruction'))
 assert len(geometry)==336 and types=={'FLAG':168,'SEM':168}
 # Positions0..3 are T=the four dead selected-U J slots; 4,5 are L.
 L=(1<<4)|(1<<5);support=[];hist=Counter()
 for a,c in product(range(64),repeat=2):
  if a.bit_count()<5 or c.bit_count()<5:continue
  if a==63:kind='A6_forces_six_B_radical_zeros'
  elif c==63:kind='C6_forces_six_B_radical_zeros'
  elif a&L==L:kind='A5_contains_two_independent_C_radical_columns'
  elif c&L==L:kind='C5_contains_two_independent_A_radical_columns'
  elif a!=c:
   assert a|c==63;kind='different_five_supports_force_six_B_radical_zeros'
  else:
   assert a&15==15 and (a&L).bit_count()==1
   kind='same_five_support_is_forbidden_balanced_5_4_5'
  support.append({'A_v_support6':a,'C_v_support6':c,'exclusion':kind});hist[kind]+=1
 assert len(support)==49 and sorted(hist.values())==[2,2,6,7,8,24]
 # All nine-term nontrivial relations, with ordinary full A factors shifted.
 # An index pair(j,k) means (B_j|U tensor C_j) tensor A_k, in mode order.
 relations=[];identities=cover=0
 for h in range(1,512):
  hs=[j for j in range(9)if h>>j&1]
  if len(hs)<2:continue
  for p in hs:
   diff={(j,j)for j in range(9)}
   for j in range(9):
    if j==p:continue
    toggle(diff,(j,j))
    if h>>j&1:toggle(diff,(j,p))
   assert diff=={(j,p)for j in hs};identities+=1
  keep=[next(p for p in hs if p!=j)for j in range(9)]
  assert all(p!=j and h>>p&1 for j,p in enumerate(keep));cover+=9
  relations.append({'relation9':h,'all_allowed_removals':hs,'removal_retaining_each_slot':keep})
 assert len(relations)==502 and identities==2295 and cover==4518
 return {'scope':'SEM12 full-selected-J-rank7 and selected point>=5 force selected U-live at least10; not rank7 exclusion',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),
         'all336_actual_geometries':geometry,'kernel_type_counts':dict(types),
         'all49_eight_live_point_support_cases':support,'eight_live_exclusion_histogram':dict(hist),
         'all502_nontrivial_nine_live_relations':relations,'nine_live_absorption_identities':identities,
         'nine_live_retained_slot_witnesses':cover,'uses_new_SEM_tight4_obstruction':True,
         'uses_balanced_SEM13_lower8':True,'uses_FLAG_5_4_5_obstruction':True,
         'uses_universal_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,
         'solver_calls':0,'whole_rank7_excluded':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_RANK7_SELECTED_U_LIVE_AT_LEAST_TEN_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),
      'actual_geometries':336,'eight_live_support_cases':49,'nine_live_relations':502,
      'nine_live_absorption_identities':2295,'nine_live_retained_slot_witnesses':4518,
      'selected_U_live_lower':10,'uses_new_SEM_tight4_obstruction':True,
      'uses_balanced_SEM13_lower8':True,'uses_universal_noFLAG5':False,
      'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0,
      'whole_rank7_excluded':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
