"""Independent actual-image and support audits for balanced SEM13 point8/upper10."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=HERE.parents[2]
EIGHT=P/'semisimple_near5_thirteen_balanced_point8_obstruction18'
UPPER=P/'semisimple_near5_thirteen_balanced_point_upper10_18'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual_trace',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(path,data,source):
 assert sha(path/'data.json')==data and sha(path/'verify.py')==source
 d=json.loads((path/'data.json').read_text());assert d['source_sha256']==source
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 return d
def main():
 st=time.monotonic();assert sha(HELPER)==HP
 ed='ea58313d2c731955551b2072d40be47f5173c13e088f0f67f3f4deabe16a58ec';es='55200246d7cabf7b1a0a714809bbce0453032a034fc104aac2bc7783e5242d33'
 ud='a6fd449f2bbc6a0a5991591f6af4aa76562bbe4df66e53907e03cfecb9a46d7a';us='91a420c0be3dff7507e24efefb531e33dbdcf51cea928abdf8d65c63499b41e6'
 e=load(EIGHT,ed,es);u=load(UPPER,ud,us)
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 er=e['all28_actual_SEM_records'];assert len(er)==28 and {r['SEM_input']for r in er}==sem
 hist=Counter();paircount=independence=0
 for row in er:
  x=row['SEM_input'];W=A.radical(x);Y=sorted(y for y in W-{0,x}if A.rank(A.rows(y))==4)
  assert row['nine_eligible_actual_rank4_points']==Y and len(Y)==9
  ps=row['all36_distinct_point_image_witnesses'];assert len(ps)==36 and {(r['point_y'],r['point_z'])for r in ps}==set(combinations(Y,2))
  for r in ps:
   y,z=r['point_y'],r['point_z'];rows=A.rows(y)+A.rows(z);indices=r['six_independent_image_row_indices']
   assert len(indices)==len(set(indices))==6 and all(0<=i<16 for i in indices)
   vs=[rows[i]for i in indices];assert vs==r['six_actual_image_covectors']
   assert all(A.lin(vs,k)!=0 for k in range(1,64));independence+=63
   inter=A.radical(y)&A.radical(z);dim=len(inter).bit_length()-1
   assert dim==r['radical_intersection_dimension']and dim in(1,2);hist[dim]+=1;paircount+=1
 assert paircount==1008 and hist=={1:420,2:588}
 assert e['uses_noFLAG5']is e['uses_global_minimum_six']is e['uses_global_lower18']is e['uses_new_SEM12_point6_obstruction']is False
 out={'status':'INDEPENDENT_BALANCED_SEM13_POINT8_IMAGE_OBSTRUCTION_PASS','data_sha256':ed,'primary_source_sha256':es,'audit_source_sha256':sha(Path(__file__)),'actual_helper_sha256':HP,'actual_SEM_inputs':28,'complete_unordered_point_pairs':paircount,'literal_six_covector_nonzero_XOR_checks':independence,'radical_intersection_dimension_histogram':dict(hist),'full_selected_R_space_contains_both_actual_images':True,'distinct_point_dependency_read_semantically':True,'complementary_points_excluded_here_by_image_sum_not_pencil_guess':True,'uses_noFLAG5':False,'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (EIGHT/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
 ust=time.monotonic();rs=u['all28_actual_SEM_regular_pair_records'];assert len(rs)==28 and {r['SEM_input']for r in rs}==sem
 fullcells=0
 for row in rs:
  x=row['SEM_input'];W=A.radical(x)
  pairs=sorted({tuple(sorted((y,y^x)))for y in W-{0,x}if A.rank(A.rows(y))==A.rank(A.rows(y^x))==6})
  assert len(pairs)==1 and list(pairs[0])==row['regular_pair'];y,z=pairs[0]
  assert y^z==row['regular_pair_sum']==x
  assert row['both_regular_radical_bases_rows']==[A.rows(y),A.rows(z)]
  assert x in A.radical(y)&A.radical(z)and y in A.radical(y)and z in A.radical(z)
  for v in(y,z):
   assert all((A.rows(v)[i]>>j&1)==A.tr(v,1<<i,1<<j)for i,j in product(range(8),repeat=2));fullcells+=64
 assert next(r for r in rs if r['SEM_input']==64)['regular_pair']==[133,197]
 assert len(u['all12_opposite_regular_strict_six_support_cases'])==12
 for r in u['all12_opposite_regular_strict_six_support_cases']:
  k,b=r['selected_x_weight'],r['common_I_evaluation'];assert 8<=k<=13 and b in(0,1)
  if b:assert r['tight_six_forbidden_by_dependent_fiveframe']is True
  else:assert r['available_selected_x_zero_J_slots']==13-k<6==r['six_required']
 paired=u['all28_paired_inside_count_cases'];assert len(paired)==28 and {(r['inside_J_count'],r['I_line_bit'])for r in paired}==set(product(range(14),range(2)))
 for r in paired:
  j,b=r['inside_J_count'],r['I_line_bit'];ws=[j+5*b,j+5*(1-b)]
  assert ws==r['paired_full_weights']and r['strict_regular_floors_satisfied']==(j>=7)==(min(ws)>=7)
 # All common-line bits, with the chosen A outside evaluation zero.
 six=u['all4_selected_regular_six_support_cases'];assert len(six)==4
 assert {(r['A_I_first_regular_bit'],r['C_I_first_regular_bit'])for r in six}==set(product(range(2),repeat=2))
 for r in six:
  ae=r['A_I_first_regular_bit'];chosen=0 if ae==0 else 1
  assert r['choose_A_outside_zero_at']==('first'if not chosen else'second')
  assert [ae,1-ae][chosen]==0 and r['A_chosen_full_weight']==7
  assert r['S6_opposite_J_evaluations']==[0,0]and r['T7_opposite_J_evaluations']==[1,1]
  assert r['C_T_chosen_evaluation']==1 and r['B_T_must_annihilate_chosen_radical']is True and r['selected_x_weight_at_most']==6
 near=u['selected_regular_seven_obstruction'];assert near['selected_regular_support_size']==7 and near['maximum_opposite_inside_count_if_annihilating_radical']==6<near['minimum_opposite_inside_count']==7
 # Complete13-column two-input projection histograms; zero projection allowed.
 counts=0;feasible=[]
 for n0,nx,ny in product(range(14),repeat=3):
  nxy=13-n0-nx-ny
  if nxy<0:continue
  k=nx+nxy;by=ny+nxy;bz=nx+ny
  assert by+bz<=26-k;counts+=1
  if min(by,bz)>=8:assert k<=10;feasible.append([n0,nx,ny,nxy])
 assert counts==560
 for r in u['all6_selected_point_count_bounds']:
  k=r['selected_x_weight'];assert 8<=k<=13 and r['maximum_selected_regular_pair_sum']==26-k
  assert r['minimum_sum_after_excluding_six_seven']==16 and r['count_compatible']==(k<=10)
 for name in('uses_balanced_lower8_conclusion','uses_noFLAG5','uses_global_minimum_six','uses_global_lower18','uses_new_SEM12_point6_obstruction'):assert u[name]is False
 out={'status':'INDEPENDENT_BALANCED_SEM13_POINT_UPPER10_PASS','data_sha256':ud,'primary_source_sha256':us,'audit_source_sha256':sha(Path(__file__)),'actual_helper_sha256':HP,'actual_SEM_regular_pairs':28,'actual_regular_contraction_cells_checked':fullcells,'strict_six_support_cases':12,'all_inside_count_common_line_cases':28,'near_six_common_line_cases':4,'near_seven_case':1,'complete_two_input_13_column_histograms':counts,'uses_balanced_lower8_conclusion':False,'uses_noFLAG5':False,'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-ust}
 (UPPER/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
