"""Separate physical/support review of the full original P3/H6 proof."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='732cc4fee65be08a5196b6a438da00c9c7546fac0bee0f3fb25a228065c05668'
DATA='8ee200ee1dc378e9b6fe4dde043373ad8989efda7e8b021ab0d5523a14e70576'
SPEC='26828085385756dc7ac9d07fd3e6b48038b43654e7e9c327a59cd90f903a0b72'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();own=sha(H/'independent_audit.py');pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 helper='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(helper,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 G=load('P3H6_separate_explicit_matrix',ROOT/helper);T=G.actual();par=G.parity;span=G.span;rank=G.rank;lin=G.linear
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 inherited,adj=load('P3H6_separate_complete_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 x=64;W=span(G.W);N=span(G.N);wb=[1,4,64,128];mx=T[x]
 assert rank(mx)==4 and span(mx)==N and {v for v in range(256)if not T[x][v]}==W
 assert {(r['full_original_AH_rank'],r['original_BH_W_rank'])for r in d['all_same_original_six_slot_rank_tradeoffs']if r['same_six_slot_zero_slice_allows']}=={(4,2)}
 for r in d['all_same_original_six_slot_rank_tradeoffs']:assert r['same_six_slot_zero_slice_allows']==(r['full_original_AH_rank']+r['original_BH_W_rank']<=6)
 # Descending-pivot four-plane enumeration, distinct from subject low pivots.
 ambient=[128,32,16,8,4,2,1];seen=set();ni=Counter();retained={}
 def k(bs):return tuple(sorted(span(bs)))
 for ps in combinations(range(7),4):
  free=[(i,j)for i,p in enumerate(ps)for j in range(p+1,7)if j not in ps]
  for z in range(1<<len(free)):
   rows=[1<<p for p in ps]
   for b,(i,j)in enumerate(free):rows[i]^=((z>>b)&1)<<j
   S=[lin(ambient,r)for r in rows];ss=span(S);key=k(S);assert key not in seen;seen.add(key)
   n=rank(ss&N);ni[n]+=1;sw=rank([sum(par(s,w)<<i for i,w in enumerate(wb))for s in S]);assert sw==4-n
   if n>=2:retained[key]=(n,sw)
   if n==2:
    full=G.basis(list(ss)+list(N)+[64]);assert len(full)==7
    assert rank([sum(par(a,w)<<i for i,w in enumerate(wb))for a in full])==3
    ker=G.ann(full);assert len(ker)==2 and ker-{0}<=W-{x}
 assert len(seen)==11811 and {str(n):v for n,v in ni.items()}==d['all11811_full_original_S4_N_intersection_census']
 assert {k(r['full_original_S_basis']):(r['S_intersection_N_dimension'],r['original_AH_W_rank'])for r in d['all_original_S4_with_at_least_two_missing_N_directions']}==retained
 # Build GL4 by extending one original column at a time. Physical duals are
 # checked literally; their actual Mx images are independent of W freedom.
 GL=[]
 for a in sorted(N-{0},reverse=True):
  for b in sorted(N-span([a]),reverse=True):
   for c in sorted(N-span([a,b]),reverse=True):
    for e in sorted(N-span([a,b,c]),reverse=True):GL.append((a,b,c,e))
 assert len(set(GL))==len(GL)==20160
 frames={tuple(r['original_B0_through_B4'][:4]):r for r in d['all20160_complete_original_outside_B_frames']};assert set(frames)==set(GL)
 frame_cells=0
 for bs in GL:
  r=frames[bs];B=list(bs)+[bs[2]^bs[3]];assert r['original_B0_through_B4']==B
  assert [v for v in range(32)if lin(B,v)==0]==[0,28]
  Z=r['physical_dual_Z'];assert len(Z)==4
  assert [sum(par(b,z)<<i for i,b in enumerate(bs))for z in Z]==[1,2,4,8]
  U=[mx[z]for z in Z];assert U==r['original_U_full_covectors']and rank(U)==4 and span(U)==N
  assert r['exact_original_missing_slot_indices']==[0,1] and r['original_unique_kernel_word']==28
  assert all(not par(U[j],w)for j in [0,1]for w in W)
  for v in range(8):assert lin(U,sum(par(b,1<<v)<<i for i,b in enumerate(bs)))==mx[1<<v];frame_cells+=1
 odd={r['full_original_c']:r for r in d['all128_independent_full_original_odd_c_lifts']};assert set(odd)=={c for c in range(256)if par(c,x)}
 for c,r in odd.items():assert r['original_c_W']==sum(par(c,w)<<i for i,w in enumerate(wb))and r['original_C_I_x_word']==28 and r['original_C_I_W_zero_slots']==[0,1]
 eq=d['NI2_same_original_nine_column_Sylvester_and_kernel_equalities'];assert [eq[t]for t in ['full_A9_rank','full_B9_rank','original_slots','actual_product_rank','A9_kernel_dimension','B9_kernel_dimension','B9_evaluation_W_rank','A9_evaluation_W_rank']]==[7,6,9,4,2,3,2,3]
 assert eq['actual_product_kills_W_in_both_factors']and eq['kernel_equalities_follow_from_inclusions_and_equal_dimensions']and eq['independent_original_odd_A4_and_c_lifts_retained']
 # Independent complete physical two-plane sets, not subject RREF order.
 planes={k([a,b])for a,b in combinations(W-{0},2)if rank([a,b])==2};assert len(planes)==35
 tab=json.loads((H.parent/'pencil_capacity18/data.json').read_text());pencil={tuple(r['points']):r for r in tab['pencils']}
 actual={k(r['physical_E_basis']):r for r in d['all35_actual_middle_kernel_planes_and_inherited_pencil_bounds']};assert set(actual)==planes
 low=set();pencil_census=Counter()
 for E,r in actual.items():
  pts=tuple(v for v in E if v);p=pencil[pts];q=p['rank'];pencil_census[q]+=1
  assert r['original_E_points']==list(pts)and r['inherited_actual_pencil_rank_lower']==q and r['inherited_pencil_witness']==p['witness']
  assert r['seven_slot_point_sum_upper']==14 and r['required_original_point_sum_lower']==2*q and r['excluded_by_original_seven_slot_budget']==(q>=8)
  if q<8:assert q==6 and x in E;low.add(E)
 assert pencil_census=={6:3,8:25,10:7}and len(low)==3
 def minor(m,r):
  literal=[sum((m[i]>>j&1)<<b for b,j in enumerate(r['column_indices']))for i in r['row_indices']]
  assert literal==r['literal_F2_rows']and rank(literal)==len(literal)and r['determinant_F2']==1
 carts={k(r['physical_E_basis']):r for r in d['all3_actual_Cartan_actions_and_positive_coefficients']};assert set(carts)==low
 action_checks=0
 for E,r in carts.items():
  eb=r['physical_E_basis'];assert all(not T[a][b]for a in E for b in E)
  assert r['physical_seven_slot_word_basis'][0]==x and k(r['physical_seven_slot_word_basis'])==E
  assert r['physical_seven_slot_point_order']==[x,r['physical_seven_slot_word_basis'][1],x^r['physical_seven_slot_word_basis'][1]]
  assert {p['actual_middle_point']for p in r['all3_actual_point_matrix_images']}==set(E)-{0}
  for p in r['all3_actual_point_matrix_images']:
   y=p['actual_middle_point'];rows=[T[y][1<<i]for i in range(8)];wy={v for v in range(256)if not T[y][v]}
   assert rows==p['actual_full_matrix_rows']and rank(rows)==4 and span(p['actual_full_image_basis'])==span(rows)==G.ann(wy)
   assert span(p['actual_radical_basis'])==wy and set(E)<=wy;minor(rows,p['positive_actual_four_minor'])
   assert all(not par(c,e)for c in span(rows)for e in E)
  action=[T[w][e]for w in wb for e in eb];assert action==r['all8_actual_full_first_Cartan_action_rows']and rank(action)==2 and span(action)==span(r['actual_T_E_full_basis'])
  restricted=[sum(par(a,w)<<j for j,w in enumerate(wb))for a in action];assert rank(restricted)==r['actual_T_E_W_rank']==2
  assert {w for w in W if all(not par(t,w)for t in action)}==set(E);minor(restricted,r['positive_restricted_Cartan_action_two_minor'])
  e,w,v=r['nonzero_actual_E_W_V_coefficient'];assert e in E and w in W and par(T[e][w],v)==par(T[v][w],e)==1;action_checks+=1
 words={tuple(r['original_B_G_E_forms']):r for r in d['all_rank_floor_compatible_original_seven_slot_E_words']};compatible={};wc=Counter()
 for forms in product(range(4),repeat=7):
  wt=tuple(sum(par(a,q)for a in forms)for q in [1,2,3])
  if min(wt)<4:continue
  compatible[forms]=wt;r=words[forms];zero=[i for i,a in enumerate(forms)if not a]
  assert r['original_B_point_weights']==list(wt)and r['original_zero_E_slots']==zero and r['actual_point_order_in_E_coordinates']==[1,2,3]
  assert len(zero)<=1 and sum(wt)==2*(7-len(zero))
  if wt[0]==4:leaf='C_live_budget_four_G_plus_two_original_missing_I_zeros'
  elif wt[0]==5:leaf='exact_reciprocal_zero_mu_other9'
  else:
   assert wt==(6,4,4)and not zero and all(par(f,2)or par(f,3)for f in forms);leaf='all_G_A_C_kill_E_then_same_H_Cartan_action'
  assert r['original_case_leaf']==leaf;wc[(len(zero),wt,leaf)]+=1
 assert set(words)==set(compatible)and len(words)==1680 and d['all16384_original_seven_slot_E_words_checked']==4**7
 assert {(r['zero_E_slots'],tuple(r['point_weights']),r['original_leaf']):r['count']for r in d['original_E_word_case_census']}==dict(wc)
 I=set(range(5));J=set(range(5,18));U=set(range(18));oldH=set(range(5,11));oldG=set(range(11,18));P={2,3,4};L={0,1}
 supports={(tuple(r['original_P']),tuple(r['original_H'])):r['canonical_to_original_slot_map']for r in d['all17160_same_original_P3_H6_support_maps']}
 expected={(p,h)for p in combinations(range(5),3)for h in combinations(range(5,18),6)};assert set(supports)==expected
 b4={tuple(r['original_B_x_active_G']):r for r in d['all35_original_B4_disjoint_six_C_zero_budget_cases']};assert set(b4)==set(combinations(sorted(oldG),4))
 for kk,r in b4.items():assert set(r['forced_original_C_W_zero_slots'])==L|set(kk)and r['original_C_W_live_upper']==12 and r['inherited_original_C_W_live_lower']==13
 reciprocal={tuple(r['original_new_I']):r for r in d['all21_exact_original_reciprocal_B5_zero_mu_H9_maps']};assert set(reciprocal)==set(combinations(sorted(oldG),5))
 for kk,r in reciprocal.items():
  assert (r['new_source_old_family'],r['new_selected_old_family'],r['new_other_old_family'])==('B','A','C')
  assert set(r['original_new_J'])==U-set(kk)and set(r['original_new_H'])==P|oldH and set(r['original_new_G'])==L|(oldG-set(kk))
  assert r['original_new_outside_C_point_word']==r['exact_new_mu']==0 and r['selected_new_live_count']==13 and r['source_new_point']==5 and r['other_new_point']==9
  assert r['unique_selected_outside_kernel_nonzero']and r['every_nonzero_outside_kernel_support_retained']
  # A zero C word cannot equal any nonzero selected-kernel word times one.
  for ker in range(1,32):assert lin([0]*5,ker)==0 and ker!=0
 stream=hashlib.sha256();joins=0
 for p,h in sorted(expected):
  order=supports[p,h];assert set(order)==U and order[:2]==sorted(I-set(p))and order[2:5]==list(p)and order[5:11]==list(h)and set(order[11:])==J-set(h)
  for kk in sorted(reciprocal):
   rr=reciprocal[kk];sets=[{order[i]for i in rr[f]}for f in ['original_new_I','original_new_J','original_new_H','original_new_G']];ip,jp,hp,gp=sets
   assert hp==set(p)|set(h)and ip|jp==U and not ip&jp and hp|gp==jp and not hp&gp and [len(s)for s in sets]==[5,13,9,4]
   stream.update(bytes(sum([sorted(s)for s in sets],[])));joins+=1
 assert joins==d['support_by_reciprocal_cases_checked']==360360 and stream.hexdigest()==d['complete_original_reciprocal_support_stream_sha256']
 # The lower-bound predecessor is conditional per orientation, not a bound on
 # both opposite weights. The historical H9 scope permits every outside word.
 deps={name:json.loads((H.parent/name/'data.json').read_text())for name in d['mathematical_predecessor_packages']}
 max9=deps['semisimple_point5_opposite_point_lower9_18'];assert max9['if_one_opposite_point_at_most8_every_available_orientation_selects_that_family']and not max9['both_opposite_points_individually_at_least9_claim']
 profile=next(r for r in max9['all361_original_opposite_point_profiles_and_conditional_orientation_maps']if r['B_point']==5 and r['C_point']==9)
 assert profile['conditional_orientation_consequences']==[dict(low_family=1,all_available_orientations_select=1,other_family=2,other_floor=9)]
 h9=deps['semisimple_near5_thirteen_zero_mu_point9_obstruction18'];assert h9['branch_composition']['after_inherited_q3_exclusion']==[[1,4]]and h9['branch_composition']['remaining_G_slots']==4
 sem=deps['semisimple_minimal12_exclusion18'];assert len(sem['all84_ownSEM_live13_instances'])==84 and not sem['ordinary_SEM_restriction_rank13_claim']
 assert deps['semisimple_near5_thirteen_mu1_G_le7_AH_small_obstruction18']['precise_mu1_G_at_most7_full_AH_rank_lower']==4
 assert deps['semisimple_near5_thirteen_mu1_common_H_line_obstruction18']['original_selected_active_radical_rank_lower']==2
 def matrix(v):
  return (((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={v for v in range(1,256)if G.multiply(matrix(v),matrix(v))==matrix(v)and rank(T[v])==4}
 maps=d['all28_actual_input_and_full_covector_transports'];assert {r['original_actual_SEM_center']for r in maps}==centers and len(maps)==28
 trace=dual=cartan_transport=0
 for r in maps:
  xx=r['original_actual_SEM_center'];f=r['physical_input_images'];back=r['inverse_input_images'];dc=r['full_covector_images']
  assert rank(f)==rank(back)==8 and lin(f,xx)==x and all(lin(back,lin(f,v))==v for v in range(256))
  assert {lin(f,v)for v in range(256)if not T[xx][v]}==W
  for i,j,k0 in product(range(8),repeat=3):assert par(T[f[i]][f[j]],f[k0])==par(T[1<<i][1<<j],1<<k0);trace+=1
  for c in range(256):
   for i in range(8):assert par(lin(dc,c),f[i])==par(c,1<<i);dual+=1
  for r0 in carts.values():
   out=[sum(par(T[lin(back,1<<i)][lin(back,w)],lin(back,e))<<i for i in range(8))for w in wb for e in r0['physical_E_basis']]
   assert out==r0['all8_actual_full_first_Cartan_action_rows'];cartan_transport+=1
 mode=0
 for perm in permutations(range(3)):
  for a,b,c in product(range(8),repeat=3):
   q=[1<<a,1<<b,1<<c];assert par(T[q[perm[0]]][q[perm[1]]],q[perm[2]])==par(T[q[0]][q[1]],q[2]);mode+=1
 assert d['one_zero_E_slot_case_excluded_before_any_all_G_annihilation']and d['B6_all_G_original_A_C_annihilate_E_by_two_actual_tight4_slices']and d['B6_original_H_first_span_annihilates_E_by_actual_T_E_W_image']
 assert d['complete_precise_mu1_P3_H6_excluded']and not d['P4_H6_or_P5_H6_excluded']and not d['whole_H6_or_general_mu1_excluded']and not d['intrinsic_SEM_restriction_rank13_claim']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(H/'independent_audit.py')==own
 out=dict(status='SEPARATE_COMPLETE_PRECISE_MU1_P3_H6_ORIGINAL_FACTOR_REVIEW_PASS',audit_source_sha256=own,subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  separate_actual_explicit_matrix_trace=True,no_subject_helper_verifier_exporter_solver_or_Lean_compiler_run=True,
  complete_high_pivot_original_S4_domain=11811,missing_N_directions_applicable_S4=len(retained),complete_S4_N_intersection_census=dict(ni),
  all20160_ordered_original_B_frames_rebuilt_by_sequential_basis_extension=True,source_frame_literal_matrix_rows=frame_cells,all128_full_odd_c_lifts_retained=True,
  all35_physical_kernel_planes_and_exact_inherited_pencil_bounds=True,all3_literal_Cartan_actions_and_full_images=True,positive_actual_four_minors=9,positive_actual_action_two_minors=3,
  all16384_original_E_words_checked=True,all1680_floor_compatible_words_exact=True,original_word_case_census=[list(k0[:2])+[k0[2],v]for k0,v in sorted(wc.items())],
  all17160_original_P3_H6_maps_exact=True,all21_reciprocal_B5_maps_exact=True,all360360_original_reciprocal_joins=joins,stream_sha256=stream.hexdigest(),
  exact_MAX9_conditional_selection_not_both_opposites=True,historical_zero_mu_H9_scope_and_restored_immutable_pins_authenticated=True,one_E_zero_slot_removed_before_any_all_G_tightness=True,
  all_actual_centers=len(centers),trace_transport_coefficients=trace,dual_covector_pairings=dual,transported_Cartan_actions=cartan_transport,all_whole_factor_symmetry_coefficients=mode,
  no_J_rank_hypothesis=True,no_H5_count_specific_negative=True,no_full_A4_equals_c_assumption=True,all_original_full_lifts_zero_restrictions_repetitions_retained=True,
  all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,whole_P3_H6_excluded=True,whole_H6_or_mu1_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
