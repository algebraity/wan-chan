"""Positive AnnQ and actual pair-relation obstruction for B8 H4 A1/C3."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DN='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18'
DP='b1b988d4b02f3dff4d1b4290036327f218b74f2b24d97887809ac566bc43ecd4';SP='52d77cf8e896c9ad620232ed90b015cd2e32d645ca059253bb813e5583529613'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 v=0
 for i,b in enumerate(bs):
  if z>>i&1:v^=b
 return v
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def span(vs):
 ss={0}
 for v in vs:
  if v not in ss:ss|={v^w for w in tuple(ss)}
 return ss
def basis(vs):
 out=[];ss={0}
 for v in sorted(vs):
  if v not in ss:out.append(v);ss=span(out)
 return out
def certificate(cols,target):
 piv={}
 for k in range(96):
  row=sum((c>>k&1)<<i for i,c in enumerate(cols));rhs=target>>k&1;mask=1<<k
  while row:
   j=row.bit_length()-1
   if j in piv:r,h,m=piv[j];row^=r;rhs^=h;mask^=m
   else:piv[j]=(row,rhs,mask);break
  else:
   if rhs:
    assert dot(mask,target)==1 and all(not dot(mask,c)for c in cols);return mask
 return None
def compute():
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins={str((P/DN/'data.json').relative_to(ROOT)):DP,str((P/DN/'verify.py').relative_to(ROOT)):SP,str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H4_negative_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8H4_negative_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rtab=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rtab[i][b]=rtab[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rtab[z.bit_length()-1])]
 d=read(P/DN/'data.json');locals=d['all441_complete_original_local_R4_prototypes'];contexts=d['all744_complete_original_physical_Gamma_contexts'];controls=d['all80520_complete_original_R_first_controls'];assert len(controls)==80520
 WB=[1,4,64,128];cache={};terms={};neg=[];sur=[];positive=[];counts=Counter();pairings=0
 def pack(m,c):
  key=m,c
  if key not in terms:terms[key]=sum(c<<(6*j)for j in range(16)if m>>j&1)
  return terms[key]
 def term(a,b,c,zb):return pack(sum(b<<(4*i)for i in range(4)if a>>i&1),sum(dot(c,z)<<k for k,z in enumerate(zb)))
 def mt(m,c,zb):return pack(m,sum(dot(c,z)<<k for k,z in enumerate(zb)))
 for r in controls:
  ri=r['original_R_first_control_index'];ci=r['physical_context_index'];c=contexts[ci];lr=locals[r['original_local_R4_index']]
  if ci not in cache:
   ab=c['physical_first_AnnS_mod_x_basis'];Q=span(c['actual_intrinsic_Q_basis']);zb=basis(z for z in range(256)if all(not dot(q,z)for q in Q));assert len(zb)==6
   actual=sum(dot(table[a][w],z)<<(24*i+6*j+k)for i,a in enumerate(ab)for j,w in enumerate(WB)for k,z in enumerate(zb));cache[ci]=(zb,actual)
  zb,actual=cache[ci];aa=r['original_A_R_AnnS_coordinates'];bb=lr['full_original_B_R'];cc=lr['full_original_C_R'];bc=[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in bb];gammas=c['forced_original_even_C_K_Gamma_basis'];nq=c['all_common_K_N_mod_Q_generators'];mats=r['known_original_K_Gamma_coefficient_matrices16']
  baseR=lin([term(a,b,g,zb)for a,b,g in zip(aa,bc,cc)],15);baseK=mt(mats[0],gammas[0],zb)^mt(mats[1],gammas[1],zb);target=actual^baseR^baseK;cols=[mt(m,n,zb)for m in mats for n in nq];assert len(cols)==4
  mask=certificate(cols,target);counts['all_original_first_controls']+=1
  if mask is not None:
   neg.append(dict(original_R_first_control_index=ri,physical_context_index=ci,physical_third_AnnQ_basis=zb,full96_affine_target=target,all4_original_common_K_full_N_variable_columns=cols,positive_nonzero_original_equation_XOR_mask=mask));pairings+=5;counts['positive_AnnQ_inconsistencies']+=1;continue
  counts['relaxed_consistent_controls']+=1;sur.append(dict(original_R_first_control_index=ri,physical_context_index=ci,coefficient_rank=rank(cols),full96_affine_target=target,all4_original_common_K_full_N_variable_columns=cols))
  ef=c['physical_first_completing_E_basis'];tb=c['physical_T_basis'];images=[]
  for i,e in enumerate(ef):
   for t in tb:
    residual=table[e][t]^lin(bb,sum(((a>>(i+2)&1)*dot(g,t))<<j for j,(a,g)in enumerate(zip(aa,cc))));images.append(residual)
  assert rank(images)==4 and all(not dot(b,64)for b in bb)and all(not dot(table[e][64],t)for e,t in product(ef,tb))
  selected=[]
  for j,v in enumerate(images):
   if rank([images[k]for k in selected]+[v])>len(selected):selected.append(j)
   if len(selected)==4:break
  coords=next(rs for rs in combinations(range(8),4)if rank(sum((images[col]>>row&1)<<k for k,col in enumerate(selected))for row in rs)==4)
  square=[[images[col]>>row&1 for col in selected]for row in coords];assert rank(sum(v<<j for j,v in enumerate(row))for row in square)==4
  literal_inputs=[[ef[col//3],tb[col%3]]for col in selected]
  for row,vals in zip(coords,square):
   for val,(e,t)in zip(vals,literal_inputs):
    ii=ef.index(e);assert val==(dot(table[e][1<<row],t)^(sum((a>>(ii+2)&1)*dot(b,1<<row)*dot(g,t)for a,b,g in zip(aa,bb,cc))&1))
  positive.append(dict(original_R_first_control_index=ri,physical_context_index=ci,actual_R_subtracted_full_middle_images6=images,positive_first_third_opposite_column_indices=selected,positive_literal_first_third_input_pairs=literal_inputs,positive_full_middle_coordinate_indices=list(coords),positive_literal_four_by_four_minor=square,positive_determinant_one=True,all4_original_K_B_values_at_x_one=True,actual_middle_x_slice_zero=True,original_R_B_values_at_x_all_zero=True,necessary_original_K_four_pair_sum_zero=True,necessary_original_K_pair_span_upper3=3,positive_actual_pair_image_lower4=4));counts['positive_exact_K_pair_relation_contradictions']+=1
 assert counts=={'all_original_first_controls':80520,'positive_AnnQ_inconsistencies':80232,'relaxed_consistent_controls':288,'positive_exact_K_pair_relation_contradictions':288}
 assert len(neg)==80232 and len(positive)==288 and pairings==401160
 return dict(scope='Complete B8H4G4activeW(A,C)13 original-factor exclusion insidepreciseP3H5active22; no wholeB8/branch/globalclaim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all80232_positive_original_full_N_affine_contradictions=neg,all288_relaxed_original_controls=sur,all288_positive_original_K_pair_relation_rank4_minors=positive,complete_obstruction_census=dict(counts),direct_positive_affine_pairings=pairings,all_original_common_K_N_mod_Q_parameters_retained=4,full_original_R_B_and_C_fixed_only_by_separate_actual_minimal_crosses=True,all_original_A_R_S_shifts_and_invisible_K_lifts_free=True,no_K_basis_paired_C_or_full_B_K_search_filter_used=True,no_R_only_U_V_V_assumption=True,complete_B8_H4_A1C3_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_B8_H4_A1C3_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_AnnQ_affine_contradictions=80232,positive_original_pair_relation_rank4_minors=288,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,complete_B8_H4_A1C3_excluded=True,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
