"""Original selected B10--12 supports and complete shared pair-six catalogue."""
from pathlib import Path
from itertools import combinations,combinations_with_replacement,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point9_obstruction18':('e3ea7616cbb43ff7825c51e3d847da877cde62c9264dfadc6ee5102bc366e0b3','82a8595eaf4031c04d2f7b338b78af0678d279b85fad09505872328dc9981709'),
 PRE+'G6_first_U_line_obstruction18':('41965b00fc53e4bb8faae4ae07f9738fb9cd858af813549917c14d89a793f9c3','c1ad7685e6f6c1ee0ddf7b93d3d5761678e27998cec97450b547b915a4f18bab'),
 PRE+'G6_two_first_third_plane_obstruction18':('5e2d8c01534d23d0bbeb6481c22878d3f9fccb8a54a1b91086950e7dffb9e70e','154c81913b04390636697e3f3de9abd171c0174ea0bbeb976437b6e1b29f0f65'),
 PRE+'G_C_line_six_obstruction18':('5ec7c2f2ba697663f5fa3fe84ca37bf36108776333e4f0d06a53e041e415cb16','37c05fc33b1062c77dc96a22808d68ac4d38dc38f977137507d4dc01ed6c40d0'),
 PRE+'G7_R1_obstruction18':('0dfb8afa0f3da4cf5133338bfb30ba88836dff150b6275e3bb6d32e2da2f757e','85c68552c55bccc202f39b54ae000f2d8e1458c217fc963d870695e7769e0564'),
 PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1')}
PEERS={
 PRE+'own_point9_obstruction18':('62a89518058d226d631fc9d012eea46d20979289affd1b72f96bb6fd99eaf053','c2442ed5705e5b18612d843c3aabe429b1a11ebd51b6bed2930163f0b5af637e'),
 PRE+'G6_two_first_third_plane_obstruction18':('3ecd9f24a9dea4237c1ed24dec1b49d1cba4bf77b9b7404716cfb0a99996ed91','1f1cd82d104120032096f423b92dc44d50ba097f48f94af2651cd9441f253480')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
WB=[1,4,64,128];VQ=[1,4,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def xor(xs):
 z=0
 for x in xs:z^=x
 return z
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):return xor(b for i,b in enumerate(bs)if z>>i&1)
def rank(xs):
 piv={}
 for x in xs:
  while x:
   b=x&-x
   if b in piv:x^=piv[b]
   else:piv[b]=x;break
 return len(piv)
def span(xs):
 s={0}
 for x in xs:s|={x^z for z in tuple(s)}
 return s
def basis(xs):
 b=[]
 for x in sorted(set(xs),reverse=True):
  if rank(b+[x])>len(b):b.append(x)
 return b
def outer(a,c,n=4):return xor(c<<(3*i)for i in range(n)if a>>i&1)
def minor(xs,n):
 ii=[]
 for i,x in enumerate(xs):
  if rank([xs[j]for j in ii]+[x])>len(ii):ii.append(i)
  if len(ii)==n:break
 jj=[];rs=[]
 for j in range(8):
  v=sum((xs[i]>>j&1)<<k for k,i in enumerate(ii))
  if rank(rs+[v])>len(rs):jj.append(j);rs.append(v)
  if len(jj)==n:break
 assert len(ii)==len(jj)==n
 sq=[sum((xs[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii];assert rank(sq)==n
 return[ii,jj,sq]
def calculate(require_completed_peers=True):
 if require_completed_peers:assert all('PENDING'not in hs for hs in PEERS.values()),'B9 composition independent gate must complete before freeze'
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 peers={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()if'PENDING'not in hs for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peers)
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('high_selected_point_complete_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,hs in PEERS.items():
  if'PENDING'in hs:continue
  r=read(P/n/'independent_audit.json');assert r['audit_source_sha256']==hs[0]and r['subject_source_sha256']==PACKAGES[n][1]and r['subject_data_sha256']==PACKAGES[n][0]and r['status'].endswith('PASS')and r['global_rank_claim']is None
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 assert ds[PRE+'own_point9_obstruction18']['selected_B_point_range']==[10,12]
 assert ds[PRE+'G6_first_U_line_obstruction18']['generic_original_K6_first_U_line_excluded']
 assert ds[PRE+'G6_two_first_third_plane_obstruction18']['generic_original_K6_two_first_third_plane_excluded']
 assert ds[PRE+'G_C_line_six_obstruction18']['generic_original_G_third_line_six_excluded']
 assert ds[PRE+'G7_R1_obstruction18']['generic_original_K7_R1_excluded']
 A=load('high_selected_point_independent_actual_trace',hp)
 units=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rr=[[0]*256 for _ in range(8)]
 for i in range(8):
  for z in range(1,256):b=z&-z;rr[i][z]=rr[i][z^b]^units[i][b.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for z in range(1,256):b=z&-z;table[z]=[a^c for a,c in zip(table[z^b],rr[b.bit_length()-1])]
 W=span(WB);D=span(VQ);N=span([2,8,16,32]);R1={outer(a,c)for a,c in product(range(1,16),range(1,8))};smallR1={outer(a,c,2)for a,c in product(range(1,4),range(1,8))}
 assert len(R1)==105
 local=[];allsmall={}
 for beta in sorted(D-{0},reverse=True):
  ub=[]
  for u in sorted(W,reverse=True):
   if not dot(beta,u)and rank([64]+ub+[u])>len(ub)+1:ub.append(u)
  vv=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vv))for j in range(8)];K=span(rows)
  spp={tuple(sorted(span(list(K)+[p])))for p in range(64)if p not in K};spp=sorted(s for s in spp if rank(set(s)&smallR1)==4);assert len(spp)==3
  for S0 in spp:
   for rho in(1,2,3):
    q={outer(rho,c,2)for c in range(8)}&set(S0);assert rank(q)<=2
    local.append(dict(beta=beta,physical_U_mod_x_basis=ub,provided_small_pair_space=list(S0),nonzero_first_line=rho,complete_common_first_intersection=sorted(q),rank_upper2=rank(q)))
  allsmall[beta]=(ub,rows)
 assert len(local)==63
 g6=[]
 for t,e in product(range(3),range(4)):
  if t==0:leaf='two_R_slots_cannot_supply_actual_small_rank4'
  elif t==1:leaf='generic_K6_first_U_line_obstruction'
  elif e==0:leaf='six_zero_fullcross_products_leave_only_two_R_slots'
  elif e==1:leaf='generic_at_least_six_G_third_line_obstruction'
  elif e==2:leaf='generic_K6_two_first_third_plane_obstruction'
  else:assert 4+2+e>6+2;leaf='same_original_Mx_rank2_Sylvester_first4_third_at_least5'
  g6.append(dict(original_K_count=6,original_R_count=2,first_U_rank=t,third_W_rank=e,completed_leaf=leaf))
 support=[];ret=[];census=Counter();rankcases=[]
 for bpoint in(10,11,12):
  for slots in combinations(range(5,18),bpoint):
   hh=sorted(set(slots)&set(range(5,10)));kk=sorted(set(slots)&set(range(10,18)));inactive=sorted(set(range(10,18))-set(kk));h=len(hh);g=len(kk)
   r=dict(selected_B_point=bpoint,original_active_slots=list(slots),original_active_H_slots=hh,original_active_G_K_slots=kk,original_inactive_G_R_slots=inactive)
   if h not in(0,2,3,4):r['reason']='excluded_original_H_relation_code_point_weight';census['H_code_excluded']+=1
   elif g==6:r['reason']='all_original_G_weight6_cases_excluded';census['G6_excluded']+=1
   else:
    assert g in(7,8)
    aa=[a for a in(2,3)if a+4<=bpoint-4 and(h!=4 or a==3)]
    assert aa
    r.update(reason='remaining_original_G7_or_G8_full_lift_form',original_K_first_U_rank=2,original_K_first_AnnS_rank=4,original_K_third_W_rank=3,original_full_CK_rank_range=[5,5]if g==7 else[5,6],active_third_W_rank=4,all_active_first_W_rank_alternatives=aa)
    ret.append(r);census[f'B{bpoint}_H{h}_G{g}']+=1
    for a in aa:rankcases.append(dict(selected_B_point=bpoint,original_active_slots=list(slots),active_first_W_rank=a,active_third_W_rank=4,active_full_first_rank=4+a,active_full_third_rank=8,active_H_W_zero_forced=(a==2),H3_full_first_span_L_forced=(a==2 and h==3),all_full_original_lifts_retained=True))
   support.append(r)
 assert len(support)==377 and len(ret)==145 and len(rankcases)==155
 assert census=={'H_code_excluded':92,'G6_excluded':140,'B10_H2_G8':10,'B10_H3_G7':80,'B11_H3_G8':10,'B11_H4_G7':40,'B12_H4_G8':5},census
 zero_orientations=[[a,c]for a,c in product(range(16),range(8))if not a or not c];assert len(zero_orientations)==23
 contexts=[];retained=[];ccount=Counter();projectedG7=[];projectedG8=[]
 fc=ds[PRE+'full_cross_form18']['all7840_full_original_S_c_physical_geometries']
 for gi,g in enumerate(fc):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=span(g['full_original_AH_S_basis']);ab=[]
  for a in sorted((a for a in range(256)if all(not dot(a,s)for s in S)),reverse=True):
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  tb=basis(span(g['physical_T_basis']));assert len(ab)==4 and len(tb)==3 and 64 not in span(tb)
  fullthird=[table[a][w]for a,w in product(ab,WB)];tr=rank(fullthird);assert tr in(5,7)
  beta=next(b for b in D-{0}if any((b^n)in S for n in N));Q=span(table[a][64]for a in ab)
  rec=dict(prior_fullcross_physical_geometry_index=gi,full_original_AH_S_basis=g['full_original_AH_S_basis'],original_c_W_coordinates=g['original_c_W_coordinates'],beta=beta,physical_AnnS_mod_x_basis=ab,physical_T_basis=tb,all16_actual_full_third_columns=fullthird,actual_full_third_rank=tr)
  contexts.append(rec);ccount['all_actual_S_c_contexts']+=1
  if tr==7:rec.update(reason='positive_actual_third7_above_same_original_G7_or_G8_upper6',positive_actual_seven_minor=minor(fullthird,7));ccount['positive_third_rank7_contexts']+=1;continue
  assert span(fullthird)==span(list(Q)+list(D))and len(Q)==4
  vals=[table[a][t]for a,t in product(ab,tb)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vals))for j in range(8)];K5=span(rows);assert rank(vals)==5 and len(K5)==32 and rank(K5&R1)<5
  spaces={tuple(sorted(span(list(K5)+[p])))for p in R1-K5};all_ext=[];admissible=[]
  for E0 in sorted(spaces):
   E=set(E0);pts=sorted(E&R1);r=rank(pts);e=dict(complete_pair_six_extension=list(E0),all_nonzero_rankone_points=pts,rankone_span_rank=r)
   all_ext.append(e)
   if r==6:admissible.append(e)
  assert len(admissible)==1
  E=admissible[0];points=E['all_nonzero_rankone_points'];relations=[z for z in range(1,1<<len(points))if not lin(points,z)];assert len(points)in(7,8)
  weights=sorted(z.bit_count()for z in relations);assert weights==([3]if len(points)==7 else[3,6,7])
  ub,_=allsmall[beta];aco={lin(ab,z)^s:z for z in range(16)for s in(0,64)}
  def project(p):return xor(xor((p>>(3*j))&7 for j in range(4)if aco[u]>>j&1)<<(3*i)for i,u in enumerate(ub))
  proj=span(project(p)for p in E['complete_pair_six_extension']);assert len(proj)==16 and rank(proj&smallR1)==4
  g8=[]
  for ix in combinations_with_replacement(range(len(points)+1),8):
   ps=[0 if i==len(points)else points[i]for i in ix]
   if not xor(ps)and rank(ps)==6:g8.append(ps)
  g7=[]
  for ix in combinations_with_replacement(range(len(points)+1),7):
   ps=[0 if i==len(points)else points[i]for i in ix]
   if xor(ps):continue
   for p in [0]+points:
    if rank(ps+[p])==6:g7.append(dict(original_K7_product_multiset=ps,original_R_product=p))
  assert len(g8)==(0 if len(points)==7 else 3)and len(g7)==(0 if len(points)==7 else 11)
  ccount['rankone_points_'+str(len(points))+'_contexts']+=1
  rr=dict(prior_fullcross_physical_geometry_index=gi,physical_AnnS_mod_x_basis=ab,physical_T_basis=tb,all12_actual_full_middle_columns=vals,actual_middle_image_rank5_basis=basis(vals),all8_actual_pair_image_rows=rows,actual_pair_five_space=sorted(K5),all_actual_rankone_points_in_pair_five_space=sorted(K5&R1),actual_pair_five_rankone_span_rank=rank(K5&R1),all_complete_rankone_coset_extensions=all_ext,unique_rankone_generated_provided_pair_six_space=E['complete_pair_six_extension'],all_nonzero_provided_rankone_points=points,complete_nonzero_rankone_relation_words=relations,complete_relation_weight_multiset=weights,complete_small_projection_four_space=sorted(proj),all_G8_zero_sum_spanning_product_multisets=g8,all_G7_zero_sum_with_R_spanning_product_multisets=g7,all23_original_projected_zero_factor_orientations=zero_orientations,nonzero_original_factor_pairs={str(p):next([a,c]for a,c in product(range(1,16),range(1,8))if outer(a,c)==p)for p in points})
  retained.append(rr)
  rec['reason']='retained_complete_actual_pair_six_catalogue_context'
  for ps in g8:projectedG8.append(dict(prior_fullcross_physical_geometry_index=gi,original_G8_product_multiset=ps,all_zero_products_keep_23_original_orientations=True))
  for ps in g7:projectedG7.append(dict(prior_fullcross_physical_geometry_index=gi,**ps,all_zero_products_keep_23_original_orientations=True))
 assert len(contexts)==1152 and len(retained)==60 and len(projectedG7)==132 and len(projectedG8)==36
 assert ccount=={'all_actual_S_c_contexts':1152,'positive_third_rank7_contexts':1092,'rankone_points_7_contexts':48,'rankone_points_8_contexts':12}
 cells=0
 for r in ds[PRE+'G_rank7_form18']['all28_actual_simultaneous_transports']:
  fw=r['full_input_forward_images8'];assert lin(fw,64)==r['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==dot(table[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 out=dict(scope='Necessary complete high selected B10..12 original G7/G8 support and unique pair-six geometry in precise P3H5active22; not a wholebranch exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,ancillary_completed_independent_source_and_receipt_pins=peers,all63_complete_small_common_first_intersections=local,all12_complete_original_G6_restriction_cases=g6,all_original_G_middle_point_weight6_cases_excluded=True,all377_complete_original_selected_B10_to12_supports=support,all145_remaining_original_high_point_supports=ret,all155_remaining_original_active_W_rank_cases=rankcases,complete_original_support_census=dict(census),all1152_complete_original_S_c_contexts=contexts,all60_complete_unique_pair_six_catalogue_contexts=retained,complete_actual_geometry_census=dict(ccount),all132_projected_G7_R1_multiset_controls=projectedG7,all36_projected_G8_multiset_controls=projectedG8,all23_original_projected_zero_factor_orientations=zero_orientations,actual_simultaneous_transport_coefficients=cells,all_original_full_first_S_third_N_and_middle_lifts_retained=True,no_selected_B10_to12_exclusion_claim=True,remaining_actual_contexts_after_zero_sum_pair_constraints=12,selected_B_point_range=[10,12],full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out)),'Complete payload must be JSON normalized'
 return out
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=calculate()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_ORIGINAL_PRECISE_P3H5_TWO_TWO_HIGH_SELECTED_POINT_NECESSARY_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),all_original_high_point_supports=377,remaining_original_supports=145,remaining_original_active_rank_cases=155,actual_contexts=1152,positive_third7_contexts=1092,unique_pair_six_spaces=60,remaining_eight_rankone_contexts=12,projected_G7_controls=132,projected_G8_controls=36,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],selected_B_point_range=[10,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
