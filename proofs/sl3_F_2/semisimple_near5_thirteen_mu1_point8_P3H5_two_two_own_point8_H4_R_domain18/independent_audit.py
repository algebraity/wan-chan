"""Independent original minimal-R4 domain and all physical first lifts."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='52d77cf8e896c9ad620232ed90b015cd2e32d645ca059253bb813e5583529613'
DATA='b1b988d4b02f3dff4d1b4290036327f218b74f2b24d97887809ac566bc43ecd4'
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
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
def ann(vs):return{z for z in range(256)if all(not dot(v,z)for v in vs)}
def outer(a,c):return xor(c<<(3*i)for i in range(2)if a>>i&1)
def actual():
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
 A=load('B8H4_domain_independent_actual',ap);unit=[[A.image(1<<i,1<<j)for j in range(8)]for i in range(8)]
 # Full-coordinate bilinear table constructed only from the independent
 # matrix/trace implementation's 64 elementary commutator covectors.
 left=[[xor(unit[i][j]for j in range(8)if b>>j&1)for b in range(256)]for i in range(8)]
 return[[xor(left[i][b]for i in range(8)if a>>i&1)for b in range(256)]for a in range(256)]
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')}
 assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json');table=actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 G=load('B8H4_domain_independent_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 WB=(1,4,64,128);VQ=(1,4,128);W=span(WB);N=span((2,8,16,32));D=span(VQ);AD=ann(D)
 local=d['all441_complete_original_local_R4_prototypes'];assert len(local)==441
 localmap={(r['beta'],tuple(r['original_small_pair_basis'])):r for r in local};assert len(localmap)==441
 r1={outer(a,c):(a,c)for a,c in product(range(1,4),range(1,8))};kept=defaultdict(list);localkeys=set();localc=Counter();checks=0;perbeta=Counter()
 for beta in D-{0}:
  lr=next(r for r in local if r['beta']==beta);ub=lr['physical_U_mod_x_basis'];assert len(ub)==2 and span([64]+ub)=={u for u in W if not dot(beta,u)}
  ims=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((im>>j&1)<<k for k,im in enumerate(ims))for j in range(8)];K=span(rows)
  # Direct enumeration of all 21 choose 4 rank-one subsets; no primary
  # superspace enumeration or minimal-factor control generator is imported.
  expected=[]
  for ps in combinations(sorted(r1),4):
   if rank(ps)==4 and K<=span(ps):expected.append(ps)
  assert len(expected)==63
  for ps in expected:
   key=(beta,ps);assert key in localmap;localkeys.add(key);r=localmap[key];aa=[r1[p][0]for p in ps];cc=[lin(VQ,r1[p][1])for p in ps];coord={lin(ps,z):z for z in range(16)};bb=[sum((coord[rows[j]]>>i&1)<<j for j in range(8))for i in range(4)]
   assert aa==r['original_A_R_U_coordinates']and bb==r['full_original_B_R']and cc==r['full_original_C_R']and span(bb)==span(cc)==D
   assert all(bb)and all(cc)
   for mode in(0,1):
    for i,u in enumerate(ub):
     for w,j in product(VQ,range(8)):
      actualvalue=dot(table[u][w],1<<j);rhs=xor((a>>i&1)*dot(b,w)*dot(c,1<<j)for a,b,c in zip(aa,bb if mode==0 else cc,cc if mode==0 else bb));assert actualvalue==rhs;checks+=1
   kernels={z for z in range(16)if not lin(bb,z)};assert len(kernels)==2;lam=next(z for z in kernels if z);assert lam==r['unique_original_full_B_R_relation_word']
   failures=[];seen=set()
   for z,check in zip((1,2,3),r['all_three_universal_paired_A_checks']):
    q=lin(ub,z);ranks=[rank(table[q][1<<i]for i in range(8)),rank(table[q^64][1<<i]for i in range(8))];word=sum(dot(a,z)*dot(c,q)<<i for i,(a,c)in enumerate(zip(aa,cc)));assert word in kernels;delta=int(word==lam);seen.add(delta)
    weight=sum(dot(a,z)for a in aa);need=sum(ranks)//2-2+delta
    assert(check['physical_U_direction'],check['U_coordinates'],check['actual_matrix_rank_q'],check['actual_matrix_rank_q_plus_x'],check['original_R_A_weight'],check['original_R_self_product_word'],check['distinguished_kappa_direction'],check['necessary_original_G_A_weight'])==(q,z,*ranks,weight,word,bool(delta),need)
    if weight<need:failures.append(check)
   assert sum(c['distinguished_kappa_direction']for c in r['all_three_universal_paired_A_checks'])==1
   assert r['retained_by_universal_original_paired_A']==(not failures)
   if failures:assert r['positive_paired_A_violation']==failures[0];localc['positive_local_paired_A_failures']+=1
   else:kept[beta].append(r['original_local_R4_index']);localc['retained_local_paired_A_prototypes']+=1;perbeta[beta]+=1
 assert localkeys==set(localmap)and dict(localc)==d['local_paired_A_census']=={'positive_local_paired_A_failures':378,'retained_local_paired_A_prototypes':63}
 assert sum(perbeta.values())==63
 prior=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries'];eligible={i:g for i,g in enumerate(prior)if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'};assert len(eligible)==1152
 contexts=d['all744_complete_original_physical_Gamma_contexts'];cm={c['prior_fullcross_physical_geometry_index']:c for c in contexts};rejected={r['physical_geometry_index']:r for r in d['all408_positive_actual_third_rank3_geometry_exclusions']}
 assert len(cm)==744 and len(rejected)==408 and not(set(cm)&set(rejected))and set(cm)|set(rejected)==set(eligible)
 for gi,g in eligible.items():
  S=span(g['full_original_AH_S_basis']);AS=ann(S);tb=g['physical_T_basis'];ab=g['physical_AnnS_mod_x_basis'];adb=list(sorted(AD));cols=[sum(dot(table[a][b],t)<<k for k,t in enumerate(tb))for a,b in product(ab,adb)];ar=rank(cols)
  if gi in rejected:
   assert ar==3;r=rejected[gi];# certificate uses its fixed ascending Ann(D) basis
   ad=[];sp={0}
   for a in sorted(AD):
    if a not in sp:ad.append(a);sp=span(ad)
   beta=next(b for b in D-{0}if any((b^n)in S for n in N));ub=next(v['physical_U_mod_x_basis']for v in local if v['beta']==beta);certificate_ab=list(ub)
   for a in ab:
    if rank([64]+certificate_ab+[a])>len(certificate_ab)+1:certificate_ab.append(a)
   assert len(certificate_ab)==4 and span([64]+certificate_ab)==AS
   selected=r['positive_first_middle_column_indices'];sq=[[dot(table[certificate_ab[j//5]][ad[j%5]],t)for j in selected]for t in tb]
   assert sq==r['positive_literal_three_by_three_minor']and rank(sum(v<<k for k,v in enumerate(row))for row in sq)==3
   continue
  assert ar==2;c=cm[gi];assert span(c['full_original_AH_S_basis'])==S and c['original_odd_c_W_coordinates']==g['original_c_W_coordinates']
  ub=c['physical_U_mod_x_basis'];ef=c['physical_first_completing_E_basis'];cab=c['physical_first_AnnS_mod_x_basis'];assert cab==ub+ef and len(ef)==2 and span([64]+cab)==AS
  beta=c['beta'];assert beta in D-{0}and all(v in N for v in S if not any(dot(v,w)for w in WB))and span([64]+ub)=={u for u in W if not dot(beta,u)}
  gamma=c['forced_original_even_C_K_Gamma_basis'];assert len(gamma)==2 and span(gamma)<=D and len(span(gamma))==4
  codes=span(cols);forced={v for v in D if sum(dot(v,t)<<k for k,t in enumerate(tb))in codes};assert forced==span(gamma)
  t0=c['physical_R_only_T0_generator'];assert{t for t in span(tb)if all(not dot(ga,t)for ga in gamma)}=={0,t0}and t0
  dual=c['physical_Gamma_dual_inputs_in_T'];assert all(t in span(tb)for t in dual)and[[dot(ga,t)for ga in gamma]for t in dual]==[[1,0],[0,1]]
  Q=span(table[e][64]for e in cab);assert Q==span(c['actual_intrinsic_Q_basis'])and len(Q)==4 and Q<=N
  nq=c['all_common_K_N_mod_Q_generators'];assert len(nq)==2 and span(list(Q)+nq)==N
  actualm=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(cab)for j,w in enumerate(WB))for t in dual];assert actualm==c['cached_actual_Gamma_coefficient_matrices16']
 controls=d['all80520_complete_original_R_first_controls'];assert len(controls)==80520
 stored={(r['physical_context_index'],r['original_local_R4_index'],tuple(r['original_A_R_AnnS_coordinates'])):r for r in controls};assert len(stored)==80520
 failures={(r['physical_context_index'],r['original_local_R4_index']):r for r in d['all_positive_full_middle_T0_first_lift_failures']};assert len(failures)==1380
 expected=set();counter=Counter(prior_fullcross_geometries=1152,positive_prior_fullcross_third_rank3_exclusions=408,retained_physical_contexts=744)
 for c in contexts:
  ci=c['physical_context_index'];ef=c['physical_first_completing_E_basis'];ab=c['physical_first_AnnS_mod_x_basis'];t0=c['physical_R_only_T0_generator'];dual=c['physical_Gamma_dual_inputs_in_T']
  for li in kept[c['beta']]:
   counter['complete_context_local_pairs']+=1;r=local[li];aa,bb,cc=r['original_A_R_U_coordinates'],r['full_original_B_R'],r['full_original_C_R'];cols=[b if dot(v,t0)else 0 for b,v in zip(bb,cc)]
   targets=[table[e][t0]for e in ef];solutions=[[z for z in range(16)if lin(cols,z)==t]for t in targets]
   if any(not ss for ss in solutions):
    fail=failures[ci,li];a,b=fail['physical_first_input'],fail['physical_middle_input'];assert a in ef and fail['physical_third_T0_input']==t0 and all(not dot(col,b)for col in cols)and dot(table[a][b],t0)==1
    counter['positive_full_middle_T0_equation_failures']+=1;continue
   assert(ci,li)not in failures;counter['context_local_T0_equations_solvable']+=1
   for z0,z1 in product(*solutions):
    af=tuple(a|((z0>>i&1)<<2)|((z1>>i&1)<<3)for i,a in enumerate(aa));key=ci,li,af;expected.add(key);control=stored[key];counter['complete_original_R_first_controls']+=1
    mats=[]
    for t in dual:
     mat=sum((dot(table[a][w],t)^xor((av>>i&1)*dot(b,w)*dot(v,t)for av,b,v in zip(af,bb,cc)))<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB));assert not(mat&255);mats.append(mat)
    assert mats==control['known_original_K_Gamma_coefficient_matrices16']and control['all_original_A_R_full_S_shifts_free']
 assert expected==set(stored)and dict(counter)==d['complete_domain_census']
 assert d['all_full_original_R_B_and_C_in_D_by_two_separate_minimal_crosses']and d['no_R_only_U_V_V_block_assumed']and d['independent_alpha_and_c_retained']and d['no_paired_C_or_K_basis_filter']
 assert not d['B8_H4_A1C3_excluded']and not d['selected_B8_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_B8_H4_A1C3_ORIGINAL_R4_AND_FIRST_LIFT_DOMAIN_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),direct_rankone_four_subset_enumeration=441,separate_full_middle_and_third_cross_coefficients=checks,positive_paired_A_prototype_failures=378,retained_local_prototypes=63,nonuniform_retained_beta_census={str(b):n for b,n in perbeta.items()},prior_physical_geometries=1152,positive_actual_third_rank3_minors=408,retained_full_Gamma_contexts=744,complete_context_local_pairs=5922,positive_full_middle_first_lift_separators=1380,solvable_context_local_pairs=4542,all_complete_original_first_controls=80520,all_first_restrictions_and_full_S_shifts_preserved=True,separate_minimal_crosses_not_combined=True,no_invisible_R_middle_or_third_lift_omitted=True,no_subject_verifier_imported=True,primary_bytes_preserved=True,B8_H4_A1C3_excluded=False,selected_B8_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
