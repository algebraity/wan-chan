"""Separate full-plane, original defect-map and ordered C8-role composition audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={'verify.py':'1b337cbcb608ac522e89ee981c9b81d6f8f7052ce94d1f1fe8c30775e1f564d4','data.json':'6cd81fcb42110a6668a2c297a23425c1e407299e6d1a864b9daaadf2b1a034a6','README.md':'b7c9142e10a8d024eeba41744456912d4e4d1452a894d017b8f675f370a3a802'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 start=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('commonH_separate_legacy_graph',ROOT/gp);ps,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('commonH_separate_sparse_geometry',ROOT/mp)
 W=M.span([128,64,4,1]);N=M.ann(W);D=M.span([128,4,1]);AX=M.ann([64]);planes={tuple(sorted((a,b,a^b),reverse=True))for a in sorted(AX-{0},reverse=True)for b in sorted(AX-{0},reverse=True)if a>b};assert len(planes)==2667
 subject={tuple(sorted(r['full_original_S_nonzero_vectors'],reverse=True)):r for r in d['all2667_full_original_S_plane_cases']};assert set(subject)==planes
 labels=['UNIVERSAL_ACTIVE_FIRST_LINE','ORIGINAL_FIRST_TWO','ORIGINAL_FIRST_THREE_NON_D','ORIGINAL_SEVEN_D_PLANES'];census=Counter();sets={v:set()for v in labels}
 for s in planes:
  inter=M.rank(({0,*s})&N);restriction=[sum(M.dot(a,w)<<j for j,w in enumerate([128,64,4,1]))for a in s];sr=M.rank(restriction);assert sr==2-inter
  code=labels[0]if inter==2 else labels[1]if inter==1 else labels[3]if set(s)<D else labels[2]
  r=subject[s];assert r['full_S_intersection_N_dimension']==inter and r['original_S_radical_restriction_rank']==sr and r['forced_original_active_first_rank']==1+sr and r['completed_original_leaf']==code;census[code]+=1;sets[code].add(s)
 assert [census[v]for v in labels]==[35,840,1785,7]and census==d['complete_full_S_geometric_census']
 leaves=[('semisimple_near5_thirteen_mu1_point8_P5H3_first_two_obstruction18','all840_original_full_S_and_actual_frame_contexts','full_original_AH_S_basis',labels[1]),('semisimple_near5_thirteen_mu1_point8_P5H3_first_three_J7_obstruction18','all1785_original_full_S_and_actual_frame_contexts','full_original_AH_S_basis',labels[2]),('semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18','all7_actual_contexts_and_complete_pair_space_covers','full_S_basis',labels[3])]
 for name,key,skey,label in leaves:
  leaf=json.loads((H.parent/name/'data.json').read_text());assert {tuple(sorted(M.span(c[skey])-{0},reverse=True))for c in leaf[key]}==sets[label]
 # Independent all256 maps from a four-dimensional domain to a full S2;
 # keep every surjective map, including zero/repeated projected columns.
 maps=[q for q in product(range(3,-1,-1),repeat=4)if len(M.span(q))==4];assert len(maps)==210
 even=[w for w in range(15,-1,-1)if not M.dot(w,4)];odd=[w for w in range(15,-1,-1)if M.dot(w,4)];rankcensus=Counter();stream=hashlib.sha256()
 for u,v in product(even,repeat=2):
  sr=M.rank([u,v])
  for q in maps:
   for a5 in odd:
    active=[a5]+[a5^M.lin([u,v],z)for z in q]+[u^v,v,u];ar=M.rank(active);assert ar==1+sr;rankcensus[f'S_W_rank{sr}_active_rank{ar}']+=1;stream.update(bytes([u,v,*q,a5,ar]))
 assert sum(rankcensus.values())==107520 and rankcensus==d['all107520_original_defect_and_A5_restriction_cases']
 pairs=sorted([a,b]for a,b in product(range(1,5),repeat=2)if a+b<=4);after=[p for p in pairs if p[0]>=2];assert pairs==d['all_ordered_positive_active_otherC8_rank_pairs']and after==d['after_prior_first_rank_one_exclusion']==[[2,1],[2,2],[3,1]]
 rolekeys=set()
 for r in d['all3_completed_original_otherC8_rank_role_maps']:
  p=r['original_ordered_active_ranks'];assert p in after and tuple(p)not in rolekeys;rolekeys.add(tuple(p));assert (r['original_source'],r['original_selected'],r['original_other'],r['original_other_point'])==('A','B','C',8)
  assert r['completed_original_leaf']==('COMPLETED_ACTIVE_TWO_TWO'if p==[2,2]else'COMPLETED_COMMON_SELECTED_H_LINE')and (p==[2,2]or p[1]==1)
 assert rolekeys==set(map(tuple,after))
 for token in('entire_precise_mu1_common_selected_H_line_excluded','entire_precise_mu1_otherC8_excluded','selected_own_B_point_unrestricted','no_new_original_mode_swap_or_point5_guard','all_full_factors_N_lifts_projected_zeros_and_repeats_retained','mu_zero_not_covered'):assert d[token]
 assert d['precise_mu1_other_C_point_lower_bound']==9 and d['original_selected_active_radical_rank_lower']==d['original_first_active_radical_rank_lower']==2 and not d['whole_general_SEM13_excluded']and not d['production_admitted']and d['global_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_MU1_COMMON_H_LINE_AND_OTHER_C8_ORIGINAL_FACTOR_COMPOSITION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],authenticated_unique_file_pins=len(pins),all2667_full_original_S_planes_rebuilt=True,complete_plane_census=dict(census),all2632_physical_original_leaf_S_domains_match=True,all210_original_full_surjective_defect_maps_included=True,all107520_defect_projection_and_odd_A5_cases=dict(rankcensus),own_complete_original_active_rank_stream_sha256=stream.hexdigest(),all3_exact_original_ordered_C8_role_maps_checked=True,complete_dependency_graph=graph,entire_precise_mu1_common_selected_H_line_excluded=True,precise_mu1_active_first_and_selected_radical_rank_lowers=[2,2],precise_mu1_other_C_point_lower_bound=9,no_new_selected_own_point_lower_or_mode_swap=True,all_original_full_lifts_zero_projections_and_repetitions_retained=True,zero_mu_not_covered=True,whole_SEM13_excluded=False,no_subject_verifier_helper_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
