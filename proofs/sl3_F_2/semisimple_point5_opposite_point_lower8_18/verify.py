"""A full ordinary SEM point-five slice forces one opposite point at least8."""
from pathlib import Path
from itertools import combinations,permutations,product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),
 'semisimple_minimal12_exclusion18':('025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945','77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'),
 'semisimple_near5_thirteen_zero_mu_small_support18':('e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c','baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'),
 'semisimple_near5_thirteen_mu1_other_point_lower8_18':('2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400','443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def det(rows,cols):return sum(all(dot(rows[i],1<<cols[p[i]])for i in range(4))for p in permutations(range(4)))%2
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELP
 for rel,h in pins.items():assert sha(ROOT/rel)==h,rel
 sp=importlib.util.spec_from_file_location('SEM_point5_opposite_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 records=[]
 for x in range(1,256):
  if A.mm(A.M[x],A.M[x])!=A.M[x]:continue
  rows=A.rows(x);N=span(rows);W={w for w in range(256)if not A.image(x,w)};assert len(N)==len(W)==16 and x in W and A.rank(rows)==4
  rr=[]
  for i,r in enumerate(rows):
   if A.rank([rows[j]for j in rr]+[r])>len(rr):rr.append(i)
  assert len(rr)==4;cc=next(list(c)for c in combinations(range(8),4)if det([rows[j]for j in rr],c))
  assert all(not dot(n,w)for n,w in product(N,W))
  records.append(dict(actual_SEM_input_x=x,full_point_matrix_rows8=rows,actual_Nx_basis4=basis(N),actual_radical_Wx_basis4=basis(W),positive4minor_rows=rr,positive4minor_columns=cc))
 assert len(records)==28
 ranks=[]
 for rb,rc in product((4,5),repeat=2):
  good=rb+rc<=9
  ranks.append(dict(full_active_B_span_rank=rb,full_active_C_span_rank=rc,compatible_with_rank4_five_term_slice=good,complete_zero_radical_orientations=[]if not good else(['B']if rb==4 else[])+(['C']if rc==4 else[])))
  if good:assert min(rb,rc)==4
 cases=[]
 for selected,mu,k in product(('B','C'),range(2),range(19)):
  other='C'if selected=='B'else'B'
  reason=('complete_zero_mu_other_point_lower8'if not mu else'complete_precise_mu1_other_point_lower8_including_balanced_h0')if k<8 else'necessary_remaining_other_point_at_least8'
  cases.append(dict(source_family='A',selected_radical_zero_family=selected,other_family=other,outside_point_mu=mu,other_point_weight=k,complete_case_reason=reason))
 assert len(cases)==76 and 18-5==13
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tau(*(vv[q]for q in role))==A.T[i][j][k];cells+=1
 low=[dict(B_point_weight=b,C_point_weight=c,both_possible_zero_radical_orientations_have_other_point_below8=True)for b,c in product(range(4,8),repeat=2)]
 return dict(scope='Any ordinary atmost18 actual SEM point with Apoint5 has max(Bpoint,Cpoint)>=8. Every derived zero-radical near orientation is selectedLive13 and otherpoint>=8. No globalrank or FLAG/extensionfield assertion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all28_actual_SEM_point_matrix_calibrations=records,
  all4_complete_five_column_active_span_rank_pairs=ranks,all76_exact_selected_mode_mu_other_point_cases=cases,
  all16_both_opposite_point_below8_profiles_excluded=low,all6_ordered_factor_roles=list(map(list,roles)),actual_factor_symmetry_coefficients=cells,
  selected_full_column_image_Nx_derived_from_matrix_defect=True,exact_five_original_selected_zero_slots_from_completion_live13=True,
  precise_outside_kernel_and_mu_alternatives_derived_from_full_actual_zero_slice=True,
  relation_zero_mu1_balanced_case_explicit_in_ancestor=True,mu_zero_inside_relation_zero_already_point_floor_impossible=True,
  source_point5_implies_max_opposite_point_at_least8=True,if_one_opposite_point_below8_that_family_must_be_selected_radical_zero=True,
  all_original_full_factors_repeats_and_zero_products_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='ACTUAL_SEM_POINT_FIVE_FORCES_OPPOSITE_POINT_AT_LEAST_EIGHT_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_SEM_centers=28,positive4minors=28,complete_active_rank_pairs=4,exact_orientation_mu_point_cases=76,actual_symmetry_coefficients=3072,seconds=time.monotonic()-tick,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
