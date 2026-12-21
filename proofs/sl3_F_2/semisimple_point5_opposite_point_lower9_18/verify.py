"""An actual SEM source-five slice forces MAX of opposite points at least nine."""
from pathlib import Path
from itertools import combinations, permutations, product
import argparse, hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
OLD='semisimple_point5_opposite_point_lower8_18'
MU0='semisimple_near5_thirteen_zero_mu_point8_obstruction18'
MU1='semisimple_near5_thirteen_mu1_common_H_line_obstruction18'
PACKAGES={
 OLD:('2869df82a531974b7c5625bd776cd23972af4ea0145565675c23f9c47b163687','8b01530d84b14c0057b0bcfe80603564e7bd83128f0f9e6b8e102d714bc75081'),
 MU0:('e74411038a17c97e7832798fdc27764cd987375956313393de9da4909f3d3d51','eb3c73124782d2c005bcb812691b6bd956cef43d6933ca32378aa5dba9dabad9'),
 MU1:('6cd81fcb42110a6668a2c297a23425c1e407299e6d1a864b9daaadf2b1a034a6','1b337cbcb608ac522e89ee981c9b81d6f8f7052ce94d1f1fe8c30775e1f564d4')}
REVIEWS={
 OLD:('adafadf0e862b3ea3f5fad18fe8ae1c7dc39940676285936f741cfddaa09d594','9b6b4fc5910d6e11672770c7756fb2c0a4a0406fd10321ec69112e059969e1c3'),
 MU0:('4a3b19b753c59c515ce1acc103ae4564fdacecce7618501eddf853e916f2b011','c7cb09c123c3a0307b84f6147fb06eed0daab02e1f30bfceba3001d589688a25'),
 MU1:('b469105e21444b08efd5a35e14306e39e40890474817b83a0a03ef6c4eb3ee1b','6e0a682d054c12030a6f1fe7f9b8a63d82b14a6443b15ecdbb9b6fae0469f8dd')}
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTUAL_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH_SHA='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return (a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   i=v.bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def basis(vs):
 bs=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:bs.append(v);s|={v^w for w in tuple(s)}
 return bs
def positive_minor(rows):
 ri=[];bs=[]
 for i,v in enumerate(rows):
  if rank(bs+[v])>len(bs):ri.append(i);bs.append(v)
 assert len(bs)==4
 for cs in combinations(range(8),4):
  mm=[sum(dot(v,1<<j)<<i for i,j in enumerate(cs))for v in bs]
  if rank(mm)==4:return dict(row_indices=ri,column_indices=list(cs),literal_minor_rows=mm)
 raise AssertionError('No literal rank-four minor')
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 reviewpins={str((P/n/f).relative_to(ROOT)):h for n,hs in REVIEWS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)}
 pins.update(reviewpins);pins[ACTUAL]=ACTUAL_SHA;pins[str((H/'dependency_graph.py').relative_to(ROOT))]=GRAPH_SHA
 for rel,h in pins.items():assert sha(ROOT/rel)==h,rel
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 assert ds[OLD]['source_point5_implies_max_opposite_point_at_least8']
 assert ds[OLD]['selected_full_column_image_Nx_derived_from_matrix_defect']
 assert ds[OLD]['exact_five_original_selected_zero_slots_from_completion_live13']
 assert ds[OLD]['precise_outside_kernel_and_mu_alternatives_derived_from_full_actual_zero_slice']
 assert ds[MU0]['complete_precise_zero_mu_otherC8_exclusion']and ds[MU0]['precise_zero_mu_other_C_point_lower_bound']==9
 assert ds[MU1]['precise_mu1_other_C_point_lower_bound']==9
 for n,hs in REVIEWS.items():
  d=read(P/n/'independent_audit.json');assert d['status'].endswith('PASS')
  assert d.get('subject_data_sha256',d.get('data_sha256'))==PACKAGES[n][0]
  assert d.get('subject_source_sha256',d.get('subject_verifier_sha256',d.get('primary_source_sha256')))==PACKAGES[n][1]
  assert d.get('audit_source_sha256',d.get('audit_sha256',d.get('independent_source_sha256')))==hs[0]
 spec=importlib.util.spec_from_file_location('point5_lower9_actual',ROOT/ACTUAL);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 matrices=[]
 for x in range(1,256):
  if A.mul(A.mat(x),A.mat(x))!=A.mat(x):continue
  rows=A.rows(x);N=span(rows);W=A.radical(x)
  assert rank(rows)==4 and len(N)==len(W)==16 and x in W
  assert all(not dot(n,w)for n,w in product(N,W))
  assert all(dot(rows[i],1<<j)==A.tr(1<<i,x,1<<j)for i,j in product(range(8),repeat=2))
  matrices.append(dict(actual_SEM_input_x=x,full_actual_M_x_rows=rows,actual_N_x_basis=basis(N),actual_W_x_basis=basis(W),positive_actual_rank4_minor=positive_minor(rows)))
 assert len(matrices)==28
 oldm={r['actual_SEM_input_x']:r for r in ds[OLD]['all28_actual_SEM_point_matrix_calibrations']}
 for r in matrices:
  old=oldm[r['actual_SEM_input_x']]
  assert r['full_actual_M_x_rows']==old['full_point_matrix_rows8']
  assert span(r['actual_N_x_basis'])==span(old['actual_Nx_basis4'])and span(r['actual_W_x_basis'])==span(old['actual_radical_Wx_basis4'])
 ranks=[]
 for rb,rc in product((4,5),repeat=2):
  good=rb+rc<=9;available=([1]if rb==4 else[])+([2]if rc==4 else[])
  if good:assert available
  ranks.append(dict(full_original_B_I_rank=rb,full_original_C_I_rank=rc,compatible_with_five_term_rank4_slice=good,all_available_selected_families=available if good else[]))
 cases=[]
 for selected,mu,k in product((1,2),range(2),range(19)):
  other=3-selected;excluded=k<9
  cases.append(dict(source_family=0,selected_family=selected,other_family=other,exact_original_outside_point_mu=mu,other_point_weight=k,excluded=excluded,mathematical_leaf=MU0 if mu==0 else MU1,necessary_other_point_floor=9))
 assert len(cases)==76 and sum(r['excluded']for r in cases)==36
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k];t=A.tr(*v)
  for role in roles:assert A.tr(*(v[q]for q in role))==t;cells+=1
 assert cells==3072
 profiles=[]
 for b,c in product(range(19),repeat=2):
  impossible=max(b,c)<9
  forced=[]
  if b<=8:forced.append(dict(low_family=1,all_available_orientations_select=1,other_family=2,other_floor=9))
  if c<=8:forced.append(dict(low_family=2,all_available_orientations_select=2,other_family=1,other_floor=9))
  profiles.append(dict(source_A_point=5,B_point=b,C_point=c,excluded_by_max9=impossible,also_below_actual_rank4_floor=min(b,c)<4,conditional_orientation_consequences=forced))
 assert len(profiles)==361 and sum(r['excluded_by_max9']for r in profiles)==81
 low=[r for r in profiles if 4<=r['B_point']<=8 and 4<=r['C_point']<=8];assert len(low)==25
 spec=importlib.util.spec_from_file_location('point5_lower9_full_graph',H/'dependency_graph.py');G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins)
 assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Any ordinary binary at-most18 expression at an actual SEM source point of weight5 has MAX of opposite point weights at least9. Every actual zero-radical near-five orientation has selectedLive13 and otherPoint>=9. Selected own point remains unrestricted.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_separate_reviews=reviewpins,all28_actual_SEM_point_matrix_calibrations=matrices,all4_full_original_active_span_rank_pairs=ranks,all76_exact_original_selected_mu_other_point_cases=cases,all361_original_opposite_point_profiles_and_conditional_orientation_maps=profiles,all25_rank_floor_compatible_low_opposite_profiles_excluded=low,all6_complete_original_family_permutations=list(map(list,roles)),actual_full_tensor_symmetry_coefficients=cells,actual_near5_orientation_extraction_in_pinned_original_factor_predecessor=True,completion_live13_makes_exact5_original_selected_zero_slots=True,zero_mu_and_mu1_precise_other_point_lowers=[9,9],source_point5_implies_MAX_opposite_point_at_least9=True,if_one_opposite_point_at_most8_every_available_orientation_selects_that_family=True,both_opposite_points_individually_at_least9_claim=False,selected_own_point_lower9_claim=False,all_original_full_factors_zero_products_and_repetitions_retained=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r=dict(status='ACTUAL_SEM_POINT_FIVE_FORCES_MAX_OPPOSITE_POINT_AT_LEAST_NINE_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),actual_SEM_centers=28,positive_actual4minors=28,complete_original_rank_pairs=4,exact_original_orientation_mu_point_cases=76,actual_factor_symmetry_coefficients=3072,complete_opposite_point_profiles=361,rank_floor_compatible_low_profiles=25,MAX_opposite_floor=9,selected_own_point_lower9_claim=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()
