"""Separate actual-domain, containing-space and original-count arithmetic audit.

Uses the reviewer's new explicit 3x3 matrix implementation, never the primary
actual helper or verifier. The generic full-C quotient proof is reviewed in MD.
"""
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='d5082b9dde9e7178f2ac5c97a85ef3f91e1bad56c05a8ebd410aa853f1c1c110'
DATA='70419de8959917c3e944f7caa64df7048ca14579fc55a2896c21c5149b0969b6'
SPEC='39512a984a8ff43cbee0bb356c59deb5e7a8e556b28408e5000dc3eab77c9cfc'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 pin(gp,'c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e')
 G=load('new_explicit_matrix_quotient_defect_review',ROOT/gp);T=G.actual()
 dp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 pin(dp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
 d=json.loads((H/'data.json').read_text())
 assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
 assert not d['mathematical_negative_predecessor_packages'] and not d['whole_P4H5_or_P5H5_branch_excluded']
 inherited,adj=load('complete_separate_quotient_provenance',ROOT/dp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in inherited.items():pin(p,h)
 rows=d['all11811_actual_original_S3_domains']
 byS={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in rows};assert len(rows)==len(byS)==11811
 lower={tuple(sorted(G.span(r['full_original_S_basis']))):r for r in d['all309_actual_lower_J_contexts']};assert len(lower)==309
 allr1=[G.pair(a,b) for a in range(1,16) for b in range(1,16)]
 Wspace=G.span(G.W);Nspace=G.span(G.N);assert {v for v in range(256) if not T[64][v]}==Wspace
 spectrum=Counter();line_census=Counter();seen=set();applicable=set();positive=pairings=cardinality=coefficients=arithmetic=0
 kernel_census=Counter();physical_digest=hashlib.sha256()
 for S in G.planes3():
  key=tuple(sorted(G.span(S)));assert key not in seen;seen.add(key);row=byS[key]
  ab=G.physical(G.ann(S),[64])[1:];assert len(ab)==4
  cols=[sum(G.parity(T[a][w],1<<k)<<(4*i+j) for i,a in enumerate(ab) for j,w in enumerate(G.W)) for k in range(8)]
  J=G.basis(cols);j=len(J);ni=(len(set(key)&Nspace)).bit_length()-1
  assert row['actual_third_image_rank']==j and row['S_intersection_N_dimension']==ni
  coefficients+=128;spectrum['J'+str(j)]+=1
  if j==7:continue
  r=lower[key];assert r['actual_J_rank']==j
  transform=G.coordinate_transform(r['physical_AnnS_mod_x_basis'],ab)
  assert cols==[transform(v) for v in r['all8_actual_third_slice_matrices16']]
  assert r['all16_actual_full_third_output_rows']==[T[a][w] for a in r['physical_AnnS_mod_x_basis'] for w in r['physical_middle_W_basis']]
  Q=G.basis(T[a][w] for a in ab for w in G.W);K=G.ann(Q);kw=K&Wspace;k=G.rank(kw)
  assert G.basis(r['actual_full_third_Q_basis'])==Q
  assert sorted(K)==r['actual_full_Q_annihilator'] and sorted(kw)==r['actual_Q_annihilator_inside_W']
  assert k==r['k_dimension'] and len(Q)==j;kernel_census[(j,k)]+=1
  if j==5:
   assert r['not_covered_by_current_rank_lower_or_cancellation'];continue
  assert j in (4,6)
  c=r['complete_unconditional_rank_lower_cover'];rho=j+2
  assert c['actual_ordinary_restriction_rank_lower']==rho==r['rho_actual_ordinary_rank_lower']
  assert G.basis(transform(v) for v in c['actual_J_basis'])==J
  groups=defaultdict(list)
  for point in allr1:groups[G.remainder(point,J)].append(point)
  inside=groups.pop(0,[]);assert sorted(inside)==sorted(transform(v) for v in c['all_R1_points_inside_J'])
  assert G.rank(inside)<j
  zero=c['actual_J_not_generated']
  if len(inside)<j:assert zero==dict(kind='POINT_CARDINALITY',points=len(inside));cardinality+=1
  else:
   f,v=zero['functional_and_positive_candidate'];assert G.parity(f,v)==1
   assert not G.remainder(transform(v),J) and all(not G.parity(f,z) for z in c['all_R1_points_inside_J'])
   positive+=1;pairings+=len(inside)+1
  records={G.remainder(transform(q),J):(f,v) for q,f,v in c['all_positive_quotient_line_functionals']}
  assert len(records)==len(c['all_positive_quotient_line_functionals'])
  old_point={transform(v):v for v in allr1};own=Counter();used=set();all_old_J=c['actual_J_basis']
  for q,points in groups.items():
   provided=inside+points;assert G.rank(list(J)+[q])==j+1
   own['all_occupied_quotient_lines']+=1
   if len(provided)<j+1:own['point_cardinality_failures']+=1;cardinality+=1;assert q not in records
   else:
    assert q in records;f,v=records[q];used.add(q)
    assert G.parity(f,v)==1 and not G.remainder(transform(v),G.basis(list(J)+[q]))
    assert all(not G.parity(f,old_point[p]) for p in provided)
    assert G.rank(provided)<j+1
    own['positive_proper_span_failures']+=1;positive+=1;pairings+=len(provided)+1
  assert used==set(records) and dict(own)==c['complete_quotient_line_census'];line_census.update(own)
  if rho+k>=10:
   index=r['original_S3_index'];applicable.add(index)
   assert (j,k) in [(6,2),(4,4)]
   assert len(r['all_original_G_counts_at_most_eight'])==9
   for g,record in enumerate(r['all_original_G_counts_at_most_eight']):
    assert record['original_G_slots']==g;arithmetic+=1
    if g<rho:assert record['conclusion']=='ACTUAL_RANK_LOWER_EXCEEDS_G'
    else:
     a=k-(g-rho);assert a>=2 and record['full_C_G_annihilator_inside_W_dimension_lower']==a
     assert record['common_c_kernel_intersection_dimension_lower']==a-1>=1
     assert record['conclusion']=='COMMON_C_CANCELLATION_LEAVES_ONLY_S3_FIRST_IMAGE'
   physical_digest.update(bytes(key));physical_digest.update(bytes(sorted(kw)))
  else:assert 'all_original_G_counts_at_most_eight' not in r
 assert len(seen)==11811 and spectrum==d['complete_actual_third_image_rank_census']
 assert dict(line_census)==d['all247_actual_J4_or_J6_unconditional_quotient_line_census']
 assert applicable==set(d['all211_applicable_original_S3_indices']) and len(applicable)==211
 assert len(lower)-len(applicable)==d['remaining_lower_J_context_count']==98
 floors=d['all15_actual_nonzero_W_positive_rank4_minors'];assert {r['actual_nonzero_W_input'] for r in floors}==Wspace-{0}
 for r in floors:
  q=r['actual_nonzero_W_input'];full=[T[1<<i][q] for i in range(8)];assert full==r['actual_full_third_contraction_rows']
  assert G.rank(full)==r['observed_actual_matrix_rank'] in (4,6)
  p=r['positive_actual_rank4_minor'];small=[sum(G.parity(full[i],1<<c)<<j for j,c in enumerate(p['column_indices'])) for i in p['row_indices']]
  assert small==p['literal_minor_rows'] and len(set(p['row_indices']))==len(set(p['column_indices']))==4 and G.rank(small)==4
 # Reconstruct GL3 and the full physical center catalogue independently.
 primitive=[]
 for i,j in [(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]:primitive.append(tuple(tuple(int((a,b)==(i,j)) for b in range(3)) for a in range(3)))
 primitive.extend([((1,0,0),(0,1,0),(0,0,0)),((0,0,0),(0,1,0),(0,0,1))])
 def matrix(v):return tuple(tuple(sum(primitive[k][i][j] for k in range(8) if v>>k&1)&1 for j in range(3)) for i in range(3))
 coordinates={matrix(v):v for v in range(256)}
 identity=((1,0,0),(0,1,0),(0,0,1))
 def inverse(m):
  augmented=[sum(m[i][j]<<j for j in range(3))|(1<<(i+3)) for i in range(3)]
  for j in range(3):
   pivot=next(i for i in range(j,3) if augmented[i]>>j&1);augmented[j],augmented[pivot]=augmented[pivot],augmented[j]
   for i in range(3):
    if i!=j and augmented[i]>>j&1:augmented[i]^=augmented[j]
  out=tuple(tuple(augmented[i]>>(j+3)&1 for j in range(3)) for i in range(3));assert G.multiply(m,out)==identity
  return out
 centers={v for v in range(1,256) if G.multiply(matrix(v),matrix(v))==matrix(v) and G.rank(T[v])==4}
 assert len(centers)==28
 own_transports={};gl_count=0
 for code in range(511,-1,-1):
  m=tuple(tuple(code>>(3*i+j)&1 for j in range(3)) for i in range(3))
  if G.rank(sum(m[i][j]<<j for j in range(3)) for i in range(3))<3:continue
  gl_count+=1;inv=inverse(m)
  images=[coordinates[G.multiply(G.multiply(m,a),inv)] for a in primitive]
  back=[coordinates[G.multiply(G.multiply(inv,a),m)] for a in primitive]
  x=G.linear(back,64)
  if x not in own_transports:
   dual=[sum((back[j]>>i&1)<<j for j in range(8)) for i in range(8)]
   own_transports[x]=(images,back,dual)
 assert gl_count==168 and set(own_transports)==centers
 primary_transports={r['original_actual_SEM_center']:r for r in d['all28_actual_simultaneous_transports']};assert set(primary_transports)==centers
 tensor_checks=dual_checks=0
 for catalogue in [own_transports,{x:(r['physical_input_images'],r['inverse_input_images'],r['full_covector_images']) for x,r in primary_transports.items()}]:
  for x,(images,back,dual) in catalogue.items():
   assert G.linear(images,x)==64 and all(G.linear(back,G.linear(images,v))==v for v in range(256))
   for a in range(256):
    for j in range(8):assert G.parity(G.linear(dual,a),images[j])==G.parity(a,1<<j);dual_checks+=1
   for i,j,k in product(range(8),repeat=3):assert G.parity(T[images[i]][images[j]],images[k])==G.parity(T[1<<i][1<<j],1<<k);tensor_checks+=1
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_GENERIC_FULL_C_QUOTIENT_DEFECT_AND211_ACTUAL_ORIGINAL_CANCELLATIONS_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
  authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
  actual_primitive_new_explicit_matrix_trace=True,all_actual_S3_contexts=11811,actual_lower_J_contexts=309,reconstructed_actual_coefficients=coefficients,
  complete_actual_J_census=dict(spectrum),full_Q_and_physical_annihilator_census={str(k):v for k,v in kernel_census.items()},
  complete_unconditional_containing_space_census=dict(line_census),all_published_positive_functionals_checked=positive,positive_generator_target_pairings=pairings,cardinality_certificates_checked=cardinality,
  actual_cancellation_contexts=211,all_original_G_counts_0_through8_checked=arithmetic,remaining_lower_J_contexts=98,
  independent_physical_cancellation_domain_sha256=physical_digest.hexdigest(),actual_W_nonzero_positive_four_minors=15,independently_reconstructed_GL3_matrices=168,actual_SEM_centers=28,
  own_and_primary_transport_tensor_coefficients_checked=tensor_checks,own_and_primary_full_dual_covector_checks=dual_checks,
  generic_dimension_proof_mathematically_reviewed=True,provided_pair_independence_not_assumed=True,all_hidden_full_C_lifts_retained=True,
  common_C_I_W_line_can_include_zero_restrictions=True,no_negative_predecessor_or_primary_helper_imported=True,
  all_frozen_subject_bytes_preserved=True,formal_pending=True,production_admitted=False,whole_P4H5_or_P5H5_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
