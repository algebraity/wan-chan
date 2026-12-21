"""Independent generic same-original K5 rank-two-U/third-line scope audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='81ee9f55cb70ea8669e5c94aef38a03cc308aa21e33285ef168f83dfdf4b701a';DATA='de6569e126375436bfb696bec07a624a570dedecc15f43250cdb7151ea647938'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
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
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('genericK5two_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 old=P/(PRE+'own_point8_H3_two_two_obstruction18');assert sha(old/'independent_audit.py')=='3facff3341721d6e8d329fdedc7328f48ccadbd3c585171d6073268286d63de6'and sha(old/'independent_audit.json')=='65c5eb7df34b6cf97fb27a34e6fa10c1765895a9c3bd3c64e50413dbb3a593ea';r=read(old/'independent_audit.json');assert r['subject_source_sha256']==sha(old/'verify.py')and r['subject_data_sha256']==sha(old/'data.json')and r['status'].endswith('PASS')and r['primary_bytes_preserved']
 first=P/(PRE+'G5_first_line_third_plane_obstruction18');assert sha(first/'independent_audit.py')=='cfaa79fa3245a994804c973f24f5516eea90780e7ccbffa66ee03d988f0943d8'and sha(first/'independent_audit.json')=='e6286d1dab9efcf583d45c63ef126704e42300f0b49cd459a3bffd0a15a8710b';prior=read(first/'data.json')['all980_literal_actual_intrinsic_P_Q_and_restriction_kernel_cases']
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('genericK5two_separate_actual',hp).actual();W=span((1,4,64,128));D=span((1,4,128));N=span((2,8,16,32));stored={tuple(sorted(span(r['full_original_AH_S_basis']))):r for r in d['all980_unconditional_actual_first_P2_and_full_Q2_checks']};assert len(stored)==len(prior)==980;checks=0
 for r in prior:
  S=span(r['full_original_AH_S_basis']);s=stored[tuple(sorted(S))];ab=s['physical_AnnS_mod_x_basis'];beta=r['beta'];U={u for u in W if not dot(beta,u)};assert span([64]+ab)=={a for a in range(256)if all(not dot(a,v)for v in S)}
  cols=[table[a][64]for a in ab];Q=span(cols);P2=span(sum((v>>j&1)<<i for i,v in enumerate(cols))for j in range(8));coords={lin(ab,z)^t:z for z in range(16)for t in(0,64)};kernel={f for f in range(16)if all(not dot(f,coords[u])for u in U)};assert P2==kernel==span(r['exact_kernel_of_restriction_to_U_basis'])and len(P2)==len(Q)==4 and Q<=N and cols==s['actual_same_original_middle_x_columns']
  for a,b in combinations(range(16),2):
   if rank(list(P2)+[a,b])==4:checks+=1
  assert s['intrinsic_first_P2_rank2']and s['provided_first_U_rank2_forces_same_first_AnnS_rank4']
 assert checks==47040 and[c for c in range(3,9)if 4+c-5<=2]==[3]
 quotient=Counter()
 for beta in sorted(D-{0}):
  ub=[]
  for w in sorted(W):
   if not dot(beta,w)and rank([64]+ub+[w])>len(ub)+1:ub.append(w)
  im=[table[u][w]for u,w in product(ub,(1,4,128))];K=span(sum((v>>j&1)<<i for i,v in enumerate(im))for j in range(8));assert len(K)==8
  for gamma in sorted(D-{0}):
   cc=sum(dot(gamma,w)<<j for j,w in enumerate((1,4,128)));E=span(outer(a,cc)for a in(1,2,3));qr=rank(list(K)+list(E))-2;assert qr==(1 if gamma==beta else 3);quotient[qr]+=1
 assert quotient=={1:7,3:42}
 subsets={tuple(r['original_K5_slots']):r for r in d['all56_original_K5_R3_subsets']};assert set(subsets)==set(combinations(range(8),5))
 for k,r in subsets.items():assert r['original_R3_slots']==sorted(set(range(8))-set(k))
 assert[r['d']for r in d['all3_original_active_product_span_cases']]==[0,1,2]and d['provided_original_K_first_AnnS_rank']==4 and d['provided_original_K_full_C_rank']==3 and d['complete_original_R3_frames']==864
 od=read(old/'data.json');assert len(od['all864_complete_original_R3_frames'])==len(od['all864_positive_original_full_N_inconsistency_certificates'])==864 and od['original_K_first_AnnS_span_rank4_from_intrinsic_P2_plus_full_U_restriction']and od['original_K_full_C_span_rank3_by_actual_rank2_five_term_Sylvester']and od['complete_B8_H3_A2C2_excluded']
 for f in('all_original_R_first_S_shifts_and12_full_third_N_parameters_free','no_selected_B8_H3_count_or_active_full_W_rank_hypothesis','unconditional_980_PQ_literal_table_used_without_its_other_generic_theorem_conclusion','generic_original_K5_two_first_third_line_excluded'):assert d[f]
 assert not d['whole_selected_B9_excluded']and not d['whole_P3H5_branch_excluded']and not d['production_admitted']and d['formal_pending']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_GENERIC_ORIGINAL_K5_TWO_FIRST_THIRD_LINE_SCOPE_REVIEW_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),unconditional_intrinsic_P_Q_geometries=980,complete_first_U_rank2_preimage_pair_checks=checks,all_beta_gamma_actual_small_quotient_cases=49,actual_equal_line_rank1_cases=7,actual_distinct_line_rank3_cases=42,all_original_K5_R3_subsets=56,complete_previously_reviewed_R3_affine_frames=864,same_original_K_matrix_forces_first4_third3=True,all_original_product_span_alternatives_covered=True,no_selected_Bpoint_Hcount_or_active_full_W_rank_premise=True,all12_R_third_N_bits_first_S_shifts_and_common_K_lift_retained=True,literal_980_table_used_without_conditional_firstline_negative=True,subject_verifier_or_exporter_not_imported=True,primary_bytes_preserved=True,generic_K5_two_first_third_line_excluded=True,whole_selected_B9_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
