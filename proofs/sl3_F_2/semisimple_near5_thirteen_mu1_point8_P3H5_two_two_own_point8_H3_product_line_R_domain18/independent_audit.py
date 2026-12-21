"""Separate finite curation audit of every original H3 product-line R3 frame."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SOURCE='5c318cb56eca87500ee30d7524799cc3c14b51825a97ac0109d30afbb4a53fee'
DATA='05c84078192d51975311292430686b054a5136cf0d5bba42f69b0eb1671c4230'
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 o=0
 for v in vs:o^=v
 return o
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
def outer(a,c):return xor(c<<(3*i)for i in range(2)if a>>i&1)
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('H3d1_domain_separate_actual',hp).actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('H3d1_domain_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 WB=(1,4,64,128);VQ=(1,4,128);W=span(WB);D=span(VQ);r1={outer(a,c):(a,c)for a,c in product(range(1,4),range(1,8))};local=d['all1764_complete_original_local_R3_profiles'];assert len(local)==1764
 stored={(r['beta'],r['active_original_small_product'],tuple(r['original_R_small_products'])):r for r in local};assert len(stored)==1764;seen=set();perbeta=Counter();indices=defaultdict(list)
 for beta in D-{0}:
  ub=next(r['physical_U_mod_x_basis']for r in local if r['beta']==beta);assert len(ub)==2 and span([64]+ub)=={u for u in W if not dot(beta,u)}
  ims=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(ims))for j in range(8)];K=span(rows)
  # Enumerate all rank-one four-subsets first, then choose the distinguished
  # active product. No primary P4/E/R generator or scratch output is read.
  bases=[ps for ps in combinations(sorted(r1),4)if rank(ps)==4 and K<=span(ps)];assert len(bases)==63
  for ps in bases:
   coord={lin(ps,z):z for z in range(16)};allB=[sum((coord[row]>>i&1)<<j for j,row in enumerate(rows))for i in range(4)]
   for ei,active in enumerate(ps):
    rr=tuple(p for p in ps if p!=active);key=beta,active,rr;seen.add(key);r=stored[key];aa=[r1[p][0]for p in rr];cc=[lin(VQ,r1[p][1])for p in rr];bb=[b for i,b in enumerate(allB)if i!=ei]
    assert r['original_A_R_U_coordinates']==aa and r['original_C_R_D_parts']==cc and r['full_original_B_R']==bb and all(b in D-{0}for b in bb)
    assert r['original_B_R_W_coordinates']==[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in bb]
    assert r['full_middle_aggregate_on_active_product']==allB[ei]and r['active_first_U_line']==r1[active][0]and r['active_third_W_line']==lin(VQ,r1[active][1])and set(r['provided_small_pair_space'])==span(ps)
    assert r['all12_original_R_C_N_bits_free'];perbeta[beta]+=1;indices[beta].append(r['original_local_R3_index'])
 assert seen==set(stored)and all(n==252 for n in perbeta.values())and{str(b):n for b,n in perbeta.items()}==d['local_profile_census_by_beta']
 contexts=d['all744_literal_universal_physical_Gamma_contexts'];prior=read(P/(PRE+'own_point8_H4_R_domain18')/'data.json')['all744_complete_original_physical_Gamma_contexts'];assert contexts==prior and len(contexts)==744
 failures={(r['physical_context_index'],r['original_local_R3_index']):r for r in d['all28512_positive_full_middle_no_first_lift_cases']};assert len(failures)==28512
 families={(r['physical_context_index'],r['original_local_R3_index']):r for r in d['all49680_complete_original_first_lift_families']};assert len(families)==49680 and not(set(families)&set(failures))
 controls=d['all287280_complete_original_R_first_controls'];cm={(r['physical_context_index'],r['original_local_R3_index'],tuple(r['original_A_R_AnnS_coordinates'])):r for r in controls};assert len(controls)==len(cm)==287280
 expected=set();joins=set();counts=Counter(universal_physical_rank2_Gamma_contexts=744);incidence=Counter()
 for ci,c in enumerate(contexts):
  assert ci==c['physical_context_index'];ub=c['physical_U_mod_x_basis'];ef=c['physical_first_completing_E_basis'];ab=c['physical_first_AnnS_mod_x_basis'];t0=c['physical_R_only_T0_generator'];Gamma=span(c['forced_original_even_C_K_Gamma_basis']);dual=c['physical_Gamma_dual_inputs_in_T'];beta=c['beta'];incidence[beta in Gamma]+=1
  targets=[table[e][t0]for e in ef]
  actualm=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in dual]
  assert actualm==c['cached_actual_Gamma_coefficient_matrices16']
  for li in indices[beta]:
   r=local[li]
   if r['active_third_W_line']not in Gamma:continue
   key=ci,li;joins.add(key);counts['complete_local_geometry_profiles']+=1;aa,bb,cc=r['original_A_R_U_coordinates'],r['full_original_B_R'],r['original_C_R_D_parts'];cols=[b if dot(v,t0)else 0 for b,v in zip(bb,cc)]
   assert all(table[u][t0]==xor(b for a,b,v in zip(aa,bb,cc)if(a>>i&1)and dot(v,t0))for i,u in enumerate(ub))
   solutions=[[z for z in range(8)if lin(cols,z)==v]for v in targets]
   if any(not ss for ss in solutions):
    f=failures[key];a,b=f['physical_first_input'],f['physical_middle_input'];assert a in ef and f['physical_third_T0_input']==t0 and all(not dot(b,col)for col in cols)and dot(table[a][b],t0)==1;counts['positive_full_middle_no_first_lift_profiles']+=1;continue
   f=families[key];assert f['all_original_e0_first_words']==solutions[0]and f['all_original_e1_first_words']==solutions[1];counts['complete_original_first_lift_families']+=1
   bc=[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in bb]
   for z0,z1 in product(*solutions):
    af=tuple(a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(aa));ckey=ci,li,af;expected.add(ckey);r=cm[ckey];assert r['first_lift_family_index']==f['first_lift_family_index']
    rm=[sum(b<<(4*i)for i in range(4)if a>>i&1)for a,b in zip(af,bc)];mats=[v^xor(m for m,g in zip(rm,cc)if dot(g,t))for v,t in zip(actualm,dual)];assert mats==r['known_original_K_Gamma_coefficient_matrices16'];counts['complete_original_R_first_controls']+=1
 assert joins==set(families)|set(failures)and expected==set(cm)and dict(counts)==d['complete_domain_census']
 assert incidence=={True:288,False:456}
 assert d['H4_contexts_used_only_as_literal_universal_physical_geometry']and d['no_H4_local_expression_or_paired_filter_used']and d['no_beta_in_Gamma_premise']and d['all12_original_R_C_N_bits_and_all_original_A_R_S_shifts_free']
 assert(d['active_K_projected_product_rank'],d['active_K_third_W_rank'],d['provided_original_K_first_AnnS_rank'],d['provided_original_K_full_C_rank'])==(1,2,3,4)
 assert not d['H3_B8_A1C3_product_line_excluded']and not d['selected_B8_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='SEPARATE_COMPLETE_H3_B8_A1C3_PRODUCT_LINE_ORIGINAL_R3_DOMAIN_AUDIT_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),direct_rankone_four_subset_bases=441,distinguished_active_line_original_R_profiles=1764,profiles_per_beta=252,all_physical_Gamma_contexts=744,beta_inside_Gamma_contexts=288,beta_outside_Gamma_contexts=456,all_geometry_local_joins=78192,positive_full_middle_no_first_lift_profiles=28512,complete_original_first_lift_families=49680,complete_original_first_controls=287280,no_H4_paired_or_local_concision_filter_imported=True,all12_original_R_N_and_first_S_shifts_free=True,no_subject_verifier_or_scratch_imported=True,reviewer_authored_original_exploratory_candidate=True,independent_root_mathematical_review_remains_separate=True,primary_bytes_preserved=True,product_line_excluded=False,selected_B8_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
