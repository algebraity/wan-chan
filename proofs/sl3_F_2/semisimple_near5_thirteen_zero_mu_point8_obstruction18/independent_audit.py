"""Separate original G5 diagonal-dependence/two-image and full actual-point audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={'verify.py':'eb3c73124782d2c005bcb812691b6bd956cef43d6933ca32378aa5dba9dabad9','data.json':'e74411038a17c97e7832798fdc27764cd987375956313393de9da4909f3d3d51','README.md':'e8e9ec09615c2f5896198aeb69cf99d1e294b13f37ac88e56c281fef0119e2bc'}
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('zeroMu8_separate_legacy_graph',ROOT/gp);ps,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('zeroMu8_separate_sparse_actual',ROOT/mp);T,_=M.actual();assert all(T[a][a]==0 for a in range(256))
 prim=[M.matrix_rows(v)for v in[2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(M.lin([p[j]for p in prim],v)for j in range(3))
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and M.rank(T[v])==4};records={r['actual_SEM_center']:r for r in d['all28_actual_centers_E_images_and_kernel_point_obstructions']};assert set(records)==centers and len(centers)==28
 def checkminor(rows,r,cert):
  ri,ci=cert['row_indices'],cert['column_indices'];assert len(ri)==len(set(ri))==len(ci)==len(set(ci))==r and all(0<=j<len(rows)for j in ri)and all(0<=j<8 for j in ci)
  small=[sum(M.dot(rows[i],1<<c)<<j for j,c in enumerate(ci))for i in ri];assert small==cert['literal_binary_minor_rows']and M.rank(small)==r
 census=Counter();actualrows=minors=0;ownimagehash=hashlib.sha256()
 for x in sorted(centers,reverse=True):
  r=records[x];W={v for v in range(256)if T[x][v]==0};wb=M.physical_basis(W,[x]);N=M.ann(wb);rows=[T[a][b]for a in wb for b in wb];D=M.span(rows);assert len(W)==len(N)==16 and len(D)==8 and D&N=={0}
  assert {w for w in W if all(not M.dot(z,w)for z in D)}=={0,x}
  oldwb=r['physical_W_basis'];assert oldwb[0]==x and M.span(oldwb)==W and M.span(r['physical_N_basis'])==N and M.span(r['physical_D_basis'])==D and r['D_intersection_N_is_zero']
  mx=[T[1<<i][x]for i in range(8)];ww=[T[a][b]for a in oldwb for b in oldwb];assert mx==r['all8_actual_M_x_full_image_rows']and ww==r['all16_actual_W_W_full_output_rows']and M.span(mx)==N;checkminor(mx,4,r['actual_M_x_rank4_minor']);checkminor(ww,3,r['positive_D_rank3_minor']);minors+=2;actualrows+=24
  Es={tuple(sorted({w for w in W if not M.dot(a,w)},reverse=True))for a in M.ann([x])if any(M.dot(a,w)for w in W)};assert len(Es)==7
  oldEs={tuple(sorted(M.span(e['physical_E_basis']),reverse=True)):e for e in r['all7_actual_original_AH_line_E_contexts']};assert set(oldEs)==Es
  for Ekey in sorted(Es,reverse=True):
   E=set(Ekey);e=oldEs[Ekey];eb=M.physical_basis(E,[x]);assert len(E)==8 and len(eb)==3 and M.span([T[a][b]for a in eb for b in wb])==D
   assert T[eb[1]][eb[2]]!=0;ownimagehash.update(bytes([x,*eb,*wb,*sorted(D)]))
   a=e['one_full_line_representative'];word=sum(M.dot(a,w)<<i for i,w in enumerate(oldwb));assert word==e['original_AH_radical_line_word']and word and not word&1 and E=={w for w in W if not M.dot(a,w)}
   oldrows=[T[a][b]for a in e['physical_E_basis']for b in oldwb];assert oldrows==e['all12_actual_full_third_image_rows']and M.span(oldrows)==D;checkminor(oldrows,3,e['positive_rank3_minor']);w=e['positive_E_E_full_third_witness'];assert w['u']in E and w['v']in E and M.dot(T[w['u']][w['v']],w['w'])==w['actual_value']==1
   census['actual_E_image_and_nonzero_diagonal_core_contexts']+=1;actualrows+=12;minors+=1
  points={v['actual_kernel_point_candidate']:v for v in r['all15_original_BH_kernel_point_candidates']};assert set(points)==W-{0}
  for v in sorted(W-{0},reverse=True):
   p=points[v];mv=[T[1<<i][v]for i in range(8)];rk=M.rank(mv);assert rk in(4,6)and rk==p['actual_rank']and mv==p['all8_actual_M_v_full_third_rows']and all(not M.dot(z,v)for z in mv);checkminor(mv,rk,p['positive_actual_rank_minor']);o=p['positive_two_image_obstruction'];z=o['D_element'];assert z in D
   if v==x:
    assert o['case']=='CENTRAL_V_EQUALS_X'and M.span(mv)==N and o['actual_image_is_N'];w=o['physical_W_witness'];assert w in W and M.dot(z,w)==o['positive_D_not_N_value']==1 and all(not M.dot(row,w)for row in mv);census['central_rank4_points']+=1
   else:
    assert o['case']==('RANK6_EXCEEDS_FIVE_COLUMN_DEPENDENT_UPPER4'if rk==6 else'NONCENTRAL_RANK4_D_DETECTS_V')and o['physical_input_v']==v and M.dot(z,v)==o['positive_D_not_Ann_v_value']==1;census['regular_rank6_point_obstructions'if rk==6 else'noncentral_rank4_point_obstructions']+=1
   actualrows+=8;minors+=1
  census['actual_SEM_centers']+=1
 assert census==d['complete_actual_census']=={'actual_E_image_and_nonzero_diagonal_core_contexts':196,'central_rank4_points':28,'regular_rank6_point_obstructions':140,'noncentral_rank4_point_obstructions':252,'actual_SEM_centers':28}and actualrows==6384 and minors==672
 assert [[p,q]for p,q in product(range(1,5),repeat=2)if q>=3 and p+q<=4]==[[1,3]]and d['exact_original_h8_rank_profile']=={'other_point_weight_h':8,'A_H_radical_rank':1,'B_H_radical_rank':3,'remaining_G_slots':5}
 scalarcases=0
 for f,g in product(range(8),repeat=2):
  if all(not(M.dot(f,z)*M.dot(g,z))for z in range(8)):assert f==0 or g==0
  scalarcases+=1
 # Authenticate the generic original-column theorem, not its six-slot wrapper.
 kr=json.loads((ROOT/d['generic_kernel_receipt']).read_text());src=(ROOT/d['generic_Lean_source']).read_text();name=d['generic_Lean_theorem'];assert name.endswith('original_remainder_columns_dependent')and kr['exact_public_axiom_gates'][name]==sorted(STD)and kr['new_native_premises']==0
 pin(kr['rebuilt_olean_path'],kr['rebuilt_olean_sha256']);pin(kr['compile_log_path'],kr['compile_log_sha256']);log=(ROOT/kr['compile_log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log
 parsed={n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)};assert parsed==kr['exact_public_axiom_gates']and len(parsed)==3 and all(set(a)==STD for a in parsed.values())
 theorem=src.split('theorem original_remainder_columns_dependent',1)[1].split('/-- For six original remainder slots',1)[0]
 for token in('(D : Decomp n n n r) (J K : Finset (Fin r))','(hHW : H≤W)','(hOutside : ∀ t,t∉J','(hActive : ∀ t∈K','(hAlt : ∀ z∈H','(hNonzero : ∃ u∈H','¬LinearIndependent F2','linear_forms_zero_product_on_subspace H'):assert token in theorem,token
 assert '(hcard'not in theorem and d['generic_six_slot_wrapper_not_used']and d['same_full_original_G_C_span_upper']==4 and d['full_original_BH_span_rank']==7 and d['same_actual_E_W_full_output_D_rank']==3
 assert not d['near_point5_or_FLAG_at_v_or_mu1_reorientation_used']and d['complete_precise_zero_mu_otherC8_exclusion']and d['precise_zero_mu_other_C_point_lower_bound']==9 and not d['whole_zero_mu_branch_excluded']and not d['whole_general_SEM13_excluded']and d['global_rank_claim']is None and not d['production_admitted']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_ZERO_MU_OTHER_C8_ORIGINAL_G5_TWO_IMAGE_OBSTRUCTION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],authenticated_unique_file_pins=len(pins),actual_census=dict(census),all196_actual_E_domains_derived_without_rank_filter=True,all420_nonzero_original_BH_kernel_point_candidates_retained=True,all6384_literal_full_output_rows_recomputed=actualrows,all672_positive_actual_minors_directly_checked=minors,independent_descending_basis_E_image_stream_sha256=ownimagehash.hexdigest(),linear_forms_F2_three_space_cases_checked=scalarcases,generic_original_column_theorem_three_STD3_gates_and_completed_object_log_authenticated=True,generic_six_slot_wrapper_not_applied=True,original_J13_K_H8_remainder_G5_same_full_C_family_preserved=True,all_full_lifts_zero_projections_repeated_terms_and_central_v_equal_x_retained=True,near_B5_full_C_rank5_FLAG_or_mu1_transfer_not_used=True,precise_zero_mu_other_C_point_lower_bound=9,complete_dependency_graph=graph,whole_zero_mu_or_SEM13_excluded=False,no_subject_verifier_actual_helper_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
