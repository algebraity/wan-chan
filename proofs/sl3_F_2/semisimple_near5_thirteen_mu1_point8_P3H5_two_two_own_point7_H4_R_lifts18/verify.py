"""Complete original H4/G3 local R5 and AnnS-first-lift domain."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_form18':('eb26cbe51afdfc6ca0cfa9693ac776d172cbfe3466d37058c560917ce127b58d','888772ae0e5cb4b89af81d1b5ba5b71dd73735b6106adcaad503abdc990d0134'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e','6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def module(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 out={0}
 for v in vs:out|={v^w for w in tuple(out)}
 return out
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={v^w for w in tuple(ss)}
 return bs
def lin(bs,z):
 out=0
 for i,b in enumerate(bs):
  if z>>i&1:out^=b
 return out
def pair(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))
def factors(p):
 i=next(i for i in range(4)if p>>(3*i)&7);c=p>>(3*i)&7;j=next(j for j in range(3)if c>>j&1);a=sum(((p>>(3*k+j))&1)<<k for k in range(4));assert pair(a,c)==p
 return a,c
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for f in('local_R5.py','first_lifts.py'):pins[str((H/f).relative_to(ROOT))]=sha(H/f)
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=module('H4_domain_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=module('H4_domain_actual',hp);L=module('H4_local_R5',H/'local_R5.py');F=module('H4_first_lifts',H/'first_lifts.py')
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 local=L.compute(A);local.pop('seconds');assert local['counters']['retained']==46410 and local['counters']['AB_pairrank_4']==31458 and local['counters']['AB_pairrank_5']==14952
 rank_cache={q:len(basis(A.rows(q)))for q in span([1,4,64,128])-{0}}
 selected=[];excluded=[]
 for ri,r in enumerate(local['records']):
  bd,h,aa,cc,ub=r['original_R5_B_D_parts'],r['original_R5_B_N_word'],r['original_R5_A_U_profiles'],r['original_R5_C_D_parts'],r['physical_U_mod_x_basis'];bf=[b^(2 if h>>i&1 else 0)for i,b in enumerate(bd)];assert len(basis(bf))==4
  kap=next(k for k in range(1,32)if not lin(bf,k));cases=[]
  for direction in(1,2,3):
   q=lin(ub,direction);word=sum(dot(a,direction)*dot(c,q)<<i for i,(a,c)in enumerate(zip(aa,cc)));assert word in(0,kap);delta=int(word==kap);rs=rank_cache[q]+rank_cache[q^64];wt=sum(dot(a,direction)for a in aa);lower=rs//2-2+delta
   cases.append(dict(U_direction=direction,physical_q=q,kappa_direction=delta,full_paired_rank_sum=rs,A_R_weight=wt,necessary_lower=lower))
  assert sum(c['kappa_direction']for c in cases)==1
  fail=[c for c in cases if c['A_R_weight']<c['necessary_lower']]
  if fail:excluded.append(dict(original_local_control_index=ri,positive_failed_actual_paired_A_case=fail[0]));continue
  r=dict(r);r.update(original_local_control_index=ri,original_full_BR_kernel_word=kap,paired_A_cases=cases);selected.append(r)
 assert len(selected)==12444 and len(excluded)==33966
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');gs=[g for g in fd['all7840_full_original_S_c_physical_geometries']if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'];assert len(gs)==1152
 D=span([1,4,128]);N=span([2,8,16,32]);rp={pair(a,c)for a,c in product(range(1,16),range(1,8))};contexts=[];qc=Counter();rejected=[]
 for gi,g in enumerate(gs):
  ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];images=[im(u,t)for u,t in product(ab,tb)]
  for n in sorted(N-{0}):
   BR=span([1,4,128,n]);fb=basis(u for u in range(256)if all(not dot(b,u)for b in BR));assert len(fb)==4
   rows=[sum(dot(u,c)<<j for j,c in enumerate(images))for u in fb];K=span(rows);rank=len(basis(rows));points=sorted((K-{0})&rp);ir=len(basis(points));qc['all_contexts']+=1
   if rank not in(1,2)or ir!=rank:rejected.append(dict(geometry_index=gi,full_BR_extra_N=n,reason='actual_quotient_rank_or_rankone_span_incompatible_with_K3',actual_rank=rank,rankone_span=ir));continue
   ff=[factors(p)for p in sorted(K-{0})]if all(p in rp for p in K-{0})else[]
   if not ff or len({c for a,c in ff})!=1:qc['rank2_without_common_third']+=1;rejected.append(dict(geometry_index=gi,full_BR_extra_N=n,reason='actual_rank2_image_has_no_common_third_factor'));continue
   gamma=ff[0][1];P2=span(sum(dot(im(64,u),1<<j)<<i for i,u in enumerate(ab))for j in range(8));assert len(P2)==4 and all(a in P2 for a,c in ff)
   contexts.append(dict(geometry_index=gi,oldS=g['full_original_AH_S_basis'],oldc=g['original_c_W_coordinates'],full_BR_extra_N=n,actual_middle_input_AnnBR_basis=fb,actual_pair_image_basis=basis(rows),rankone_image_points=points,forced_active_C_even_T_line=gamma));qc['rank'+str(rank)+'_common_third']+=1
 assert qc=={'all_contexts':17280,'rank1_common_third':360,'rank2_common_third':912,'rank2_without_common_third':4560}and len(contexts)==1272,(qc,len(contexts))
 first=F.compute(A,dict(records=selected),contexts,gs);first.pop('seconds');assert first['counters']=={'context_local_controls':2029632,'R_only_T0_linear_rejected':1728696,'R_only_T0_controls':33528,'K_common_first_linear_rejected':25512,'paired_C_rejected':267408,'full_first_reconstructions':50352,'quotient_rank_1':3864,'quotient_rank_2':46488}
 assert len(first['records'])==50352
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 out=dict(scope='Complete necessary H4G3 B7 R5 prototypes/full-middle/N-third families and first restrictions onAnnS; no whole point7 exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  complete_local_R5_counter_census=local['counters'],all7_local_U_counter_records=local['all7_U_records'],all12444_paired_A_local_R5_prototypes=selected,all33966_positive_paired_A_floor_failures=excluded,complete_full_BR_quotient_counter_census=dict(qc),all1272_complete_full_BR_quotient_contexts=contexts,all16008_rejected_full_BR_quotient_contexts=rejected,
  complete_first_reconstruction_counter_census=first['counters'],first_reconstruction_cached_linear_systems=first['cached_linear_systems'],all50352_complete_original_R_AnnS_first_lift_controls=first['records'],actual_transport_coefficients=cells,
  original_full_A_R_S_shifts_retained=True,all11_zero_product_orientations_retained=True,two_separate_actual_local_blocks=True,no_R_only_U_V_V_assumption=True,full_original_B_R_reconstructed=True,original_full_C_N_affine_families_retained=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,H4G3_excluded=False,selected_B7_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
 return json.loads(json.dumps(out))
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_B7_H4_COMPLETE_R5_CROSS_LIFT_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),local_R5_prototypes=46410,paired_A_prototypes=12444,full_middle_quotient_contexts=1272,complete_first_restriction_controls=50352,seconds=time.monotonic()-st,H4G3_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
