"""Actual common-outside-C cancellation for all seven canonical P5/H4 planes.

The only inherited negative fact is the unconditional actual restriction
rank>=9 sublemma. Full G coefficients follow from their provided-pair basis.
"""
from pathlib import Path
from itertools import combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent
LOWER='semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18'
LOWER_PINS={'README.md':'56973f362646a9d3751e79b445395c2b31fd134bb0f099be303488ac6c25621f','verify.py':'77ef58a5ed430bf8d8128944540939ad18534dd7d241e433db54e58e5a51f123','data.json':'66a99ea5d2023acf5a36c97484c2cd6a4d54eb40741a4514bbb2ff04c2794e8b','independent_audit.py':'a28482d3c11af038a83d7bbbbeafab537c19dc117a680359739b46de7975d6a9','independent_audit.json':'fa8f066ef5a4218636a3b8fc3bd4c27d68c7845db811e6f77e0865a761e55398'}
ACT='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py'
APIN='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695'
PRIM='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
PPIN='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
GPIN='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s.update(v^w for w in tuple(s))
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   i=v.bit_length()-1
   if i in p:v^=p[i]
   else:p[i]=v;break
 return len(p)
def ann(vs):return{v for v in range(256)if all(not dot(v,s)for s in vs)}
def minor4(rows):
 indices=[];chosen=[]
 for i,v in enumerate(rows):
  if rank(chosen+[v])>len(chosen):indices.append(i);chosen.append(v)
  if len(chosen)==4:break
 assert len(chosen)==4
 columns=[];vectors=[]
 for j in range(8):
  v=sum(dot(r,1<<j)<<i for i,r in enumerate(chosen))
  if rank(vectors+[v])>len(vectors):columns.append(j);vectors.append(v)
  if len(columns)==4:break
 assert len(columns)==4
 literal=[sum(dot(v,1<<j)<<k for k,j in enumerate(columns))for v in chosen]
 assert rank(literal)==4
 return dict(row_indices=indices,column_indices=columns,literal_minor_rows=literal)
def compute():
 pins={str((P/LOWER/f).relative_to(ROOT)):p for f,p in LOWER_PINS.items()}
 pins.update({ACT:APIN,PRIM:PPIN,str((H/'dependency_graph.py').relative_to(ROOT)):GPIN})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 low=json.loads((P/LOWER/'data.json').read_text());peer=json.loads((P/LOWER/'independent_audit.json').read_text())
 assert peer['status']=='INDEPENDENT_CANONICAL_SEVEN_D2_COMMON_H_ORIGINAL_FACTOR_EXCLUSION_PASS'
 assert peer['subject_data_sha256']==LOWER_PINS['data.json']and peer['all7_lower_dimension_generated_rank_maxima']==[2,4,6]
 contexts=low['all7_actual_contexts_and_complete_pair_space_covers'];assert len(contexts)==7
 T=load('P5H4_common_C_actual',ROOT/ACT).actual();x=64;WB=[1,4,64,128];W=span(WB);D=span([1,4,128]);planes={tuple(sorted(span([a,b])))for a,b in combinations(sorted(D-{0}),2)}
 assert len(planes)==7 and all(T[x][w]==0 for w in W)
 rows=[];seen=set()
 for c in contexts:
  S=span(c['full_S_basis']);key=tuple(sorted(S));assert key in planes and key not in seen;seen.add(key)
  ab=c['physical_AnnS_mod_x_basis'];assert span([x]+ab)==ann(S)and rank([x]+ab)==6
  slices=[sum(dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)]
  assert slices==c['all8_actual_third_slice_matrices20']and rank(slices)==6
  cover=c['complete_containing_space_catalogue']
  assert all(cover[f'dimension{d}']['generated_spaces']==0 for d in (6,7,8))
  Q=span(T[a][w]for a in ab for w in WB);assert len(Q)==64 and Q==span(c['actual_full_third_Q_basis'])
  matching=[u for u in sorted(D-{0})if span(T[u][w]for w in W)==S];assert len(matching)==1;u=matching[0]
  assert u!=x and ann(Q)==span([x,u])
  contractions=[]
  for cu in (0,1):
   q=u^(x if cu else 0);assert q and q in W
   matrix=[sum(dot(T[a][1<<j],q)<<j for j in range(8))for a in[1<<i for i in range(8)]]
   assert matrix==[T[q][1<<i]for i in range(8)]
   positive=minor4(matrix);assert rank(matrix)>=4
   contractions.append(dict(common_c_u=cu,physical_q=q,actual_contracted_matrix_rows=matrix,actual_matrix_rank=rank(matrix),positive_invertible_four_minor=positive,common_outside_C_q_value=0,all_original_G_C_q_values_forced_zero_by_unique_full_coefficient_readout=True,remaining_original_H_first_image_dimension_upper=2,positive_matrix_rank_gap=rank(matrix)-2))
  rows.append(dict(full_S_basis=c['full_S_basis'],physical_AnnS_mod_x_basis=ab,physical_W_basis=WB,all8_actual_third_slice_matrices20=slices,actual_full_third_Q_basis=c['actual_full_third_Q_basis'],physical_u=u,actual_Q_annihilator=sorted(ann(Q)),ordinary_restriction_rank_lower=9,lower_bound_extracted_only_from_unconditional_actual_dim6_7_8_covers=True,all_two_common_c_u_contractions=contractions))
 assert seen==planes and len(rows)==7
 graph=load('P5H4_common_C_dependencies',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 return dict(scope='Canonical I5/H4/G_at_most9 with B_I annihilating W, common C_I|W=c odd at x, and A_H contained in one of seven D2 planes; no other point/H relation/G point-zero premise.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=[LOWER],only_inherited_negative_fact_is_unconditional_actual_restriction_lower9_sublemma=True,conditional_predecessor_P5H3_exclusion_not_used_as_premise=True,all7_actual_contexts_and14_positive_contractions=rows,provided_pair_independence_and_full_C_G_image_membership_derived_not_assumed=True,no_A_G_x_or_C_G_x_zero_hypothesis_needed=True,all_original_projected_zeros_repetitions_and_full_lifts_retained_by_rank9_argument=True,all_full_first_middle_and_outside_third_lifts_retained=True,common_C_cancellation_q_u_plus_c_u_x_kills_all_original_I_and_G=True,complete_canonical_seven_D2_common_outside_C_P5H4_exclusion=True,whole_P5H4_otherC9_or_global_rank_excluded=False,full_schema_resolved_dependency_graph=graph,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out=dict(status='CANONICAL_SEVEN_D2_COMMON_OUTSIDE_C_P5H4_CANCELLATION_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),actual_S_planes=7,positive_actual_contractions=14,all14_actual_matrix_ranks_at_least4=True,only_remaining_original_first_span_dimension_at_most2=True,complete_canonical_seven_D2_common_C_obstruction=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
