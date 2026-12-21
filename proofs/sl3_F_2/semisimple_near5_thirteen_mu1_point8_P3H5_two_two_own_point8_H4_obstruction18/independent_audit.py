"""Independent exact original H4/B8 affine masks and K pair-relation minors."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='d0f4bee651ab91737194109beb1423b7841aa62bb425f71b7edfb963eb8c18b8'
DATA='98bc9b40d668d7905098c138b15b754aaf2050782304f92dc0f926b1b488c6f9'
DN='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18'
DP='b1b988d4b02f3dff4d1b4290036327f218b74f2b24d97887809ac566bc43ecd4'
SP='52d77cf8e896c9ad620232ed90b015cd2e32d645ca059253bb813e5583529613'
PEER='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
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
def ann(vs):return{z for z in range(256)if all(not dot(v,z)for v in vs)}
def impossible(cols,target):
 p={}
 for col in cols:
  v=col
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 v=target
 while v:
  b=v&-v
  if b not in p:return True
  v^=p[b]
 return False
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')}
 assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json');QH=P/DN
 assert sha(QH/'verify.py')==SP and sha(QH/'data.json')==DP and sha(QH/'independent_audit.py')==PEER
 peer=read(QH/'independent_audit.json');assert peer['audit_source_sha256']==PEER and peer['subject_source_sha256']==SP and peer['subject_data_sha256']==DP and peer['status'].endswith('PASS')
 # Reuse only the separately implemented independent physical tensor helper,
 # never either subject checker or its matrix/trace implementation.
 independent=load('B8H4_prior_independent_helper',QH/'independent_audit.py');table=independent.actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 G=load('B8H4_negative_independent_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 domain=read(QH/'data.json');local=domain['all441_complete_original_local_R4_prototypes'];contexts=domain['all744_complete_original_physical_Gamma_contexts'];controls=domain['all80520_complete_original_R_first_controls'];WB=(1,4,64,128)
 neg={r['original_R_first_control_index']:r for r in d['all80232_positive_original_full_N_affine_contradictions']};sur={r['original_R_first_control_index']:r for r in d['all288_relaxed_original_controls']};pos={r['original_R_first_control_index']:r for r in d['all288_positive_original_K_pair_relation_rank4_minors']}
 assert len(neg)==80232 and len(sur)==len(pos)==288 and set(sur)==set(pos)and not(set(neg)&set(pos))and set(neg)|set(pos)==set(range(80520))
 cache={};packed={};pairings=0;rebased=Counter();all_masks=[]
 def pack(matrix,third):
  key=matrix,third
  if key not in packed:packed[key]=sum(third<<(6*j)for j in range(16)if matrix>>j&1)
  return packed[key]
 def mt(mat,c,zb):return pack(mat,sum(dot(c,z)<<k for k,z in enumerate(zb)))
 def matrices(af,bb):return[sum(dot(b,w)<<(4*i+j)for i in range(4)for j,w in enumerate(WB)if a>>i&1)for a,b in zip(af,bb)]
 for ri,control in enumerate(controls):
  assert ri==control['original_R_first_control_index'];ci=control['physical_context_index'];ctx=contexts[ci];lr=local[control['original_local_R4_index']];ab=ctx['physical_first_AnnS_mod_x_basis'];af=control['original_A_R_AnnS_coordinates'];bb,cc=lr['full_original_B_R'],lr['full_original_C_R'];gam=ctx['forced_original_even_C_K_Gamma_basis'];nk=ctx['all_common_K_N_mod_Q_generators'];mats=control['known_original_K_Gamma_coefficient_matrices16']
  if ci not in cache:
   AQ=ann(ctx['actual_intrinsic_Q_basis']);zb=[];ss={0}
   for z in sorted(AQ):
    if z not in ss:zb.append(z);ss=span(zb)
   own=basis(AQ);actuals=[]
   for coords in(zb,own):actuals.append(sum(dot(table[a][w],z)<<(24*i+6*j+k)for i,a in enumerate(ab)for j,w in enumerate(WB)for k,z in enumerate(coords)))
   cache[ci]=(zb,own,*actuals)
  zb,own,actual,ownactual=cache[ci];rmats=matrices(af,bb)
  target=actual^xor(mt(m,c,zb)for m,c in zip(rmats,cc))^xor(mt(m,c,zb)for m,c in zip(mats,gam));cols=[mt(m,n,zb)for m in mats for n in nk]
  ownrhs=ownactual^xor(mt(m,c,own)for m,c in zip(rmats,cc))^xor(mt(m,c,own)for m,c in zip(mats,gam));owncols=[mt(m,n,own)for m in mats for n in nk]
  bad=impossible(owncols,ownrhs);rebased[rank(owncols),bad]+=1
  if ri in neg:
   r=neg[ri];mask=r['positive_nonzero_original_equation_XOR_mask'];assert r['physical_context_index']==ci and r['physical_third_AnnQ_basis']==zb
   assert r['full96_affine_target']==target and r['all4_original_common_K_full_N_variable_columns']==cols
   assert mask and mask<1<<96 and dot(mask,target)==1 and all(dot(mask,col)==0 for col in cols)and bad
   pairings+=5;all_masks.append(mask);continue
  assert not bad;r=sur[ri];assert r['physical_context_index']==ci and r['full96_affine_target']==target and r['all4_original_common_K_full_N_variable_columns']==cols and r['coefficient_rank']==rank(cols)
  r=pos[ri];ef=ctx['physical_first_completing_E_basis'];tb=ctx['physical_T_basis'];images=[]
  for i,e in enumerate(ef):
   for t in tb:images.append(table[e][t]^xor(b for a,b,c in zip(af,bb,cc)if(a>>(i+2)&1)and dot(c,t)))
  assert images==r['actual_R_subtracted_full_middle_images6']and rank(images)==4
  selected=r['positive_first_third_opposite_column_indices'];rows=r['positive_full_middle_coordinate_indices'];literal=r['positive_literal_first_third_input_pairs'];assert literal==[[ef[j//3],tb[j%3]]for j in selected]
  square=[[images[col]>>row&1 for col in selected]for row in rows];assert square==r['positive_literal_four_by_four_minor']and len(rows)==len(selected)==4 and rank(sum(v<<j for j,v in enumerate(line))for line in square)==4
  for row,line in zip(rows,square):
   for val,(a,t)in zip(line,literal):
    i=ef.index(a);assert val==(dot(table[a][1<<row],t)^xor((av>>(i+2)&1)*dot(b,1<<row)*dot(c,t)for av,b,c in zip(af,bb,cc)))
  assert all(not dot(b,64)for b in bb)and all(not dot(table[a][64],t)for a,t in product(ab,tb))
  assert all(r[k]for k in('positive_determinant_one','all4_original_K_B_values_at_x_one','actual_middle_x_slice_zero','original_R_B_values_at_x_all_zero','necessary_original_K_four_pair_sum_zero'))
  assert r['necessary_original_K_pair_span_upper3']==3 and r['positive_actual_pair_image_lower4']==4
 assert pairings==d['direct_positive_affine_pairings']==401160
 assert d['complete_obstruction_census']=={'all_original_first_controls':80520,'positive_AnnQ_inconsistencies':80232,'relaxed_consistent_controls':288,'positive_exact_K_pair_relation_contradictions':288}
 assert d['all_original_common_K_N_mod_Q_parameters_retained']==4 and d['full_original_R_B_and_C_fixed_only_by_separate_actual_minimal_crosses']and d['no_R_only_U_V_V_assumption']and d['no_K_basis_paired_C_or_full_B_K_search_filter_used']
 assert d['complete_B8_H4_A1C3_excluded']and not d['selected_B8_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_B8_H4_A1C3_ANNQ_AND_EXACT_ORIGINAL_PAIR_RELATION_OBSTRUCTION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),independent_domain_audit_source_sha256=PEER,independent_domain_audit_receipt_sha256=sha(QH/'independent_audit.json'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),complete_original_first_controls=80520,independently_rebuilt_positive96_row_masks=80232,direct_positive_equation_pairings=pairings,separate_descending_AnnQ_column_elimination_census=[dict(coefficient_rank=r,inconsistent=b,count=n)for(r,b),n in sorted(rebased.items())],all4_common_K_full_N_mod_Q_bits_retained=True,exact_original_K_all_ones_relation_controls=288,positive_actual_full_middle_four_by_four_minors=288,original_pair_relation_uses_BK_x1_BR_x0_actual_slice_zero=True,zero_and_repeated_original_K_pair_products_retained=True,no_subject_verifier_imported=True,primary_bytes_preserved=True,complete_B8_H4_A1C3_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
