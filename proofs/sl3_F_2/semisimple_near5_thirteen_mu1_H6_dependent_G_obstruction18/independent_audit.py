"""Separate actual prefix, hidden-lift multiset and full-N review."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
import hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='4d90b5b2e3c21064764fe31da34a3f504e2d1a1fb6d0e29fc9b0db50ee657fea'
DATA='58fda447d758299352aa52caff8dded4596ae7b1002a705f6ef2119f60ab0d0a'
SPEC='a527d3d4c0856cd55a20e132e99100d932b7e58fc084443989c58c4def202b55'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();pins={};own={n:sha(H/n)for n in ['independent_audit.py','independent_profile_cover.cpp']}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 hp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18/independent_geometry.py';pin(hp,'202c12aaaf38c5a5fef6184dc190785d452b943d577b321225d1872cd354da90')
 pin('proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py','c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 F=load('dependentG_separate_geometry',ROOT/hp);G=F.G;T=F.T;par=G.parity
 d=json.loads((H/'data.json').read_text());assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('dependentG_separate_graph',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 assert d['original_provided_product_dependence_explicit']and d['no_independent_G_negative_premise']and not d['whole_H6_excluded']
 def key(bs):return tuple(sorted(G.span(bs)))
 wb=[1,4,64,128];N=G.span(G.N);r1={sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16)}
 assert len(r1)==105 and r1==set(d['all105_nonzero_actual_rankone_matrices'])
 records={key(r['S']):r for r in d['all11811_actual_S4_domains']};domains={r['context']:r for r in d['all360_complete_provided_F6_domains']};byS=defaultdict(list)
 for i,r in domains.items():byS[key(r['S'])].append(i)
 seen=set();prefix=Counter();spectrum=Counter();literal=positives=properextensions=kernelcount=0;own_domains={}
 for S in F.planes4():
  sk=key(S);assert sk not in seen;seen.add(sk);r=records[sk];oldab=r['physical_AnnS_mod_x_basis'];assert G.span(oldab+[64])==G.ann(S)
  oldcols=F.columns(oldab,wb);assert oldcols==r['all8_actual_full_third_slice_matrices'];literal+=96;j=G.rank(oldcols);ni=G.rank(G.span(S)&N)
  assert j==r['actual_J_dimension']and G.span(oldcols)==G.span(r['actual_J_basis']);spectrum[str((ni,j))]+=1
  if j==7:assert r['dependent_case_leaf']=='actual_J_dimension_exceeds6';prefix['J7_exceeds_d6']+=1;continue
  inside=r1&G.span(oldcols);assert inside==set(r['complete_rankone_points_inside_J'])
  allowed=[]
  if j==6:
   if G.rank(inside)<6:
    f,v=r['positive_J_not_generated'];assert v in G.span(oldcols)and par(f,v)and all(not par(f,z)for z in inside);positives+=len(inside)+1;prefix['J6_requires_d7']+=1;continue
   allowed=[inside];prefix['J6_generated']+=1
  else:
   assert j in [3,4,5]and G.rank(inside)<j;f,v=r['positive_J_not_generated'];assert v in G.span(oldcols)and par(f,v)and all(not par(f,z)for z in inside);positives+=len(inside)+1
   groups=defaultdict(set);basis=G.basis(oldcols)
   for p in r1:
    q=G.remainder(p,basis)
    if q:groups[q].add(p)
   expected={key(oldcols+[q]):inside|ps for q,ps in groups.items()};actual={}
   for er in r['all_occupied_one_dimensional_extensions']:
    q=er['nonzero_quotient_direction'];space=key(oldcols+[q]);ps=inside|set(er['all_rankone_points_in_coset']);assert space in expected and ps==expected[space]and space not in actual;actual[space]=ps
    rank=G.rank(ps);assert rank==er['rankone_span_dimension']
    if rank==j+1:assert j==5 and 'generated_E6_index'in er;allowed.append(ps)
    else:
     assert rank<j+1;f,v=er['positive_proper_extension_span'];assert v in G.span(oldcols+[q])and par(f,v)and all(not par(f,z)for z in ps);positives+=len(ps)+1;properextensions+=1
   assert actual==expected and r['all_nonzero_quotient_directions']==(1<<(12-j))-1 and r['empty_quotient_directions']==(1<<(12-j))-1-len(groups)
   if j==5:prefix['J5_with_E6'if allowed else'J5_requires_d7']+=1
   else:
    assert not allowed and r['provided_pair_span_lower']==j+2 and r['full_CG_dimension_upper']==5;prefix['low_J_R3_negative']+=1
    Q=G.basis([T[a][w]for a in oldab for w in wb]);K=G.ann(Q);assert G.span(Q)==G.span(r['full_actual_Q_basis'])and K==G.span(r['full_Q_annihilator_basis'])
    allR={key([64,a,b])for a,b in combinations(K-{0,64},2)if G.rank([64,a,b])==3};stored={}
    for idx in r['all_physical_R3_case_indices']:
     rr=d['all238_positive_physical_R3_kernel_cases'][idx];rb=rr['physical_R3_basis'];kk=key(rb);assert kk in allR and kk not in stored and rr['actual_S4_index']==r['actual_S4_index'];stored[kk]=idx
     labels=[(a,q)for a in G.UNITS for q in rb];rows=[sum(par(T[a][w],q)<<i for i,w in enumerate(wb))for a,q in labels]
     assert rows==rr['all_actual_joint_middle_rows']and G.rank(rows)>=3
     z=rr['positive_three_minor'];ids=z['row_indices'];cs=z['middle_column_indices'];values=[rows[i]for i in ids]
     assert values==z['full_actual_middle_rows']and [list(labels[i])for i in ids]==z['physical_first_third_labels']and G.rank([sum((v>>c&1)<<i for i,c in enumerate(cs))for v in values])==3;kernelcount+=1
    assert set(stored)==allR and len(allR)==(7 if j==4 else 35)
  if not allowed:continue
  assert {key(ps)for ps in allowed}=={key(domains[i]['complete_rankone_points'])for i in byS[sk]}
  ab=F.descending(G.ann(S),[64])[1:];cols=F.columns(ab,G.W);rank,solve,relations=G.codec([64]+oldab);assert rank==4 and not relations;abcode=[solve(a)>>1 for a in ab]
  def tx(v):return sum(F.reverse4(G.linear([v>>(4*i)&15 for i in range(3)],c))<<(4*k)for k,c in enumerate(abcode))
  assert [tx(v)for v in oldcols]==cols
  full=F.descending(range(256),[64]+ab);inverse={sum(par(a,u)<<i for i,u in enumerate(full)):a for a in range(256)}
  for idx in byS[sk]:
   rec=domains[idx];ps=rec['complete_rankone_points'];pts=sorted({tx(p)for p in ps},reverse=True);assert G.rank(pts)==6
   assert rec['NI']==ni and rec['actual_J_dimension']==j and set(ps)==r1&G.span(ps)and G.span(oldcols)<=G.span(ps)
   rr,ssolve,rel=G.codec(rec['rankone_coordinate_basis']);assert rr==6 and not rel
   assert rec['codes']==[ssolve(p)for p in ps]and rec['all8_actual_slice_readout_words']==[ssolve(v)for v in oldcols]
   oldcc=[sum(par(w,e)<<k for k,w in enumerate(rec['all8_actual_slice_readout_words']))for e in range(64)];assert oldcc==rec['all64_full_C_readouts']
   for p,a,b in zip(ps,rec['full_first_lifts'],rec['middle_W_columns']):
    alpha,m=F.factor(p);assert m==b and sum(par(a,u)<<i for i,u in enumerate(oldab))==alpha and not par(a,64)
   SB=rec['S'];dual=[max(u for u in range(256)if sum(par(s,u)<<k for k,s in enumerate(SB))==1<<i)for i in range(4)]
   selected=F.descending(pts);rank,ownsolve,rels=G.codec(selected);assert rank==6 and not rels
   code=[ownsolve(p)for p in pts];words=[ownsolve(v)for v in cols];third=[sum(par(w,e)<<k for k,w in enumerate(words))for e in range(64)]
   aa=[inverse[F.factor(p)[0]<<1]for p in pts];bb=[F.factor(p)[1]for p in pts];ev=[sum(par(a,u)<<k for k,u in enumerate(dual))for a in aa]
   assert G.span(third)==G.span(oldcc)and all(not(c&64)for c in third)
   for a,b in product(range(8),repeat=2):assert inverse[(a^b)<<1]==inverse[a<<1]^inverse[b<<1]
   targets=[sum(T[u][v]<<(16*i+8*k)for i,u in enumerate(dual)for k,v in enumerate(E))for E in [[64,128],[64,129],[64,132]]]
   own_domains[idx]=(SB,pts,code,aa,bb,ev,third,targets)
 assert len(seen)==11811 and dict(spectrum)==d['complete_actual_S4_spectrum']and dict(prefix)==d['complete_provided_pair_span_prefix']and kernelcount==238 and len(own_domains)==360
 # Three actual Cartans are independently identified among every physical E.
 W=G.span(G.W);planes={key([a,b])for a,b in combinations(W-{0},2)if G.rank([a,b])==2};assert planes=={tuple(p)for p in d['all35_physical_E_planes']}
 pencils=json.loads((H.parent/'pencil_capacity18/data.json').read_text());low={tuple([0]+r['points'])for r in pencils['pencils']if r['rank']<=7 and tuple([0]+r['points'])in planes}
 carts=d['all3_actual_Cartan_data'];assert {key(r['physical_E_basis'])for r in carts}==low and len(low)==3
 payload=['360'];tightimagechecks=0
 for r in carts:
  E=r['physical_E_basis'];points=r['point_order'];assert points==[E[0],E[1],E[0]^E[1]]and E[0]==64
  coords=[sum(par(v,w)<<j for j,w in enumerate(G.W))for v in points];payload.append(' '.join(map(str,coords)))
  for p in r['all3_actual_tight_matrix_images']:
   v=p['actual_point'];image=G.span(T[v]);assert v in points and len(image)==16 and [T[v][1<<i]for i in range(8)]==p['full_actual_matrix_rows']and sorted(image)==p['full_image_points']
   assert all(not par(c,e)for c in image for e in E);payload.append(' '.join(str(int(c in image))for c in range(256)));tightimagechecks+=1
 for idx in range(360):
  SB,pts,code,aa,bb,ev,third,targets=own_domains[idx];payload.append(f'{idx} {len(pts)}');payload.append(' '.join(map(str,SB)));payload.append(' '.join(map(str,targets)))
  payload.extend(' '.join(map(str,v))for v in zip(code,aa,bb,ev));payload.append(' '.join(map(str,third)))
 with tempfile.TemporaryDirectory(prefix='independent_H6_dependent_')as td:
  exe=Path(td)/'cover';cp=subprocess.run(['g++','-O3','-std=c++17',str(H/'independent_profile_cover.cpp'),'-o',str(exe)],capture_output=True,text=True);assert cp.returncode==0,cp.stderr
  cp=subprocess.run([str(exe)],input='\n'.join(payload)+'\n',capture_output=True,text=True,timeout=600);assert cp.returncode==0,cp.stderr
 output=[json.loads(v)for v in cp.stdout.splitlines()];assert len(output)==361;totals=output[-1]
 for k,v in d['complete_multiset_and_parameter_census'].items():assert totals[k]==v,(k,totals[k],v)
 streams={r['context']:r for r in d['all360_complete_original_multiset_parameter_streams']};controls=Counter();control_rec=defaultdict(list);Ntarget=G.target(T);finalpairs=0
 def signature(S,triples,e):return(e,tuple(sorted((G.remainder(a,G.basis(S)),b,c)for a,b,c in triples)))
 for r in d['all828_original_controls_and_positive_fullN_functionals']:
  idx=r['context'];rec=domains[idx];choices=r['provided_point_indices'];aa=r['all7_full_first_lifts'];cc=r['all7_full_original_C_covectors'];bb=[F.reverse4(rec['middle_W_columns'][j-1]if j else r['zero_middle_W'])for j in choices]
  assert [rec['full_first_lifts'][j-1]if j else 0 for j in choices]==aa and r['lambda']&64==0
  code=[rec['codes'][j-1]if j else 0 for j in choices];rank,solve,rels=G.codec(code);assert rank==6 and len(rels)==1 and rels[0]==r['relation_word']
  for k in range(8):assert G.linear(code,sum((c>>k&1)<<i for i,c in enumerate(cc)))==rec['all8_actual_slice_readout_words'][k]
  sig=(idx,signature(rec['S'],zip(aa,bb,cc),r['Cartan']));control_rec[sig].append(r)
 for record in output[:-1]:
  idx=record['context'];old=streams[idx];SB,pts,code,aa,bb,ev,third,targets=own_domains[idx]
  for key0 in ['all_seven_multisets','rank6_profiles','tight_compatible_lambdas']:assert record[key0]==old[key0]
  assert record['survivors']==old['exact_middle_E_linear_survivors']
  fixed,L=F.broad(SB)
  for z in record['controls']:
   first=[aa[j-1]if j else 0 for j in z['points']];sig=(idx,signature(SB,zip(first,z['middle'],z['full_C']),z['Cartan']));assert sig in control_rec and controls[sig]<len(control_rec[sig])
   original=control_rec[sig][controls[sig]];controls[sig]+=1
   f=G.repack(original['positive_full_middle_N_functional']);generators=list(fixed)
   for a,c in zip(first,z['full_C']):generators.extend(G.ac(a,c))
   assert par(f,Ntarget)and all(not par(f,v)for v in generators);finalpairs+=len(generators)+1
 assert controls==Counter({k:len(v)for k,v in control_rec.items()})and sum(controls.values())==828 and len(controls)==720
 trace=dual=0
 for r in d['all28_actual_full_input_covector_transports']:
  a=r['full_original_input_images'];back=r['full_original_input_inverse_images'];dc=r['full_original_covector_forward_images'];x=r['actual_SEM_point']
  assert G.linear(a,x)==64 and all(G.linear(back,G.linear(a,v))==v for v in range(256))and G.rank(T[x])==4
  for i,j,k in product(range(8),repeat=3):assert par(T[a[i]][a[j]],a[k])==par(T[1<<i][1<<j],1<<k);trace+=1
  for c in range(256):
   for j in range(8):assert par(G.linear(dc,c),a[j])==par(c,1<<j);dual+=1
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 for n,h in own.items():assert sha(H/n)==h,n
 out=dict(status='SEPARATE_COMPLETE_H6_DEPENDENT_ORIGINAL_G_FULL_HIDDEN_LIFT_REVIEW_PASS',audit_source_sha256=own['independent_audit.py'],independent_source_hashes=own,subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),all11811_actual_S4_domains_and_complete_prefix_rebuilt=dict(prefix),actual_coefficient_cells=literal,positive_prefix_extension_certificates=properextensions,positive_prefix_functional_pairings=positives,
  all238_physical_R3_common_kernel_middle_minors_checked=True,all360_complete_provided_F6_domains_matched=True,all_full_64_readout_families_and_linear_sections_checked=True,actual_tight_full_matrix_images=tightimagechecks,
  changed_point_order_low_pivot_reverse_slot_particular_solution_complete_cover=totals,all828_controls_matched_by_full_physical_factor_multisets_with_multiplicity=True,distinct_physical_factor_multisets=len(controls),physical_factor_multiset_multiplicity_census=dict(Counter(controls.values())),all828_positive_fullN_masks_checked_on_own_generators=True,positive_fullN_direct_pairings=finalpairs,
  zero_projected_products_all15_original_middle_variants_retained=True,repeated_products_and_one_shared_full_lambda_in_Ann_x_retained=True,first_S_tight_domain_affine_hull_only_relaxes=True,
  all_full_first_S_middle_N_and_missing_P_outside_lifts_retained=True,no_independent_G_negative_premise=True,explicit_original_G_dependence_hypothesis=True,actual_center_transports=28,trace_coefficients=trace,full_dual_covector_pairings=dual,
  prior_reviewer_shared_H_conceptual_contribution_disclosed=True,no_subject_helper_verifier_solver_or_Lean_compiler_run=True,only_independent_finite_CPP_compiled=True,all_frozen_bytes_preserved=True,
  formal_pending=True,production_admitted=False,whole_H6_excluded_by_this_packet=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
