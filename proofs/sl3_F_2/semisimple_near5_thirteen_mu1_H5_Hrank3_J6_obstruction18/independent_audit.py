"""Separate complete H5/J6 physical cover and original-interface audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='923a7420732c0ca8892c99fa4f74f4aa3e0e6f6f11ada63d3ed08342727b2a02'
DATA='5f2e77e2ecb61b154a123119534305b81bedca49fc1416573a423ef9b97ef140'
SPEC='8ddb1ae67103b7741e53929331b979c5467b5644d7474d9394e671de5ebec0a3'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 helper='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(helper,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e');G=load('new_explicit_H5_J6_review',ROOT/helper);T=G.actual()
 graph_path='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(graph_path,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('separate_complete_H5_J6_graph',ROOT/graph_path).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 predecessor=H.parent/'semisimple_near5_common_C_quotient_defect_cancellation18'
 old=json.loads((predecessor/'data.json').read_text());peer=json.loads((predecessor/'independent_audit.json').read_text())
 assert peer['audit_source_sha256']=='d2f819f06e29dc40c37d4601f2f712b226c059539bc1c62ca943af0175bedd3e'
 assert peer['subject_data_sha256']=='70419de8959917c3e944f7caa64df7048ca14579fc55a2896c21c5149b0969b6'
 assert peer['all_actual_S3_contexts']==11811 and peer['actual_cancellation_contexts']==211
 oldrows={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in old['all309_actual_lower_J_contexts']}
 domains={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in d['all11811_actual_S3_domains']}
 common={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in d['all210_same_role_original_common_C_cancellation_cases']}
 shared={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in d['all36_same_original_H_middle_image_obstructions']}
 assert len(domains)==11811 and len(common)==210 and len(shared)==36 and not set(common)&set(shared)
 seen=set();spectrum=Counter();N=G.span(G.N);W=G.span(G.W);shared_NI=Counter();coefficients=0;matched=0;minor_count=0;matrix_rows=0
 witnesses=[];physical_digest=hashlib.sha256()
 for S in G.planes3():
  key=tuple(sorted(G.span(S)));assert key not in seen;seen.add(key);domain=domains[key]
  ab=G.physical(G.ann(S),[64])[1:]
  cols=[sum(G.parity(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(G.W))for k in range(8)]
  j=G.rank(cols);ni=G.rank(set(key)&N);coefficients+=128;spectrum['J'+str(j)]+=1
  assert domain['actual_third_image_rank']==j and domain['S_intersection_N_dimension']==ni
  if j!=6:assert key not in common and key not in shared;continue
  r=(common if key in common else shared)[key];o=oldrows[key];change=G.coordinate_transform(r['physical_AnnS_mod_x_basis'],ab)
  assert cols==[change(v)for v in r['all8_actual_third_slice_matrices16']]
  oldchange=G.coordinate_transform(o['physical_AnnS_mod_x_basis'],ab)
  assert cols==[oldchange(v)for v in o['all8_actual_third_slice_matrices16']]
  assert o['rho_actual_ordinary_rank_lower']==o['complete_unconditional_rank_lower_cover']['actual_ordinary_restriction_rank_lower']==8
  assert r['unconditional_actual_ordinary_rank_lower']==8 and r['provided_pair_rank_forced']==r['same_original_G_slots']==8
  assert r['same_full_C_G_span_equals_actual_Q']
  assert r['all16_actual_full_third_output_rows']==[T[a][w]for a in r['physical_AnnS_mod_x_basis']for w in r['physical_middle_W_basis']]
  Q=G.basis(T[a][w]for a in ab for w in G.W);K=G.ann(Q)
  assert len(Q)==6 and len(K)==4 and 64 in K
  assert G.basis(r['actual_full_third_Q_basis'])==Q and sorted(K)==r['actual_full_Q_annihilator']==o['actual_full_Q_annihilator']
  assert r['S_intersection_N_dimension']==ni;matched+=1
  if key in common:
   assert K<=W and r['same_role_common_C_criterion']==dict(rho=8,k=2,g=8)
   assert r['actual_Q_annihilator_inside_W']==sorted(K)
   assert r['exact_completed_negative_leaf']==predecessor.name and r['common_C_I_line_allows_original_zero_restrictions']
   assert o['original_S3_index']in old['all211_applicable_original_S3_indices']
  else:
   assert K&W=={0,64};shared_NI[ni]+=1
   cases=r['all_noncentral_full_kernel_point_rank3_witnesses'];assert {c['actual_full_third_kernel_point']for c in cases}==K-{0,64}
   for c in cases:
    u=c['actual_full_third_kernel_point'];rows=[sum(G.parity(T[a][w],u)<<i for i,w in enumerate(r['physical_middle_W_basis']))for a in G.UNITS]
    assert rows==c['all8_actual_middle_W_rows4'] and G.rank(rows)==c['actual_restricted_matrix_rank']==3
    p=c['positive_actual_rank3_minor'];small=[sum((rows[i]>>col&1)<<k for k,col in enumerate(p['column_indices']))for i in p['row_indices']]
    assert len(set(p['row_indices']))==len(set(p['column_indices']))==3
    assert small==p['literal_three_by_three_rows'] and G.rank(small)==3 and p['determinant_F2']==1
    assert c['same_original_H_middle_span_upper']==2;minor_count+=1;matrix_rows+=8
    witnesses.append((u,rows))
  physical_digest.update(bytes(key));physical_digest.update(bytes(sorted(K)))
 assert len(seen)==11811 and spectrum==d['complete_actual_third_image_rank_census'] and matched==246
 assert set(common)|set(shared)=={k for k,r in oldrows.items()if r['actual_J_rank']==6}
 assert shared_NI=={1:27,3:9} and minor_count==72
 roles=d['all_original_Cx_zero_slice_roles'];assert roles==[
  dict(original_family='I',original_B_W_zero=True,full_C_x_unrestricted=True,contribution_to_Cx_on_V_W=0),
  dict(original_family='H',original_C_x=1,contribution_to_Cx_on_V_W='A_h tensor B_h|W'),
  dict(original_family='G',original_C_x=0,contribution_to_Cx_on_V_W=0)]
 tradeoff=d['complete_original_H5_zero_product_rank_tradeoff'];assert len(tradeoff)==5
 for b,r in enumerate(tradeoff):assert r==dict(original_H_slots=5,full_original_AH_rank=3,original_BH_W_rank=b,zero_product_Sylvester_allows=(3+b<=5))
 words=d['all32_unrestricted_original_C_H_kernel_point_words'];assert len(words)==32
 for w,r in enumerate(words):assert r==dict(original_C_H_point_word=w,original_C_H_point_weight=w.bit_count(),weighted_middle_image_rank_upper=2)
 # These explicit matrix maps suffice independently of the author's primitive.
 def matrix(v):return (((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={v for v in range(1,256)if G.multiply(matrix(v),matrix(v))==matrix(v)and G.rank(T[v])==4}
 maps=d['all28_actual_full_input_and_covector_transports'];assert len(maps)==28 and {r['original_actual_SEM_center']for r in maps}==centers
 tensor_checks=dual_checks=transported=0
 for r in maps:
  imgs=r['physical_input_images'];back=r['inverse_input_images'];dual=r['full_covector_images'];x=r['original_actual_SEM_center']
  assert G.linear(imgs,x)==64 and all(G.linear(back,G.linear(imgs,v))==v for v in range(256))
  assert {G.linear(imgs,v)for v in range(256)if not T[x][v]}==W
  for a in range(256):
   for i in range(8):assert G.parity(G.linear(dual,a),imgs[i])==G.parity(a,1<<i);dual_checks+=1
  for i,j,k in product(range(8),repeat=3):assert G.parity(T[imgs[i]][imgs[j]],imgs[k])==G.parity(T[1<<i][1<<j],1<<k);tensor_checks+=1
  for u,rows in witnesses:
   original_u=G.linear(back,u)
   actual=[sum(G.parity(T[G.linear(back,a)][G.linear(back,w)],original_u)<<i for i,w in enumerate([1,4,64,128]))for a in G.UNITS]
   assert actual==rows;transported+=1
 assert transported==2016
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='SEPARATE_COMPLETE_PRECISE_MU1_H5_FULL_AH3_J6_ORIGINAL_INTERFACE_FINITE_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  actual_primitive_new_explicit_matrix_trace=True,all_actual_S3_domains=11811,reconstructed_actual_coefficients=coefficients,actual_J_census=dict(spectrum),
  all246_unconditional_rank8_predecessor_domains_exactly_matched=True,completed_predecessor_full_independent_cover_review_authenticated=True,
  exact_same_role_common_C_cases=210,new_shared_H_middle_image_cases=36,new_case_N_intersection_census=dict(shared_NI),
  all72_actual_rank3_positive_minors_checked=minor_count,literal_matrix_rows_reconstructed=matrix_rows,
  all32_original_H_point_words_retained=True,original_H5_rank_tradeoff_and_Cx_roles_checked=True,
  full_CG_equals_Q6_derived_from_original_provided_pair_independence=True,full_CG_columns_not_assumed_independent=True,
  same_original_H_middle_span_for_every_weighted_point=True,
  actual_trace_transport_coefficients=tensor_checks,full_dual_covector_checks=dual_checks,all_transported_kernel_point_matrices_checked=transported,
  independent_full_actual_J6_domain_sha256=physical_digest.hexdigest(),
  reviewer_contributed_shared_H_capacity_idea=True,separate_finite_interface_review_not_independent_discovery=True,parent_separate_mathematical_read_required=True,
  no_P_size_missing_slot_firstline_pairedfloor_transfer_or_ownweight_premise=True,
  no_primary_verifier_helper_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,
  whole_H5_or_general_SEM13_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
