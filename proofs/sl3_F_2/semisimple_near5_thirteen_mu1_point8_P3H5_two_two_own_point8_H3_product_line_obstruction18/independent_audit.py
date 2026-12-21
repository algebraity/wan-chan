"""Separate actual-coefficient validation of all frozen H3 product-line masks.

The reviewer authored the earlier exploratory candidate.  This is a separate
finite curation implementation; the independent mathematical review is root's.
No primary verifier, exporter, solver or exploratory source is imported.
"""
from pathlib import Path
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='9dd331a52efcaacbe9219dadb24c85d76434ac76359be0e378839289e797c71d'
DATA='010071c86ed318fd6eadb568cb1e72dac30b425c3359eef5bb2b1879bdb5277d'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 o=0
 for v in vs:o^=v
 return o
def closure(vs):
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
def canonical_basis(vs):
 b=[];s={0}
 for v in sorted(vs):
  if v not in s:b.append(v);s=closure(b)
 return b
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('H3d1_mask_separate_actual',hp).actual()
 dp=P/(PRE+'own_point8_H3_product_line_R_domain18');assert sha(dp/'data.json')=='05c84078192d51975311292430686b054a5136cf0d5bba42f69b0eb1671c4230';assert sha(dp/'independent_audit.py')=='6adfa4286d3c39316eedc9b77dc3d031434e373171d0917014d59b761aee095b';dr=read(dp/'independent_audit.json');assert dr['status']=='SEPARATE_COMPLETE_H3_B8_A1C3_PRODUCT_LINE_ORIGINAL_R3_DOMAIN_AUDIT_PASS';dom=read(dp/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('H3d1_mask_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 WB=(1,4,64,128);contexts=dom['all744_literal_universal_physical_Gamma_contexts'];local=dom['all1764_complete_original_local_R3_profiles'];controls=dom['all287280_complete_original_R_first_controls'];records=d['all287280_positive_original_full_N_equation_contradictions'];assert len(records)==len(controls)==287280
 # Form coefficient tensors directly in the documented original input bases.
 # A product bit occupies (first_i,middle_j,third_k), with third fastest.
 caches={};tensors={};matrices={};counts=Counter();digest=hashlib.sha256();pairings=0
 def pair(a,b):
  if(a,b)not in matrices:matrices[a,b]=xor(1<<(4*i+j)for i in range(4)for j in range(4)if(a>>i&1)and(b>>j&1))
  return matrices[a,b]
 def tensor(m,c):
  if(m,c)not in tensors:tensors[m,c]=xor(1<<(6*j+k)for j in range(16)for k in range(6)if(m>>j&1)and(c>>k&1))
  return tensors[m,c]
 for control,cert in zip(controls,records):
  ri=control['original_R_first_control_index'];assert cert['original_R_first_control_index']==ri;ci=control['physical_context_index'];ctx=contexts[ci];lr=local[control['original_local_R3_index']]
  if ci not in caches:
   first=ctx['physical_first_AnnS_mod_x_basis'];Q=ctx['actual_intrinsic_Q_basis'];third=canonical_basis(z for z in range(256)if all(not dot(q,z)for q in Q));assert len(first)==4 and len(third)==6
   target0=xor(1<<(24*i+6*j+k)for i,a in enumerate(first)for j,w in enumerate(WB)for k,z in enumerate(third)if dot(table[a][w],z))
   known=[xor(1<<(4*i+j)for i,a in enumerate(first)for j,w in enumerate(WB)if dot(table[a][w],t))for t in ctx['physical_Gamma_dual_inputs_in_T']];assert known==ctx['cached_actual_Gamma_coefficient_matrices16']
   caches[ci]=(third,target0,known)
  third,target0,known=caches[ci];a=control['original_A_R_AnnS_coordinates'];b=lr['original_B_R_W_coordinates'];c=lr['original_C_R_D_parts'];R=[pair(aa,bb)for aa,bb in zip(a,b)];M=[v^xor(m for m,cc in zip(R,c)if dot(cc,t))for v,t in zip(known,ctx['physical_Gamma_dual_inputs_in_T'])];assert M==control['known_original_K_Gamma_coefficient_matrices16']
  encode=lambda cc:sum(dot(cc,z)<<k for k,z in enumerate(third))
  target=target0^xor(tensor(m,encode(cc))for m,cc in zip(R,c))^xor(tensor(m,encode(g))for m,g in zip(M,ctx['forced_original_even_C_K_Gamma_basis']))
  nq=ctx['all_common_K_N_mod_Q_generators'];assert len(nq)==2
  columns=[tensor(m,encode(n))for m in R+M for n in nq];assert len(columns)==10
  mask=cert['positive_nonzero_original96_equation_XOR_mask'];assert 0<mask<(1<<96)and all(not dot(mask,v)for v in columns)and dot(mask,target)==1
  rk=rank(columns);assert cert['coefficient_rank']==rk and cert['augmented_rank']==rank(columns+[target])==rk+1
  counts[rk]+=1;pairings+=len(columns)+1
  for v in columns+[target]:digest.update(v.to_bytes(12,'little'))
 assert counts=={8:42120,10:245160}and pairings==3160080 and digest.hexdigest()==d['all_literal96_column_and_target_bytes_sha256']
 assert d['visible_original_R_C_N_mod_Q_parameters']==6 and d['visible_common_K_Gamma_lift_N_mod_Q_parameters']==4 and d['all_original_full_R_C_N_parameters_retained']==12 and d['invisible_original_R_Q_parameters_remain_free']==6
 assert d['no_beta_in_Gamma_premise']and d['all_original_first_S_shifts_and_invisible_K_lifts_free']and d['H3_B8_A1C3_product_line_excluded']and not d['H3_B8_A1C3_product_plane_excluded']and not d['selected_B8_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='SEPARATE_COMPLETE_H3_B8_A1C3_PRODUCT_LINE_ORIGINAL_COEFFICIENT_OBSTRUCTION_AUDIT_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),domain_separate_audit_receipt_sha256=sha(dp/'independent_audit.json'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),actual96_coordinate_equation_systems=287280,actual_tensor_coefficients=96*287280,positive_mask_pairings=pairings,coefficient_rank_census={str(k):v for k,v in sorted(counts.items())},literal_column_and_target_digest=digest.hexdigest(),visible_original_R_C_N_mod_Q_bits=6,visible_common_K_N_mod_Q_bits=4,invisible_original_R_Q_bits_free=6,all12_original_R_N_bits_and_all_first_S_shifts_retained=True,no_beta_in_Gamma_premise=True,no_subject_verifier_exporter_or_scratch_imported=True,reviewer_authored_original_exploratory_candidate=True,independent_root_mathematical_review_remains_separate=True,primary_bytes_preserved=True,product_line_excluded=True,product_plane_excluded=False,selected_B8_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
