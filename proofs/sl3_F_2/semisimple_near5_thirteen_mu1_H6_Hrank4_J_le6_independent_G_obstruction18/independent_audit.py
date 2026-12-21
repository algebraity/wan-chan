"""Separate complete lower-J review; original provided-G7 independence is explicit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='10c46301d1ab4d30c883f987f59ed3d3f05b4bc8567d4a8070b2ec677070c145'
DATA='c20750fffbc82fef9d8a68bbe2bbf420fb212a8490cb2ce5665bc9db88d22351'
SPEC='34b1ec968f67dfbddb247ce35e6981db02a708c093902ef358837bd44958998b'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def words(v):return ' '.join(str(v>>(64*i)&((1<<64)-1))for i in range(4))
def main():
 start=time.monotonic();pins={};own={n:sha(H/n)for n in ['independent_audit.py','independent_basis_cover.cpp']}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 helper='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18/independent_geometry.py'
 pin(helper,'202c12aaaf38c5a5fef6184dc190785d452b943d577b321225d1872cd354da90')
 pin('proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py','c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 F=load('lowerJ_separate_geometry',ROOT/helper);G=F.G;T=F.T;par=G.parity
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('lowerJ_separate_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 assert d['mathematical_predecessors']==['semisimple_near5_thirteen_nonzero_relation_refinements18']and d['rank7_package_used_only_for_generic_geometry_and_full_outside_identity']and not d['rank7_or_H5_negative_premise_used']
 assert d['explicit_original_G7_independence_hypothesis']and not d['dependent_original_G_cases_excluded']and not d['whole_H6_excluded']
 scalar=0
 for p in range(16):
  for j in range(4):
   t=p>>j&1
   for a,c,ui,uk,free in product(range(2),repeat=5):
    dj=free if t else ui;aj=a^ui^dj if t else free
    assert ((aj&(uk^(t&c)))^(t&a&c))==((a&uk)^(ui&c)^(ui&uk)^(dj&(c^uk))^((1^t)&(aj^a)&uk));scalar+=1
 def key(bs):return tuple(sorted(G.span(bs)))
 N=G.span(G.N);wb=[1,4,64,128];records={key(r['full_original_AH_S_basis']):r for r in d['all11811_actual_S4_domains']}
 provided={r['generated_E7_index']:r for r in d['all6021_original_provided_E7_domains']};uniform=set(d['all5739_uniform_all_basis_fullN_negatives'])
 streams={r['context']:r for r in d['all282_complete_original_seven_subset_streams']};assert len(provided)==6021 and len(uniform)==5739 and len(streams)==282 and uniform|set(streams)==set(provided)and not uniform&set(streams)
 byS={}
 for idx,r in provided.items():byS.setdefault(key(r['full_original_AH_S_basis']),[]).append(idx)
 r1={sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16)};assert len(r1)==105 and set(d['all105_actual_nonzero_rankone_matrices'])==r1
 target=G.target(T);seen=set();spectrum=Counter();common=middle2=hasE=literal=positive_pairs=uniform_pairs=0
 occupied=proper_lines=generated_count=empty=all_quotient=readouts=0;own_domains={};payload=[];rank7indices=set()
 for S in F.planes4():
  sk=key(S);assert sk not in seen;seen.add(sk);r=records[sk];ni=G.rank(G.span(S)&N);oldab=r['physical_AnnS_mod_x_basis']
  assert len(oldab)==G.rank(oldab)==3 and G.span([64]+oldab)==G.ann(S)
  oldcols=F.columns(oldab,wb);assert oldcols==r['all8_actual_full_third_slice_matrices'];literal+=96
  jr=G.rank(oldcols);assert jr==r['actual_J_dimension']and G.span(oldcols)==G.span(r['actual_J_basis']);spectrum[str((ni,jr))]+=1
  if jr==7:assert r['outside_lower_J_scope'];rank7indices.add(r['actual_S4_index']);continue
  ab=F.descending(G.ann(S),[64])[1:];cols=F.columns(ab,G.W);assert G.rank(cols)==jr
  Q=G.basis([T[a][w]for a in ab for w in G.W]);K=G.ann(Q);assert G.rank(Q)==jr and G.span(r['full_actual_third_covector_Q_basis'])==G.span(Q)
  kb=r['full_Q_annihilator_K_basis'];assert G.span(kb)==K and kb[0]==64
  labels=[(a,q)for a in G.UNITS for q in kb];mrows=[sum(par(T[a][w],q)<<j for j,w in enumerate(wb))for a,q in labels]
  assert mrows==r['all_actual_common_K_middle_rows']and G.rank(mrows)==r['actual_common_K_middle_rank']
  ownmr=[sum(par(T[a][w],q)<<j for j,w in enumerate(G.W))for a in G.UNITS for q in F.descending(K,[64])];mr=G.rank(ownmr);assert mr==G.rank(mrows)
  if mr>=3:
   z=r['positive_common_K_three_minor'];ids=z['row_indices'];cs=z['three_middle_column_indices'];rr=[mrows[i]for i in ids]
   assert rr==z['full_actual_middle_rows']and [list(labels[i])for i in ids]==z['physical_first_third_labels']
   assert len(rr)==len(cs)==3 and G.rank([sum((v>>c&1)<<i for i,c in enumerate(cs))for v in rr])==3;common+=1;continue
  assert mr==2 and jr==6;middle2+=1
  rank,solve,relations=G.codec([64]+oldab);assert rank==4 and not relations;codesab=[solve(a)>>1 for a in ab]
  def tx(v):return sum(F.reverse4(G.linear([v>>(4*i)&15 for i in range(3)],c))<<(4*j)for j,c in enumerate(codesab))
  assert [tx(v)for v in oldcols]==cols and {tx(v)for v in r1}==r1
  oldinside=set(r['complete_rankone_points_inside_J']);assert oldinside==r1&G.span(oldcols)
  extension_byspace={};extension_by_points={}
  for er in r['all_occupied_quotient_line_extensions']:
   q=er['nonzero_quotient_direction'];ps=oldinside|set(er['all_rankone_points_in_quotient_coset']);space=key(oldcols+[q]);assert space not in extension_byspace
   assert ps==r1&G.span(oldcols+[q])and G.rank(ps)==er['rankone_span_dimension'];occupied+=1
   if G.rank(ps)<7:
    f,v=er['positive_proper_rankone_span'];assert v in G.span(oldcols+[q])and par(f,v)and all(not par(f,z)for z in ps);positive_pairs+=len(ps)+1;proper_lines+=1
   extension_byspace[space]=er;newpoints=tuple(sorted(tx(v)for v in ps));assert newpoints not in extension_by_points;extension_by_points[newpoints]=er
  lowbasis=G.basis(cols);quotient=F.descending(range(1<<12),lowbasis)[6:];assert len(quotient)==6
  own_occupied=set();ownaccepted=[];inside=G.span(cols)
  for word in range(1,64):
   q=G.linear(quotient,word);space=G.span(cols+[q]);pts=sorted(r1&space,reverse=True);all_quotient+=1
   if not any(v not in inside for v in pts):empty+=1;continue
   er=extension_by_points[tuple(sorted(pts))];own_occupied.add(key(oldcols+[er['nonzero_quotient_direction']]))
   if G.rank(pts)!=7:assert 'generated_E7_index'not in er;continue
   idx=er['generated_E7_index'];rec=provided[idx];generated_count+=1;ownaccepted.append(idx)
   assert key(rec['full_original_AH_S_basis'])==sk and set(rec['complete_rankone_points'])==r1&G.span(oldcols+[er['nonzero_quotient_direction']])
   assert {tx(p)for p in rec['complete_rankone_points']}==set(pts)and rec['actual_S4_index']==r['actual_S4_index']
   pd=rec['original_basis_domain'];prank,psolve,prels=G.codec(pd['rankone_coordinate_basis']);assert prank==7 and not prels
   assert [psolve(p)for p in rec['complete_rankone_points']]==pd['rankone_point_codes']
   words0=[psolve(v)for v in oldcols];assert words0==pd['all8_original_third_readout_words']
   cc0=[sum(par(w,e)<<i for i,w in enumerate(words0))for e in range(128)];assert cc0==pd['all128_full_original_C_readouts']and G.span(cc0)==G.span(Q);readouts+=128
   sig={}
   for j,(p,a)in enumerate(zip(rec['complete_rankone_points'],pd['one_full_first_lift_per_rankone_point'])):
    alpha,b=F.factor(p);assert not par(a,64)and sum(par(a,u)<<i for i,u in enumerate(oldab))==alpha
    kk=F.signature(S,a,F.reverse4(b));assert kk not in sig;sig[kk]=j
   codes,aa,cc=F.readout(S,ab,pts);labels0=[sig[F.signature(S,a,F.factor(p)[1])]for a,p in zip(aa,pts)];assert set(labels0)==set(range(len(pts)))
   fixed,L=F.broad(S);assert len(fixed)==rec['full_fixed_generator_count']and G.span(L)==G.span(rec['original_S_N_intersection_basis'])
   own_domains[idx]=(S,pts,codes,aa,cc,labels0)
   if idx in uniform:
    f=G.repack(rec['uniform_positive_full_middle_N_functional']);assert par(f,target)and all(not par(f,v)for v in fixed);positive_pairs+=len(fixed)+1;paircount=0
    for ell in range(1,128):
     if G.rank([z for z in codes if not par(z,ell)])!=6:continue
     for a,z in zip(aa,codes):
      if par(z,ell):assert all(not par(f,v)for v in G.ac(a,cc[ell]));paircount+=1;positive_pairs+=4
    assert paircount==rec['all_possible_original_basis_first_third_pairs'];uniform_pairs+=paircount
   else:
    stream=streams[idx];masks=[G.repack(sum(v<<(64*i)for i,v in enumerate(row)))for row in stream['positive_full_N_cached_functionals_words64']]
    payload.append(f'{idx} {len(pts)} {len(fixed)} {len(masks)}');payload.append(words(target));payload.extend(words(v)for v in fixed);payload.extend(words(f)for f in masks)
    payload.extend(f'{z} {a} {label}'for z,a,label in zip(codes,aa,labels0));payload.append(' '.join(map(str,cc)))
  assert own_occupied==set(extension_byspace)and r['empty_quotient_directions']==63-len(extension_byspace)and r['all63_nonzero_quotient_directions_covered']
  assert set(ownaccepted)==set(r['all_generated_E7_indices'])==set(byS.get(sk,[]));hasE+=bool(ownaccepted)
 assert len(seen)==11811 and dict(spectrum)==d['complete_actual_S4_spectrum']and literal==1133856
 assert rank7indices==set(d['rank7_S4_domains_outside_scope'])and common==873 and middle2==948 and hasE==729 and generated_count==6021
 assert set(own_domains)==set(provided)and d['all63_direction_extension_cover_census']==dict(occupied_lines=occupied,positive_proper_span_lines=proper_lines,generated_E7=generated_count)
 with tempfile.TemporaryDirectory(prefix='independent_H6_lowerJ_')as td:
  exe=Path(td)/'audit';cp=subprocess.run(['g++','-O3','-std=c++17',str(H/'independent_basis_cover.cpp'),'-o',str(exe)],capture_output=True,text=True);assert cp.returncode==0,cp.stderr
  cp=subprocess.run([str(exe)],input='282\n'+'\n'.join(payload)+'\n',capture_output=True,text=True,timeout=600);assert cp.returncode==0,cp.stderr
 cpp=[json.loads(line)for line in cp.stdout.splitlines()];assert len(cpp)==283;controls=set()
 for result in cpp[:-1]:
  old=streams[result['context']]
  for field in ['all_seven_subsets','dependent','positive_fullN_bases','relaxation_survivors']:assert result[field]==old[field]
  assert sorted(result['surviving_primary_point_index_sets'])==sorted(old['all_surviving_original_bases'])
  for c in result['surviving_primary_point_index_sets']:controls.add((result['context'],tuple(c)))
 assert len(controls)==11790 and len({i for i,c in controls})==42;totals=cpp[-1]
 assert [totals[k]for k in ['all_seven_subsets','dependent','positive_fullN_bases','relaxation_survivors']]==[4840974,3743694,1085490,11790]
 middle_planes={key([a,b])for a,b in combinations(range(1,16),2)if G.rank([a,b])==2};assert len(middle_planes)==35
 raw={u:sum(T[u][w]<<(8*j)for j,w in enumerate(wb))for u in range(256)};seencontrols=set();plane_count=plane_pairings=nonS=0
 for r in d['all11790_original_basis_controls_and_412650_same_H_middle_plane_negatives']:
  idx=r['generated_E7_index'];choice=tuple(r['original_G_basis_indices']);assert(idx,choice)in controls and(idx,choice)not in seencontrols;seencontrols.add((idx,choice))
  S,pts,codes,aa,cc,labels=own_domains[idx];rec=provided[idx];oldS=rec['full_original_AH_S_basis'];ownchoice=[labels.index(j)for j in choice];third=F.basis_third(codes,cc,ownchoice)
  assert third==r['all7_full_original_third_columns']and G.span(third)==G.span(rec['original_basis_domain']['all128_full_original_C_readouts'])
  first=r['all7_full_first_lifts'];bb=r['all7_restricted_middle_columns'];assert len(first)==len(bb)==7
  for a,b,j in zip(first,bb,ownchoice):assert not par(a,64)and F.signature(S,a,F.reverse4(b))==F.signature(S,aa[j],F.factor(pts[j])[1])
  products=[sum(c<<(8*j)for j in range(4)if b>>j&1)for b,c in zip(bb,third)]
  def residual(u):return raw[u]^G.linear(products,sum(par(a,u)<<i for i,a in enumerate(first)))
  for u in G.ann(S):assert residual(u)==0;nonS+=1
  assert r['all4_actual_nonS_residual_rows']==[0]*4
  dual0=[max(u for u in range(256)if sum(par(a,u)<<j for j,a in enumerate(oldS))==1<<i)for i in range(4)];rows=[residual(u)for u in dual0];assert rows==r['all4_actual_residual_S_rows']
  seenplanes=set()
  for z in r['all35_same_original_H_middle_plane_obstructions']:
   E=z['full_middle_plane_basis'];ek=tuple(z['all4_middle_plane_points']);assert G.rank(E)==2 and key(E)==ek and ek not in seenplanes;seenplanes.add(ek)
   f=z['positive_functional'];ri=z['actual_residual_S_row'];v=z['actual_residual'];assert rows[ri]==v and par(f,v)
   generators=products+[sum((1<<c)<<(8*j)for j in range(4)if e>>j&1)for e in E for c in range(8)];assert all(not par(f,v)for v in generators);plane_count+=1;plane_pairings+=len(generators)+1
  assert seenplanes==middle_planes
 assert seencontrols==controls and plane_count==412650
 trace=dual=0
 for r in d['all28_actual_full_transports']:
  x=r['actual_SEM_point'];a=r['full_original_input_images'];back=r['full_original_input_inverse_images'];dc=r['full_original_covector_forward_images']
  assert G.linear(a,x)==64 and G.rank(T[x])==4 and all(G.linear(back,G.linear(a,v))==v for v in range(256))
  for i,j,k in product(range(8),repeat=3):assert par(T[a[i]][a[j]],a[k])==par(T[1<<i][1<<j],1<<k);trace+=1
  for c in range(256):
   for j in range(8):assert par(G.linear(dc,c),a[j])==par(c,1<<j);dual+=1
 assert trace==14336 and dual==57344
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 for n,h in own.items():assert sha(H/n)==h,n
 out=dict(status='SEPARATE_COMPLETE_H6_AH4_LOWER_J_EXPLICIT_INDEPENDENT_ORIGINAL_G7_REVIEW_PASS',audit_source_sha256=own['independent_audit.py'],independent_source_hashes=own,
  subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  all11811_high_pivot_actual_S4_domains_rebuilt=True,actual_coefficient_cells=literal,all873_actual_common_kernel_middle_rank3_negatives=True,
  all948_J6_middle_rank2_domains=True,all_nonzero_quotient_directions_explicitly_checked=all_quotient,empty_directions_checked=empty,occupied_quotient_directions=occupied,positive_proper_rankone_span_lines=proper_lines,
  all6021_generated_E7_domains_matched_by_transformed_physical_spaces=True,full_original_C_readouts_checked=readouts,all5739_uniform_negatives_and_possible_dual_pairs=True,uniform_possible_original_pairs=uniform_pairs,
  complete_low_pivot_changed_coordinate_basis_cover=totals,all11790_original_basis_control_sets_matched=True,same_H_middle_plane_obstructions=plane_count,direct_same_H_pairings=plane_pairings,actual_AnnS_zero_residual_tests=nonS,
  all31_original_P_supports_retained=True,relaxed_outside_identity_scalar_cases=scalar,direct_geometry_uniform_functional_pairings=positive_pairs,
  actual_center_transports=28,trace_transport_coefficients=trace,full_dual_covector_checks=dual,
  explicit_original_provided_G7_independence_hypothesis=True,dependent_original_G_cases_excluded=False,rank7_domain_excluded_by_this_packet=False,
  no_rank7_or_H5_negative_premise=True,all_full_first_S_and_middle_N_lifts_and_zero_full_C_readouts_retained=True,
  prior_reviewer_shared_H_capacity_contribution_disclosed=True,no_subject_helper_verifier_solver_or_Lean_compiler_run=True,only_independent_finite_CPP_compiled=True,all_frozen_bytes_preserved=True,
  formal_pending=True,production_admitted=False,whole_H6_or_global_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
