"""Separate actual SEM/source5 orientation and MAX-only lower-nine composition audit."""
from pathlib import Path
from itertools import product,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={'verify.py':'71889628a19e6f3d27250c31fa18d523ad52a876c3cbd0a4eca243031345a903','data.json':'f78bf0bf96214f3a1d9f4078f81f9c96a6dc8fcb9b26b19bc60e199e24f52fc9','README.md':'fc1818ed85675c77b4625f450118a5b64d7b21c605e99459933b71c97299f369'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('max9_separate_legacy_provenance',ROOT/gp);ps,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('max9_separate_sparse_actual',ROOT/mp);T,_=M.actual();prim=[M.matrix_rows(v)for v in[2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(M.lin([p[i]for p in prim],v)for i in range(3))
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and M.rank(T[v])==4};records={r['actual_SEM_input_x']:r for r in d['all28_actual_SEM_point_matrix_calibrations']};assert set(records)==centers and len(centers)==28
 cells=0
 for x in sorted(centers,reverse=True):
  r=records[x];rows=[T[1<<i][x]for i in range(8)];W={v for v in range(256)if T[x][v]==0};N=M.ann(W);assert rows==r['full_actual_M_x_rows']and len(N)==len(W)==16 and x in W and M.span(rows)==N
  assert M.span(r['actual_N_x_basis'])==N and M.span(r['actual_W_x_basis'])==W
  m=r['positive_actual_rank4_minor'];ri,ci=m['row_indices'],m['column_indices'];assert len(ri)==len(set(ri))==len(ci)==len(set(ci))==4 and all(0<=i<8 for i in ri+ci)
  mm=[sum(M.dot(rows[i],1<<c)<<j for j,c in enumerate(ci))for i in ri];assert mm==m['literal_minor_rows']and M.rank(mm)==4;cells+=64
 rankrecords={(r['full_original_B_I_rank'],r['full_original_C_I_rank']):r for r in d['all4_full_original_active_span_rank_pairs']};assert set(rankrecords)==set(product((4,5),repeat=2))
 for (b,c),r in rankrecords.items():
  compatible=b+c<=9;selected=[i for i,k in[(1,b),(2,c)]if k==4]if compatible else[];assert r['compatible_with_five_term_rank4_slice']==compatible and r['all_available_selected_families']==selected
  if compatible:assert selected
 old=json.loads((H.parent/'semisimple_point5_opposite_point_lower8_18/data.json').read_text())
 for key in('selected_full_column_image_Nx_derived_from_matrix_defect','exact_five_original_selected_zero_slots_from_completion_live13','precise_outside_kernel_and_mu_alternatives_derived_from_full_actual_zero_slice'):assert old[key]
 # This old actual extraction was authored by this reviewer. Its completed
 # independent Agent2 review is an explicit trusted predecessor, not a newly
 # claimed independent proof of the old primary.
 prior=H.parent/'semisimple_point5_opposite_point_lower8_18';p=str((prior/'independent_audit.py').relative_to(ROOT));pin(p,'adafadf0e862b3ea3f5fad18fe8ae1c7dc39940676285936f741cfddaa09d594');p=str((prior/'independent_audit.json').relative_to(ROOT));pin(p,'9b6b4fc5910d6e11672770c7756fb2c0a4a0406fd10321ec69112e059969e1c3');assert json.loads((ROOT/p).read_text())['status'].endswith('PASS')
 MU0='semisimple_near5_thirteen_zero_mu_point8_obstruction18';MU1='semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
 for name,key in[(MU0,'precise_zero_mu_other_C_point_lower_bound'),(MU1,'precise_mu1_other_C_point_lower_bound')]:assert json.loads((H.parent/name/'data.json').read_text())[key]==9
 cases={(r['selected_family'],r['exact_original_outside_point_mu'],r['other_point_weight']):r for r in d['all76_exact_original_selected_mu_other_point_cases']};assert set(cases)==set(product((1,2),range(2),range(19)))
 for (s,mu,k),r in cases.items():assert r['source_family']==0 and r['other_family']==3-s and r['excluded']==(k<=8)and r['necessary_other_point_floor']==9 and r['mathematical_leaf']==(MU0 if mu==0 else MU1)
 profiles={(r['B_point'],r['C_point']):r for r in d['all361_original_opposite_point_profiles_and_conditional_orientation_maps']};assert set(profiles)==set(product(range(19),repeat=2));excluded=low=0
 for (b,c),r in profiles.items():
  assert r['source_A_point']==5 and r['excluded_by_max9']==(b<=8 and c<=8)and r['also_below_actual_rank4_floor']==(b<4 or c<4)
  expected=[]
  if b<=8:expected.append(dict(low_family=1,all_available_orientations_select=1,other_family=2,other_floor=9))
  if c<=8:expected.append(dict(low_family=2,all_available_orientations_select=2,other_family=1,other_floor=9))
  assert r['conditional_orientation_consequences']==expected;excluded+=r['excluded_by_max9'];low+=4<=b<=8 and 4<=c<=8
 assert excluded==81 and low==25 and not profiles[4,9]['excluded_by_max9']and not profiles[9,4]['excluded_by_max9']
 assert {(r['B_point'],r['C_point'])for r in d['all25_rank_floor_compatible_low_opposite_profiles_excluded']}==set(product(range(4,9),repeat=2))
 perms=list(permutations(range(3)));assert set(map(tuple,d['all6_complete_original_family_permutations']))==set(perms);symmetry=0
 for i,j,k in product(range(8),repeat=3):
  vec=[1<<i,1<<j,1<<k];value=M.dot(T[vec[0]][vec[1]],vec[2])
  for p in perms:assert M.dot(T[vec[p[0]]][vec[p[1]]],vec[p[2]])==value;symmetry+=1
 assert symmetry==3072 and d['zero_mu_and_mu1_precise_other_point_lowers']==[9,9]and d['source_point5_implies_MAX_opposite_point_at_least9']and not d['both_opposite_points_individually_at_least9_claim']and not d['selected_own_point_lower9_claim']and not d['production_admitted']and d['global_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_SEM_POINT5_MAX_OPPOSITE_LOWER9_COMPOSITION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],authenticated_unique_file_pins=len(pins),all28_actual_SEM_matrices_and_positive4minors_checked=True,literal_point_matrix_coefficients_checked=cells,all4_original_rank_pairs_and_every_available_zero_orientation_checked=True,all76_original_selected_mu_other_weight_cases_checked=True,all361_full_opposite_profiles_and_conditional_orientation_maps_checked=True,all25_rank_floor_compatible_low_profiles_excluded=True,all6_original_whole_factor_permutations_and3072_tensor_coefficients_checked=True,MAX_opposite_point_floor=9,both_opposite_point_individual_lower9_claim=False,selected_own_point_lower9_claim=False,old_point5_extraction_predecessor_was_authored_by_current_reviewer=True,completed_Agent2_independent_review_of_old_extraction_authenticated=True,no_new_independent_reproof_of_own_old_predecessor_claimed=True,all_new_composition_actual_and_scalar_checks_separately_rebuilt=True,complete_dependency_graph=graph,original_full_factors_same_slot_sets_and_all_zero_radical_orientations_retained=True,no_subject_verifier_actual_helper_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
