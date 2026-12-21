"""Complete unfiltered reciprocal six-original-slot point-five obstruction."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point5_form18':('af54054225d966c148b805b447a4b9cc55edc05142660809eae6131a273ae276','6781a0b33e7c1c36ed0203a4e9026e2caed647111e18a480e32d40898146dd87'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[]
 for v in vs:
  for b in bs:v=min(v,v^b)
  if v:bs.append(v);bs.sort(reverse=True)
 return bs
def lin(bs,z):
 a=0
 for i,b in enumerate(bs):
  if z>>i&1:a^=b
 return a
def coords(bs):return {lin(bs,z):z for z in range(1<<len(bs))}
def pair(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))
def factors(p):
 j=next(j for j in range(3)if any(p>>(3*i+j)&1 for i in range(4)));a=sum((p>>(3*i+j)&1)<<i for i in range(4));i=next(i for i in range(4)if a>>i&1);c=p>>(3*i)&7;assert pair(a,c)==p
 return a,c
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('own5negative_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('own5negative_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
 newbyL=defaultdict(list)
 for nr in bg['all980_physical_AH_S_spaces']:
  S=span(nr['full_original_AH_S_basis']);an=span(nr['literal_AnnS_basis']);ab=[];ss={0,64}
  for u in sorted(an):
   if u not in ss:ab.append(u);ss=span([64]+ab)
  assert len(ab)==4
  newbyL[tuple(sorted(span(nr['original_C_L_plane_basis'])))].append(dict(full_S_basis=nr['full_original_AH_S_basis'],physical_AnnS_mod_x_basis=ab,full_S=S))
 assert len(newbyL)==35 and all(len(ns)==28 for ns in newbyL.values())
 gs=[g for g in fd['all7840_full_original_S_c_physical_geometries']if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'and g['actual_effective_pair_image_rank']==5]
 assert len(gs)==240
 W=A.radical(64);wb=[1,4,64,128];projW={b:sum(dot(b,w)<<i for i,w in enumerate(wb))for b in range(256)}
 tally=Counter();oldbases=[];retainedprofiles=[];certs=[];geocounts=[];rejected=hashlib.sha256()
 def rejected_case(*xs):rejected.update((json.dumps(xs,separators=(',',':'))+'\n').encode())
 for gi,g in enumerate(gs):
  before=Counter(tally);ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];an=span([64]+ab);w=next(w for w in sorted(W)if w not in an);wco=coords([64]+tb);uco=coords([64]+ab)
  cWcodes=[sum(dot(c,wco[u]>>1)<<i for i,u in enumerate(wb))for c in range(8)]
  L=span(g['original_C_L_plane_basis']);Q=span(im(64,v)for v in range(256)if all(not dot(l,v)for l in L));assert len(Q)==4
  news=newbyL[tuple(sorted(Q))];rows=[sum(A.tr(a,1<<j,t)<<(3*i+k)for i,a in enumerate(ab)for k,t in enumerate(tb))for j in range(8)];zbase=[im(w,t)for t in tb]
  for ei,ext in enumerate(g['complete_admissible_rankone_extensions']):
   tally['extensions']+=1
   for ps in combinations(ext['all_nonzero_rankone_points'],6):
    tally['six_subsets']+=1
    if len(basis(ps))!=6:rejected_case(gi,ei,ps,'dependent_old_six_products');continue
    co=coords(ps);assert len(co)==64 and all(r in co for r in rows)
    bs=[sum((co[r]>>i&1)<<j for j,r in enumerate(rows))for i in range(6)];assert len(basis(bs))==5 and all(not dot(b,64)for b in bs)
    if any(not projW[b]for b in bs):rejected_case(gi,ei,ps,'original_B_R_not_W_live',bs);continue
    aa,cc=map(list,zip(*(factors(p)for p in ps)));assert all(cc)and all(cWcodes[c]for c in cc)
    bi=len(oldbases);oldbases.append(dict(old_geometry_index=gi,old_extension_index=ei,original_R_pair_basis=list(ps),original_A_R_AnnS_coordinates=aa,original_C_R_T_coordinates=cc,unique_reconstructed_full_original_B_R=bs,full_original_C_R_W_codes=[cWcodes[c]for c in cc],physical_free_first_input_w=w))
    tally['old_bases_with_live_B']+=1;knownU=[any(dot(a,uco[u]>>1)for u in W if u in an)for a in aa]
    for bits in range(64):
     if any(not knownU[i]and not(bits>>i&1)for i in range(6)):rejected_case(bi,bits,'original_A_R_W_zero');continue
     tally['first_W_profiles']+=1
     z=[zbase[k]^lin(bs,sum(((bits>>i)&1)*((cc[i]>>k)&1)<<i for i in range(6)))for k in range(3)];zz=span(list(Q)+z)
     if len(zz)>8:rejected_case(bi,bits,'full_residual_plus_Q_dimension_above3',basis(zz));continue
     compatible=[nr for nr in news if zz<=nr['full_S']]
     if not compatible:rejected_case(bi,bits,'no_full_Snew_extension_contains_Q_and_residual',basis(zz));continue
     fi=len(retainedprofiles);retainedprofiles.append(dict(old_basis_index=bi,all6_original_A_R_w_bits=bits,full_actual_residual_middle_covectors=z,reciprocal_original_missing_third_plane_Q=basis(Q),all_compatible_reciprocal_full_S_bases=[nr['full_S_basis']for nr in compatible]));tally['residual_first_profiles_retained']+=1
     for nr in compatible:
      nab=nr['physical_AnnS_mod_x_basis'];np=[pair(sum(dot(b,u)<<j for j,u in enumerate(nab)),c)for b,c in zip(bs,cc)];r=len(basis(np));assert r in(4,5)
      relation=next(k for k in range(1,64)if lin(np,k)==0);assert relation and lin(np,relation)==0
      certs.append(dict(retained_first_profile_index=fi,reciprocal_full_original_S_basis=nr['full_S_basis'],reciprocal_physical_first_basis=nab,fixed_old_physical_T_basis=tb,six_original_reciprocal_pair_products=np,nonzero_original_six_slot_relation=relation,actual_reciprocal_pair_rank=r,required_original_pair_rank=6))
      tally['reciprocal_full_S_contexts']+=1;tally['reciprocal_pair_rank_'+str(r)]+=1
  geocounts.append(dict(geometry_index=gi,full_original_S_basis=g['full_original_AH_S_basis'],original_c_W_coordinates=g['original_c_W_coordinates'],complete_counter_increment=dict(tally-before)))
 assert tally=={'extensions':468,'six_subsets':89526,'old_bases_with_live_B':2298,'first_W_profiles':50976,'residual_first_profiles_retained':648,'reciprocal_full_S_contexts':3888,'reciprocal_pair_rank_4':1248,'reciprocal_pair_rank_5':2640}
 assert len(oldbases)==2298 and len(retainedprofiles)==648 and len(certs)==3888
 # Invertible actual simultaneous transports carry the whole canonical original-factor cover.
 cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Complete selectedBpoint5 exclusion in preciseSEM13mu1point8P3H5active22 using reciprocal same-six-original-term dependence; larger selected points and globalrank remainopen.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  complete_unfiltered_counter_census=dict(tally),all240_complete_old_geometry_counter_records=geocounts,all2298_old_original_full_B_R_basis_reconstructions=oldbases,all648_complete_residual_first_profiles=retainedprofiles,all3888_positive_reciprocal_original_six_slot_dependence_certificates=certs,
  complete_rejected_candidate_history_digest=rejected.hexdigest(),all28_full_reciprocal_S_extensions_per_Q_tested=True,fixed_old_T_rank_equivalent_to_every_reciprocal_T=True,actual_transport_coefficient_checks=cells,
  no_colored_profile_or_new_c_or_reciprocal_domain_filter_used=True,all_full_unknown_original_A_C_lifts_retained=True,selected_B_point5_excluded=True,selected_B_point_lower6_with_predecessor=True,whole_P3H5_branch_excluded=False,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_SELECTED_POINT5_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),old_geometries=240,old_pair_spaces=468,old_full_middle_basis_reconstructions=2298,positive_reciprocal_original_dependence_certificates=3888,seconds=time.monotonic()-st,whole_P3H5_branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
