"""Independent complete original R2 and actual full-third rank-six audit."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='adbe792edfdddcd1d5c6504ae077b37c1c148fb11ea2c451b0492068841d939b'
DATA='6243e385fa0e19970be9e0eaded9b6f74145ff5996da1be0aa7be20318312510'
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
def outer(a,c):return xor(c<<(3*i)for i in range(2)if a>>i&1)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('B8H2_independent_actual_helper',hp).actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('B8H2_independent_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 f=read(P/(PRE+'own_point8_form18')/'data.json');assert f['firstline_H2_K_first_AnnS_rank']==3 and f['firstline_H2_K_full_C_rank_range']==[4,5]
 rp=read(P/(PRE+'own_point8_form18')/'independent_audit.json');assert rp['audit_source_sha256']=='7825830b8b0d63936c300c02cfbca840f7a6d43836ca3529db6683d2b1b0aa73'and rp['status'].endswith('PASS')
 initial={(r['physical_geometry_index'],r['rho_U_coordinates']):r for r in f['all864_H2_firstline_rho_U_cases']if r['reason']=='retained_complete_original_R2_necessary_geometry'};cases={(r['physical_geometry_index'],r['rho_U_coordinates']):r for r in d['all468_complete_original_geometry_rho_cases']};assert len(initial)==468 and set(cases)==set(initial)
 geoms=f['all7840_complete_H2_firstline_physical_cases'];contexts=d['all72_complete_original_R2_contexts'];WB=(1,4,64,128);VQ=(1,4,128);W=span(WB);r1={outer(a,c)for a,c in product(range(1,4),range(1,8))};count=Counter()
 for key,r in initial.items():
  g=geoms[key[0]];q=r['physical_first_kernel_q'];Gamma=g['forced_original_even_third_Gamma_plane'];Dq=set(r['full_original_R_B_and_C_plane']);t0=r['physical_R_only_third_T0_input'];c=cases[key];count['initial_retained_geometry_rho_cases']+=1
  if all(not dot(v,q)for v in Gamma):
   a,b=c['physical_first_input'],c['physical_middle_input'];assert c['reason']=='positive_actual_coefficient_while_all_original_R_C_T0_values_zero'and c['physical_third_T0_input']==t0 and a in span(g['physical_first_AnnS_mod_x_basis'])and t0 in(q,q^64)
   assert all(not dot(v,t0)for v in Dq)and dot(table[a][b],t0)==1;count['positive_zero_R_third_geometry_contradictions']+=1
  else:
   ranks=[rank(table[q][1<<j]for j in range(8)),rank(table[q^64][1<<j]for j in range(8))]
   if sum(ranks)>8:
    assert c['reason']=='positive_universal_paired_A_required_weight_above_two'and(c['actual_rank_q'],c['actual_rank_q_plus_x'])==tuple(ranks)and c['necessary_paired_first_weight_lower']==sum(ranks)//2-2>2;count['positive_paired_A_geometry_contradictions']+=1
   else:
    assert sum(ranks)==8 and c['reason']=='retained_complete_original_R2_profile_context';ctx=contexts[c['physical_context_index']];assert(ctx['prior_physical_geometry_index'],ctx['rho_U_coordinates'])==key and set(ctx['full_original_R_B_and_C_plane'])==Dq;count['complete_refined_geometry_rho_contexts']+=1
 bases=d['all216_complete_original_R_B_C_basis_pairs'];bm={(r['physical_context_index'],tuple(r['full_original_R_B'])):r for r in bases};assert len(bm)==216
 badpair={(r['physical_context_index'],r['full_basis_pair_index'],tuple(r['original_R_A_U_coordinates'])):r for r in d['all144_positive_original_small_pair_space_exclusions']};badres={(r['physical_context_index'],r['full_basis_pair_index'],tuple(r['original_R_A_U_coordinates'])):r for r in d['all360_positive_original_common_first_Gamma_exclusions']};families={(r['physical_context_index'],r['full_basis_pair_index'],tuple(r['original_R_A_U_coordinates'])):r for r in d['all360_complete_original_T0_first_lift_families']}
 assert len(badpair)==144 and len(badres)==len(families)==360 and not(set(badpair)&set(badres))and not((set(badpair)|set(badres))&set(families))
 positives=d['all1224_positive_original_K_full_third_rank6_minors'];pm={(r['first_lift_family_index'],tuple(r['original_R_A_AnnS_coordinates'])):r for r in positives};assert len(pm)==1224;expected=set();allprofilekeys=set();rank6cells=0
 for ci,ctx in enumerate(contexts):
  assert ctx['physical_context_index']==ci;q=ctx['physical_first_kernel_q'];ub=ctx['physical_U_mod_x_basis'];ef=ctx['physical_first_completing_E_basis'];ab=ctx['physical_first_AnnS_mod_x_basis'];t0=ctx['physical_R_only_T0_input'];rho=ctx['rho_U_coordinates'];Gamma=ctx['forced_original_even_K_Gamma_plane'];Dq=set(ctx['full_original_R_B_and_C_plane']);qco=next(z for z in(1,2,3)if lin(ub,z)==q)
  assert len(ub)==len(ef)==2 and ab==ub+ef and not dot(rho,qco)and span(table[q][w]for w in WB)==Dq and len(Dq)==4
  ims=[table[u][w]for u,w in product(ub,VQ)];smallrows=[sum((v>>j&1)<<k for k,v in enumerate(ims))for j in range(8)];K=span(smallrows)
  Es={tuple(sorted(span(ps)))for ps in combinations(sorted(r1),4)if rank(ps)==4 and K<=span(ps)};assert len(Es)==3 and Es=={tuple(e)for e in ctx['all_three_permitted_small_pair_fourspaces']}
  PK=span(outer(rho,sum(dot(v,w)<<j for j,w in enumerate(VQ)))for v in Gamma);assert len(PK)==4
  for bb in combinations(sorted(Dq-{0}),2):
   r=bm[ci,bb];bi=r['full_basis_pair_index'];cc=r['full_original_R_C'];options=[cs for cs in permutations(Dq-{0},2)if all(table[q][w]==xor(c for b,c in zip(bb,cs)if dot(b,w))for w in WB)]
   assert len(options)==1 and tuple(cc)==options[0]and span(cc)==Dq and all(not dot(c,q)for c in cc);count['complete_full_R_B_C_basis_pairs']+=1
   for au in product([a for a in range(4)if dot(a,qco)],repeat=2):
    key=ci,bi,au;allprofilekeys.add(key);count['complete_original_R_U_profiles']+=1;products=[outer(a,sum(dot(c,w)<<j for j,w in enumerate(VQ)))for a,c in zip(au,cc)]
    if not any(all(p in E for p in products)for E in Es):
     r=badpair[key];witnesses=r['all_three_positive_pair_space_separators'];assert len(witnesses)==3 and{tuple(w['permitted_small_pair_fourspace'])for w in witnesses}==Es
     for w in witnesses:
      psi=w['positive_separating_functional6'];p=products[w['original_R_slot']];assert p==w['original_R_product']and dot(psi,p)==1 and all(not dot(psi,e)for e in w['permitted_small_pair_fourspace'])
     count['positive_small_pair_space_profile_exclusions']+=1;continue
    residual=[v^xor(p for p,b in zip(products,bb)if b>>j&1)for j,v in enumerate(smallrows)]
    if any(row not in PK for row in residual):
     r=badres[key];j,psi=r['physical_full_middle_coordinate'],r['positive_separating_functional6'];assert r['actual_R_subtracted_small_row6']==residual[j]and set(r['necessary_common_first_Gamma_plane'])==PK and dot(psi,residual[j])==1 and all(not dot(psi,p)for p in PK);count['positive_small_common_first_Gamma_exclusions']+=1;continue
    r=families[key];fid=r['first_lift_family_index'];cols=[b if dot(c,t0)else 0 for b,c in zip(bb,cc)];targets=[table[e][t0]for e in ef];solutions=[[z for z in range(4)if lin(cols,z)==t]for t in targets]
    assert all(solutions)and r['original_full_middle_T0_columns']==cols and r['actual_full_middle_targets']==targets and r['all_original_e0_first_words']==solutions[0]and r['all_original_e1_first_words']==solutions[1];count['complete_original_T0_first_lift_families']+=1
    for z0,z1 in product(*solutions):
     af=tuple(a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(au));key=fid,af;expected.add(key);r=pm[key];images=[table[a][w]^xor(c for av,b,c in zip(af,bb,cc)if(av>>i&1)and dot(b,w))for i,a in enumerate(ab)for w in WB]
     assert images==r['actual_R_subtracted_full_third_columns16']and rank(images)==6
     selected=r['positive_physical_first_middle_pair_indices'];coords=r['positive_full_third_coordinate_indices'];square=[[images[i]>>j&1 for j in coords]for i in selected]
     assert len(selected)==len(coords)==6 and square==r['positive_literal_six_by_six_minor']and rank(sum(v<<j for j,v in enumerate(row))for row in square)==6
     assert r['physical_context_index']==ci and r['full_basis_pair_index']==bi and r['necessary_original_K_full_third_span_upper5']==5 and r['positive_actual_full_third_image_lower6']==6 and r['all_original_R_full_S_first_shifts_free'];count['positive_complete_original_K_full_third_rank6_contradictions']+=1;rank6cells+=36
 assert allprofilekeys==set(badpair)|set(badres)|set(families)and expected==set(pm)and dict(count)==d['complete_obstruction_census']
 assert d['no_old_cross_rank_search_filter_used']and d['no_K_basis_or_invisible_original_lift_filter']and d['no_R_only_U_V_V_assumption']and d['full_original_R_B_and_C_fixed_only_by_proved_actual_two_term_matrix']and d['all_original_R_first_S_shifts_and_K_lifts_retained']
 assert d['complete_B8_H2_A1C3_excluded']and not d['selected_B8_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_B8_H2_A1C3_ORIGINAL_R2_AND_FULL_THIRD_RANK6_OBSTRUCTION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),complete_initial_geometry_rho_cases=468,positive_zero_vs_one_actual_witnesses=288,positive_paired_A_violations=108,retained_physical_contexts=72,all_exact_original_B_C_basis_pairs=216,all_original_first_U_profiles=864,positive_small_pair_space_exclusions=144,positive_common_first_Gamma_exclusions=360,complete_first_lift_families=360,complete_original_first_controls=1224,positive_actual_six_by_six_minors=1224,direct_positive_minor_cells=rank6cells,original_K_first_rank3_and_full_C_rank_upper5_used_on_correct_cross=True,full_original_R_B_and_C_previously_proved_fixed_Dq=True,all_full_first_S_shifts_and_invisible_K_lifts_preserved=True,no_subject_verifier_or_scratch_imported=True,primary_bytes_preserved=True,complete_B8_H2_A1C3_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
