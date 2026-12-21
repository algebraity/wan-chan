"""Independent count-free original G>=6 common-third-line audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='37c05fc33b1062c77dc96a22808d68ac4d38dc38f977137507d4dc01ed6c40d0'
DATA='5ec7c2f2ba697663f5fa3fe84ca37bf36108776333e4f0d06a53e041e415cb16'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def span(vs):
 o={0}
 for v in vs:o|={v^w for w in tuple(o)}
 return o
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def outer(a,c):return xor(c<<(3*i)for i in range(2)if a>>i&1)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 hp=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('Gline_independent_actual',hp).actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('Gline_independent_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 W=span((1,4,64,128));D=span((1,4,128));VQ=(1,4,128);r1={outer(a,c)for a,c in product(range(1,4),range(1,8))};keys=set()
 for r in d['all49_literal_common_third_plane_quotient_calibrations']:
  beta,gamma=r['beta'],r['gamma'];assert beta in D-{0}and gamma in D-{0}and(beta,gamma)not in keys;keys.add((beta,gamma));ub=r['physical_U_mod_x_basis'];assert len(ub)==2 and span([64]+ub)=={u for u in W if not dot(beta,u)}
  ims=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(ims))for j in range(8)];K=span(rows);bc=sum(dot(beta,w)<<j for j,w in enumerate(VQ));gc=sum(dot(gamma,w)<<j for j,w in enumerate(VQ));PK=span(outer(a,gc)for a in range(4))
  assert rows==r['intrinsic_actual_small_pair_rows8']and len(K)==8 and K&r1==set(r['intrinsic_actual_small_rankone_points'])=={outer(a,bc)for a in(1,2,3)}and PK==set(r['provided_common_third_plane'])
  assert rank(K&PK)==r['actual_intersection_rank']==(2 if beta==gamma else 0)
  qr=rank(list(K)+list(PK))-2;image=span(lin(ims,f)for f in range(64)if all(not dot(f,p)for p in PK));assert qr==r['actual_quotient_middle_rank']==(1 if beta==gamma else 3)and image==set(r['actual_full_middle_quotient_image'])and image<=D
  if beta==gamma:assert image=={0,beta}
 assert len(keys)==49
 subsets={tuple(s)for k in(6,7,8)for s in combinations(range(10,18),k)};assert len(subsets)==37
 cover={(r['beta'],r['gamma'],tuple(r['original_K_slots'])):r for r in d['all1813_complete_original_subset_direction_negatives']};assert set(cover)=={(b,c,k)for(b,c),k in product(keys,subsets)};counts=Counter()
 for(beta,gamma,K),r in cover.items():
  R=sorted(set(range(10,18))-set(K));assert R==r['original_R_slots']and r['all_original_C_K_W_restrictions_zero_or_gamma']and r['whole_original_subset_excluded']
  reason=('provided_pair_span_at_most_two_plus_R_count_below_four'if len(R)<2 else'positive_actual_quotient_rank_three_above_two_original_R_products'if beta!=gamma else'original_R_quotient_basis_reads_full_B_R_in_D_then_universal_positive_third_rank2')
  assert r['reason']==reason;counts[reason]+=1
 assert dict(counts)==d['complete_original_subset_direction_census']=={'provided_pair_span_at_most_two_plus_R_count_below_four':441,'positive_actual_quotient_rank_three_above_two_original_R_products':1176,'original_R_quotient_basis_reads_full_B_R_in_D_then_universal_positive_third_rank2':196}
 records=d['all7840_direct_positive_actual_D_core_minors'];assert len(records)==7840 and{r['physical_geometry_index']for r in records}==set(range(7840))
 for r in records:
  pairs=r['actual_first_middle_input_pairs'];ts=r['actual_third_inputs'];values=[dot(table[a][b],t)for t in ts for a,b in pairs];assert values==r['four_positive_actual_entries']and values[0]*values[3]^values[1]*values[2]==1 and r['determinant_one']
 assert d['count_independent_no_selected_B_point_weight_or_H_count_or_active_A_rank_premise']and d['generic_original_G_third_line_six_excluded']and d['B8_H2_A2C2_excluded']and d['all_original_lifts_zeros_repeats_and_subset_indices_retained']and d['no_historical_B7_count_assumed_in_D_core']
 assert not d['selected_B8_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_GENERIC_ORIGINAL_G_SIX_COMMON_THIRD_LINE_OBSTRUCTION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),all_beta_gamma_quotient_cases=49,all_original_G_subsets_size_at_least6=37,complete_direction_subset_cases=1813,positive_pair_dimension_failures=441,positive_actual_quotient_rank3_failures=1176,full_original_R_middle_readout_D_applications=196,positive_actual_D_core_two_by_two_minors=7840,direct_actual_positive_minor_cells=31360,no_B_point_H_count_or_active_first_rank_premise=True,individual_zero_factors_and_all_full_lifts_preserved=True,original_H_odd_third_plane_gives_B8_H2_A2C2_application=True,no_subject_verifier_imported=True,primary_bytes_preserved=True,generic_original_G_third_line_six_excluded=True,B8_H2_A2C2_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
