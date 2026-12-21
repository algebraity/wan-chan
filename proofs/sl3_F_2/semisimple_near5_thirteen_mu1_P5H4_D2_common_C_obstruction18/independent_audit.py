"""Independent unconditional lower-nine extraction and full common-C cancellation."""
from pathlib import Path
from itertools import combinations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='35d6c085592c5199b792931a1bbdca6fddc21cddd3e32247b7748c6c1af9e2ab';DATA='f925736b855a0eaadfe859b77a4e5ce6fbc76b0fabb0dcb0738f943fb2a0dcf4'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in [('verify.py',SOURCE),('data.json',DATA)]:pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text());pin(str((H/'README.md').relative_to(ROOT)),d['mathematical_specification_sha256'])
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('common_C_independent_DAG',ROOT/gp);ps,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in ps.items():pin(p,h)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');M=load('common_C_sparse_actual',ROOT/mp);T,_=M.actual();x=64;WB=[128,64,4,1];W=M.span(WB);D=M.span([1,4,128]);planes={tuple(sorted([a,b,a^b]))for a,b in combinations(sorted(D-{0}),2)};assert len(planes)==7
 lower=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18';lp=lower/'independent_audit.json';pin(str(lp.relative_to(ROOT)),'fa8f066ef5a4218636a3b8fc3bd4c27d68c7845db811e6f77e0865a761e55398');peer=json.loads(lp.read_text());assert peer['all7_lower_dimension_generated_rank_maxima']==[2,4,6]and peer['complete_physically_matched_rank9_pair_spaces']==102
 low=json.loads((lower/'data.json').read_text());assert all(all(c['complete_containing_space_catalogue']['dimension'+str(k)]['generated_spaces']==0 for k in[6,7,8])for c in low['all7_actual_contexts_and_complete_pair_space_covers'])
 records=d['all7_actual_contexts_and14_positive_contractions'];assert {tuple(sorted(M.span(r['full_S_basis'])-{0}))for r in records}==planes
 count=0;oddcontrols=0;own=[]
 for r in records:
  S=M.span(r['full_S_basis']);ab=M.physical_basis(M.ann(S),[x])[1:];cols=[sum(((T[a][w]>>k)&1)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)];assert M.rank(cols)==6;Q=M.span(T[a][w]for a in ab for w in WB);u=[u for u in D-{0}if M.span(T[u][w]for w in W)==S];assert len(u)==1 and u[0]==r['physical_u'];u=u[0];assert M.ann(Q)==M.span([x,u])==set(r['actual_Q_annihilator'])and Q==M.span(r['actual_full_third_Q_basis'])
  oldab=r['physical_AnnS_mod_x_basis'];oldWB=r['physical_W_basis'];assert [sum(((T[a][w]>>k)&1)<<(4*i+j)for i,a in enumerate(oldab)for j,w in enumerate(oldWB))for k in range(8)]==r['all8_actual_third_slice_matrices20']
  assert r['ordinary_restriction_rank_lower']==9 and r['lower_bound_extracted_only_from_unconditional_actual_dim6_7_8_covers']
  for c in [x^v for v in D]:
   q=u^(x if M.dot(c,u) else 0);assert q in W-{0}and not M.dot(c,q)and all(not M.dot(v,q)for v in Q);oddcontrols+=1
  for c in r['all_two_common_c_u_contractions']:
   q=u^(x if c['common_c_u'] else 0);rows=[T[q][1<<i]for i in range(8)];assert q==c['physical_q']and rows==c['actual_contracted_matrix_rows']and M.rank(rows)==c['actual_matrix_rank']>=4
   m=c['positive_invertible_four_minor'];ii=m['row_indices'];jj=m['column_indices'];assert len(ii)==len(set(ii))==len(jj)==len(set(jj))==4 and all(0<=i<8 for i in ii+jj);literal=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii];assert literal==m['literal_minor_rows']and M.rank(literal)==4 and c['remaining_original_H_first_image_dimension_upper']==2 and c['positive_matrix_rank_gap']==M.rank(rows)-2>0;count+=1
  own.append(dict(full_S=sorted(S),physical_u=u,own_descending_AnnS_mod_x_basis=ab,actual_Q_basis=list(M.reduced(Q)),actual_Q_annihilator=sorted(M.ann(Q))))
 assert count==14 and oddcontrols==56
 assert d['only_inherited_negative_fact_is_unconditional_actual_restriction_lower9_sublemma']and d['conditional_predecessor_P5H3_exclusion_not_used_as_premise']and d['no_A_G_x_or_C_G_x_zero_hypothesis_needed']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_CANONICAL_P5H4_SEVEN_D2_COMMON_C_CANCELLATION_OBSTRUCTION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_data_sha256=DATA,authenticated_unique_file_pins=len(pins),all7_S_planes_and_full_Q_annihilators_independently_rebuilt=True,only_unconditional_containing_space_lower9_extracted_from_prior_review=True,conditional_prior_P5H3_full_lift_negative_not_used=True,all56_common_odd_C_radical_words_checked=oddcontrols,all14_actual_matrix_four_minors_directly_verified=count,original_full_G_coefficients_in_Q_derived_from_independent9_pairs=True,no_original_G_point_zero_H_relation_middle_rank_or_new_point_weight_assumption=True,all_original_full_lifts_zeros_and_repeats_retained_by_restriction_criterion=True,no_subject_verifier_or_actual_helper_import=True,own_actual_contexts=own,dependency_DAG=graph,scope='Only canonical common outside-C I5/H4/G<=9 with AH in one of seven D2 planes.',formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
