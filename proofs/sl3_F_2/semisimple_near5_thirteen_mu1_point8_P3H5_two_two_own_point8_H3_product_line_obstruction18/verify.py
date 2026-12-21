"""Positive full original lift masks for every H3/B8 A1C3 product-line control."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DN='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H3_product_line_R_domain18'
DP='05c84078192d51975311292430686b054a5136cf0d5bba42f69b0eb1671c4230';SP='5c318cb56eca87500ee30d7524799cc3c14b51825a97ac0109d30afbb4a53fee'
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
def dual_certificate(columns,target):
 # Eliminate only the ten 96-bit columns. Back-substitute one nonpivot
 # output coordinate to get an actual equation-XOR mask, then verify it.
 piv={}
 for col in columns:
  while col:
   p=col.bit_length()-1
   if p in piv:col^=piv[p]
   else:piv[p]=col;break
 residual=target
 for p in sorted(piv,reverse=True):
  if residual>>p&1:residual^=piv[p]
 assert residual,'A complete original affine lift family satisfies the block'
 mask=residual&-residual
 for p in sorted(piv):
  if dot(mask,piv[p]):mask^=1<<p
 assert mask and all(not dot(mask,col)for col in columns)and dot(mask,target)==1
 return mask,len(piv)
def compute():
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins={str((P/DN/'data.json').relative_to(ROOT)):DP,str((P/DN/'verify.py').relative_to(ROOT)):SP,str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H3d1_negative_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8H3d1_negative_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rt[z.bit_length()-1])]
 d=read(P/DN/'data.json');locals=d['all1764_complete_original_local_R3_profiles'];contexts=d['all744_literal_universal_physical_Gamma_contexts'];controls=d['all287280_complete_original_R_first_controls'];assert len(controls)==287280 and d['no_beta_in_Gamma_premise']
 WB=[1,4,64,128];cache={};packed={};outercache={};records=[];counts=Counter();pairings=0;digest=hashlib.sha256()
 def omat(a,b):
  if(a,b)not in outercache:outercache[a,b]=sum(b<<(4*i)for i in range(4)if a>>i&1)
  return outercache[a,b]
 def pack(m,c):
  if(m,c)not in packed:packed[m,c]=sum(c<<(6*j)for j in range(16)if m>>j&1)
  return packed[m,c]
 def term(a,b,c,zb):return pack(omat(a,b),sum(dot(c,z)<<j for j,z in enumerate(zb)))
 def mt(m,c,zb):return pack(m,sum(dot(c,z)<<j for j,z in enumerate(zb)))
 for r in controls:
  ri=r['original_R_first_control_index'];ci=r['physical_context_index'];c=contexts[ci];lr=locals[r['original_local_R3_index']]
  if ci not in cache:
   ab=c['physical_first_AnnS_mod_x_basis'];Q=span(c['actual_intrinsic_Q_basis']);zb=basis(z for z in range(256)if all(not dot(q,z)for q in Q));assert len(zb)==6
   actual=sum(dot(table[a][w],z)<<(24*i+6*j+k)for i,a in enumerate(ab)for j,w in enumerate(WB)for k,z in enumerate(zb));cmats=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in c['physical_Gamma_dual_inputs_in_T']];assert cmats==c['cached_actual_Gamma_coefficient_matrices16'];cache[ci]=(zb,actual,cmats)
  zb,actual,cmats=cache[ci];aa=r['original_A_R_AnnS_coordinates'];bb=lr['original_B_R_W_coordinates'];cc=lr['original_C_R_D_parts'];gammas=c['forced_original_even_C_K_Gamma_basis'];nq=c['all_common_K_N_mod_Q_generators'];mats=r['known_original_K_Gamma_coefficient_matrices16']
  assert mats==[base^lin([omat(a,b)if dot(g,t)else 0 for a,b,g in zip(aa,bb,cc)],7)for base,t in zip(cmats,c['physical_Gamma_dual_inputs_in_T'])]
  target=actual^lin([term(a,b,g,zb)for a,b,g in zip(aa,bb,cc)],7)^mt(mats[0],gammas[0],zb)^mt(mats[1],gammas[1],zb);columns=[term(a,b,n,zb)for a,b in zip(aa,bb)for n in nq]+[mt(m,n,zb)for m in mats for n in nq];assert len(columns)==10
  mask,rk=dual_certificate(columns,target);counts['positive_original_full_N_systems']+=1;counts['coefficient_rank_'+str(rk)]+=1;pairings+=11
  for col in columns+[target]:digest.update(col.to_bytes(12,'little'))
  records.append(dict(original_R_first_control_index=ri,positive_nonzero_original96_equation_XOR_mask=mask,coefficient_rank=rk,augmented_rank=rk+1))
 assert counts=={'positive_original_full_N_systems':287280,'coefficient_rank_8':42120,'coefficient_rank_10':245160}and pairings==3160080
 return dict(scope='Complete originalB8H3A1C3activeproductline exclusion, Gamma2/bothbetaincidencesretained; productplane/wholeB8/branch/globalopen.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all287280_positive_original_full_N_equation_contradictions=records,complete_obstruction_census=dict(counts),direct_positive_original_mask_pairings=pairings,all_literal96_column_and_target_bytes_sha256=digest.hexdigest(),digest_convention='For each original control in order, ten96bitcolumns then96bittarget, each12littleendianbytes.',actual_original_full_coefficient_equations=96*287280,visible_original_R_C_N_mod_Q_parameters=6,visible_common_K_Gamma_lift_N_mod_Q_parameters=4,invisible_original_R_Q_parameters_remain_free=6,all_original_full_R_C_N_parameters_retained=12,all_original_first_S_shifts_and_invisible_K_lifts_free=True,active_original_K_product_rank=1,active_original_K_third_W_rank=2,no_beta_in_Gamma_premise=True,no_alpha_c_equality_or_K_factorization_filter=True,H3_B8_A1C3_product_line_excluded=True,H3_B8_A1C3_product_plane_excluded=False,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_B8_H3_A1C3_PRODUCT_LINE_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_original96_equation_masks=287280,direct_positive_mask_pairings=3160080,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,H3_B8_A1C3_product_line_excluded=True,H3_B8_A1C3_product_plane_excluded=False,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
