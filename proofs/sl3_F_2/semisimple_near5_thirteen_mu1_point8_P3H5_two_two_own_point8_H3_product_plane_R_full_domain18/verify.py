"""Complete original R3 parameter families for H3/B8 product-plane d2."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 PRE+'paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e','6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6'),
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
WB=[1,4,64,128];VQ=[1,4,128];NB=[2,8,16,32]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 v=0
 for u in vs:v^=u
 return v
def lin(bs,z):return xor(b for j,b in enumerate(bs)if z>>j&1)
def span(bs):
 s={0}
 for b in bs:
  if b not in s:s|={b^v for v in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   q=v.bit_length()-1
   if q in p:v^=p[q]
   else:p[q]=v;break
 return len(p)
def basis(vs):
 b=[];ss={0}
 for v in sorted(set(vs)):
  if v not in ss:b.append(v);ss=span(b)
 return b
def outer(a,b,width=3):return xor(b<<(width*j)for j in range(2)if a>>j&1)
def minor(vs,r,width=8):
 selected=[]
 for i,v in enumerate(vs):
  if rank([vs[j]for j in selected]+[v])>len(selected):selected.append(i)
  if len(selected)==r:break
 assert len(selected)==r
 for cols in combinations(range(width),r):
  mm=[sum((vs[i]>>j&1)<<k for k,j in enumerate(cols))for i in selected]
  if rank(mm)==r:return [selected,list(cols),mm]
 raise AssertionError('Missing positive minor')
def separator(columns,target):
 assert target not in span(columns)
 w=next(w for w in range(1,256)if dot(w,target)and all(not dot(w,v)for v in columns))
 assert dot(w,target)==1 and all(dot(w,v)==0 for v in columns)
 return w
def actual(hp):
 A=load('B8H3d2_original_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rt[z.bit_length()-1])]
 return table

def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)};hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H3d2_domain_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 table=actual(hp);D=span(VQ);N=span(NB);W=span(WB);AX=[n for n in range(256)if not dot(n,64)];r1={outer(a,c):(a,c)for a,c in product(range(1,4),range(1,8))};counts=Counter();locals=[];groups=defaultdict(list);ubetas={};rankcache={z:rank(table[z][1<<j]for j in range(8))for z in W}
 for beta in sorted(D-{0}):
  ub=[];ss={0,64}
  for u in sorted(w for w in W if not dot(beta,w)):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  assert len(ub)==2;ubetas[beta]=ub
  ims=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(ims))for j in range(8)];K0=span(rows);assert len(K0)==8
  spaces=sorted({tuple(sorted(span(list(K0)+[z])))for z in range(64)if z not in K0});spaces=[set(s)for s in spaces if rank(set(s)&set(r1))==4];assert len(spaces)==3
  for si,S in enumerate(spaces):
   fps=[(a,c)for a,c in product(range(4),range(8))if outer(a,c)in S];assert len(fps)==18 and sum(not outer(a,c)for a,c in fps)==11
   for rho in(1,2,3):
    cs={c for a,c in fps if a==rho}
    if len(cs)!=4:continue
    Gamma=tuple(sorted(lin(VQ,c)for c in cs));assert beta in Gamma
    E=span(outer(rho,c)for c in cs);eb=basis(E);assert len(eb)==2 and len(E&K0)==2
    qco=next(z for z in(1,2,3)if not dot(rho,z));q=lin(ub,qco);uco=next(z for z in(1,2,3)if all(not dot(g,lin(ub,z))for g in Gamma));u=lin(ub,uco)
    for rr in combinations_with_replacement(fps,3):
     ps=[outer(a,c)for a,c in rr]
     if rank(list(E)+ps)!=4:continue
     selected=[];provided=set(E)
     for j,v in enumerate(ps):
      if v not in provided:selected.append(j);provided=span(list(E)+[ps[t]for t in selected])
     assert len(selected)==2;pb=eb+[ps[j]for j in selected];coords={lin(pb,z):z for z in range(16)};base=[0]*3
     for k,j in enumerate(selected):base[j]=sum((coords[row]>>(k+2)&1)<<i for i,row in enumerate(rows))
     lam=next(z for z in range(1,8)if lin(ps,z)in E);assert{z for z in range(8)if lin(ps,z)in E}=={0,lam};Dq=span(base);assert len(Dq)==4 and Dq==span(table[q][w]for w in WB)and Dq<=D
     au=[a for a,c in rr];cw=[lin(VQ,c)for a,c in rr];aw=sum(dot(a,qco)for a in au);an=(rankcache[q]+rankcache[q^64])//2-2;cwgt=sum(dot(c,u)for c in cw);cn=(rankcache[u]+rankcache[u^64])//2-3
     reason='retained_complete_original_local_profile'
     if aw<an:reason='positive_original_paired_A_weight_failure'
     elif cwgt<cn:reason='positive_original_paired_C_weight_failure'
     idx=len(locals);rec=dict(original_local_R3_index=idx,beta=beta,physical_U_mod_x_basis=ub,provided_small_pair_space=sorted(S),active_first_U_line=rho,active_third_Gamma=list(Gamma),active_original_product_plane=sorted(E),original_R_factor_pairs=[list(z)for z in rr],original_R_products=ps,full_original_R_middle_base=base,unique_original_R_quotient_relation_word=lam,actual_original_Dq_basis=basis(Dq),original_A_R_U_coordinates=au,original_C_R_D_parts=cw,paired_A_physical_q=q,paired_A_original_R_weight=aw,paired_A_universal_lower=an,paired_C_physical_u=u,paired_C_original_R_weight=cwgt,paired_C_universal_lower=cn,reason=reason)
     locals.append(rec);counts['all_original_local_profiles']+=1;counts[reason]+=1
     if reason=='retained_complete_original_local_profile':groups[beta,rho,Gamma].append(idx)
 assert counts['all_original_local_profiles']==3528 and counts['positive_original_paired_A_weight_failure']==1584 and counts['positive_original_paired_C_weight_failure']==798 and counts['retained_complete_original_local_profile']==1146,counts
 fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries'];geometries=[];contexts=[];middle=[];families=[];badfirst=[];badB=[];controlcount=0;controldigest=hashlib.sha256();familycounts=Counter();evenrank=Counter()
 for gi,g in enumerate(fc):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));ub=ubetas[beta];ab=list(ub)
  for a in g['physical_AnnS_mod_x_basis']:
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  assert len(ab)==4;T=span(g['physical_T_basis']);Q=span(table[a][64]for a in ab);assert len(Q)==4 and Q<=N;nb=[];ns=set(Q)
  for n in sorted(N):
   if n not in ns:nb.append(n);ns=span(list(Q)+nb)
  assert len(nb)==2
  jactual=[table[a][t]for a in ab for t in g['physical_T_basis']]
  gammaChoices=sorted({key[2]for key in groups if key[0]==beta})
  for Gamma in gammaChoices:
   gb=basis(Gamma);t0=next(t for t in sorted(T-{0})if all(not dot(v,t)for v in Gamma));J=[table[a][t0]for a in ab];jr=rank(J+VQ);cid=len(contexts)
   cr=dict(original_physical_context_index=cid,prior_fullcross_physical_geometry_index=gi,full_original_AH_S_basis=g['full_original_AH_S_basis'],original_odd_c_W_coordinates=g['original_c_W_coordinates'],beta=beta,physical_U_mod_x_basis=ub,physical_first_AnnS_mod_x_basis=ab,physical_T_basis=g['physical_T_basis'],original_Gamma_basis=gb,physical_R_only_T0_generator=t0,actual_R_only_full_middle_columns=J,actual_J_plus_D_rank=jr,actual_intrinsic_Q_basis=basis(Q),all_original_N_mod_Q_generators=nb)
   if jr>4:
    cr['reason']='positive_actual_J_plus_D_rank_at_least5';cr['positive_actual_full_middle5_minor']=minor(J+VQ,5);contexts.append(cr);continue
   cr['reason']='retained_original_physical_R_only_image';dual=[next(w for w in sorted(W)if[dot(v,w)for v in gb]==[int(j==h)for j in range(2)])for h in range(2)];annQGamma=[t for t in range(256)if all(not dot(v,t)for v in list(Q)+list(Gamma))];nv=[next(t for t in annQGamma if[dot(n,t)for n in nb]==[int(j==h)for j in range(2)])for h in range(2)]
   assert len(span(W|set(nv)))==64
   cr['physical_Gamma_dual_inputs_in_W']=dual;cr['physical_N_mod_Q_dual_inputs_in_Ann_Q_Gamma']=nv;cr['actual_Gamma_coefficient_matrices16']=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in dual];cr['actual_N_mod_Q_coefficient_matrices16']=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in nv];contexts.append(cr)
   for rho in(1,2,3):
    inds=groups.get((beta,rho,Gamma),[])
    if not inds:continue
    Dq=span(locals[inds[0]]['actual_original_Dq_basis']);nrecords=[]
    for n in AX:
     if n in Dq:continue
     ns=span(list(Dq)+[n])
     if not set(J)<=ns:
      j=next(i for i,v in enumerate(J)if v not in ns);nrecords.append([n,'positive_R_only_middle_nonmembership',j,separator(ns,J[j])]);continue
     Lcols=jactual+basis(Dq)+[n];lr=rank(Lcols);evenrank[lr]+=1
     if lr==7:nrecords.append([n,'positive_even_BG_image_rank7',minor(Lcols,7)]);continue
     assert lr in(5,6);nrecords.append([n,'retained_full_original_R_middle_parameter',lr])
    mididx=len(middle);middle.append(dict(physical_context_index=cid,active_first_U_line=rho,actual_original_Dq_basis=basis(Dq),all124_original_Annx_middle_parameters=nrecords))
    assert len(nrecords)==124
    eligible=[r for r in nrecords if r[1]=='retained_full_original_R_middle_parameter']
    for li in inds:
     local=locals[li];base=local['full_original_R_middle_base'];lam=local['unique_original_R_quotient_relation_word'];ct=[dot(c,t0)for c in local['original_C_R_D_parts']]
     for nr in eligible:
      n=nr[0];bb=[b^(n if lam>>j&1 else 0)for j,b in enumerate(base)];assert rank(bb)==3 and not any(dot(b,64)for b in bb)
      if any(b in N for b in bb):badB.append([cid,li,n,next(j for j,b in enumerate(bb)if b in N)]);continue
      bdict={lin(bb,z):z for z in range(8)};words=[];bad=None
      for ei,a in enumerate(ab[2:]):
       columns=[b if ct[j]else 0 for j,b in enumerate(bb)];target=table[a][t0]
       ww=[z for z in range(8)if lin(columns,z)==target]
       if not ww:bad=[cid,li,n,ei,separator(columns,target)];break
       words.append(ww)
      if bad is not None:badfirst.append(bad);continue
      fam=[cid,li,n,words[0],words[1],nr[2]];families.append(fam);familycounts[beta]+=1
      for z0,z1 in product(*words):
       af=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(local['original_A_R_U_coordinates'])];controlcount+=1;controldigest.update(bytes([beta]+af));controldigest.update(cid.to_bytes(2,'little'));controldigest.update(li.to_bytes(2,'little'));controldigest.update(bytes([n]))
  geometries.append(gi)
 assert len(geometries)==1152
 return dict(scope='Complete original H3/B8 A1C3 active-product-plane R3 domain; no exclusion from this domain alone.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all3528_original_local_R3_profiles=locals,complete_original_local_profile_census=dict(counts),all3456_original_S_c_Gamma_physical_cases=contexts,all_complete_original_middle_parameter_cases=middle,original_middle_parameter_even_image_rank_census={str(k):v for k,v in sorted(evenrank.items())},all_positive_original_selected_B_W_zero_cases=badB,selected_B_W_zero_case_schema=['physical_context_index','original_local_R3_index','common_full_middle_n','original_zero_W_R_slot'],all_positive_R_only_no_first_lift_cases=badfirst,no_first_lift_schema=['physical_context_index','original_local_R3_index','common_full_middle_n','completing_first_input_index','positive_full_middle_separating_covector'],all_complete_original_first_families=families,first_family_schema=['physical_context_index','original_local_R3_index','common_full_middle_n','all_first_word0','all_first_word1','fixed_even_BR_plus_actual_middle_image_rank'],complete_first_family_census_by_beta={str(k):v for k,v in sorted(familycounts.items())},complete_original_first_controls=controlcount,complete_original_first_control_bytes_sha256=controldigest.hexdigest(),all_original_first_S_shifts_and12_R_C_N_bits_retained=True,provided_original_K_pair_span_rank_range=[0,4],no_K_factorization_filter=True,positive_even_rank7_exclusion_uses_actual_BG_rank7_and_odd_K=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,product_plane_excluded=False,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'Noncanonical JSON value before freeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_ORIGINAL_B8_H3_PRODUCT_PLANE_R_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),local_profiles=len(d['all3528_original_local_R3_profiles']),physical_contexts=len(d['all3456_original_S_c_Gamma_physical_cases']),original_first_families=len(d['all_complete_original_first_families']),original_first_controls=d['complete_original_first_controls'],seconds=time.monotonic()-st,product_plane_excluded=False,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
