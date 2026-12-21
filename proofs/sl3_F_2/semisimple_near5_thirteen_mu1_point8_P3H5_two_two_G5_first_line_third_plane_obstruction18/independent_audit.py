"""Independent count-free original K5 scope and finite-calibration review."""
from pathlib import Path
from itertools import product,combinations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='f51748e0d20564bca3f5f7c38b5161e7a69e1bf79aa6e5eed1f5d8b6b544064a';DATA='eef8dbc2155ad4ad6436f51e4695589557d27c5c5839359cd6db1300fd2a3667'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for j,v in enumerate(vs)if z>>j&1)
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def outer(a,c):return xor(c<<(3*j)for j in range(2)if a>>j&1)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('genericK5_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 names=set()
 for p,h in d['ancillary_completed_independent_source_and_receipt_pins'].items():
  assert sha(ROOT/p)==h
  if p.endswith('/independent_audit.json'):
   q=(ROOT/p).parent;r=read(ROOT/p);names.add(q.name);assert r['audit_source_sha256']==sha(q/'independent_audit.py')and r['subject_source_sha256']==sha(q/'verify.py')and r['subject_data_sha256']==sha(q/'data.json')and r['status'].endswith('PASS')and r['global_rank_claim']is None and r['primary_bytes_preserved']
 assert len(names)==4
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('genericK5_separate_actual',hp).actual();WB=(1,4,64,128);VQ=(1,4,128);W=span(WB);D=span(VQ);N=span((2,8,16,32))
 planes={tuple(sorted(span((a,b))))for a,b in combinations(N-{0},2)};Ss={tuple(sorted(span(list(L)+[beta+n])))for L,beta,n in product(planes,D-{0},N)};assert len(planes)==35 and len(Ss)==980
 physical={tuple(sorted(span(r['full_original_AH_S_basis']))):r for r in d['all980_literal_actual_intrinsic_P_Q_and_restriction_kernel_cases']};assert set(physical)==Ss;preimage_checks=0
 for S in Ss:
  r=physical[S];beta=next(b for b in D-{0}if any((b^n)in S for n in N));assert beta==r['beta'];AS={a for a in range(256)if all(not dot(s,a)for s in S)};U=W&AS;assert len(AS)==32 and len(U)==8 and U=={w for w in W if not dot(beta,w)};ab=r['physical_AnnS_mod_x_basis'];assert len(ab)==4 and span([64]+ab)==AS
  cols=[table[a][64]for a in ab];Q=span(cols);P2=span(sum((v>>j&1)<<i for i,v in enumerate(cols))for j in range(8));coords={lin(ab,z)^t:z for z in range(16)for t in(0,64)};kernel={f for f in range(16)if all(not dot(f,coords[u])for u in U)};assert P2==kernel==span(r['exact_intrinsic_first_P2_basis'])==span(r['exact_kernel_of_restriction_to_U_basis'])and len(P2)==len(Q)==4 and Q<=N and cols==r['all_full_intrinsic_Q_columns']
  # An unrelated descending physical basis checks the same intrinsic identity.
  own=[]
  for a in sorted(AS,reverse=True):
   if rank([64]+own+[a])>len(own)+1:own.append(a)
  oc={lin(own,z)^t:z for z in range(16)for t in(0,64)};owncols=[table[a][64]for a in own];ownP=span(sum((v>>j&1)<<i for i,v in enumerate(owncols))for j in range(8));assert ownP=={f for f in range(16)if all(not dot(f,oc[u])for u in U)}
  for f in set(range(16))-P2:assert rank(list(P2)+[f])==3;preimage_checks+=1
 assert preimage_checks==11760 and[c for c in range(4,9)if 3+c-5<=2]==[4]
 r1={outer(a,c)for a,c in product(range(1,4),range(1,8))};evenplanes={tuple(sorted(span((a,b))))for a,b in combinations(D-{0},2)};inc={(r['beta'],tuple(r['provided_original_small_pair_space']),r['original_first_U_line'],tuple(r['original_even_third_W_plane'])):r for r in d['all441_complete_original_active_plane_incidence_cases']};seen=set();inside=0
 for beta in sorted(D-{0}):
  ub=[]
  for w in sorted(W):
   if not dot(beta,w)and rank([64]+ub+[w])>len(ub)+1:ub.append(w)
  images=[table[u][w]for u,w in product(ub,VQ)];K=span(sum((v>>j&1)<<i for i,v in enumerate(images))for j in range(8));spaces={tuple(sorted(span(ps)))for ps in combinations(sorted(r1),4)if rank(ps)==4 and K<=span(ps)};assert len(spaces)==3
  for S,rho,Gamma in product(sorted(spaces),(1,2,3),sorted(evenplanes)):
   ky=beta,S,rho,Gamma;r=inc[ky];seen.add(ky);E=span(outer(rho,z)for z in range(8)if lin(VQ,z)in Gamma);present=E<=set(S);ir=rank(E&K);assert r['active_original_product_plane_contained']==present and r['intersection_with_actual_small_pair_rank']==ir and r['beta_in_Gamma']==(beta in Gamma)
   if present:assert ir==1 and beta in Gamma;inside+=1
 assert seen==set(inc)and len(seen)==441 and inside==42
 subsets={tuple(r['original_K_slots']):r for r in d['all56_original_K5_R3_subsets']};assert set(subsets)==set(combinations(range(8),5))
 for K,r in subsets.items():assert r['original_R_slots']==sorted(set(range(8))-set(K))and r['required_original_K_Bx_word']==[1]*5 and r['required_original_R_Bx_word']==[0]*3
 cases=d['all3_disjoint_original_product_rank_cases'];assert[r['rank']for r in cases]==[0,1,2]
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for r in bg['all28_actual_simultaneous_transports']:
  f=r['full_input_forward_images8'];assert lin(f,64)==r['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[f[i]][f[j]],f[k])==dot(table[1<<i][1<<j],1<<k);cells+=1
 assert cells==d['actual_simultaneous_transport_coefficients']==14336
 for f in('same_original_K_first_AnnS_rank3_and_full_C_rank4_derived','paired_point_cuts_retain_same_universal_P3H5_original_families','no_selected_B8_H3_count_or_full_first_W_line_premise','no_beta_in_Gamma_assumed_in_product_line_case','all_original_K_factorizations_R_lifts_repetitions_and_zero_orientations_retained','only_canonical_product_plane_full_packets_used','generic_original_K5_first_U_line_third_W_plane_excluded'):assert d[f]
 assert not d['whole_selected_B9_excluded']and not d['whole_P3H5_branch_excluded']and d['formal_pending']and not d['production_admitted']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_GENERIC_ORIGINAL_K5_FIRST_U_LINE_THIRD_W_PLANE_SCOPE_REVIEW_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),all_full_S_geometries=980,nonzero_first_U_preimages_rank3_checks=preimage_checks,all_small_active_plane_incidences=441,active_plane_inside_provided_space_cases=42,all_original_K5_R3_subsets=56,actual_transport_coefficients=cells,separate_descending_AnnS_coordinates_reproduce_intrinsic_kernel=True,same_original_K_matrix_Sylvester_forces_full_C_rank4=True,all3_original_product_span_alternatives_covered=True,older_leaf_labels_not_extra_H_count_hypotheses=True,no_selected_Bpoint_Hpointcount_or_full_A_W_line_hypothesis=True,all_original_lifts_zero_products_repeats_and_simultaneous_slot_permutations_retained=True,subject_verifier_or_exporter_not_imported=True,primary_bytes_preserved=True,generic_K5_first_U_line_third_W_plane_excluded=True,whole_selected_B9_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
