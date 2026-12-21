"""Separate whole-H9 original-role composition; no constituent verifier run."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent
SOURCE='5333cef795f77bea23ae3955adebf66b7f24ba7c83b673b30772049eb7d3d24f'
SPEC='3ed0151911642c53e0b3d70d14e02cb995f56781af7ab9f3d75615c4794130ee'
DATA='1e8a2bde5ee8d4ab9687174d33587fd4b0905b6567e22dbed4079262c892256e';PRIMARY='744464cc8a6e1681e1c18405b83e062c7905b205268a5441023eae75279d3f6d';ORDINARY='baa57a103c30588eb05ee2f4911702b23f78307d9275f18b714bf9844d7ddbb7'
PRIOR='semisimple_near5_thirteen_mu1_H8_complete_obstruction18';SMALL='semisimple_near5_thirteen_mu1_G_le5_AH_small_obstruction18';CAP='semisimple_radical_shared_middle_capacity_char2';AH5='semisimple_near5_thirteen_mu1_H9_Hrank5_obstruction18';AH6='semisimple_near5_thirteen_mu1_H9_Hrank6_middle_rank3_obstruction18';PARITY='semisimple_W_three_space_NN_five_active_parity_obstruction_F2'
def sha(p):
 h=hashlib.sha256()
 with Path(p).open('rb')as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 assert not any('PENDING'in h for h in[SOURCE,SPEC,DATA,PRIMARY,ORDINARY])
 tick=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in[('verify.py',SOURCE),('README.md',SPEC),('data.json',DATA),('verification.json',PRIMARY)]:pin((H/n).relative_to(ROOT),h)
 op=Path('results/sl3_F_2')/H.name/'ordinary_replay.json';pin(op,ORDINARY);ordinary=json.loads((ROOT/op).read_text());assert ordinary['full_frozen_payload_regenerated_and_equal']and ordinary['historical_primary_verification_bytes_unchanged']and ordinary['JSON_roundtrip_guard_passed']
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 geometry=P/'semisimple_near5_thirteen_mu1_H8_Hrank5_middle_rank3_obstruction18/independent_geometry.py';matrix=P/'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py';graph=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 for p,h in[(geometry,'11c0ae60edc75e3bca031f350f6056caee9f8dbe261772a79bbf6ed6bfa26209'),(matrix,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e'),(graph,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')]:pin(p.relative_to(ROOT),h)
 inherited,adj=load('wholeH9_separate_graph',graph).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 F=load('wholeH9_separate_literal_geometry',geometry);G=F.G;T=F.T;rank=G.rank;span=G.span;lin=G.linear;par=G.parity;X=64
 key=lambda rows:tuple(sorted(span(rows)))
 def stream(h,z):h.update(json.dumps(z,sort_keys=True,separators=(',',':')).encode()+b'\n')
 assert d['mathematical_predecessor_packages']==[PRIOR,SMALL,CAP,AH5,AH6,PARITY]
 inputs={n:json.loads((P/n/'data.json').read_text())for n in d['mathematical_predecessor_packages']}
 for n in inputs:
  r=json.loads((P/n/'independent_audit.json').read_text());assert r['status'].endswith('PASS')
  if n in[AH5,PARITY]:assert r['subject_hashes']['verify.py']==sha(P/n/'verify.py')and r['subject_hashes']['data.json']==sha(P/n/'data.json')
  else:assert r.get('subject_source_sha256',r.get('primary_source_sha256'))==sha(P/n/'verify.py')and r.get('subject_data_sha256',r.get('data_sha256'))==sha(P/n/'data.json')
  assert r.get('audit_source_sha256',r.get('independent_source_sha256'))==sha(P/n/'independent_audit.py')
 prior,small,cap,a5,a6,parity=[inputs[n]for n in[PRIOR,SMALL,CAP,AH5,AH6,PARITY]]
 assert prior['complete_precise_mu1_H8_original_factor_exclusion']and(prior['precise_mu1_inside_H_lower_bound'],prior['precise_mu1_original_G_upper_bound'],prior['precise_mu1_fixed_other_C_point_lower_bound'])==(9,4,10)
 assert small['original_G_at_most5_forces_full_original_AH_rank_lower']==5 and small['negative_mathematical_predecessors']==[]and not small['H7_tensor_negative_conclusion_or_H7_count_premise_used']
 assert cap['same_H_supplies_entire_common_kernel_tensor']and cap['full_original_CG_annihilator_kept_without_pair_independence']
 assert{r['physical_R_dimension_lower']:r['joint_middle_image_dimension_lower']for r in cap['all_joint_middle_capacity_dimension_implications']}[3]==3
 assert a5['scoped_H9_full_AH_rank5_excluded']and not a5['whole_H9_excluded']and a5['full_CG_rank_not_assumed_before_provided_lower_and_kernel_cover']and a5['zero_and_repeated_projected_G_products_retained_until_rank4_derived']
 assert a6['H9_full_AH_rank6_middle_rank3_excluded']and a6['negative_mathematical_predecessors']==[]and not a6['H8_or_other_H9_tensor_negative_conclusion_used']
 assert parity['five_source_active_restricted_expression_excluded']and not parity['unrestricted_five_term_or_intrinsic_rank10_claim']and parity['negative_mathematical_predecessors']==[]
 routes={(r['full_original_AH_rank'],r['original_BH_W_rank']):r['exact_same_original_rank_route']for r in d['all40_same_nine_original_H_columns_rank_routes']};assert set(routes)==set(product(range(8),range(5)))
 for(s,b),route in routes.items():assert route==('COUNT_INDEPENDENT_FULL_AH_LOWER5'if s<5 else'SAME_ORIGINAL_CG_KERNEL_SHARED_MIDDLE_LOWER3'if b<3 else'SAME_NINE_ORIGINAL_H_COLUMNS_ZERO_PRODUCT'if s+b>9 else AH5 if s==5 else AH6)
 allowed=[sb for sb in routes if routes[sb]in[AH5,AH6]];assert allowed==[(5,3),(5,4),(6,3)]and d['exact_original_H9_possible_full_first_middle_rank_pairs']==[[5,3],[5,4],[6,3]]
 records5={key(z['full_original_AH_S5_basis']):z for z in d['all2667_actual_original_AH_S5_literal_leaf_matches']};old5={key(z['full_original_AH_S5_basis']):z for z in a5['all2667_actual_original_AH_S5_domains']};assert len(records5)==len(old5)==2667
 seen5=set();jc=Counter();cells5=0;index5={};r1=[sum(b<<(4*i)for i in range(2)if a>>i&1)for a in range(1,4)for b in range(1,16)]
 for S in F.spaces([128,32,16,8,4,2,1],5):
  sk=key(S);assert sk not in seen5;seen5.add(sk);r,old=records5[sk],old5[sk];index5[old['actual_S5_index']]=r
  eb=r['exact_full_first_annihilator_basis'];assert eb[0]==X and len(eb)==rank(eb)==3 and span(eb)==G.ann(S)and eb==old['exact_full_first_annihilator_basis']
  cols=F.columns(eb[1:]);assert cols==r['all8_actual_projected_slice_columns']==old['all8_actual_projected_slice_columns']
  j=rank(cols);assert j==r['actual_J_rank']==old['actual_J_rank'];jb=G.basis(cols);groups={}
  for point in r1:groups.setdefault(G.remainder(point,jb),[]).append(point)
  inside=groups.pop(0,[]);rho=j if rank(inside)==j else j+1 if any(rank(inside+z)==j+1 for z in groups.values())else j+2
  assert rho==r['unconditional_provided_rank_lower']==old['necessary_provided_rank_lower_only']and rho>=4
  Q=span([T[a][w]for a in eb[1:]for w in F.W]);assert Q==span(r['actual_full_third_Q_basis'])==span(old['actual_full_third_Q_basis'])and len(Q)==1<<j
  assert r['exact_original_AH5_leaf_S5_index']==old['actual_S5_index']and rank(F.columns(F.descending(G.ann(S),[X])[1:],G.W))==j
  jc[str(j)]+=1;cells5+=64
 assert seen5==set(records5)==set(old5)and dict(jc)==d['actual_S5_J_rank_census']and cells5==d['literal_S5_interface_coefficients']==170688
 expected_kernel={(z['actual_S5_index'],key(z['full_original_CG_common_kernel_R_basis'])):z for z in a5['all66_original_full_CG_kernel_controls']};got_kernel=set()
 for z in d['all66_original_AH5_full_C_kernel_interface_controls']:
  idx=z['exact_original_AH5_leaf_S5_index'];rb=z['full_original_CG_common_kernel_R_basis'];kk=idx,key(rb);assert kk not in got_kernel;got_kernel.add(kk);old=expected_kernel[kk];r=index5[idx]
  dim=4+r['unconditional_provided_rank_lower']-r['actual_J_rank'];assert len(rb)==rank(rb)==z['derived_kernel_dimension_lower']==dim and X in span(rb)and span(rb)<=G.ann(r['actual_full_third_Q_basis'])and z['exact_leaf_route']==old['outcome']
 assert got_kernel==set(expected_kernel)and len(got_kernel)==66
 exact=0
 for dom in a5['all18_J4_domains_with630_subsets_and378_unique_full_readouts']:
  rec=index5[dom['actual_S5_index']];ab=rec['exact_full_first_annihilator_basis'][1:]
  for frame in dom['all_four_element_subsets']:
   if frame['actual_provided_rank']!=4:continue
   ps=frame['original_projected_G4_products'];cg=frame['all4_unique_full_original_CG_covectors'];ag=frame['all4_canonical_full_original_AG_lifts'];bw=frame['all4_original_nonzero_B_G_W_words'];assert rank(ps)==rank(cg)==4 and span(cg)==span(rec['actual_full_third_Q_basis'])
   assert all(not par(v,X)for v in cg+ag)
   for i in range(4):assert ps[i]==sum(bw[i]<<(4*j)for j,e in enumerate(ab)if par(ag[i],e))
   for k,col in enumerate(rec['all8_actual_projected_slice_columns']):assert lin(ps,sum((c>>k&1)<<i for i,c in enumerate(cg)))==col
   exact+=1
 assert exact==d['derived_AH5_full_C_readout_frames_checked']==378
 Ecover={key(z['physical_E3_basis_with_x_first']):z for z in parity['all7_physical_E3_and_invertibility_parity_interfaces']};pseen=set()
 old_parity={z['actual_S5_index']:z for z in a5['all7_same_original_five_active_parity_applications']}
 for z in d['all7_same_original_parity_E3_interfaces']:
  idx=z['exact_original_AH5_leaf_S5_index'];r=index5[idx];S=r['full_original_AH_S5_basis'];E=tuple(sorted(G.ann(S)));old=old_parity[idx]
  assert E not in pseen;pseen.add(E);assert z['exact_E_input_points']==list(E)and E in Ecover and z['exact_completed_parity_E3_index']==old['exact_completed_parity_E3_index']==Ecover[E]['actual_E3_index']
  assert span(G.N)<=span(S)and span(r['actual_full_third_Q_basis'])<=G.ann(G.N)and r['actual_J_rank']==3 and r['unconditional_provided_rank_lower']==4 and z['same_original_source_active_I']==list(range(5))
 assert pseen==set(Ecover)and len(pseen)==7
 # Distinct first-six-space family and actual tight H-middle u family.
 rec6={key(z['full_original_AH_S6_basis']):z for z in d['all127_actual_original_AH_S6_literal_leaf_matches']};old6={key(z['full_original_AH_S6_basis']):z for z in a6['all127_original_full_AH_S6_domains']};assert len(rec6)==len(old6)==127
 points={z['actual_H_middle_kernel_point']:z for z in d['all15_actual_H_middle_kernel_point_matrix_matches']};tight={};pointcells=0
 for u in span(F.W)-{0}:
  rows=[T[a][u]for a in F.U];z=points[u];nu=G.basis(rows);assert rows==z['full_actual_contraction_rows']and len(nu)==z['actual_rank']and span(nu)==span(z['full_tight_image_basis'])
  if len(nu)==4:tight[u]=(nu,G.ann(nu))
  else:assert len(nu)==6
  pointcells+=64
 assert len(points)==15 and len(tight)==10
 expected6={(z['actual_S6_index'],z['actual_tight_middle_point']):z for z in a6['all1270_complete_original_S6_tight_point_necessary_controls']};master6={(z['exact_original_AH6_leaf_S6_index'],z['actual_same_original_H_middle_kernel_point']):z for z in d['all1270_exact_original_AH6_tight_point_interfaces']};assert len(expected6)==len(master6)==1270
 seen6=set();out6=Counter();cells6=pairs6=0
 for S in F.spaces([128,32,16,8,4,2,1],6):
  sk=key(S);assert sk not in seen6;seen6.add(sk);r,old=rec6[sk],old6[sk];idx=old['actual_S6_index'];v=r['exact_full_first_annihilator_basis'][1]
  assert r['exact_full_first_annihilator_basis']==old['exact_full_first_annihilator_basis']and span([X,v])==G.ann(S)and r['exact_original_AH6_leaf_S6_index']==idx
  outputs=[T[v][w]for w in F.W];assert outputs==r['all4_actual_full_third_outputs']==old['all4_actual_nontrivial_first_W_output_covectors'];cells6+=32
  fixed,_=F.fixed(S)
  for u,(nu,radical)in tight.items():
   z=expected6[idx,u];route=z['outcome'];assert master6[idx,u]['exact_leaf_route']==route
   if any(q not in span(nu)for q in outputs):
    assert route=='positive_actual_output_space_contradiction'and z['actual_first_input_v']==v and z['actual_middle_input_w']in span(F.W)and z['actual_third_input_z']in radical and par(T[v][z['actual_middle_input_w']],z['actual_third_input_z'])==1
   elif v in radical:
    assert route=='positive_actual_first_kernel_contradiction'and z['actual_first_input_v']==v and z['actual_middle_input_w']in span(F.W)and par(T[v][z['actual_middle_input_w']],z['actual_third_input_z'])==1
   else:
    assert route=='positive_actual_fullN_contradiction'and u==X;f=G.repack(z['positive_original_fullN_functional']);cols=fixed+[b for a,c in product(nu,nu)for b in G.ac(a,c)];assert par(f,G.target(T))==1 and all(not par(f,b)for b in cols);pairs6+=len(cols)+1
   out6[route]+=1
 assert seen6==set(rec6)==set(old6)and cells6==d['literal_S6_interface_coefficients']==4064 and dict(out6)==d['exact_AH6_route_census']and pairs6==d['direct_AH6_fullN_generator_pairings']
 # SEPARATE actual full C common-kernel R3 cover, never identified with either AH annihilator.
 expectedR={key([X]+z)for z in F.spaces([128,32,16,8,4,2,1],2)};seenR=set();capc=Counter();capcells=0
 for z in d['all2667_SEPARATE_physical_full_CG_kernel_R3_capacity_controls']:
  rb=z['physical_full_CG_kernel_R3_basis'];kk=key(rb);assert kk in expectedR and kk not in seenR;seenR.add(kk);assert rank(rb)==3 and X in kk
  labels=[[a,c]for a in F.U for c in rb];rows=F.middle(rb);assert z['actual_row_labels']==labels and z['all_actual_joint_middle_rows']==rows and z['actual_middle_rank']==rank(rows)>=3
  minor=z['positive_actual_three_minor'];ri=minor['actual_row_indices'];ci=minor['middle_coordinate_indices'];square=[sum((rows[i]>>c&1)<<j for j,c in enumerate(ci))for i in ri]
  assert len(set(ri))==len(set(ci))==3 and all(0<=i<len(rows)for i in ri)and all(0<=c<4 for c in ci)and square==minor['literal_three_by_three_rows']and rank(square)==3 and minor['determinant_F2']==1
  capc[str(rank(rows))]+=1;capcells+=len(rows)*4
 assert seenR==expectedR and len(seenR)==2667 and dict(capc)==d['separate_C_kernel_joint_middle_rank_census']
 assert d['original_AH_candidate_annihilators_not_identified_with_actual_CG_kernel']and d['G4_full_C_kernel_dimension_at_least4_contains_one_of_all_R3']
 # Complete original support/circuit maps, retaining source/selected/other roles throughout.
 support5={(z['original_P_word'],tuple(z['original_H'])):z for z in a5['all22165_original_P_H9_G4_support_maps']};support6={(z['original_P_word'],tuple(z['original_H'])):z for z in a6['all22165_original_P_H9_G4_support_maps']};smallmaps={tuple(z['original_G']):z for z in small['all2380_original_G_at_most5_H_complement_and_intrinsic_rank12_count_maps']if len(z['original_G'])==4};sm={(z['original_P_word'],tuple(z['original_H'])):z for z in d['all22165_original_P_H9_G4_support_maps_and_exact_leaf_applications']};assert len(sm)==len(support5)==len(support6)==22165 and len(smallmaps)==715
 digest=hashlib.sha256();joins=0;rankroutes=[[5,3,AH5],[5,4,AH5],[6,3,AH6]]
 for p in range(1,32):
  for hh in combinations(range(5,18),9):
   h=list(hh);g=sorted(set(range(5,18))-set(h));order=list(range(5))+h+g;z=sm[p,hh];a=support5[p,hh];b=support6[p,hh];s=smallmaps[tuple(g)]
   assert z['original_G']==a['original_G']==b['original_G']==s['original_G']==g and z['original_H']==a['original_H']==b['original_H']==s['original_H']==h and s['original_I']==list(range(5))
   assert z['canonical_to_original_whole_slot_order']==a['canonical_to_original_whole_slot_order']==b['canonical_to_original_slot_order']==order and sorted(order)==list(range(18))
   assert z['all_same_original_full_first_middle_rank_routes']==rankroutes and z['same_original_source_selected_other_roles']==[0,1,2];stream(digest,[p,h,g,order,rankroutes,[0,1,2]]);joins+=3
 assert digest.hexdigest()==d['exact_original_support_stream_sha256']and joins==d['exact_same_original_rank_role_application_count']==66495
 for z in d['all31_original_P_full_circuit_calibrations']:
  p=z['original_nonzero_P_word'];bs=z['all5_full_original_BI'];assert p==z['unique_nonzero_kernel_word']and rank(bs)==4 and span(bs)==span(G.N)and[w for w in range(32)if not lin(bs,w)]==[0,p]
 fc=Counter();frontier=d['all70_original_count_frontiers_and_fixed_other_C_values'];assert len(frontier)==70 and{(z['original_nonzero_P_weight'],z['original_H_count'])for z in frontier}==set(product(range(1,6),range(14)))
 for z in frontier:
  p,h=z['original_nonzero_P_weight'],z['original_H_count'];route='PRIOR_WHOLE_H8_H_AT_LEAST9'if h<9 else'NEW_WHOLE_H9_EXCLUSION'if h==9 else'RETAINED_H_AT_LEAST10';assert route==z['exact_original_frontier_route']and z['original_G_count']==13-h and z['exact_original_fixed_other_C_point']==p+h
  if h>=10:assert 13-h<=3 and p+h>=11
  fc[route]+=1
 assert dict(fc)==d['exact_original_count_frontier_census']
 # Full actual maps and covector inverses, no constituent transport routine called.
 transports=d['all28_actual_input_inverse_and_full_original_covector_transports'];assert transports==a5['all28_actual_input_inverse_and_full_original_covector_transports']and len(transports)==28
 def matrix(v):return(((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={x for x in range(1,256)if G.multiply(matrix(x),matrix(x))==matrix(x)and rank(T[x])==4};seen_centers=set();tc=dc=mc=0
 for z in transports:
  x=z['actual_semisimple_center'];im=z['full_input_images'];back=z['full_inverse_input_images'];dual=z['full_original_covector_images'];assert x in centers and x not in seen_centers;seen_centers.add(x)
  assert rank(im)==rank(back)==rank(dual)==8 and lin(im,x)==X and all(lin(back,lin(im,v))==lin(im,lin(back,v))==v for v in range(256))
  for c,i in product(range(256),range(8)):assert par(lin(dual,c),im[i])==par(c,1<<i);dc+=1
  for i,j,k in product(range(8),repeat=3):assert par(T[im[i]][im[j]],im[k])==par(T[1<<i][1<<j],1<<k);tc+=1
 assert seen_centers==centers and len(centers)==28
 assert d['all6_whole_original_family_permutations']==[list(p)for p in permutations(range(3))]
 for p in permutations(range(3)):
  for a in product(F.U,repeat=3):assert par(T[a[0]][a[1]],a[2])==par(T[a[p[0]]][a[p[1]]],a[p[2]]);mc+=1
 assert(tc,dc,mc)==(14336,57344,3072)
 assert d['complete_precise_mu1_H9_original_factor_exclusion']and(d['precise_mu1_inside_H_lower_bound'],d['precise_mu1_original_G_upper_bound'],d['precise_mu1_fixed_other_C_point_lower_bound'])==(10,3,11)
 assert d['other_C_lower11_uses_nonzero_P_only_after_new_H_lower10']and d['selected_own_B_point_lower_bound']is None and not d['both_individual_opposite_point_lower11_claim']and not d['MAX11_or_zero_mu_whole_mu1_general_SEM13_claim']
 assert d['formal_pending']and not d['production_admitted']and d['global_rank_claim']is None and d['extension_field_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_WHOLE_H9_SAME_ORIGINAL_COMPOSITION_PASS',audit_source_sha256=own,subject_source_sha256=SOURCE,subject_data_sha256=DATA,mathematical_specification_sha256=SPEC,primary_receipt_sha256=PRIMARY,authenticated_file_pins=pins,authenticated_unique_file_count=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(len(v)for v in adj.values()),same_nine_original_H_rank_controls=40,exact_allowed_rank_pairs=[[5,3],[5,4],[6,3]],actual_AH_S5_domains=2667,literal_S5_interface_coefficients=cells5,AH5_full_C_kernel_interfaces=66,AH5_same_original_full_readout_frames=378,exact_same_original_parity_applications=7,actual_AH_S6_domains=127,literal_S6_interface_coefficients=cells6,all15_actual_point_matrix_coefficients=pointcells,tight_H_middle_points=10,exact_AH6_original_controls=1270,AH6_route_census=dict(out6),direct_AH6_fullN_pairings=pairs6,separate_full_CG_kernel_R3_domains=2667,separate_actual_joint_middle_coefficients=capcells,positive_actual_middle_three_minors=2667,separate_CG_kernel_joint_middle_rank_census=dict(capc),exact_original_support_maps=22165,exact_original_rank_role_applications=joins,exact_original_support_stream_sha256=digest.hexdigest(),original_frontier_controls=70,frontier_census=dict(fc),precise_H_lower10_G_upper3_fixed_other_C_lower11=True,selected_own_B_point_unrestricted=True,no_both_individual_opposite11_or_MAX11_claim=True,no_AH_annihilator_identification_with_actual_CG_kernel=True,no_early_G_pair_independence_or_full_CG_rank_assumption=True,prior_leaf_and_literal_helper_contributions_disclosed=True,no_constituent_primary_independent_verifier_compiler_or_solver_run=True,no_protected_process_descriptor_or_proof_stream_operation=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,whole_mu1_or_general_SEM13_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
