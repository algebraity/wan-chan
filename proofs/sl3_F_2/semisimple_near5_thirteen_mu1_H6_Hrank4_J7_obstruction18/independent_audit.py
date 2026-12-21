"""Separate complete H6/AH4/J7 original-factor positive-certificate review."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='c448997e751c85685dd048b0af40b777a00ee8197a340d968390103aa6c60e83'
DATA='64eee880491d3ff2dde4028d69b96bc53b4827ddbd6482b928e3f9454d9ecb24'
SPEC='8ab3d1a665c304288a922a6cb21438ce078ef1663b254a92d299f59f83d64919'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def words(v):return ' '.join(str(v>>(64*i)&((1<<64)-1))for i in range(4))
def main():
 start=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 helper='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(helper,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 own={n:sha(H/n)for n in ['independent_audit.py','independent_geometry.py','independent_basis_cover.cpp']}
 F=load('H6_separate_new_geometry',H/'independent_geometry.py');G=F.G;T=F.T
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('H6_separate_full_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 assert d['mathematical_predecessors']==['semisimple_near5_thirteen_nonzero_relation_refinements18']
 assert d['frame_package_used_only_for_actual_transports']and d['no_H4_or_H5_negative_premise_used']
 # A separate coefficientwise proof for one original outside basis column.
 # The two U coordinates are independent relaxed bits, so all actual512
 # tensor coordinates and all full missing-A choices are included.
 scalar_cases=0
 for p in range(16):
  for j in range(4):
   flag=p>>j&1
   for a,c,ui,uk,free in product(range(2),repeat=5):
    dj=free if flag else ui;aj=a^ui^dj if flag else free
    left=(aj&(uk^(flag&c)))^(flag&a&c)
    right=(a&uk)^(ui&c)^(ui&uk)^(dj&(c^uk))^((1^flag)&(aj^a)&uk)
    assert left==right;scalar_cases+=1
 for q in range(1,32):
  chosen=max(i for i in range(5)if q>>i&1);perm=[i for i in range(5)if i!=chosen]+[chosen]
  p=sum((q>>perm[j]&1)<<j for j in range(4));assert 0<=p<16 and q>>perm[4]&1
 assert scalar_cases==2048
 def key(bs):return tuple(sorted(G.span(bs)))
 W=G.span(G.W);N=G.span(G.N);wb=[1,4,64,128]
 assert G.rank([T[64][v]for v in G.N])==4 and G.span(T[64])==N
 records={key(r['full_original_AH_S_basis']):r for r in d['all11811_actual_S4_domains']}
 generated={r['generated_J7_index']:r for r in d['all639_rankone_generated_J7_domains']}
 byS={key(r['full_original_AH_S_basis']):r for r in generated.values()}
 streams={r['context']:r for r in d['all581_complete_original_seven_subset_streams']}
 uniform=set(d['all58_uniform_original_basis_negatives']);assert len(generated)==639 and len(uniform)==58 and len(streams)==581
 assert uniform|set(streams)==set(generated)and not uniform&set(streams)
 r1={sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16)}
 assert len(r1)==105 and set(d['all105_actual_nonzero_rankone_matrices'])==r1
 target=G.target(T);seen=set();spectrum=Counter();proper=0;literal=0;R1tests=0;positive_pairs=0
 payload=[];own_domains={};all_uniform_pairs=0;readout_values=0
 for S in F.planes4():
  k=key(S);assert k not in seen;seen.add(k);r=records[k]
  ni=G.rank(set(k)&N);assert ni==r['N_intersection_dimension']
  oldab=r['physical_AnnS_mod_x_basis'];assert len(oldab)==G.rank(oldab)==3 and G.span([64]+oldab)==G.ann(S)
  oldcols=F.columns(oldab,wb);assert oldcols==r['all8_actual_full_third_slice_matrices'];literal+=96
  jr=G.rank(oldcols);assert jr==r['actual_J_dimension']and G.span(oldcols)==G.span(r['actual_J_basis'])
  spectrum[str((ni,jr))]+=1
  ab=F.descending(G.ann(S),[64])[1:];cols=F.columns(ab,G.W);assert G.rank(cols)==jr
  if jr!=7:
   assert k not in byS;continue
  oldinside=r1&G.span(oldcols);inside=sorted(r1&G.span(cols),reverse=True);R1tests+=210
  if G.rank(inside)<7:
   assert G.rank(oldinside)<7 and set(r['complete_rankone_points_inside_J'])==oldinside
   f,v=r['positive_actual_J_not_rankone_generated'];assert v in G.span(oldcols)and G.parity(f,v)
   assert all(not G.parity(f,p)for p in oldinside);positive_pairs+=len(oldinside)+1;proper+=1;continue
  assert G.rank(oldinside)==7 and k in byS
  rec=byS[k];idx=rec['generated_J7_index'];points=rec['complete_rankone_points'];pd=rec['original_basis_domain']
  assert idx==r['generated_J7_index']and set(points)==oldinside
  rank,solve,rels=G.codec(pd['rankone_coordinate_basis']);assert rank==7 and not rels
  assert [solve(p)for p in points]==pd['rankone_point_codes']
  oldwords=[solve(v)for v in oldcols];assert oldwords==pd['all8_original_third_readout_words']
  assert [sum(G.parity(w,e)<<i for i,w in enumerate(oldwords))for e in range(128)]==pd['all128_full_original_C_readouts'];readout_values+=128
  primary_signature={}
  for j,p in enumerate(points):
   aa=pd['one_full_first_lift_per_rankone_point'][j];alpha,b=F.factor(p)
   assert not G.parity(aa,64)and sum(G.parity(aa,u)<<i for i,u in enumerate(oldab))==alpha
   sig=F.signature(S,aa,F.reverse4(b));assert sig not in primary_signature;primary_signature[sig]=j
  codes,first,third=F.readout(S,ab,inside)
  labels=[primary_signature[F.signature(S,a,F.factor(p)[1])]for a,p in zip(first,inside)]
  assert set(labels)==set(range(len(points)))
  fixed,L=F.broad(S);assert len(fixed)==rec['full_fixed_generator_count']
  own_domains[idx]=(S,ab,inside,codes,first,third,labels)
  if idx in uniform:
   f=G.repack(rec['uniform_positive_full_middle_N_functional']);assert G.parity(f,target)
   assert all(not G.parity(f,v)for v in fixed);positive_pairs+=len(fixed)+1
   paircount=0
   for ell in range(1,128):
    if G.rank([z for z in codes if not G.parity(z,ell)])!=6:continue
    for a,z in zip(first,codes):
     if not G.parity(z,ell):continue
     assert all(not G.parity(f,v)for v in G.ac(a,third[ell]));paircount+=1;positive_pairs+=4
   assert paircount==rec['all_possible_original_basis_first_third_pairs'];all_uniform_pairs+=paircount
  else:
   stream=streams[idx];masks=[G.repack(sum(v<<(64*i)for i,v in enumerate(row)))for row in stream['positive_full_N_cached_functionals_words64']]
   payload.append(f'{idx} {len(inside)} {len(fixed)} {len(masks)}');payload.append(words(target))
   payload.extend(words(v)for v in fixed);payload.extend(words(f)for f in masks)
   payload.extend(f'{z} {a} {label}'for z,a,label in zip(codes,first,labels));payload.append(' '.join(map(str,third)))
 assert len(seen)==len(records)==11811 and set(records)==seen and dict(spectrum)==d['complete_actual_S4_spectrum']
 assert literal==1133856 and proper==9351 and len(own_domains)==639
 assert {r['actual_S4_index']for r in records.values()if r['actual_J_dimension']!=7}==set(d['all1821_other_J_dimension_S4_domains_separate'])
 with tempfile.TemporaryDirectory(prefix='independent_H6_G7_')as td:
  exe=Path(td)/'audit';cp=subprocess.run(['g++','-O3','-std=c++17',str(H/'independent_basis_cover.cpp'),'-o',str(exe)],capture_output=True,text=True);assert cp.returncode==0,cp.stderr
  cp=subprocess.run([str(exe)],input='581\n'+'\n'.join(payload)+'\n',capture_output=True,text=True,timeout=600);assert cp.returncode==0,cp.stderr
 cpp=[json.loads(line)for line in cp.stdout.splitlines()];assert len(cpp)==582
 controls=set()
 for result in cpp[:-1]:
  old=streams[result['context']]
  for field in ['all_seven_subsets','dependent','positive_fullN_bases','relaxation_survivors']:assert result[field]==old[field]
  assert sorted(result['surviving_primary_point_index_sets'])==sorted(old['all_surviving_original_bases'])
  for choice in result['surviving_primary_point_index_sets']:controls.add((result['context'],tuple(choice)))
 assert len(controls)==1404 and len({c for c,k in controls})==42
 totals=cpp[-1]
 assert totals['all_seven_subsets']==4804464 and totals['dependent']==3892989 and totals['positive_fullN_bases']==910071 and totals['relaxation_survivors']==1404
 # The second check uses independent physical dual solutions, rather than
 # the primary's chosen extension of the S covector basis.
 middle_planes={tuple(sorted(G.span([a,b])))for a,b in combinations(range(1,16),2)if G.rank([a,b])==2};assert len(middle_planes)==35
 raw_rows={u:sum(T[u][w]<<(8*j)for j,w in enumerate(wb))for u in range(256)}
 seen_controls=set();plane_count=plane_pairings=nonS_tests=0
 for r in d['all1404_surviving_original_bases_and_49140_middle_plane_negatives']:
  idx=r['generated_J7_index'];choice=tuple(r['original_G_basis_indices']);assert(idx,choice)in controls and(idx,choice)not in seen_controls;seen_controls.add((idx,choice))
  S,ab,points,codes,first,third,labels=own_domains[idx];rec=generated[idx];oldS=rec['full_original_AH_S_basis']
  own_choice=[labels.index(j)for j in choice];cc=F.basis_third(codes,third,own_choice)
  assert cc==r['all7_full_original_third_columns']
  aa=r['all7_full_first_lifts'];bb=r['all7_restricted_middle_columns'];assert len(aa)==len(bb)==7
  for a,b,ownj in zip(aa,bb,own_choice):
   assert F.signature(S,a,F.reverse4(b))==F.signature(S,first[ownj],F.factor(points[ownj])[1])and not G.parity(a,64)
  products=[sum(c<<(8*j)for j in range(4)if b>>j&1)for b,c in zip(bb,cc)]
  def residual(u):return raw_rows[u]^G.linear(products,sum(G.parity(a,u)<<i for i,a in enumerate(aa)))
  for u in G.ann(S):assert residual(u)==0;nonS_tests+=1
  assert r['all4_actual_nonS_residual_rows']==[0]*4
  dual=[max(u for u in range(256)if sum(G.parity(a,u)<<j for j,a in enumerate(oldS))==1<<i)for i in range(4)]
  rows=[residual(u)for u in dual];assert rows==r['all4_actual_residual_S_rows']
  planes=set()
  for w in r['all35_same_original_H_middle_plane_obstructions']:
   E=w['full_middle_plane_basis'];k=tuple(w['all4_middle_plane_points']);assert G.rank(E)==2 and tuple(sorted(G.span(E)))==k and k not in planes;planes.add(k)
   f=w['positive_functional'];ri=w['actual_residual_S_row'];v=w['actual_residual'];assert 0<=ri<4 and rows[ri]==v and G.parity(f,v)
   generators=products+[sum((1<<c)<<(8*j)for j in range(4)if e>>j&1)for e in E for c in range(8)]
   assert all(not G.parity(f,z)for z in generators);plane_pairings+=len(generators)+1;plane_count+=1
  assert planes==middle_planes
 assert seen_controls==controls and plane_count==49140
 maps=d['all28_actual_full_input_and_dual_covector_transports'];assert len(maps)==28
 trace_checks=dual_checks=0;centers=set()
 for r in maps:
  x=r['actual_SEM_point'];a=r['full_original_input_images'];back=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images'];centers.add(x)
  assert G.linear(a,x)==64 and G.rank(T[x])==4 and all(G.linear(back,G.linear(a,v))==v for v in range(256))
  assert {G.linear(a,v)for v in range(256)if not T[x][v]}==W
  for i,j,k in product(range(8),repeat=3):assert G.parity(T[a[i]][a[j]],a[k])==G.parity(T[1<<i][1<<j],1<<k);trace_checks+=1
  for v in range(256):
   for j in range(8):assert G.parity(G.linear(dual,v),a[j])==G.parity(v,1<<j);dual_checks+=1
 assert len(centers)==28
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 for n,h in own.items():assert sha(H/n)==h,n
 out=dict(status='SEPARATE_COMPLETE_PRECISE_MU1_H6_FULL_AH4_J7_ORIGINAL_FACTOR_REVIEW_PASS',audit_source_sha256=own['independent_audit.py'],independent_source_hashes=own,
  subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  separate_explicit_matrix_trace_high_pivot_S4_descending_physical_bases=True,
  all11811_original_S4_domains_rebuilt=True,literal_actual_restriction_coefficients=literal,actual_S4_spectrum=dict(spectrum),
  actual_J7_domains=9990,proper_rankone_span_negatives=proper,complete_rankone_membership_tests_both_coordinates=R1tests,
  all639_generated_J7_physical_domains_and_full_readouts_checked=True,full_original_C_readouts_checked=readout_values,
  all58_uniform_basis_negatives_and_all_possible_dual_pairs_checked=True,uniform_possible_original_pairs=all_uniform_pairs,
  complete_low_pivot_changed_coordinate_basis_cover=totals,
  all1404_original_surviving_basis_sets_matched=True,all49140_same_H_middle_plane_negatives_checked=plane_count,
  direct_positive_middle_plane_pairings=plane_pairings,all_actual_AnnS_residual_zero_tests=nonS_tests,
  independent_physical_S_dual_solutions_used=True,all31_original_P_words_and16_canonical_patterns_checked=True,
  general_outside_identity_relaxed_scalar_coefficient_cases=scalar_cases,
  direct_geometry_and_uniform_positive_pairings=positive_pairs,actual_center_transports=28,
  trace_transport_cells=trace_checks,full_dual_covector_checks=dual_checks,
  all_full_middle_N_lifts_first_S_shifts_and_missing_slot_V_N_L_freedoms_retained=True,
  same_original_H_middle_plane_not_reselected_per_row=True,no_H4_or_H5_negative_premise=True,
  no_subject_helper_verifier_solver_or_Lean_compiler_run=True,only_independent_finite_CPP_compiled=True,
  shared_H_capacity_idea_prior_reviewer_contribution_disclosed=True,all_frozen_bytes_preserved=True,
  formal_pending=True,production_admitted=False,whole_H6_or_mu1_excluded=False,
  other1821_lower_J_domains_separate=True,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
