"""Separate actual J5 containing-plane cover and shared original-H audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='f7b0cce82e973b9ae4ca0a3058ade0e827fa63c71b8bddd5aed0ba4b0e773dc5'
DATA='3335ba5d82768027baf20288b928587a0e4d4ba48b5aa5e67c2833cd21c8ba73'
SPEC='75c50ad5257bcd021a4de99d494ca907cd2fbf0b2bacfd50a70b0f773bde656b'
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
 pin(helper,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 G=load('new_explicit_J5_physical_review',ROOT/helper);T=G.actual()
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 d=json.loads((H/'data.json').read_text())
 assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 inherited,adj=load('J5_full_separate_provenance',ROOT/gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 assert not d['mathematical_negative_predecessor_packages']
 domains=d['all11811_actual_original_S3_domains'];byS={tuple(sorted(G.span(r['full_S_basis']))):r for r in domains};assert len(domains)==len(byS)==11811
 negative={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in d['all56_actual_rank8_and_common_kernel_obstructions']}
 controls={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in d['all6_actual_rank7_positive_controls']}
 assert len(negative)==56 and len(controls)==6 and not set(negative)&set(controls)
 r1=[G.pair(a,b)for a in range(1,16)for b in range(1,16)];assert sorted(r1)==sorted(d['all225_rankone_matrices'])
 N=G.span(G.N);W=G.span(G.W);seen=set();spectrum=Counter();line_census=[Counter(),Counter()];plane_census=[Counter(),Counter()]
 total_funcs=pairings=cardinality=expressions=jointchecks=individuals=0;physical_digest=hashlib.sha256();coefficients=0
 for S in G.planes3():
  key=tuple(sorted(G.span(S)));assert key not in seen;seen.add(key);domain=byS[key]
  ab=G.physical(G.ann(S),[64])[1:]
  cols=[sum(G.parity(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(G.W))for k in range(8)]
  J=G.basis(cols);j=len(J);ni=G.rank(set(key)&N);spectrum['J'+str(j)]+=1;coefficients+=128
  assert domain['actual_third_slice_image_rank']==j and domain['S_N_intersection_dimension']==ni
  if j!=5:continue
  assert ni in (2,3) and (key in negative)==(ni==2)
  r=(negative if ni==2 else controls)[key];branch=int(ni==3);cover=r['complete_rankone_containing_space_cover']
  change=G.coordinate_transform(r['physical_AnnS_mod_x_basis'],ab)
  assert cols==[change(v)for v in r['all8_actual_full_third_slice_matrices']]
  assert r['all16_actual_full_output_covectors']==[T[a][w]for a in r['physical_AnnS_mod_x_basis']for w in r['physical_middle_W_basis']]
  Q=G.basis(T[a][w]for a in ab for w in G.W);K=G.ann(Q)
  assert len(Q)==5 and len(K)==8 and K&W=={0,64}
  assert G.basis(r['actual_full_Q_basis'])==Q and sorted(K)==r['actual_full_Q_annihilator']
  assert G.basis(change(v)for v in cover['actual_J_basis'])==J
  groups=defaultdict(list)
  for p in r1:groups[G.remainder(p,J)].append(p)
  inside=groups.pop(0,[]);assert sorted(inside)==sorted(change(v)for v in cover['all_rankone_points_inside_J']) and G.rank(inside)<5
  oldpoint={change(p):p for p in r1};zero=cover['actual_J_not_generated']
  if len(inside)<5:assert zero==dict(kind='POINT_CARDINALITY',points=len(inside));cardinality+=1
  else:
   f,v=zero['functional_and_target'];assert G.parity(f,v)==1 and not G.remainder(change(v),J)
   assert all(not G.parity(f,oldpoint[p])for p in inside);total_funcs+=1;pairings+=len(inside)+1
  line_records={G.remainder(change(q),J):(f,v)for q,f,v in cover['all_positive_quotient_line_functionals']}
  assert len(line_records)==len(cover['all_positive_quotient_line_functionals']);ownline=Counter();used=set()
  for q in sorted(groups,reverse=True):
   pts=inside+groups[q];ownline['occupied_quotient_lines']+=1
   if len(pts)<6:ownline['point_cardinality_failures']+=1;cardinality+=1;assert q not in line_records
   else:
    f,v=line_records[q];used.add(q);assert G.parity(f,v) and not G.remainder(change(v),G.basis(list(J)+[q]))
    assert all(not G.parity(f,oldpoint[p])for p in pts) and G.rank(pts)<6
    ownline['positive_proper_span_failures']+=1;total_funcs+=1;pairings+=len(pts)+1
  assert used==set(line_records) and dict(ownline)==cover['complete_quotient_line_census'];line_census[branch].update(ownline)
  def plane_key(q,r):return tuple(sorted((q,r,q^r)))
  plane_records={plane_key(G.remainder(change(q),J),G.remainder(change(r),J)):(f,v)for q,r,f,v in cover['all_positive_quotient_plane_functionals']}
  assert len(plane_records)==len(cover['all_positive_quotient_plane_functionals'])
  generated={plane_key(G.remainder(change(v['quotient_directions'][0]),J),G.remainder(change(v['quotient_directions'][1]),J)):v for v in cover['all_positive_generated_seven_space_controls']}
  assert len(generated)==len(cover['all_positive_generated_seven_space_controls']) and not set(generated)&set(plane_records)
  ownplane=Counter();seenplanes=set();used=set();generated_used=set()
  # Reverse ordering chooses the two largest occupied classes, whereas the
  # primary chooses the two smallest. Compare the whole quotient plane.
  for q,rq in combinations(sorted(groups,reverse=True),2):
   other=q^rq
   if other in groups and other>rq:continue
   pk=plane_key(q,rq);assert pk not in seenplanes;seenplanes.add(pk)
   pts=inside+groups[q]+groups[rq]+groups.get(other,[]);E=G.basis(list(J)+[q,rq]);assert len(E)==7
   ownplane['potentially_generated_quotient_planes']+=1
   if len(pts)<7:
    ownplane['point_cardinality_failures']+=1;cardinality+=1;assert pk not in plane_records and pk not in generated
   elif pk in generated:
    assert branch==1 and G.rank(pts)==7
    control=generated[pk];generated_used.add(pk)
    assert sorted(pts)==sorted(change(v)for v in control['all_contained_rankone_points'])
    expr=control['positive_actual_rank7_expression'];provided=[change(v)for v in expr['original_provided_first_middle_basis']]
    assert len(provided)==7 and G.rank(provided)==7 and all(p in pts for p in provided)
    _,solve,rels=G.codec(provided);assert not rels
    readouts=[solve(v)for v in cols]
    fullc=[sum((word>>i&1)<<k for k,word in enumerate(readouts))for i in range(7)]
    assert fullc==expr['all7_full_third_covectors'] and all(fullc)
    assert readouts==expr['all8_actual_slice_readouts']
    for k in range(8):assert G.linear(provided,sum((c>>k&1)<<i for i,c in enumerate(fullc)))==cols[k]
    ownplane['positive_rankone_generated_seven_spaces']+=1;expressions+=1
   else:
    f,v=plane_records[pk];used.add(pk)
    assert G.parity(f,v) and not G.remainder(change(v),E)
    assert all(not G.parity(f,oldpoint[p])for p in pts) and G.rank(pts)<7
    ownplane['positive_proper_span_failures']+=1;total_funcs+=1;pairings+=len(pts)+1
  assert used==set(plane_records) and generated_used==set(generated)
  assert dict(ownplane)==cover['complete_quotient_plane_census'];plane_census[branch].update(ownplane)
  joint=r['actual_common_kernel_joint_middle'];kb=joint['full_physical_K_basis']
  assert len(kb)==G.rank(kb)==3 and G.span(kb)==K and kb[0]==64
  labels=[[a,q]for a in G.UNITS for q in kb];assert labels==joint['all24_physical_first_third_row_labels']
  oldrows=[sum(G.parity(T[a][w],q)<<i for i,w in enumerate(r['physical_middle_W_basis']))for a,q in labels]
  assert oldrows==joint['all24_actual_middle_W_covectors']
  pm=joint['positive_four_minor'];small=[oldrows[i]for i in pm['row_indices']]
  assert len(pm['row_indices'])==len(set(pm['row_indices']))==4 and small==pm['literal_rows'] and G.rank(small)==4
  assert pm['physical_row_labels']==[labels[i]for i in pm['row_indices']]
  assert G.rank(sum(G.parity(T[a][w],q)<<i for i,w in enumerate(G.W))for a in G.UNITS for q in K)==4
  jointchecks+=1
  for case in joint['all8_individual_kernel_slice_controls']:
   q=case['actual_third_input'];rank=G.rank(sum(G.parity(T[a][w],q)<<i for i,w in enumerate(G.W))for a in G.UNITS)
   assert rank==case['individual_middle_W_rank']==(0 if q in(0,64)else 2);individuals+=1
  if not branch:
   assert r['actual_ordinary_restriction_rank_lower']==8 and r['H_at_most5_full_A_rank3_zero_relation_middle_rank_upper']==2
   physical_digest.update(bytes(key));physical_digest.update(bytes(sorted(K)))
 assert len(seen)==11811 and spectrum==d['complete_actual_third_image_census']
 assert dict(line_census[0])==d['complete_negative_quotient_line_census'] and dict(line_census[1])==d['complete_control_quotient_line_census']
 assert dict(plane_census[0])==d['complete_negative_quotient_plane_census'] and dict(plane_census[1])==d['complete_control_quotient_plane_census']
 assert expressions==48 and jointchecks==62 and individuals==496
 # Full invertible simultaneous tensor maps and duals suffice for transport.
 def matrix(v):return (((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={v for v in range(1,256)if G.multiply(matrix(v),matrix(v))==matrix(v)and G.rank(T[v])==4}
 maps=d['all28_actual_simultaneous_input_covector_transports'];assert len(maps)==28 and {r['actual_semisimple_center']for r in maps}==centers
 tensor_checks=dual_checks=0
 for row in maps:
  images=row['physical_input_images'];back=row['inverse_input_images'];dual=row['full_covector_dual_images'];x=row['actual_semisimple_center']
  assert G.linear(images,x)==64 and all(G.linear(back,G.linear(images,v))==v for v in range(256))
  assert {G.linear(images,v)for v in range(256)if not T[x][v]}==W
  for a in range(256):
   for i in range(8):assert G.parity(G.linear(dual,a),images[i])==G.parity(a,1<<i);dual_checks+=1
  for i,j,k in product(range(8),repeat=3):assert G.parity(T[images[i]][images[j]],images[k])==G.parity(T[1<<i][1<<j],1<<k);tensor_checks+=1
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL56_J5_RANK8_AND_SAME_H_COMMON_KERNEL_MIDDLE_OBSTRUCTION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  actual_primitive_new_explicit_matrix_trace=True,all_original_S3_domains=11811,reconstructed_actual_restriction_coefficients=coefficients,actual_J_census=dict(spectrum),
  exact_J5_negative_domains=56,exact_J5_positive_control_domains=6,
  independent_negative_line_census=dict(line_census[0]),independent_control_line_census=dict(line_census[1]),independent_negative_plane_census=dict(plane_census[0]),independent_control_plane_census=dict(plane_census[1]),
  all_published_positive_functionals_checked=total_funcs,direct_positive_generator_target_pairings=pairings,cardinality_certificates_checked=cardinality,
  all48_positive_seven_term_actual_full_C_expressions_reconstructed=True,all62_actual_joint_middle_positive_four_minors_checked=jointchecks,all496_individual_rank2_or_zero_controls_checked=individuals,
  independent_physical_negative_domain_sha256=physical_digest.hexdigest(),actual_transport_trace_coefficients=tensor_checks,full_covector_dual_checks=dual_checks,
  reviewer_contributed_shared_H_capacity_idea=True,separate_finite_implementation_and_source_review_not_independent_discovery=True,
  whole_common_kernel_pencil_uses_same_original_H_factors=True,full_CG_equality_derived_after_rank8_not_assumed=True,all_hidden_full_lifts_retained_until_forced_independence=True,
  six_N_contained_J5_not_rank8_negatives=True,no_primary_helper_verifier_exporter_compiler_or_solver_run=True,
  all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,whole_P4H5_or_P5H5_excluded=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
