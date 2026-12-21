"""Separate complete same-original rank/support/physical H6 composition."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import hashlib,importlib.util,json,time,gc
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent
SOURCE='e332545a7a62f8523c4973c8582faebaf20c27c16d8eea80a5f622e2dacdb44a'
DATA='be751c485612dcc76ea167c1e71448045dd210586e3b42d08d73738b9eb16ef9'
SPEC='a64ba1a3bc9ad47b76389bd8ee87baab41efab3c4b8c809aba45d74bba80e624'
J7='semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18';LOWER='semisimple_near5_thirteen_mu1_H6_Hrank4_J_le6_independent_G_obstruction18';DEP='semisimple_near5_thirteen_mu1_H6_dependent_G_obstruction18'
def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb')as f:
  for block in iter(lambda:f.read(1<<20),b''):h.update(block)
 return h.hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 hp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18/independent_geometry.py';pin(hp,'202c12aaaf38c5a5fef6184dc190785d452b943d577b321225d1872cd354da90')
 pin('proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py','c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 F=load('wholeH6_separate_matrix_geometry',ROOT/hp);G=F.G;T=F.T;par=G.parity;d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('wholeH6_separate_full_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 assert d['mathematical_predecessor_packages']==['semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18','semisimple_near5_thirteen_mu1_common_H_line_obstruction18',J7,LOWER,DEP,'semisimple_near5_thirteen_mu1_H5_complete_obstruction18','semisimple_near5_thirteen_mu1_P5H4_obstruction18']
 for name in d['mathematical_predecessor_packages']:
  r=json.loads((P/name/'independent_audit.json').read_text());assert r['status'].endswith('PASS')
 def key(bs):return tuple(sorted(G.span(bs)))
 records={key(r['full_original_S_basis']):r for r in d['all11811_same_original_S4_actual_restriction_and_three_leaf_matches']};seen=set();actual={};census=Counter();wb=[1,4,64,128];N=G.span(G.N);literal=0
 for S in F.planes4():
  sk=key(S);assert sk not in seen;seen.add(sk);r=records[sk];ab=r['physical_AnnS_mod_x_basis'];assert len(ab)==G.rank(ab)==3 and G.span([64]+ab)==G.ann(S)
  cols=F.columns(ab,wb);assert cols==r['all8_actual_full_third_slice_matrices'];j=G.rank(cols);census[str(j)]+=1;literal+=96
  ownab=F.descending(G.ann(S),[64])[1:];assert G.rank(F.columns(ownab,G.W))==j and j==r['actual_J_dimension']and G.rank(G.span(S)&N)==r['S_intersection_N_dimension']
  assert r['independent_original_G_leaf']==(J7 if j==7 else LOWER)and r['dependent_original_G_leaf']==DEP
  actual[sk]=(j,ab,cols)
 assert len(seen)==len(records)==11811 and dict(census)==d['complete_actual_S4_image_census']and dict(census)=={'3':1,'4':29,'5':312,'6':1479,'7':9990}
 matches=0;scopes={}
 for name in [DEP,LOWER,J7]:
  leaf=json.loads((P/name/'data.json').read_text());ld={}
  for r in leaf['all11811_actual_S4_domains']:
   S=r['S']if name==DEP else r['full_original_AH_S_basis'];sk=key(S);assert sk not in ld;ld[sk]=r
   j,ab,cols=actual[sk];assert r['physical_AnnS_mod_x_basis']==ab and r['all8_actual_full_third_slice_matrices']==cols and r['actual_J_dimension']==j
   assert records[sk]['exact_same_original_domain_indices_in_all3_leaves'][name]==r['actual_S4_index'];matches+=96
  assert set(ld)==seen and not leaf['whole_H6_excluded']
  if name==DEP:
   assert leaf['original_provided_product_dependence_explicit']and leaf['no_independent_G_negative_premise']and leaf['zero_and_repeated_provided_products_and_one_full_shared_lambda_retained']and leaf['complete_dependent_G_H6_exclusion'];scopes[name]='d<=6, every P, one shared full hidden C lift'
  elif name==LOWER:
   assert leaf['explicit_original_G7_independence_hypothesis']and not leaf['dependent_original_G_cases_excluded']and not leaf['rank7_or_H5_negative_premise_used']and leaf['all_original_full_lifts_zero_readouts_and_every_P_support_retained'];scopes[name]='d=7 and j<=6, every P'
  else:
   assert leaf['complete_H6_AH4_J7_exclusion']and leaf['all_original_P_supports_full_lifts_and_zero_repeated_products_retained']and leaf['no_H4_or_H5_negative_premise_used'];scopes[name]='j=7 forces d=7, every P'
  del leaf,ld;gc.collect()
 assert matches==d['matched_literal_actual_three_leaf_coefficients']==3401568
 trades={(r['full_original_AH_rank'],r['original_BH_W_rank']):r['exact_same_original_conclusion']for r in d['all35_same_original_H6_full_rank_tradeoffs']}
 assert set(trades)==set(product(range(7),range(5)))
 for (s,b),reason in trades.items():assert reason==('PRIOR_COUNT_INDEPENDENT_AH_LOWER4'if s<4 else'PRIOR_COMMON_H_SELECTED_LOWER2'if b<2 else'SAME_SIX_ORIGINAL_COLUMNS_ZERO_SLICE'if s+b>6 else'EXACT_FULL_AH4_RESTRICTED_BH2')
 assert [k for k,v in trades.items()if v=='EXACT_FULL_AH4_RESTRICTED_BH2']==[(4,2)]and d['exact_original_H6_full_first_selected_middle_ranks']==[4,2]
 routes={(r['actual_third_image_dimension'],r['same_original_provided_G_product_rank']):r for r in d['all36_complete_original_actual_image_and_provided_rank_routes']};assert set(routes)=={(j,k)for k in range(8)for j in range(k+1)}
 route_census=Counter()
 for (j,k),r in routes.items():
  name=DEP if k<7 else J7 if j==7 else LOWER;assert r['exact_original_factor_leaf']==name and r['original_G_product_independence']==(k==7)and r['original_zero_and_repeated_products_possible']==(k<=6);route_census[name]+=1
 assert dict(route_census)==d['original_rank_route_census']
 circuits={r['original_outside_kernel_word']:r for r in d['all31_original_nonzero_outside_kernel_controls']};assert set(circuits)==set(range(1,32))
 for word,r in circuits.items():
  P0={i for i in range(5)if word>>i&1};order=r['canonical_to_original_I_slots'];B=r['full_original_B_kernel_calibration'];assert set(order)==set(range(5))and set(r['original_P_indices'])==P0 and order==sorted(set(range(5))-P0)+sorted(P0)
  assert G.rank(B)==4 and {v for v in range(1,32)if not G.linear(B,v)}=={word}and order[-1]in P0
 supports={(r['original_P_word'],tuple(r['original_H_six_slots'])):r for r in d['all53196_original_P_H6_G7_support_maps']};allH=list(combinations(range(5,18),6));assert set(supports)==set(product(range(1,32),allH))
 stream=hashlib.sha256();roles=0
 for word in range(1,32):
  for H0 in allH:
   r=supports[word,H0];order=r['canonical_to_original_slot_map'];G0=set(range(5,18))-set(H0);assert set(order)==set(range(18))and order[:5]==circuits[word]['canonical_to_original_I_slots']and order[5:11]==list(H0)and set(order[11:])==G0 and set(r['original_G_seven_slots'])==G0
   assert len(G0)==7 and {order[i]for i in range(5)if word>>order[i]&1}==set(circuits[word]['original_P_indices'])
   for name in [J7,LOWER,DEP]:stream.update(bytes([word]+order));stream.update(name.encode());roles+=1
 assert roles==159588==d['exact_original_three_leaf_support_role_matches']and stream.hexdigest()==d['complete_original_three_leaf_support_role_stream_sha256']
 frontier={(r['original_P_weight'],r['original_H_weight']):r for r in d['all70_exact_lower_support_and_H_at_least7_frontier_cases']};assert set(frontier)==set(product(range(1,6),range(14)));fc=Counter()
 for (p,h),r in frontier.items():
  point=p+h;reason='PRIOR_OTHER_C_LOWER9'if point<9 else'PRIOR_WHOLE_P5_H4'if h==4 else'PRIOR_WHOLE_H5'if h==5 else'NEW_WHOLE_H6'if h==6 else'RETAINED_ORIGINAL_H_AT_LEAST7'
  assert r['original_other_C_point']==point and r['original_G_slots']==13-h and r['exact_same_role_frontier_conclusion']==reason;fc[reason]+=1
  if reason=='PRIOR_WHOLE_P5_H4':assert p==5
  if reason=='RETAINED_ORIGINAL_H_AT_LEAST7':assert h>=7 and 13-h<=6
 assert dict(fc)==d['complete_frontier_case_census']and frontier[2,7]['exact_same_role_frontier_conclusion']=='RETAINED_ORIGINAL_H_AT_LEAST7'
 for name,k,v in [('semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18','precise_mu1_G_at_most7_full_AH_rank_lower',4),('semisimple_near5_thirteen_mu1_common_H_line_obstruction18','original_selected_active_radical_rank_lower',2),('semisimple_near5_thirteen_mu1_common_H_line_obstruction18','precise_mu1_other_C_point_lower_bound',9),('semisimple_near5_thirteen_mu1_H5_complete_obstruction18','complete_precise_mu1_H5_original_factor_exclusion',True),('semisimple_near5_thirteen_mu1_P5H4_obstruction18','whole_precise_mu1_P5H4_branch_excluded',True)]:
  q=json.loads((P/name/'data.json').read_text());assert q[k]==v;del q;gc.collect()
 def matrix(v):return (((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={x for x in range(1,256)if G.multiply(matrix(x),matrix(x))==matrix(x)and G.rank(T[x])==4};trans=d['all28_actual_full_input_and_dual_covector_transports'];assert len(trans)==28 and {r['original_actual_SEM_center']for r in trans}==centers
 tc=dc=mc=0
 for r in trans:
  x=r['original_actual_SEM_center'];a=r['physical_input_images'];back=r['inverse_input_images'];dual=r['full_covector_images'];assert G.rank(a)==G.rank(back)==8 and G.linear(a,x)==64 and all(G.linear(back,G.linear(a,v))==v for v in range(256))
  assert {G.linear(a,v)for v in range(256)if not T[x][v]}==G.span(G.W)
  for i,j,k in product(range(8),repeat=3):assert par(T[a[i]][a[j]],a[k])==par(T[1<<i][1<<j],1<<k);tc+=1
  for c in range(256):
   for j in range(8):assert par(G.linear(dual,c),a[j])==par(c,1<<j);dc+=1
 for perm in permutations(range(3)):
  for q in product(G.UNITS,repeat=3):assert par(T[q[perm[0]]][q[perm[1]]],q[perm[2]])==par(T[q[0]][q[1]],q[2]);mc+=1
 assert d['every_original_P_supported_in_each_of_three_leaves']and d['zero_repeated_and_hidden_full_third_columns_routed_to_dependent_leaf']and d['no_independent_hypothesis_imposed_on_dependent_original_G']and d['no_P3_only_negative_used_in_whole_H6_composition']and d['no_H5_count_specific_tensor_negative_applied_at_H6']
 assert d['complete_precise_mu1_H6_original_factor_exclusion']and d['precise_mu1_inside_H_lower_bound']==7 and d['precise_mu1_original_G_upper_bound']==6 and not d['new_other_C_point_lower10_claim']and d['selected_own_B_point_lower_bound']is None and not d['whole_mu1_or_zero_mu_or_general_SEM13_excluded']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='SEPARATE_COMPLETE_PRECISE_MU1_WHOLE_H6_SAME_ORIGINAL_FACTOR_COMPOSITION_REVIEW_PASS',audit_source_sha256=own,subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  separate_high_pivot_actual_S4_domain=11811,own_literal_actual_coefficients=literal,all_three_constituent_literal_interface_coefficients=matches,actual_image_rank_census=dict(census),all35_same_H_rank_tradeoffs_checked=True,all36_actual_vs_provided_rank_routes=dict(route_census),constituent_exact_original_factor_scopes=scopes,
  all31_original_nonzero_P_words_with_full_original_B_calibration=True,all53196_original_support_maps=True,all159588_same_original_three_leaf_role_matches=roles,exact_role_stream_sha256=stream.hexdigest(),all70_lower_H_and_frontier_controls=dict(fc),
  all_original_projected_zeros_repetitions_and_full_hidden_C_lifts_routed=True,no_P3_fallback_negative_dependency=True,no_H5_count_specific_tensor_negative_applied_at_H6=True,precise_mu1_H_lower=7,precise_mu1_G_upper=6,no_other_C_lower10_or_selected_own_lower_added=True,actual_centers=28,trace_transport_coefficients=tc,full_dual_covector_pairings=dc,whole_family_symmetry_coefficients=mc,
  prior_leaf_conceptual_contribution_and_primary_G7_G8_authorship_disclosed=True,no_leaf_primary_or_independent_verifier_replayed=True,no_subject_helper_compiler_exporter_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,whole_mu1_or_global_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
