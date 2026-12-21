"""Complete original minimal-R4 / first-AnnS domain for B8 H4 A1/C3."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e','6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6'),
 'alternating_2x3x3_rankone_extensions_F2':('585abb21b6439ffe52a38c199eec14ca8c68bed9e0c51e6b30deacfb1218189f','df147894e5e78054cb0b611be7507fbfe3ca468cade9cdc4e099b150878123ae')}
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
 out=[];sp={0}
 for v in sorted(vs):
  if v not in sp:out.append(v);sp=span(out)
 return out
def outer(a,c):return(c if a&1 else 0)^((c<<3)if a&2 else 0)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H4_domain_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('B8H4_domain_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)]
 rtab=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rtab[i][b]=rtab[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rtab[z.bit_length()-1])]
 WB=[1,4,64,128];VQ=[1,4,128];W=span(WB);D=span(VQ);NB=[2,8,16,32];N=span(NB);AD=basis(v for v in range(256)if all(not dot(v,d)for d in D));point_ranks={q:rank([table[q][1<<i]for i in range(8)])for q in W-{0}}
 pointpairs={q:point_ranks[q]+point_ranks[q^64]for q in W-{0,64}};r1={outer(a,c):(a,c)for a in(1,2,3)for c in range(1,8)};local=[];bybeta={};lc=Counter()
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  images=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((im>>j&1)<<k for k,im in enumerate(images))for j in range(8)];K=span(rows);ext={tuple(sorted(span(list(K)+[p])))for p in range(64)if p not in K};good=sorted([sorted(set(e)&r1.keys())for e in ext if rank(set(e)&r1.keys())==4]);assert len(good)==3
  keep=[];total=0
  for ei,ros in enumerate(good):
   for ps in combinations(ros,4):
    if rank(ps)!=4:continue
    total+=1;co={lin(ps,z):z for z in range(16)};aa,cc=map(list,zip(*(r1[p]for p in ps)));bb=[sum((co[row]>>i&1)<<j for j,row in enumerate(rows))for i in range(4)];DD=[lin(VQ,c)for c in cc];assert span(bb)==D and span(DD)==D and all(b and c for b,c in zip(bb,DD))
    assert all(dot(table[u][w],1<<j)==(sum((a>>i&1)*dot(b,w)*dot(c,1<<j)for a,b,c in zip(aa,bb,DD))&1)for i,u in enumerate(ub)for w,j in product(VQ,range(8)))
    lam=next(z for z in range(1,16)if lin(bb,z)==0);assert[z for z in range(16)if lin(bb,z)==0]==[0,lam]
    bounds=[];fail=[];deltas=0
    for z in(1,2,3):
     q=lin(ub,z);word=sum(dot(a,z)*dot(c,q)<<i for i,(a,c)in enumerate(zip(aa,DD)));assert word in(0,lam);delta=int(word==lam);deltas+=delta;weight=sum(dot(a,z)for a in aa);need=pointpairs[q]//2-2+delta
     rr=dict(physical_U_direction=q,U_coordinates=z,actual_matrix_rank_q=point_ranks[q],actual_matrix_rank_q_plus_x=point_ranks[q^64],original_R_A_weight=weight,original_R_self_product_word=word,distinguished_kappa_direction=bool(delta),necessary_original_G_A_weight=need);bounds.append(rr)
     if weight<need:fail.append(rr)
    assert deltas==1
    li=len(local);lr=dict(original_local_R4_index=li,beta=beta,physical_U_mod_x_basis=ub,original_small_pair_extension_index=ei,original_small_pair_basis=list(ps),original_A_R_U_coordinates=aa,full_original_B_R=bb,full_original_C_R=DD,unique_original_full_B_R_relation_word=lam,all_three_universal_paired_A_checks=bounds,retained_by_universal_original_paired_A=not fail)
    if fail:lr['positive_paired_A_violation']=fail[0];lc['positive_local_paired_A_failures']+=1
    else:keep.append(li);lc['retained_local_paired_A_prototypes']+=1
    local.append(lr)
  assert total==63;bybeta[beta]=dict(U_basis=ub,retained_local_indices=keep)
 assert len(local)==441 and lc=={'positive_local_paired_A_failures':378,'retained_local_paired_A_prototypes':63}
 fd=read(P/(PRE+'full_cross_form18')/'data.json');allg=fd['all7840_full_original_S_c_physical_geometries'];contexts=[];rejected=[];failures=[];controls=[];counts=Counter();Bcache={tuple(r['full_original_B_R']):[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in r['full_original_B_R']]for r in local}
 for gi,g in enumerate(allg):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  counts['prior_fullcross_geometries']+=1;S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));ub=bybeta[beta]['U_basis'];ss=span([64]+ub);ef=[]
  for e in g['physical_AnnS_mod_x_basis']:
   if e not in ss:ef.append(e);ss=span([64]+ub+ef)
  assert len(ef)==2;ab=ub+ef;tb=g['physical_T_basis'];thirdcodes=[sum(dot(table[a][b],t)<<k for k,t in enumerate(tb))for a,b in product(ab,AD)];trank=rank(thirdcodes)
  if trank==3:
   cols=[]
   for j,v in enumerate(thirdcodes):
    if rank([thirdcodes[k]for k in cols]+[v])>len(cols):cols.append(j)
    if len(cols)==3:break
   square=[[dot(table[ab[j//5]][AD[j%5]],t)for j in cols]for t in tb];assert rank(sum(v<<k for k,v in enumerate(row))for row in square)==3
   rejected.append(dict(physical_geometry_index=gi,actual_third_rank=3,positive_first_middle_column_indices=cols,positive_literal_three_by_three_minor=square));counts['positive_prior_fullcross_third_rank3_exclusions']+=1;continue
  assert trank==2;codes=basis(span(thirdcodes));gammas=[next(d for d in D if sum(dot(d,t)<<j for j,t in enumerate(tb))==c)for c in codes];assert len(gammas)==2
  t0=next(t for t in span(tb)-{0}if all(not dot(ga,t)for ga in gammas));duals=[next(t for t in sorted(span(tb))if sum(dot(ga,t)<<k for k,ga in enumerate(gammas))==1<<j)for j in range(2)];Q=span(table[e][64]for e in ef);assert len(Q)==4 and Q<=N
  nq=[];qs=set(Q)
  for n in NB:
   if n not in qs:nq.append(n);qs=span(list(Q)+nq)
  assert len(nq)==2
  cmats=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in duals]
  ci=len(contexts);context=dict(physical_context_index=ci,prior_fullcross_physical_geometry_index=gi,full_original_AH_S_basis=g['full_original_AH_S_basis'],original_odd_c_W_coordinates=g['original_c_W_coordinates'],beta=beta,physical_U_mod_x_basis=ub,physical_first_completing_E_basis=ef,physical_first_AnnS_mod_x_basis=ab,physical_T_basis=tb,forced_original_even_C_K_Gamma_basis=gammas,physical_R_only_T0_generator=t0,physical_Gamma_dual_inputs_in_T=duals,actual_intrinsic_Q_basis=basis(Q),all_common_K_N_mod_Q_generators=nq,cached_actual_Gamma_coefficient_matrices16=cmats);contexts.append(context);counts['retained_physical_contexts']+=1
  targets=[table[e][t0]for e in ef]
  for li in bybeta[beta]['retained_local_indices']:
   counts['complete_context_local_pairs']+=1;r=local[li];aa=r['original_A_R_U_coordinates'];bb=r['full_original_B_R'];cc=r['full_original_C_R'];cols=[b if dot(c,t0)else 0 for b,c in zip(bb,cc)];solutions={}
   for z in range(16):solutions.setdefault(lin(cols,z),[]).append(z)
   if any(t not in solutions for t in targets):
    j=next(j for j,t in enumerate(targets)if t not in solutions);w=next(w for w in range(256)if all(not dot(c,w)for c in cols)and dot(targets[j],w));assert dot(table[ef[j]][w],t0)==1
    failures.append(dict(physical_context_index=ci,original_local_R4_index=li,physical_first_input=ef[j],physical_middle_input=w,physical_third_T0_input=t0,positive_actual_coefficient_one=1,all_original_R_column_values_zero=True));counts['positive_full_middle_T0_equation_failures']+=1;continue
   counts['context_local_T0_equations_solvable']+=1;bc=Bcache[tuple(bb)]
   for e0,e1 in product(*(solutions[t]for t in targets)):
    af=[a|((e0>>i&1)<<2)|((e1>>i&1)<<3)for i,a in enumerate(aa)];mats=[]
    for actual,t in zip(cmats,duals):
     rr=0
     for a,b,c in zip(af,bc,cc):
      if dot(c,t):rr^=sum(b<<(4*i)for i in range(4)if a>>i&1)
     mat=actual^rr;assert not(mat&255);mats.append(mat)
    controls.append(dict(original_R_first_control_index=len(controls),physical_context_index=ci,original_local_R4_index=li,original_A_R_AnnS_coordinates=af,known_original_K_Gamma_coefficient_matrices16=mats,all_original_A_R_full_S_shifts_free=True));counts['complete_original_R_first_controls']+=1
 assert counts['prior_fullcross_geometries']==1152 and len(rejected)==408 and len(contexts)==744 and len(controls)==80520
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==(unit[i][j]>>k&1);cells+=1
 assert cells==14336
 return dict(scope='Complete original R4 minimal local and firstAnnS domain forB8H4G4activeW(A,C)13 inpreciseP3H5active22; no negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all441_complete_original_local_R4_prototypes=local,local_paired_A_census=dict(lc),all408_positive_actual_third_rank3_geometry_exclusions=rejected,all744_complete_original_physical_Gamma_contexts=contexts,all_positive_full_middle_T0_first_lift_failures=failures,all80520_complete_original_R_first_controls=controls,complete_domain_census=dict(counts),all_full_original_R_B_and_C_in_D_by_two_separate_minimal_crosses=True,no_R_only_U_V_V_block_assumed=True,no_zero_original_R_first_restriction_assumed=True,all_original_A_R_full_S_shifts_and_invisible_K_lifts_free=True,original_R_zero_products_and_repeats_excluded_only_by_actual_minimal_length4=True,paired_A_cut_uses_original_kappa_supported_only_R=True,independent_alpha_and_c_retained=True,no_paired_C_or_K_basis_filter=True,actual_transport_coefficients=cells,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,B8_H4_A1C3_excluded=False,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='PRECISE_B8_H4_A1C3_COMPLETE_ORIGINAL_R4_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_local_R4_prototypes=441,retained_local_paired_A_prototypes=63,complete_original_R_first_controls=80520,physical_Gamma_contexts=744,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,B8_H4_A1C3_excluded=False,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
