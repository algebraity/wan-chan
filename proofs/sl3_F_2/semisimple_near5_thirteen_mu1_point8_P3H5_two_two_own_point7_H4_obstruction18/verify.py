"""Complete h4/g3 B7 obstruction: positive AnnQ linear certificates and 24 exact support witnesses."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_H4_R_lifts18':('3dee3014ca06818e9a669b4276959874fa899956644108b72b50f47d1b0b8267','54e3bb95046111abc7dbf2ed27ee98b41944bd880fc7f386e3983f18ac496ea7'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_form18':('eb26cbe51afdfc6ca0cfa9693ac776d172cbfe3466d37058c560917ce127b58d','888772ae0e5cb4b89af81d1b5ba5b71dd73735b6106adcaad503abdc990d0134')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def module(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def span(vs):
 ss={0}
 for v in vs:ss|={v^w for w in tuple(ss)}
 return ss
def basis(vs):
 out=[];ss={0}
 for v in sorted(vs):
  if v not in ss:out.append(v);ss|={v^w for w in tuple(ss)}
 return out
def lin(bs,z):
 out=0
 for i,b in enumerate(bs):
  if z>>i&1:out^=b
 return out
def certificate(cols,target):
 piv={}
 for k in range(96):
  row=sum(((c>>k)&1)<<i for i,c in enumerate(cols));rhs=target>>k&1;mask=1<<k
  while row:
   j=row.bit_length()-1
   if j in piv:r,h,m=piv[j];row^=r;rhs^=h;mask^=m
   else:piv[j]=(row,rhs,mask);break
  else:
   if rhs:
    assert mask and dot(mask,target)==1 and all(not dot(mask,c)for c in cols)
    return mask
 return None
def solve(cols,target):
 piv={}
 for i,col in enumerate(cols):
  mask=1<<i
  while col:
   j=col.bit_length()-1
   if j in piv:c,m=piv[j];col^=c;mask^=m
   else:piv[j]=(col,mask);break
 out=0
 while target:
  j=target.bit_length()-1
  if j not in piv:return None,len(piv)
  c,m=piv[j];target^=c;out^=m
 return out,len(piv)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=module('H4_final_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=module('H4_final_actual',hp)
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 rd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_H4_R_lifts18/data.json');controls=rd['all50352_complete_original_R_AnnS_first_lift_controls'];assert len(controls)==50352
 WB=[1,4,64,128];nb=[2,8,16,32];qcache={};ccache={};tcache={};acache={};neg=[];sur=[];final=[];counts=Counter();pairings=0
 def term(a,b,c,Q):
  ck=Q,c
  if ck not in ccache:ccache[ck]=sum(dot(c,t)<<j for j,t in enumerate(qcache[Q]))
  cc=ccache[ck];tk=a,b,cc
  if tk not in tcache:tcache[tk]=sum(cc<<(6*(4*i+j))for i,j in product(range(4),repeat=2)if(a>>i&1)and(b>>j&1))
  return tcache[tk]
 for ri,r in enumerate(controls):
  Q=tuple(sorted(span(r['actual_K_point_Q_basis'])))
  if Q not in qcache:qcache[Q]=basis(t for t in range(256)if all(not dot(q,t)for q in Q))
  tb=qcache[Q];assert len(tb)==6;ab=r['physical_first_basis_U_E'];aa=r['full_R_first_restriction_profiles'];Bfull=r['full_original_B_R'];bb=[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in Bfull];ds=r['full_original_C_D_parts'];Y=r['full_K_gamma_coefficient_columns'];yy=[sum(dot(y,w)<<j for j,w in enumerate(WB))for y in Y];gamma=r['forced_active_C_even_W_line'];ak=tuple(ab),Q
  if ak not in acache:acache[ak]=sum(A.tr(u,w,t)<<(24*i+6*j+k)for i,u in enumerate(ab)for j,w in enumerate(WB)for k,t in enumerate(tb))
  baseR=lin([term(a,b,c,Q)for a,b,c in zip(aa,bb,ds)],31);baseGamma=term(4,yy[0],gamma,Q)^term(8,yy[1],gamma,Q);target=acache[ak]^baseR^baseGamma
  cgens=[[g>>(8*i)&255 for i in range(5)]for g in r['complete_full_C_N_generators40']];colsR=[lin([term(a,b,c,Q)for a,b,c in zip(aa,bb,cg)],31)for cg in cgens];cols=colsR+[term(4,yy[0],n,Q)^term(8,yy[1],n,Q)for n in nb];assert len(cols)in(4,8)
  wit=certificate(cols,target);counts['systems']+=1
  if wit is not None:
   assert dot(wit,target)==1 and all(not dot(wit,c)for c in cols);pairings+=len(cols)+1;counts['positive_linear_contradictions']+=1
   neg.append(dict(original_full_A_control_index=ri,physical_third_AnnQ_basis=tb,full96_actual_target_after_original_R_and_gamma_parts=target,all96_original_full_N_parameter_columns=cols,nonzero_original_equation_XOR_mask=wit,parameter_count=len(cols)));continue
  sol,rank=solve(cols,target);assert sol is not None and lin(cols,sol)==target;counts['relaxed_consistent']+=1
  assert r['quotient_rank']==1 and not r['complete_full_C_N_generators40']
  a=r['rank1_K_first_E_profile'];uv=next(z for z in(1,2,3)if not dot(a,z));u=lin(ab[2:],uv);qb=im(u,64);assert qb and qb in set(Q)
  vals=[]
  for w in WB:
   residual=im(u,w)^lin(ds,sum(dot(ai,uv<<2)*dot(bi,w)<<j for j,(ai,bi)in enumerate(zip(aa,Bfull))))
   for t in range(256):
    if not dot(qb,t)and dot(residual,t):vals.append((w,t,residual))
  assert vals;w,t,residual=vals[0]
  literal=A.tr(u,w,t)^(sum(dot(ai,uv<<2)*dot(bi,w)*dot(ci,t)for ai,bi,ci in zip(aa,Bfull,ds))&1);assert literal==1 and dot(qb,t)==0 and dot(residual,t)==1
  sur.append(dict(original_full_A_control_index=ri,parameter_count=len(cols),coefficient_rank=rank,one_relaxed_solution_bits=sol,physical_third_AnnQ_basis=tb))
  final.append(dict(original_full_A_control_index=ri,rank1_K_repeated_first_E_profile=a,physical_first_input_annihilating_repeated_K_factor=u,first_E_coordinates=uv,physical_middle_input=w,physical_full_third_input=t,necessary_full_K_third_covector=qb,fully_known_actual_R_subtracted_third_covector=residual,necessary_K_coefficient=0,positive_actual_residual_coefficient=literal,full_original_R_C_D_parts=ds,no_original_R_C_N_parameters=True));counts['positive_exact_support_contradictions']+=1
 assert counts=={'systems':50352,'positive_linear_contradictions':50328,'relaxed_consistent':24,'positive_exact_support_contradictions':24}and len(neg)==50328 and len(final)==24
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Complete B7 H4G3 original-factor exclusion by50328 AnnQ96-row dual contradictions and24 exact K-first support witnesses; otherB7/largerweightsopen.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,complete_obstruction_census=dict(counts),all50328_positive_original_full_N_linear_inconsistency_certificates=neg,all24_relaxed_system_control_records=sur,all24_positive_exact_original_K_support_contradictions=final,direct_positive_linear_certificate_pairings=pairings,actual_transport_coefficients=cells,all_original_full_N_lifts_and_AR_S_shifts_retained=True,no_R_only_U_V_V_assumption=True,H4G3_selected_B7_excluded=True,selected_B7_excluded=False,full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_B7_H4_COMPLETE_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_linear_certificates=50328,positive_exact_support_witnesses=24,seconds=time.monotonic()-st,H4G3_selected_B7_excluded=True,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
