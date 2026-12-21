"""Separate count-independent full H5/AH2 original-factor composition audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='de5820186f94c1d6438080f619a44c9a34a6f5f3a11e48b9b2dc8c99000cfae2'
DATA='22bc05a1c5a4765f07122c497101801850542f77c6acde796e228e29043f1a59'
SPEC='f663af513d0bbcc3a50627e13badaf70d07152ca0ab3629e2db9715a13b498e8'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 helper='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(helper,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e');G=load('fresh_explicit_matrix_H5_AH2',ROOT/helper);T=G.actual()
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('H5_AH2_full_separate_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 FIRST='semisimple_near5_thirteen_mu1_active_first_rank2_18';R840='semisimple_AnnS2_radical_restriction_rank10_F2';R1785='semisimple_AnnS2_disjoint_N_non_D_restriction_rank10_F2';D7='semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18'
 assert set(d['mathematical_negative_predecessor_packages'])=={FIRST,R840,R1785,D7}
 first=json.loads((H.parent/FIRST/'data.json').read_text());assert first['entire_precise_mu1_active_first_line_excluded'];del first
 expected={};cells=0;Dspace=G.span([1,4,128]);N=G.span(G.N);W=G.span(G.W)
 for package,field,lower in [(R840,'all840_complete_actual_restrictions_and_quotient_covers',10),(R1785,'all1785_complete_actual_restrictions_and_quotient_covers',10),(D7,'all7_actual_contexts_and_complete_pair_space_covers',9)]:
  old=json.loads((H.parent/package/'data.json').read_text())
  peer=json.loads((H.parent/package/'independent_audit.json').read_text());assert peer['status'].endswith('PASS')
  for r in old[field]:
   S=r['full_S_basis'];key=tuple(sorted(G.span(S)));assert len(key)==4 and key not in expected
   ab=r['physical_AnnS_mod_x_basis'];assert len(ab)==G.rank(ab)==5 and G.span([64]+ab)==G.ann(S)
   assert r['physical_middle_W_basis']==[1,4,64,128]
   cols=[sum(G.parity(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(r['physical_middle_W_basis']))for k in range(8)]
   assert cols==r['all8_actual_third_slice_matrices20'];cells+=160
   if package==D7:
    assert G.rank(cols)==6 and set(key)<=Dspace
    for dim in range(6,9):
     cat=r['complete_containing_space_catalogue'][f'dimension{dim}']
     assert cat['generated_spaces']==0 and cat['candidates']==cat['cardinality_failures']+cat['positive_proper_span_failures']
    assert r['complete_containing_space_catalogue']['dimension9']['generated_spaces']>0
   else:assert G.rank(cols)==7
   expected[key]=(package,lower,ab,cols)
  del old
 assert len(expected)==2632 and cells==421120
 rows={tuple(r['same_full_original_S_points']):r for r in d['all2667_full_original_AH_planes_and_exact_leaves']};assert len(rows)==2667
 axes=[1,2,4,8,16,32,128];seen=set();census=Counter();domain_hash=hashlib.sha256()
 for ps in combinations(range(7),2):
  free=[(i,j)for i,p in enumerate(ps)for j in range(p)if j not in ps]
  for word in range(1<<len(free)):
   bs=[1<<p for p in ps]
   for k,(i,j)in enumerate(free):
    if word>>k&1:bs[i]|=1<<j
   S=[G.linear(axes,v)for v in bs];key=tuple(sorted(G.span(S)));assert key not in seen;seen.add(key);row=rows[key]
   ni=G.rank(set(key)&N);projected=[sum(G.parity(a,w)<<i for i,w in enumerate(G.W))for a in S]
   assert G.rank(projected)==2-ni==row['full_original_AH_W_rank']
   assert row['S_intersection_N_dimension']==ni and G.span(row['full_original_S_basis'])==set(key)
   if ni==2:
    assert key not in expected and set(key)<=N
    assert row['same_original_A_P_W_common_odd_line'] and row['original_C_active_first_rank']==1
    assert row['exact_original_factor_leaf']=='ALL_PRECISE_MU1_FIRST_LINE' and row['exact_completed_first_line_package']==FIRST
   else:
    package,lower,ab,cols=expected[key]
    assert row['exact_completed_rank_lower_package']==package and row['unconditional_actual_ordinary_rank_lower']==lower>8
    assert row['same_original_G_slots']==8 and row['strict_rank_contradiction']
    assert row['physical_AnnS_mod_x_basis']==ab and row['all8_same_actual_third_slice_matrices20']==cols
    if ni==1:assert package==R840
    elif set(key)<=Dspace:assert package==D7
    else:assert package==R1785
   census[row['exact_original_factor_leaf']]+=1;domain_hash.update(bytes(key))
 assert len(seen)==2667 and dict(census)==d['complete_original_S2_geometric_census']
 odd=[a for a in range(16)if a>>2&1];circuits=d['all31_original_P_circuit_coefficient_cases'];assert len(circuits)==31
 tuple_count=0
 for pword,record in enumerate(circuits,1):
  slots=[i for i in range(5)if pword>>i&1];p=len(slots)
  assert record['original_P_word_on_I5']==pword and record['original_P_slots']==slots and record['original_B_P_rank']==p-1
  assert record['complete_original_P_kernel_coefficient_words']==[0,(1<<p)-1]
  # Use the coefficient quotient by the all-ones circuit, rather than
  # the primary's chosen full B_P coordinate columns.
  valid=[]
  for aa in product(odd,repeat=p):
   quotient=[a^aa[0]for a in aa[1:]]
   if not any(quotient):valid.append(list(aa))
   tuple_count+=1
  assert valid==record['all8_original_common_odd_A_P_restrictions']==[[a]*p for a in odd]
 assert tuple_count==59048
 supports=d['all1287_original_H5_and_exact_G8_supports'];assert len(supports)==1287
 exact=[];support_maps=0
 for r in supports:
  assert r['original_I5']==list(range(5)) and len(r['original_H5'])==5
  Hset=set(r['original_H5']);Gset=set(r['exact_original_G8'])
  assert Hset|Gset==set(range(5,18)) and not Hset&Gset and len(Gset)==8
  exact.append(tuple(sorted(Hset)))
  for record in circuits:
   active=set(record['original_P_slots'])|Hset
   assert len(active)==len(record['original_P_slots'])+5 and not active&Gset;support_maps+=1
 assert set(exact)==set(combinations(range(5,18),5)) and support_maps==39897
 def matrix(v):return (((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={v for v in range(1,256)if G.multiply(matrix(v),matrix(v))==matrix(v)and G.rank(T[v])==4}
 maps=d['all28_actual_simultaneous_full_input_and_covector_transports'];assert len(maps)==28 and {r['actual_SEM_center']for r in maps}==centers
 tchecks=dchecks=0
 for r in maps:
  images=r['full_input_images'];back=r['inverse_input_images'];dual=r['full_covector_images'];x=r['actual_SEM_center']
  assert G.linear(images,x)==64 and all(G.linear(back,G.linear(images,v))==v for v in range(256))
  assert {G.linear(images,v)for v in range(256)if not T[x][v]}==W
  for a in range(256):
   for i in range(8):assert G.parity(G.linear(dual,a),images[i])==G.parity(a,1<<i);dchecks+=1
  for i,j,k in product(range(8),repeat=3):assert G.parity(T[images[i]][images[j]],images[k])==G.parity(T[1<<i][1<<j],1<<k);tchecks+=1
 assert d['seven_D2_input_used_only_for_unconditional_rank9_catalogue'] and d['no_H4_or_H3_term_count_negative_applied']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='SEPARATE_COMPLETE_PRECISE_MU1_H5_FULL_AH_RANK2_ORIGINAL_FACTOR_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),actual_primitive_new_explicit_matrix_trace=True,
  all2667_original_S2_domains_checked=True,exact_geometric_leaf_census=dict(census),all2632_complete_actual_rank_lower_domains_matched=True,literal_full_actual_restriction_coefficients=cells,
  independent_full_S2_physical_domain_sha256=domain_hash.hexdigest(),all31_original_P_circuits_and59048_odd_tuples_checked=tuple_count,
  proper_and_unit_relaxed_P_words_retained=True,all1287_original_H5_G8_supports_checked=True,same_original_P_H_support_maps=support_maps,
  seven_D2_input_only_unconditional_rank9_sublemma=True,no_H3_H4_count_negative_or_missing_P4_formula_applied=True,
  actual_center_maps_checked=28,trace_transport_coefficients=tchecks,full_dual_covector_checks=dchecks,
  same_original_full_factors_and_all_lifts_retained=True,no_selected_own_weight_full_CG_upper_or_transfer_premise=True,
  no_primary_helper_verifier_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,whole_H5_or_general_SEM13_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
