"""Separate complete physical-space/readout/full-N audit; no primary imports."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time

H=Path(__file__).resolve().parent;ROOT=H.parents[2];X=64;U=[1<<i for i in range(8)]
FROZEN={'verify.py':'37df212ca2f3f276627aa188c26999796f5b0ef304a06c55ddcdc3ddf7062d51','README.md':'2c40af3397275ac23bf4438074dfe36c51884bc71777c32eb4aaa06c35792be9','data.json':'6c61e92e0730e9d62f11ad4f670e17debe2197aee0b7ffb12ece61a05d56d19c','verification.json':'ff23c82b58cbf7b2807f36571a03a18266db87b4ed900f4b7d54685a36a667e0'}
PARITY='semisimple_W_three_space_NN_five_active_parity_obstruction_F2'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 tick=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for p,h in FROZEN.items():pin((H/p).relative_to(ROOT),h)
 d=json.loads((H/'data.json').read_text());v=json.loads((H/'verification.json').read_text())
 assert v['source_sha256']==FROZEN['verify.py']and v['mathematical_specification_sha256']==FROZEN['README.md']and v['data_sha256']==FROZEN['data.json']
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 helper=H.parent/'semisimple_near5_thirteen_mu1_H8_Hrank5_middle_rank3_obstruction18/independent_geometry.py'
 pin(helper.relative_to(ROOT),'11c0ae60edc75e3bca031f350f6056caee9f8dbe261772a79bbf6ed6bfa26209')
 literal=H.parent/'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py';pin(literal.relative_to(ROOT),'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 spec=importlib.util.spec_from_file_location('H9_AH5_own_physical_fullN_only',helper);F=importlib.util.module_from_spec(spec);spec.loader.exec_module(F);G=F.G;T=F.T
 rank=G.rank;span=G.span;ann=G.ann;lin=G.linear;dot=G.parity;WB=G.W;NB=G.N
 target=G.target(T);allrankones={sum(b<<(4*i)for i in range(2)if a>>i&1)for a in range(1,4)for b in range(1,16)}
 assert len(allrankones)==45 and ann([T[X][a]for a in U])==span(WB)
 # Different high-pivot domain enumeration and descending physical AnnS coordinates.
 original=d['all2667_actual_original_AH_S5_domains'];byS={tuple(sorted(span(z['full_original_AH_S5_basis']))):z for z in original}
 assert len(byS)==len(original)==2667 and[z['actual_S5_index']for z in original]==list(range(2667))
 ours={};seen=set();census=Counter();bad=0;expected_R=set();projected_cells=0
 for S in F.spaces([128,32,16,8,4,2,1],5):
  sk=tuple(sorted(span(S)));assert sk not in seen and sk in byS;seen.add(sk);rec=byS[sk]
  E=ann(S);ab=F.descending(E,[X])[1:];assert len(ab)==2 and len(E)==8
  columns=F.columns(ab,WB);jb=G.basis(columns);j=len(jb);Q=G.basis([T[a][w]for a in ab for w in WB]);assert len(Q)==j
  oldab=rec['exact_full_first_annihilator_basis'][1:];oldwb=[1,4,64,128];assert rec['exact_full_first_annihilator_basis'][0]==X and span([X]+oldab)==E
  oldcols=F.columns(oldab,oldwb);assert rec['all8_actual_projected_slice_columns']==oldcols;projected_cells+=64
  oldfull=[X]+oldab
  def coordinates(bs,v):return next(word for word in range(1<<len(bs))if lin(bs,word)==v)
  fi=[sum(dot(1<<i,coordinates(oldfull,a)>>1)<<k for k,a in enumerate(ab))for i in range(2)]
  mi=[sum(dot(1<<i,coordinates(oldwb,w))<<k for k,w in enumerate(WB))for i in range(4)]
  images=[sum(mi[k]<<(4*h)for h in range(2)if fi[i]>>h&1)for i in range(2)for k in range(4)]
  convert=lambda p:lin(images,p)
  assert rank(images)==8 and[convert(z)for z in oldcols]==columns
  groups=defaultdict(set)
  for p in allrankones:groups[G.remainder(p,jb)].add(p)
  inside=groups.pop(0,set());irank=rank(inside);rho=j if irank==j else j+1 if any(rank(inside|c)==j+1 for c in groups.values())else j+2
  assert rec['actual_J_rank']==j and rec['actual_inside_rank']==irank and rec['necessary_provided_rank_lower_only']==rho
  assert{convert(z)for z in rec['all_rankone_points_inside_J']}==inside and span(rec['actual_full_third_Q_basis'])==span(Q)
  given_classes=set()
  for cls in rec['all_nonzero_rankone_quotient_classes']:
   ps={convert(z)for z in cls['actual_rankone_points']};rep=convert(cls['quotient_remainder']);quot=G.remainder(rep,jb)
   assert quot and ps==groups[quot]and cls['full_class_and_inside_rank']==rank(inside|ps)
   assert all(G.remainder(p^rep,jb)==0 for p in ps);key=frozenset(ps);assert key not in given_classes;given_classes.add(key)
  assert given_classes=={frozenset(z)for z in groups.values()}
  census['J'+str(j)]+=1
  fixed,NI=F.fixed(S);rdim=4+rho-j
  if rho>4:
   assert rec['outcome']=='PROVIDED_RANK_LOWER_EXCEEDS_FOUR_ORIGINAL_G_SLOTS';bad+=1
  else:
   assert span(rec['S_intersection_N_basis'])==span(S)&span(NB)and rec['required_original_full_CG_common_kernel_dimension']==rdim
   K=ann(Q);assert X in K
   for R in F.through_x(K,rdim):expected_R.add((sk,R))
  ours[sk]=dict(S=S,ab=ab,columns=columns,j=j,Q=Q,inside=inside,rho=rho,convert=convert,images=images,fixed=fixed)
  # Freeze this coordinate map's numerical images; a later loop must not close over changed locals.
  ours[sk]['convert_images']=list(images)
 assert seen==set(byS)and bad==2601 and len(expected_R)==66 and dict(census)==d['actual_S5_J_census']
 controls=d['all66_original_full_CG_kernel_controls'];published_R=set();retained=defaultdict(list);universal=0;universal_pairs=0
 for rec in controls:
  old=original[rec['actual_S5_index']];sk=tuple(sorted(span(old['full_original_AH_S5_basis'])));ctx=ours[sk];R=tuple(sorted(span(rec['full_original_CG_common_kernel_R_basis'])));key=sk,R
  assert key in expected_R and key not in published_R;published_R.add(key)
  assert len(R)==1<<(4+ctx['rho']-ctx['j'])and X in R and set(R)<=ann(ctx['Q'])
  ar=F.descending(ann(list(R)));assert span(rec['full_AnnR_covector_basis'])==span(ar)
  generators=ctx['fixed']+[v for a,c in product([u for u in U if u!=X],ar)for v in G.ac(a,c)]
  dimension=rank(generators);assert dimension==rec['actual_universal_fullN_space_rank']and len(generators)==rec['actual_unreduced_generator_count']
  outside=G.remainder(target,G.basis(generators))!=0
  if rec['outcome']=='POSITIVE_UNIVERSAL_FULL_N_CONTRADICTION':
   assert outside;f=G.repack(rec['positive_actual_fullN_functional']);assert dot(f,target)==1 and all(not dot(f,c)for c in generators)
   assert rec['direct_target_and_unreduced_generator_pairings']==len(generators)+1;universal_pairs+=len(generators)+1;universal+=1
  else:assert not outside and rec['outcome']=='RETAINED_FOR_EXACT_FULL_C_READOUT_OR_PARITY';retained[sk].append(R)
 assert published_R==expected_R and universal==41 and len(retained)==25 and all(len(z)==1 for z in retained.values())
 assert universal_pairs==d['universal_fullN_direct_target_and_generator_pairings']
 for sk,ctx in ours.items():
  if ctx['rho']<=4:assert byS[sk]['retained_original_kernel_controls']==len(retained.get(sk,[]))
 # Every unordered projected J4 basis; all full C readouts use the SAME original four columns.
 detailed=d['all18_J4_domains_with630_subsets_and378_unique_full_readouts'];seen_domains=set();subsets=Counter();exact_pairs=permutation_cells=0
 for dom in detailed:
  old=original[dom['actual_S5_index']];sk=tuple(sorted(span(old['full_original_AH_S5_basis'])))
  assert sk in retained and sk not in seen_domains;seen_domains.add(sk);ctx=ours[sk];assert ctx['j']==ctx['rho']==4 and rank(ctx['inside'])==4
  convert=lambda p:lin(ctx['convert_images'],p)
  assert{convert(p)for p in dom['exact_original_J4_rankone_points']}==ctx['inside']and len(ctx['inside'])==7
  full=dom['canonical_full_input_basis'];assert len(full)==rank(full)==8 and full[:3]==old['exact_full_first_annihilator_basis']
  actual_subsets={tuple(sorted(c))for c in combinations(sorted(ctx['inside']),4)};seen_subsets=set()
  for frame in dom['all_four_element_subsets']:
   points=[convert(p)for p in frame['original_projected_G4_products']];key=tuple(sorted(points));assert key in actual_subsets and key not in seen_subsets;seen_subsets.add(key)
   provided=rank(points);assert provided==frame['actual_provided_rank'];subsets['all']+=1
   if provided!=4:
    assert frame['outcome']=='DEPENDENT_CANNOT_BE_ORIGINAL_DERIVED_RANK4_FAMILY';subsets['dependent']+=1;continue
   assert frame['outcome']=='POSITIVE_EXACT_ORIGINAL_FULL_C_FULL_N_CONTRADICTION';subsets['independent']+=1
   rr,solve,relations=G.codec(points);assert rr==4 and relations==[]
   words=[solve(col)for col in ctx['columns']];cg=[sum((word>>i&1)<<k for k,word in enumerate(words))for i in range(4)]
   assert words==frame['all8_exact_slice_readout_words']and cg==frame['all4_unique_full_original_CG_covectors']and span(cg)==span(ctx['Q'])and rank(cg)==4
   ag=[]
   for i,point in enumerate(points):
    a,b=F.factor(point);lift=min(v for v in range(256)if not dot(v,X)and sum(dot(v,e)<<k for k,e in enumerate(ctx['ab']))==a);ag.append(lift)
    old_a=frame['all4_canonical_full_original_AG_lifts'][i]
    assert not dot(old_a,X)and G.remainder(old_a^lift,G.basis(ctx['S']))==0
    old_p=frame['original_projected_G4_products'][i];old_first,old_middle=F.factor(old_p)
    assert old_middle==frame['all4_original_nonzero_B_G_W_words'][i]
    assert[dot(old_a,z)for z in full]==[0]+[old_first>>k&1 for k in range(2)]+[0]*5
   cols=ctx['fixed']+[v for a,c in zip(ag,cg)for v in G.ac(a,c)]
   f=G.repack(frame['positive_actual_fullN_functional']);assert dot(f,target)==1 and all(not dot(f,c)for c in cols)
   assert rank(cols)==frame['actual_exact_fullN_space_rank']and len(cols)+1==frame['direct_target_and_unreduced_generator_pairings'];exact_pairs+=len(cols)+1
   for perm in permutations(range(4)):
    for k,col in enumerate(ctx['columns']):assert lin([points[i]for i in perm],sum((cg[i]>>k&1)<<t for t,i in enumerate(perm)))==col;permutation_cells+=1
  assert seen_subsets==actual_subsets
 assert len(seen_domains)==18 and dict(subsets)==dict(all=630,dependent=252,independent=378)
 assert exact_pairs==d['exact_readout_fullN_direct_target_and_generator_pairings']and permutation_cells==d['exact_G4_whole_slot_permutation_slice_coefficients']==72576
 # Exact physical seven-domain parity application and restored independent/root evidence.
 ph=H.parent/PARITY;pd=json.loads((ph/'data.json').read_text());parent=json.loads((ROOT/'results/sl3_F_2'/PARITY/'parent_audit.json').read_text())
 assert parent['historical_frozen_bytes_and_receipts_preserved']and parent['full_mathematical_original_factor_scope_review_pass']and parent['full_primary_specification_source_helpers_and_peer_read']
 assert d['negative_mathematical_predecessors']==[PARITY]and pd['negative_mathematical_predecessors']==[]
 parity_by_E={tuple(sorted(span(e['physical_E3_basis_with_x_first']))):e for e in pd['all7_physical_E3_and_invertibility_parity_interfaces']}
 assert len(parity_by_E)==7 and pd['five_source_active_restricted_expression_excluded']and not pd['unrestricted_five_term_or_intrinsic_rank10_claim']
 parity_seen=set();labels=[]
 for app in d['all7_same_original_five_active_parity_applications']:
  old=original[app['actual_S5_index']];sk=tuple(sorted(span(old['full_original_AH_S5_basis'])));ctx=ours[sk]
  assert sk in retained and sk not in seen_domains and ctx['j']==3 and ctx['rho']==4
  assert span(NB)<=span(ctx['S'])and span(ctx['Q'])<=ann(NB)
  E=tuple(sorted(ann(ctx['S'])));assert app['exact_original_E_input_points']==list(E)and E in parity_by_E and E not in parity_seen;parity_seen.add(E)
  er=parity_by_E[E];assert app['exact_completed_parity_E3_index']==er['actual_E3_index'];labels.append(er['actual_E3_index'])
  assert app['full_original_CG_span_equals_actual_Q_from_derived_G_rank4']and app['every_original_CG_annihilates_physical_input_N']and app['same_original_I5_all_source_active_at_X']
  ranks=[rank([sum(dot(T[w][b],c)<<k for k,c in enumerate(NB))for b in NB])for w in E]
  assert sum(ranks)>=18 and all(r%2==0 for r in ranks)
 assert parity_seen==set(parity_by_E)and set(labels)==set(range(7))
 # The all-P identity is checked in the free vector tensor algebra, without Boolean reduction.
 poly_counts=F.symbolic_outside();identity=d['all16_arbitrary_full_variable_outside_P_identities'];assert len(poly_counts)==16 and identity['arbitrary_full_variables_per_word']==112 and identity['missing_P_correction_retained']and identity['repeated_powers_retained_no_Boolean_reduction']
 circuits=d['all31_original_outside_P_circuit_calibrations'];assert{z['original_P_word']for z in circuits}==set(range(1,32))
 for z in circuits:
  p=z['original_P_word'];order=z['whole_outside_slot_order'];bs=z['all5_full_original_BI'];assert sorted(order)==list(range(5))and p>>order[-1]&1 and rank(bs)==4 and span(bs)==span(NB)
  assert{word for word in range(32)if lin(bs,word)==0}=={0,p}
  assert z['normalized_first4_P_word']==sum((p>>order[j]&1)<<j for j in range(4))
 support_seen=set()
 for z in d['all22165_original_P_H9_G4_support_maps']:
  p=z['original_P_word'];ih=z['original_H'];ig=z['original_G'];assert p in range(1,32)and z['original_I']==list(range(5))and len(ih)==9 and len(ig)==4 and sorted(ih+ig)==list(range(5,18))
  assert z['canonical_to_original_whole_slot_order']==list(range(5))+ih+ig;key=p,tuple(ih);assert key not in support_seen;support_seen.add(key)
 assert support_seen=={(p,h)for p in range(1,32)for h in combinations(range(5,18),9)}
 # Full transport identities from stored physical maps, using only the separate actual tensor.
 centers={x for x in range(1,256)if rank(T[x][a]for a in U)==4 and all(not dot(T[x][z],x)for z in U)}
 # Idempotent SEM centers are authenticated through literal matrix multiplication below.
 bm=[2,4,8,32,64,128,17,272]
 def mm(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i in range(3)for j in range(3))
 centers={x for x in centers if mm(lin(bm,x),lin(bm,x))==lin(bm,x)};assert len(centers)==28
 seen_centers=set();tc=dc=0
 for tr in d['all28_actual_input_inverse_and_full_original_covector_transports']:
  x=tr['actual_semisimple_center'];assert x in centers and x not in seen_centers;seen_centers.add(x);images=tr['full_input_images'];back=tr['full_inverse_input_images'];dual=tr['full_original_covector_images']
  assert len(images)==len(back)==len(dual)==8 and rank(images)==rank(back)==rank(dual)==8 and lin(images,x)==X and all(lin(back,lin(images,v))==lin(images,lin(back,v))==v for v in range(256))
  assert{lin(images,v)for v in ann([T[x][a]for a in U])}==span(WB)
  for i,j,k in product(range(8),repeat=3):assert dot(T[images[i]][images[j]],images[k])==dot(T[U[i]][U[j]],U[k]);tc+=1
  for c,i in product(range(256),range(8)):assert dot(lin(dual,c),images[i])==dot(c,U[i]);dc+=1
 assert seen_centers==centers and(tc,dc)==(14336,57344)
 assert d['all24_whole_original_G_slot_permutations']==[list(p)for p in permutations(range(4))]
 for perm in permutations(range(3)):
  for a in product(U,repeat=3):assert dot(T[a[0]][a[1]],a[2])==dot(T[a[perm[0]]][a[perm[1]]],a[perm[2]])
 assert d['scoped_H9_full_AH_rank5_excluded']and not d['whole_H9_excluded']and d['selected_own_point_lower_bound']is None and not d['production_admitted']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='SEPARATE_PRECISE_H9_FULL_AH_RANK5_ALL_ORIGINAL_LIFTS_PARITY_OBSTRUCTION_REVIEW_PASS',audit_source_sha256=own,subject_hashes=FROZEN,authenticated_file_pins=len(pins),no_subject_code_negative_helper_or_data_producer_imported=True,separate_matrix_and_high_pivot_physical_subspace_helpers_used=True,all2667_S5_domains_bijectively_compared=True,actual_S5_J_census=dict(census),actual_projected_coefficients_checked=projected_cells,all45_rankone_points_and_all_exact_quotient_classes_checked=True,provided_rank_lower_exceeds4_domains=bad,all66_full_original_CG_kernel_spaces_independently_enumerated=True,positive_universal_fullN_controls=universal,universal_direct_unreduced_pairings=universal_pairs,retained_domains=25,J4_domains=18,all630_four_product_subsets_checked=True,dependent_subsets=252,unique_full_original_CG_readouts=378,all_original_AG_mod_S_and_middle_N_lifts_retained=True,exact_readout_direct_unreduced_pairings=exact_pairs,all24_original_G_slot_permutation_readouts=permutation_cells,all7_exact_same_original_parity_applications_checked=True,no_H9_premise_in_parity_predecessor=True,all16_free_vector_tensor_outside_identities_checked=True,repeated_powers_retained_without_Boolean_reduction=True,all31_original_P_circuits_and22165_support_maps_checked=True,actual28_input_inverse_and_full_covector_transports_checked=True,trace_coefficients=tc,full_dual_pairings=dc,whole_mode_symmetry_coefficients=3072,full_original_CG_rank_not_assumed_before_derived_provided_lower=True,zero_and_repeated_projected_products_retained_before_rank4_derived=True,full_AH_rank5_H9_leaf_only=True,whole_H9_excluded=False,no_unrestricted_intrinsic10_or_extension_or_global_claim=True,all_frozen_bytes_preserved=True,no_primary_replay_compiler_or_solver_run=True,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
