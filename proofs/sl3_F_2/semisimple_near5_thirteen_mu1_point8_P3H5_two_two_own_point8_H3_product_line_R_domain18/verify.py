"""Complete original R3 domain for H3/B8 A1C3 active-product rank one."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'own_point8_H4_R_domain18':('b1b988d4b02f3dff4d1b4290036327f218b74f2b24d97887809ac566bc43ecd4','52d77cf8e896c9ad620232ed90b015cd2e32d645ca059253bb813e5583529613'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 out=0
 for i,b in enumerate(bs):
  if z>>i&1:out^=b
 return out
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
def outer(a,c):return(c if a&1 else 0)^((c<<3)if a&2 else 0)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H3d1_domain_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8H3d1_domain_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rt[z.bit_length()-1])]
 WB=[1,4,64,128];VQ=[1,4,128];D=span(VQ);W=span(WB);r1={outer(a,c):(a,c)for a in(1,2,3)for c in range(1,8)};local=[];bybeta={};localc=Counter();outercache={}
 def omat(a,b):
  if(a,b)not in outercache:outercache[a,b]=sum(b<<(4*i)for i in range(4)if a>>i&1)
  return outercache[a,b]
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  images=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(images))for j in range(8)];K=span(rows);Es=sorted({tuple(sorted(span(list(K)+[p])))for p in range(64)if p not in K and rank(span(list(K)+[p])&r1.keys())==4});assert len(Es)==3;inds=[]
  for ei,E in enumerate(Es):
   ros=sorted(set(E)&r1.keys())
   for active in ros:
    for rr in combinations([p for p in ros if p!=active],3):
     ps=[active]+list(rr)
     if rank(ps)!=4:continue
     co={lin(ps,z):z for z in range(16)};masks=[co[row]for row in rows];bb=[sum((mask>>(i+1)&1)<<j for j,mask in enumerate(masks))for i in range(3)];agg=sum((mask&1)<<j for j,mask in enumerate(masks));assert all(b in D-{0}for b in bb)
     aa=[r1[p][0]for p in rr];cc=[lin(VQ,r1[p][1])for p in rr];aactive,cactive=r1[active];li=len(local);bc=[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in bb]
     local.append(dict(original_local_R3_index=li,beta=beta,physical_U_mod_x_basis=ub,provided_small_pair_space=list(E),original_four_product_basis=ps,active_original_small_product=active,active_first_U_line=aactive,active_third_W_line=lin(VQ,cactive),original_R_small_products=list(rr),original_A_R_U_coordinates=aa,full_original_B_R=bb,original_C_R_D_parts=cc,original_B_R_W_coordinates=bc,full_middle_aggregate_on_active_product=agg,all12_original_R_C_N_bits_free=True));inds.append(li);localc[str(beta)]+=1
  assert len(inds)==252;bybeta[beta]=inds
 assert len(local)==1764
 h4=read(P/(PRE+'own_point8_H4_R_domain18')/'data.json');contexts=h4['all744_complete_original_physical_Gamma_contexts'];assert len(contexts)==744;failures=[];families=[];controls=[];counts=Counter();optionscache={}
 for ci,c in enumerate(contexts):
  assert c['physical_context_index']==ci;beta=c['beta'];ab=c['physical_first_AnnS_mod_x_basis'];ub=c['physical_U_mod_x_basis'];ef=c['physical_first_completing_E_basis'];v=c['physical_R_only_T0_generator'];gammas=c['forced_original_even_C_K_Gamma_basis'];Gamma=span(gammas);duals=c['physical_Gamma_dual_inputs_in_T'];S=span(c['full_original_AH_S_basis']);assert rank([64]+ab)==5 and all(not dot(a,s)for a in[64]+ab for s in S)
  cmats=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in duals];assert cmats==c['cached_actual_Gamma_coefficient_matrices16'];targets=[table[e][v]for e in ef];counts['universal_physical_rank2_Gamma_contexts']+=1
  for li in bybeta[beta]:
   r=local[li]
   if r['active_third_W_line']not in Gamma:continue
   counts['complete_local_geometry_profiles']+=1;aa=r['original_A_R_U_coordinates'];bb=r['full_original_B_R'];cc=r['original_C_R_D_parts'];bc=r['original_B_R_W_coordinates'];cols=[b if dot(g,v)else 0 for b,g in zip(bb,cc)];ck=tuple(cols)
   if ck not in optionscache:
    opts={}
    for z in range(8):opts.setdefault(lin(cols,z),[]).append(z)
    optionscache[ck]=opts
   opts=optionscache[ck]
   assert all(table[u][v]==lin(cols,sum((a>>i&1)<<j for j,a in enumerate(aa)))for i,u in enumerate(ub))
   if any(t not in opts for t in targets):
    i=next(i for i,t in enumerate(targets)if t not in opts);w=next(w for w in range(256)if all(not dot(w,col)for col in cols)and dot(w,targets[i]));assert dot(table[ef[i]][w],v)==1
    failures.append(dict(physical_context_index=ci,original_local_R3_index=li,physical_first_input=ef[i],physical_middle_input=w,physical_third_T0_input=v,positive_actual_coefficient_one=1,all_supplied_original_R_middle_column_values_zero=True));counts['positive_full_middle_no_first_lift_profiles']+=1;continue
   counts['complete_original_first_lift_families']+=1;fid=len(families);families.append(dict(first_lift_family_index=fid,physical_context_index=ci,original_local_R3_index=li,all_original_e0_first_words=opts[targets[0]],all_original_e1_first_words=opts[targets[1]]))
   for z0,z1 in product(*(opts[t]for t in targets)):
    af=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(aa)];mats=[]
    for actual,t in zip(cmats,duals):mats.append(actual^lin([omat(a,b)if dot(g,t)else 0 for a,b,g in zip(af,bc,cc)],7))
    controls.append(dict(original_R_first_control_index=len(controls),physical_context_index=ci,original_local_R3_index=li,first_lift_family_index=fid,original_A_R_AnnS_coordinates=af,known_original_K_Gamma_coefficient_matrices16=mats));counts['complete_original_R_first_controls']+=1
 assert counts=={'universal_physical_rank2_Gamma_contexts':744,'complete_local_geometry_profiles':78192,'positive_full_middle_no_first_lift_profiles':28512,'complete_original_first_lift_families':49680,'complete_original_R_first_controls':287280}
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==(unit[i][j]>>k&1);cells+=1
 assert cells==14336
 return dict(scope='Complete originalR3 necessarydomain forB8H3A1C3 activeproductline, Gamma2 andbothbetaincidencesretained; notnegative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all1764_complete_original_local_R3_profiles=local,local_profile_census_by_beta=dict(localc),all744_literal_universal_physical_Gamma_contexts=contexts,all28512_positive_full_middle_no_first_lift_cases=failures,all49680_complete_original_first_lift_families=families,all287280_complete_original_R_first_controls=controls,complete_domain_census=dict(counts),H4_contexts_used_only_as_literal_universal_physical_geometry=True,no_H4_local_expression_or_paired_filter_used=True,active_K_projected_product_rank=1,active_K_third_W_rank=2,provided_original_K_first_AnnS_rank=3,provided_original_K_full_C_rank=4,no_beta_in_Gamma_premise=True,all12_original_R_C_N_bits_and_all_original_A_R_S_shifts_free=True,no_alpha_c_equality_or_extra_point_profile_filter=True,actual_transport_coefficients=cells,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,H3_B8_A1C3_product_line_excluded=False,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='PRECISE_B8_H3_A1C3_PRODUCT_LINE_COMPLETE_ORIGINAL_R_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_local_R3_profiles=1764,local_geometry_profiles=78192,complete_original_R_first_controls=287280,positive_no_first_lift_cases=28512,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,H3_B8_A1C3_product_line_excluded=False,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
