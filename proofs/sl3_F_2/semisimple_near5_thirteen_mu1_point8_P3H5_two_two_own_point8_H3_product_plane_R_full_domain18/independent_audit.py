"""Separate original-factor parameter-cover audit for H3 product-plane R3.

The reviewer authored the exploratory baseline; root's mathematical audit is
separate.  This code imports neither the primary verifier nor scratch sources.
"""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='7f73f304a33b97dcaf68a730865b7cbe06a4d10423db0927dd72ec6a98800198'
DATA='cbbb5af28a3015355b2c629a0898464d80933015f6abecab2bf72a1ce17558a7'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 a=0
 for v in vs:a^=v
 return a
def lin(vs,z):return xor(v for j,v in enumerate(vs)if z>>j&1)
def span(vs):
 s={0}
 for v in vs:s|={w^v for w in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def basis(vs):
 b=[];s={0}
 for v in sorted(vs):
  if v not in s:b.append(v);s=span(b)
 return b
def outer(a,c):return xor(c<<(3*j)for j in range(2)if a>>j&1)
def check_minor(rows,cert,r):
 ids,cols,m=cert;assert len(ids)==len(cols)==len(m)==r and len(set(ids))==len(set(cols))==r
 assert m==[sum((rows[i]>>j&1)<<k for k,j in enumerate(cols))for i in ids]and rank(m)==r
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 old=P/(PRE+'own_point8_H3_product_plane_R_domain18');assert sha(old/'data.json')=='89c80026080c826bec491b5eff78deebef703fe8a42f0cf6fcdbbfa0aa3f2827';transport=(old/'data.json').read_text().replace(old.name,H.name).replace('8770bb1d646ff707ef77af3cdbced7bfeeb33b2083cf95daf41340661e967c01',SOURCE);assert json.loads(transport)==d
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('H3plane_separate_actual',hp).actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('H3plane_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 WB=(1,4,64,128);VQ=(1,4,128);N=span((2,8,16,32));W=span(WB);D=span(VQ);AX={v for v in range(256)if not dot(v,64)};r1={outer(a,c)for a,c in product(range(1,4),range(1,8))};local=d['all3528_original_local_R3_profiles'];assert len(local)==3528
 key=lambda r:(r['beta'],r['active_first_U_line'],tuple(r['active_third_Gamma']),tuple(map(tuple,r['original_R_factor_pairs'])))
 stored={key(r):r for r in local};assert len(stored)==3528;keys=set();groups=defaultdict(list);counts=Counter();point_ranks={z:rank(table[z][1<<j]for j in range(8))for z in W};ubetas={}
 for beta in sorted(D-{0}):
  ub=next(r['physical_U_mod_x_basis']for r in local if r['beta']==beta);ubetas[beta]=ub;assert span([64]+ub)=={w for w in W if not dot(beta,w)}
  im=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<i for i,v in enumerate(im))for j in range(8)];K=span(rows)
  # Independent space cover: span all rank-one four-subset bases first.
  spaces={tuple(sorted(span(ps)))for ps in combinations(sorted(r1),4)if rank(ps)==4 and K<=span(ps)};assert len(spaces)==3
  for ps in spaces:
   S=set(ps);fps=[(a,c)for a,c in product(range(4),range(8))if outer(a,c)in S];assert len(fps)==18 and sum(not outer(a,c)for a,c in fps)==11
   for rho in(1,2,3):
    cc={c for a,c in fps if a==rho}
    if len(cc)!=4:continue
    Gamma=tuple(sorted(lin(VQ,c)for c in cc));E=span(outer(rho,c)for c in cc);assert beta in Gamma and len(E&K)==2
    for rr in combinations_with_replacement(fps,3):
     products=[outer(a,c)for a,c in rr]
     if rank(list(E)+products)!=4:continue
     ky=beta,rho,Gamma,rr;keys.add(ky);r=stored[ky];assert set(r['provided_small_pair_space'])==S and set(r['active_original_product_plane'])==E and r['original_R_products']==products
     base=r['full_original_R_middle_base'];lam=r['unique_original_R_quotient_relation_word'];assert{z for z in range(8)if lin(products,z)in E}=={0,lam}
     # Quotient reconstruction at every full original middle coordinate.
     for i,row in enumerate(rows):assert row^xor(p for p,b in zip(products,base)if b>>i&1)in E
     selected=[];covered=set(E)
     for j,p in enumerate(products):
      if p not in covered:selected.append(j);covered=span(list(E)+[products[k]for k in selected])
     assert len(selected)==2 and all(base[j]==0 for j in range(3)if j not in selected)
     q=lin(ub,next(z for z in(1,2,3)if not dot(rho,z)));u=lin(ub,next(z for z in(1,2,3)if all(not dot(g,lin(ub,z))for g in Gamma)))
     Dq=span(table[q][w]for w in WB);assert span(base)==Dq==span(r['actual_original_Dq_basis'])and Dq<=D and len(Dq)==4
     au=[a for a,c in rr];cw=[lin(VQ,c)for a,c in rr];assert r['original_A_R_U_coordinates']==au and r['original_C_R_D_parts']==cw
     aw=sum(dot(a,next(z for z in(1,2,3)if not dot(rho,z)))for a in au);cwgt=sum(dot(c,u)for c in cw);an=(point_ranks[q]+point_ranks[q^64])//2-2;cn=(point_ranks[u]+point_ranks[u^64])//2-3
     assert(r['paired_A_physical_q'],r['paired_A_original_R_weight'],r['paired_A_universal_lower'],r['paired_C_physical_u'],r['paired_C_original_R_weight'],r['paired_C_universal_lower'])==(q,aw,an,u,cwgt,cn)
     reason='positive_original_paired_A_weight_failure'if aw<an else'positive_original_paired_C_weight_failure'if cwgt<cn else'retained_complete_original_local_profile';assert reason==r['reason'];counts['all_original_local_profiles']+=1;counts[reason]+=1
     if reason=='retained_complete_original_local_profile':groups[beta,rho,Gamma].append(r['original_local_R3_index'])
 assert keys==set(stored)and dict(counts)==d['complete_original_local_profile_census']
 full=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries'];eligible={i for i,g in enumerate(full)if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'};assert len(eligible)==1152
 contexts=d['all3456_original_S_c_Gamma_physical_cases'];assert len(contexts)==3456;seen_ctx=set();mid={(r['physical_context_index'],r['active_first_U_line']):r for r in d['all_complete_original_middle_parameter_cases']};seen_mid=set();fams={(r[0],r[1],r[2]):r for r in d['all_complete_original_first_families']};badB={tuple(r[:3]):r for r in d['all_positive_original_selected_B_W_zero_cases']};badF={tuple(r[:3]):r for r in d['all_positive_R_only_no_first_lift_cases']};assert len(fams)==len(d['all_complete_original_first_families']);seen_fam=set();seen_b=set();seen_f=set();family_counts=Counter();even=Counter();digest=hashlib.sha256();control_count=0;badj=0;rank7=0
 for ci,c in enumerate(contexts):
  assert ci==c['original_physical_context_index'];gi=c['prior_fullcross_physical_geometry_index'];g=full[gi];assert gi in eligible;ab=c['physical_first_AnnS_mod_x_basis'];ub=ubetas[c['beta']];S=span(g['full_original_AH_S_basis']);T=span(g['physical_T_basis']);Gamma=span(c['original_Gamma_basis']);beta=c['beta'];seen_ctx.add((gi,tuple(sorted(Gamma))));assert ab[:2]==ub and len(ab)==4 and len(span([64]+ab))==32 and all(not dot(s,a)for s in S for a in ab)
  assert c['full_original_AH_S_basis']==g['full_original_AH_S_basis']and c['physical_T_basis']==g['physical_T_basis']and c['original_odd_c_W_coordinates']==g['original_c_W_coordinates']and beta in Gamma
  t0=c['physical_R_only_T0_generator'];assert{t for t in T if all(not dot(t,v)for v in Gamma)}=={0,t0};J=[table[a][t0]for a in ab];assert J==c['actual_R_only_full_middle_columns'];jr=rank(J+list(VQ));assert jr==c['actual_J_plus_D_rank']
  Q=span(table[a][64]for a in ab);assert Q==span(c['actual_intrinsic_Q_basis'])and len(Q)==4 and Q<=N;nb=c['all_original_N_mod_Q_generators'];assert len(nb)==2 and span(list(Q)+nb)==N
  if jr>4:
   assert c['reason']=='positive_actual_J_plus_D_rank_at_least5';check_minor(J+list(VQ),c['positive_actual_full_middle5_minor'],5);badj+=1;continue
  assert c['reason']=='retained_original_physical_R_only_image';gb=c['original_Gamma_basis'];dual=c['physical_Gamma_dual_inputs_in_W'];nv=c['physical_N_mod_Q_dual_inputs_in_Ann_Q_Gamma'];assert[[dot(v,w)for v in gb]for w in dual]==[[1,0],[0,1]]and[[dot(n,w)for n in nb]for w in nv]==[[1,0],[0,1]]and all(not dot(v,w)for v in list(Q)+list(Gamma)for w in nv)
  pack=lambda z:sum(dot(table[a][w],z)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))
  assert list(map(pack,dual))==c['actual_Gamma_coefficient_matrices16']and list(map(pack,nv))==c['actual_N_mod_Q_coefficient_matrices16'];jall=[table[a][t]for a in ab for t in g['physical_T_basis']]
  for rho in(1,2,3):
   inds=groups.get((beta,rho,tuple(sorted(Gamma))),[])
   if not inds:continue
   mk=ci,rho;seen_mid.add(mk);m=mid[mk];Dq=span(local[inds[0]]['actual_original_Dq_basis']);assert span(m['actual_original_Dq_basis'])==Dq;nr=m['all124_original_Annx_middle_parameters'];assert len(nr)==124 and{r[0]for r in nr}==AX-Dq
   retained=[]
   for r in nr:
    n=r[0];provided=span(list(Dq)+[n]);missing=[v for v in J if v not in provided]
    if missing:
     assert r[1]=='positive_R_only_middle_nonmembership';j,w=r[2:];assert J[j]not in provided and dot(w,J[j])and all(not dot(w,v)for v in provided)
    else:
     rr=rank(jall+list(Dq)+[n]);even[rr]+=1
     if rr==7:
      assert r[1]=='positive_even_BG_image_rank7';check_minor(jall+basis(Dq)+[n],r[2],7);rank7+=1
     else:assert r[1]=='retained_full_original_R_middle_parameter'and r[2]==rr and rr in(5,6);retained.append((n,rr))
   for li in inds:
    l=local[li];base=l['full_original_R_middle_base'];lam=l['unique_original_R_quotient_relation_word'];cc=l['original_C_R_D_parts'];ct=[dot(v,t0)for v in cc]
    for n,rr in retained:
     ky=ci,li,n;bb=[v^(n if lam>>j&1 else 0)for j,v in enumerate(base)];assert rank(bb)==3;zero=[j for j,b in enumerate(bb)if b in N]
     if zero:assert ky in badB and badB[ky][3]in zero;seen_b.add(ky);continue
     columns=[b if ct[j]else 0 for j,b in enumerate(bb)];solutions=[[z for z in range(8)if lin(columns,z)==table[a][t0]]for a in ab[2:]]
     if any(not ss for ss in solutions):
      f=badF[ky];ei,w=f[3:];assert not solutions[ei]and dot(w,table[ab[2+ei]][t0])and all(not dot(w,v)for v in columns);seen_f.add(ky);continue
     f=fams[ky];assert f==[ci,li,n,solutions[0],solutions[1],rr];seen_fam.add(ky);family_counts[beta]+=1
     for z0,z1 in product(*solutions):
      aa=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(l['original_A_R_U_coordinates'])];control_count+=1;digest.update(bytes([beta]+aa));digest.update(ci.to_bytes(2,'little'));digest.update(li.to_bytes(2,'little'));digest.update(bytes([n]))
 expected_ctx=set()
 for gi in eligible:
  S=span(full[gi]['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N))
  for b1,b2 in combinations(sorted(D-{0}),2):
   Gamma=span([b1,b2])
   if len(Gamma)==4 and beta in Gamma:expected_ctx.add((gi,tuple(sorted(Gamma))))
 assert seen_ctx==expected_ctx and len(seen_ctx)==3456 and seen_mid==set(mid)and seen_fam==set(fams)and seen_b==set(badB)and seen_f==set(badF)
 assert{str(k):v for k,v in sorted(even.items())}==d['original_middle_parameter_even_image_rank_census']and{str(k):v for k,v in sorted(family_counts.items())}==d['complete_first_family_census_by_beta']and control_count==d['complete_original_first_controls']and digest.hexdigest()==d['complete_original_first_control_bytes_sha256']
 assert d['all_original_first_S_shifts_and12_R_C_N_bits_retained']and d['no_K_factorization_filter']and not d['product_plane_excluded']and not d['selected_B8_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='SEPARATE_COMPLETE_ORIGINAL_H3_B8_PRODUCT_PLANE_R_DOMAIN_AUDIT_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),local_census=dict(counts),all_physical_Gamma_cases=3456,positive_actual_J_plus_D_rank5=badj,positive_actual_even_middle_rank7=rank7,all_complete_first_families=len(fams),all_complete_original_first_controls=control_count,complete_control_bytes_sha256=digest.hexdigest(),all_original_middle_n_and_first_words_reconstructed=True,complete_normalized_historical_payload_equal_after_only_package_name_and_source_pin_transport=True,historical_failed_replay_not_used_as_completed_gate=True,all12_original_R_C_N_bits_and_first_S_shifts_free=True,no_subject_verifier_or_scratch_imported=True,reviewer_authored_original_exploratory_baseline=True,independent_root_mathematical_review_remains_separate=True,primary_bytes_preserved=True,product_plane_excluded=False,selected_B8_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
