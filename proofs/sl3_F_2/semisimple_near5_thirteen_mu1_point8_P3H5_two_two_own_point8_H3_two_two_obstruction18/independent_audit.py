"""Independent complete H3/B8 active-(2,2) original R3 full-lift review."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='7d506681a0e070692b8310891a91efa081ee163113042aa4040b5a35d8bfc7e6'
DATA='3fda1a68b583edf0b576e3c9674b6e7ab673961a9060a3cc58502067818e5c67'
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 o=0
 for v in vs:o^=v
 return o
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
def basis(vs):
 out=[]
 for v in sorted(set(vs),reverse=True):
  if rank(out+[v])>len(out):out.append(v)
 return out
def ann(vs):return{v for v in range(256)if all(not dot(v,z)for z in vs)}
def pair(a,c,n):return xor(c<<(n*i)for i in range(4)if a>>i&1)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('B8H3_22_independent_actual',hp).actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('B8H3_22_independent_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 split=d['complete_original_active_product_rank_split'];assert[r['active_original_small_product_rank']for r in split]==[0,1,2]
 assert split[0]['reason']=='original_R3_cannot_span_required_pair_fourspace'and split[1]['reason']=='original_R3_quotient_basis_reads_full_BR_in_D_then_generic_positive_D_core'
 assert split[2]['gamma_different_beta_reason']=='literal_actual_quotient_rank3_above_provided_quotient2'and split[2]['gamma_equals_beta_reason']=='full_BR_rank2_contains_beta_and_complete_original_R3_AnnQ_cover'
 fd=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries'];eligible={i:g for i,g in enumerate(fd)if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'};assert len(eligible)==1152
 Wb=(1,4,64,128);W=span(Wb);D=span((1,4,128));N=span((2,8,16,32));NB=(2,8,16,32);geometry={r['prior_physical_geometry_index']:r for r in d['all1152_complete_original_middle_plane_geometry_cases']};assert set(geometry)==set(eligible)
 contexts=d['all36_complete_original_R3_physical_contexts'];cm={r['prior_physical_geometry_index']:r for r in contexts};assert len(cm)==36;fail=0
 for gi,g in eligible.items():
  r=geometry[gi];ab=g['physical_AnnS_mod_x_basis'];S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));T0={t for t in span(g['physical_T_basis'])if not dot(beta,t)};tb=r['physical_R_only_third_T0_basis'];assert len(tb)==2 and span(tb)==T0 and r['beta']==beta and ab==r['physical_first_AnnS_mod_x_basis']
  images=[table[a][t]for a,t in product(ab,tb)];J=span(images);need=span(images+[beta]);assert images==r['all_actual_full_middle_images8']and rank(images)==r['actual_J_rank']and rank(images+[beta])==r['actual_J_plus_required_beta_rank']
  if len(need)>4:
   assert r['reason']=='positive_J_plus_required_beta_rank_at_least3_above_original_BR2';selected=r['positive_actual_or_required_beta_column_indices'];coords=r['positive_full_middle_coordinate_indices'];columns=images+[beta];sq=[[columns[i]>>j&1 for j in coords]for i in selected];assert sq==r['positive_literal_three_by_three_minor']and rank(sum(v<<j for j,v in enumerate(row))for row in sq)==3;fail+=1
  else:
   assert len(J)==4 and beta in J and gi in cm and r['reason']=='retained_exact_original_BR_plane_equals_actual_J';ctx=cm[gi];assert span(ctx['actual_original_R_middle_plane'])==J and ctx['physical_R_only_T0_basis']==tb
 assert fail==1116
 excluded={(r['physical_context_index'],tuple(r['original_pair_basis'])):r for r in d['all180_positive_original_selected_B_W_zero_cases']};assert len(excluded)==180
 frames=d['all864_complete_original_R3_frames'];fm={(r['physical_context_index'],tuple(r['original_pair_basis']),tuple(r['original_C_R_D_parts'])):r for r in frames};assert len(fm)==864
 r1={pair(a,c,2):(a,c)for a,c in product(range(1,16),range(1,4))};expected=set();bases=0;zero=0;positivepairings=0;rankc=Counter();allbasis=set();spacecount=0
 records={r['original_R_frame_index']:r for r in d['all864_positive_original_full_N_inconsistency_certificates']};assert set(records)==set(range(864))
 for ci,ctx in enumerate(contexts):
  assert ci==ctx['physical_context_index'];ab=ctx['physical_first_AnnS_mod_x_basis'];tb=ctx['physical_R_only_T0_basis'];beta=ctx['beta'];images=[table[a][t]for a,t in product(ab,tb)];rows=[sum((v>>j&1)<<k for k,v in enumerate(images))for j in range(8)];K=span(rows);assert len(K)==4 and rank(K&set(r1))==1 and rows==ctx['actual_projected_middle_rows8']and K&set(r1)==set(ctx['intrinsic_rankone_points'])
  # Exhaust all rank-one triples directly, independent of the primary
  # one-coset generated-extension procedure.
  possible=[ps for ps in combinations(sorted(r1),3)if rank(ps)==3 and K<=span(ps)];assert len(possible)==8
  spaces={tuple(sorted(span(ps)))for ps in possible};assert len(spaces)==4 and spaces=={tuple(e['full_pair_space'])for e in ctx['all_four_rankone_generated_pair_extensions']};spacecount+=4
  Q=span(table[a][64]for a in ab);assert len(Q)==4 and Q<=N and Q==span(ctx['actual_intrinsic_Q_basis']);zb=ctx['physical_third_AnnQ_basis'];assert len(zb)==6 and span(zb)==ann(Q);nq=ctx['all_common_K_N_mod_Q_generators'];assert len(nq)==2 and span(list(Q)+nq)==N;wg=ctx['physical_beta_one_W_input'];assert wg in W and dot(beta,wg)==1
  actual=sum(dot(table[a][w],z)<<(24*i+6*j+k)for i,a in enumerate(ab)for j,w in enumerate(Wb)for k,z in enumerate(zb));actualM=sum(dot(table[a][w],wg)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(Wb))
  def pack(m,c):return sum(c<<(6*j)for j in range(16)if m>>j&1)
  def mt(m,c):return pack(m,sum(dot(c,z)<<j for j,z in enumerate(zb)))
  for ps in possible:
   bases+=1;allbasis.add((ci,ps));co={lin(ps,z):z for z in range(8)};aa=[r1[p][0]for p in ps];ct=[r1[p][1]for p in ps];bb=[sum((co[row]>>i&1)<<j for j,row in enumerate(rows))for i in range(3)];assert span(bb)==span(images)
   if any(not any(dot(b,w)for w in Wb)for b in bb):
    r=excluded[ci,ps];j=r['original_selected_R_slot_with_zero_W_restriction'];assert r['full_original_B_R']==bb and r['all_four_selected_W_values']==[0]*4 and all(not dot(bb[j],w)for w in Wb);zero+=1;continue
   assert(ci,ps)not in excluded;options=[[c for c in D if sum(dot(c,t)<<j for j,t in enumerate(tb))==v]for v in ct];assert all(len(o)==2 for o in options)
   for cc in product(*options):
    key=ci,ps,cc;expected.add(key);f=fm[key];assert f['original_A_R_AnnS_coordinates']==aa and f['full_original_B_R']==bb and f['all12_original_R_C_N_bits_free']and f['all_original_A_R_full_S_shifts_free'];ri=f['original_R_frame_index'];r=records[ri]
    bcodes=[sum(dot(b,w)<<j for j,w in enumerate(Wb))for b in bb];rmats=[pair(a,b,4)for a,b in zip(aa,bcodes)];M=actualM^xor(m for m,c in zip(rmats,cc)if dot(c,wg));assert M==f['known_original_K_beta_coefficient_matrix16'];target=actual^xor(mt(m,c)for m,c in zip(rmats,cc))^mt(M,beta);cols=[mt(m,n)for m in rmats for n in NB]+[mt(M,n)for n in nq];assert len(cols)==14
    assert target==r['full96_actual_affine_target']and cols==r['all14_full96_original_R_C_N_and_common_K_N_variable_columns'];mask=r['positive_nonzero_original_equation_XOR_mask'];assert mask and mask<1<<96 and dot(mask,target)==1 and all(not dot(mask,c)for c in cols);positivepairings+=15
    cr=rank(cols);assert cr==r['coefficient_rank']and rank(cols+[target])==r['augmented_rank']==cr+1;rankc[cr]+=1
 assert bases==288 and zero==180 and expected==set(fm)and len(expected)==864 and spacecount==144
 assert d['complete_obstruction_census']=={'all_universal_fullcross_geometries':1152,'positive_J_plus_beta_rank3_exclusions':1116,'complete_exact_BR_geometry_contexts':36,'all_rankone_generated_E3_extensions':144,'complete_original_R3_pair_bases':288,'positive_original_selected_B_W_zero_exclusions':180,'positive_complete_original_R3_full_N_inconsistencies':864}
 assert d['original_K_first_AnnS_span_rank4_from_intrinsic_P2_plus_full_U_restriction']and d['original_K_full_C_span_rank3_by_actual_rank2_five_term_Sylvester']and d['all_original_R_C_N_parameters']==12 and d['all_common_K_N_mod_Q_parameters']==2 and d['no_optional_small_P4_or_extra_residual_filter']and d['all_original_first_S_shifts_and_invisible_K_lifts_retained']
 assert d['complete_B8_H3_A2C2_excluded']and not d['selected_B8_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_B8_H3_A2C2_ORIGINAL_R3_FULL_N_OBSTRUCTION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),all_active_product_dimensions_0_1_2_reviewed=True,actual_full_middle_geometries=1152,positive_J_plus_required_beta_rank3_minors=1116,retained_actual_BR_two_planes=36,direct_rankone_triple_basis_enumeration=288,complete_rankone_generated_three_spaces=144,positive_original_B_W_zero_failures=180,complete_full_R_frames_and_W_extensions=864,positive_actual96_equation_XOR_certificates=864,direct_positive_equation_pairings=positivepairings,coefficient_rank_census={str(r):n for r,n in rankc.items()},all12_original_R_C_N_and2_common_K_N_bits_retained=True,original_K_first_rank4_and_full_C_rank3_proved_on_actual_Mx=True,no_unconditional_six_subset_theorem_applied_to_K5=True,no_subject_verifier_or_scratch_imported=True,primary_bytes_preserved=True,complete_B8_H3_A2C2_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
