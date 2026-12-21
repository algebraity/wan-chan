"""Agent4 standalone local-rank/count/domain audit with literal full8-bit factors."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='a24702175a55b2cb9d0ff33d81acef6830671ad60855dd94281606b16cf2c025'
SOURCE='d4f6125f498d7044a604df1b7a232032ac5d1b1ed8eb9c079af5042df4424908'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_actual_central_E9',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 pencil=json.loads((P/'pencil_capacity18/data.json').read_text());pm={tuple(r['points']):r for r in pencil['pencils']}
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=d['all196_central_hyperplane_records'];assert len(records)==196
 expected=set()
 for x in sem:
  W=A.radical(x)
  es={frozenset(A.span([x,a,b]))for a,b in combinations(W-{0,x},2)if A.rank([x,a,b])==3}
  assert len(es)==7
  expected|={(x,E)for E in es}
 assert len(expected)==196 and {(r['SEM_input'],frozenset(A.span(r['central_E_basis3'])))for r in records}==expected
 stats=Counter();all_domains=0;domain_memberships=0;actual_cells=0;all_profiles=0
 for r in records:
  x,W,E=r['SEM_input'],r['radical_basis'],r['central_E_basis3']
  assert len(W)==4 and A.span(W)==A.radical(x)and len(E)==3 and E[0]==x and A.rank(E)==3 and A.span(E)<=A.span(W)
  points=r['all7_actual_points'];assert len(points)==7 and[r['local_input']for r in points]==list(range(1,8))
  ranks={};images={}
  for v,pr in enumerate(points,1):
   y=A.lin(E,v);rows=A.rows(y)
   assert pr=={'local_input':v,'physical_input':y,'actual_matrix_rows8':rows,'matrix_rank':A.rank(rows)}
   ranks[v]=A.rank(rows);images[v]=A.span(rows);actual_cells+=64
  ps=r['all7_actual_pencils'];assert len(ps)==7 and[z['normal_on_E']for z in ps]==list(range(1,8))
  floors={}
  for pr in ps:
   q=pr['normal_on_E'];phys=tuple(sorted(A.lin(E,v)for v in range(1,8)if not A.dot(q,v)))
   inherited=pm[phys];assert pr['physical_points']==list(phys)
   assert pr['ordinary_rank_lower']==inherited['rank']and pr['pencil_witness']==inherited['witness']
   floors[q]=inherited['rank']
  high=[pr for pr in ps if pr['ordinary_rank_lower']==10]
  if high:
   assert r['kind']=='INHERITED_PENCIL10'and r['ordinary_restriction_lower']==10 and r['rank10_witness']in high
   stats['inherited10']+=1;continue
  assert sorted(floors.values())==[6,6,8,8,8,8,8]
  assert r['kind']=='EIGHT_TERM_NONCONCISENESS'and r['ordinary_restriction_lower']==9
  allowed=[q for q in range(1,8)if floors[q]<8];assert len(allowed)==A.rank(allowed)==2
  assert r['allowed_first_covectors_for_8_terms']==allowed
  dead=r['nonzero_actual_input_killed_by_allowed_forms'];assert 1<=dead<8 and all(not A.dot(q,dead)for q in allowed)
  i,j=r['positive_actual_matrix_entry'];assert 0<=i<8 and 0<=j<8 and A.tr(A.lin(E,dead),1<<i,1<<j)==1
  odd=[q for q in range(1,8)if A.dot(q,1)];assert len(odd)==4 and all(floors[q]==8 for q in odd)
  assert odd==r['four_odd_covector_kernels_all_floor8']and r['every_9_term_expression_has_selected_center_weight']==4
  caps=[9-floors[q]for q in range(1,8)]
  # Enumerate all bounded multiplicity vectors, including repeats, without
  # accepting a supplied list of five survivors as complete.
  expected_profiles={}
  for ns in product(*(range(c+1)for c in caps)):
   if sum(ns)!=9:continue
   weights=[sum(n*A.dot(q,v)for q,n in enumerate(ns,1))for v in range(1,8)]
   if any(weights[v-1]<ranks[v]for v in range(1,8)):continue
   assert weights[0]==4
   tight=[v for v in range(1,8)if weights[v-1]==ranks[v]]
   first=[q for q,n in enumerate(ns,1)for _ in range(n)]
   expected_profiles[ns]=(first,weights,tight)
  supplied=r['complete_five_first_count_and_tight_domain_cases']
  assert len(supplied)==len(expected_profiles)==5
  assert {tuple(v['first_multiplicities_q1_to7'])for v in supplied}==set(expected_profiles)
  for pr in supplied:
   first,weights,tight=expected_profiles[tuple(pr['first_multiplicities_q1_to7'])]
   assert [pr['whole_term_sorted_first_list'],pr['all7_point_weights'],pr['all_tight_local_inputs']]==[first,weights,tight]
   domains=pr['full8_bit_opposite_slot_domain_bases'];assert len(domains)==9
   for q,bs in zip(first,domains):
    active=[v for v in tight if A.dot(q,v)]
    exact={c for c in range(256)if all(c in images[v]for v in active)}
    assert len(bs)==A.rank(bs)and A.span(bs)==exact
    # Directly check every full8-bit vector; no omitted lift coordinate.
    assert all((c in A.span(bs))==all(c in images[v]for v in active)for c in range(256))
    all_domains+=1;domain_memberships+=256
   all_profiles+=1
  stats['lower9']+=1
 assert stats==Counter(inherited10=112,lower9=84)
 assert all_profiles==d['all420_necessary_nine_term_first_count_cases']==420
 assert all_domains==d['all3780_full_opposite_slot_domains']==3780
 h4=d['all5_H4_outside_kernel_cases'];assert len(h4)==5 and {r['outside_kernel_weight']for r in h4}==set(range(1,6))
 for r in h4:
  t=r['outside_kernel_weight'];known=9-t
  assert r['third_point_weight']==t+4 and r['outside_C_zero_restrictions']==5-t
  assert r['tight_K4_C_zero_restrictions']==4 and r['total_known_C_zero_restrictions']==known
  assert r['status']==('NEGATIVE_SEM_LIVE13'if known>5 else'RETAIN')
 assert d['base_local_rank_theorem_uses_SEM12_FLAG_or_r18']is False
 assert d['H4_P_bound_uses_analytic_SEM_live13']is True
 assert d['point7_common_H_line_only_remaining_support_split_P_H']==[4,3]
 assert d['point7_remaining_selected_weights_from_prior_profile']==[4,6,7,8,9]
 assert d['rank10_not_claimed_for_low84_spaces']is True
 assert d['five_nine_term_count_cases_are_necessary_not_controls']is True
 assert d['all_full_factor_coordinates_zeros_repeats_retained']is True
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_CENTRAL_HYPERPLANE_LOWER9_AND_DOMAIN_COVER_PASS','data_sha256':DATA,
      'primary_source_sha256':SOURCE,'independent_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':ACT,'complete_actual_central_E_SET':196,'inherited_pencil10_spaces':112,
      'standalone_eight_term_contradictions':84,'actual_point_tensor_cells':actual_cells,
      'all_actual_pencil_records':196*7,'complete_necessary_nine_term_first_lists':all_profiles,
      'full_opposite_slot_domains':all_domains,'full8bit_domain_membership_checks':domain_memberships,
      'complete_H4_kernel_weight_cases':5,'generic_local_theorem_no_SEM12_FLAG_r18_premise':True,
      'H4_zero_budget_SEM13_live_premise_explicit':True,'five_first_lists_are_not_algorithms':True,
      'rank10_upgrade_not_claimed':True,'no_subject_or_predecessor_verifier_import':True,
      'all_full_lifts_zeros_repeats_retained':True,'primary_and_receipt_unchanged':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
