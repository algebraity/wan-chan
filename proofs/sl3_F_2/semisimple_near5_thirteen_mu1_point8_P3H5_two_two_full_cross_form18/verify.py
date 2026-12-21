"""Complete full quotient-cross domain, preserving original G8 factors."""
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
BGD='d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032';BGS='33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'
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
def rem(v,bs):
 for b in bs:v=min(v,v^b)
 return v
def lin(bs,z):
 a=0
 for i,b in enumerate(bs):
  if z>>i&1:a^=b
 return a
def minor(rows,n,width=8):
 ii=[];bs=[]
 for i,r in enumerate(rows):
  if r not in span(bs):ii.append(i);bs.append(r)
  if len(ii)==n:break
 assert len(ii)==n
 cols=[sum(((rows[i]>>j)&1)<<k for k,i in enumerate(ii))for j in range(width)];jj=[];bs=[]
 for j,c in enumerate(cols):
  if c not in span(bs):jj.append(j);bs.append(c)
  if len(jj)==n:break
 assert len(jj)==n
 sq=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii];assert len(span(sq))==1<<n
 return dict(row_indices=ii,column_indices=jj,positive_minor_rows=sq,minor_size=n)
def factor(p):
 j=next(j for j in range(3)if any(p>>(3*i+j)&1 for i in range(4)));a=sum((p>>(3*i+j)&1)<<i for i in range(4));i=next(i for i in range(4)if a>>i&1);c=p>>(3*i)&7
 assert p==sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))
 return[a,c]
def compute():
 bp=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18';hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py'
 pins={str((bp/'data.json').relative_to(ROOT)):BGD,str((bp/'verify.py').relative_to(ROOT)):BGS,str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('p3h5_full_cross_graph',gp);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('p3h5_full_cross_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,c):return sum(A.tr(a,1<<j,c)<<j for j in range(8))
 d=read(bp/'data.json');W=A.radical(64);wb=[1,4,64,128];D=[1,4,128]
 Lvs={tuple(r['original_C_L_plane_basis']):[z['v']for z in r['all30_actual_v_necessary_equations']if z['reason']=='passes_original_P_W_necessary_equation']for r in d['all35_original_C_L_planes_and1050_actual_v_witnesses']}
 r1=sorted({sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))for a in range(1,16)for c in range(1,8)});assert len(r1)==105
 geometries=[];census=Counter();extcensus=Counter();rankcensus=Counter();vtotal=0;exttotal=0
 for sr in d['all980_physical_AH_S_spaces']:
  S=span(sr['full_original_AH_S_basis']);L=sr['original_C_L_plane_basis'];anns=span(sr['literal_AnnS_basis']);ab=[];ss={0,64}
  for a in sorted(anns):
   if a not in ss:ab.append(a);ss=span([64]+ab)
  assert len(ab)==4 and ss==anns
  for c in range(16):
   if not dot(c,4):continue
   T={lin(wb,z)for z in range(16)if not dot(c,z)};tb=basis(T);assert len(tb)==3 and 64 not in T
   midrows=[im(a,t)for a in ab for t in tb];J=basis(midrows);JD=basis(midrows+D);assert all(not dot(z,64)for z in JD)
   rec=dict(original_C_L_plane_basis=L,full_original_AH_S_basis=sr['full_original_AH_S_basis'],original_c_W_coordinates=c,physical_AnnS_mod_x_basis=ab,physical_T_basis=tb,actual_full_middle_image_basis=J,actual_full_middle_image_plus_D_rank=len(JD))
   if len(JD)==7:
    rec.update(reason='full_BG_rank7_x_odd_contradicts_J_plus_D_rank7_in_Annx',positive_full_rank7_minor=minor(midrows+D,7));census[rec['reason']]+=1;geometries.append(rec);continue
   assert len(JD)in(5,6)
   rows=[sum(A.tr(a,1<<m,t)<<(3*i+j)for i,a in enumerate(ab)for j,t in enumerate(tb))for m in range(8)];K=basis(rows);r=len(K);assert r==len(J)and r in(5,6)
   groups=defaultdict(list)
   for p in r1:groups[rem(p,K)].append(p)
   inside=groups.pop(0,[]);ir=len(basis(inside));assert ir<r
   extensions=[];failures=[]
   for q,pts in sorted(groups.items()):
    rp=sorted(inside+pts);br=basis(rp)
    if len(br)!=r+1:
     failures.append(dict(rankone_coset_representative=q,all_rankone_points_in_extension=rp,rankone_span_dimension=len(br)));continue
    # Basis chosen from the actual rankone matrices, not from Gaussian row combinations.
    rb=[];ss={0}
    for p in rp:
     if p not in ss:rb.append(p);ss|={p^z for z in tuple(ss)}
    assert len(rb)==r+1
    coeff={lin(rb,z):z for z in range(1<<len(rb))};cols=[0]*len(rb)
    for m,row in enumerate(rows):
     z=coeff[row]
     for i in range(len(rb)):
      if z>>i&1:cols[i]|=1<<m
    assert all(rows[m]==lin(rb,sum(((b>>m)&1)<<i for i,b in enumerate(cols)))for m in range(8))
    extensions.append(dict(extension_extra_coset=q,full_projected_pair_space_basis=basis(K+[q]),all_nonzero_rankone_points=rp,rankone_basis=rb,rankone_basis_factors=[factor(p)for p in rb],local_minimum_expression_full_middle_columns=cols,local_cross_rank=r+1))
   rec.update(actual_effective_pair_image_basis=K,actual_effective_pair_image_rank=r,all_rankone_points_in_actual_image=inside,rankone_span_of_actual_image=ir,all_failed_rankone_coset_extensions=failures)
   if not extensions:
    rec.update(reason='no_rankone_generated_r_plus1_extension_of_actual_pair_image');census[rec['reason']]+=1;geometries.append(rec);continue
   vs=[v for v in Lvs[tuple(L)]if all(not dot(b,v)for b in J)]
   assert len(vs)==(2 if r==6 else 6)
   rec.update(reason='retained_complete_original_pair_space_and_kernel_domain',complete_admissible_rankone_extensions=extensions,compatible_original_full_BG_common_kernel_inputs=vs,original_eight_slots_zero_products_and_repetitions_retained=True)
   census[rec['reason']]+=1;rankcensus[str(r)]+=1;vtotal+=len(vs);exttotal+=len(extensions)
   for ext in extensions:extcensus[str(r)+'_'+str(len(ext['all_nonzero_rankone_points']))]+=1
   geometries.append(rec)
 assert len(geometries)==7840 and census=={'full_BG_rank7_x_odd_contradicts_J_plus_D_rank7_in_Annx':5488,'no_rankone_generated_r_plus1_extension_of_actual_pair_image':1200,'retained_complete_original_pair_space_and_kernel_domain':1152}
 assert rankcensus=={'6':912,'5':240}and exttotal==3492 and vtotal==3264
 transports=[];cells=0
 for tr in d['all28_actual_simultaneous_transports']:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_center'];assert lin(fw,64)==x
  assert all(lin(bw,lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  transports.append(tr)
 assert len(transports)==28 and cells==14336
 return dict(scope='Complete necessary full quotient-cross/pair-space/common-full-BG-kernel domain for precise point8 P3H5 active(2,2), alpha and c independent; not a branch negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all7840_full_original_S_c_physical_geometries=geometries,complete_geometry_census=dict(census),retained_geometry_middle_rank_census=dict(rankcensus),complete_admissible_extension_point_census=dict(extcensus),admissible_pair_spaces=exttotal,compatible_original_common_kernel_contexts=vtotal,
  all105_nonzero_rankone_effective_four_by_three_matrices=r1,first_effective_space_is_actual_AnnS_mod_x=True,both_projected_zero_product_orientations_and_all_full_lifts_retained=True,
  retained_local_cross_rank_exact_r_plus1_is_not_full_tensor_algorithm=True,original_alpha_and_c_remain_independent=True,
  all28_actual_simultaneous_transports=transports,actual_transport_coefficient_checks=cells,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_FULL_QUOTIENT_CROSS_NECESSARY_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),physical_geometries=7840,retained_geometries=1152,complete_pair_extensions=3492,compatible_original_common_kernel_contexts=3264,seconds=time.monotonic()-st,branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
