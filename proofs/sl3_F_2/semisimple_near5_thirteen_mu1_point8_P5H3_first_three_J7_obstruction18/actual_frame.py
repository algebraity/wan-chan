"""Actual disjoint-N common-H first-rank-three coordinates and full P5 frame."""
from itertools import product,combinations
from collections import Counter
import hashlib
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(vs):
 s={0}
 for v in vs:s|={z^v for z in tuple(s)}
 return s
def pivots(vs):
 p={}
 for v in vs:
  while v:
   i=v.bit_length()-1
   if i in p:v^=p[i]
   else:p[i]=v;break
 return p
def rank(vs):return len(pivots(vs))
def rem(v,p):
 for i in sorted(p,reverse=True):
  if v>>i&1:v^=p[i]
 return v
def basis(vs,initial=()):
 b=list(initial);s=span(b)
 for v in sorted(vs):
  if v not in s:b.append(v);s=span(b)
 return b
def solver(cols):
 p={};relations=[]
 for k,v in enumerate(cols):
  c=1<<k
  while v:
   i=v.bit_length()-1
   if i in p:v^=p[i][0];c^=p[i][1]
   else:p[i]=(v,c);break
  if not v:
   assert c and lin(cols,c)==0;relations.append(c)
 def sol(v):
  c=0
  while v:
   i=v.bit_length()-1;assert i in p;v^=p[i][0];c^=p[i][1]
  return c
 return len(p),sol,relations
def positive_minor(rows,r):
 ids=[];bs=[]
 for i,v in enumerate(rows):
  if rank(bs+[v])>len(bs):bs.append(v);ids.append(i)
 assert len(bs)==r;cs=[]
 for j in range(8):
  new=sum(dot(v,1<<j)<<i for i,v in enumerate(bs))
  if rank([sum(dot(v,1<<k)<<i for i,v in enumerate(bs))for k in cs]+[new])>len(cs):cs.append(j)
 assert len(cs)==r;minor=[sum(dot(v,1<<j)<<k for k,j in enumerate(cs))for v in bs];assert rank(minor)==r
 return dict(row_indices=ids,column_indices=cs,literal_minor_rows=minor)
def actual_table(A):
 rows=[A.rows(1<<i)for i in range(8)];im=[[0]*256 for _ in range(256)]
 for i in range(8):
  for b in range(1,256):
   lo=b&-b;im[1<<i][b]=im[1<<i][b^lo]^rows[i][lo.bit_length()-1]
 for a in range(1,256):
  if a&(a-1)==0:continue
  lo=a&-a
  for b in range(256):im[a][b]=im[a^lo][b]^im[lo][b]
 assert all(dot(im[1<<i][1<<j],1<<k)==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 return im
def frame(A,rank10=None):
 im=actual_table(A);x=64;WB=[1,4,64,128];W=span(WB);N=span([2,8,16,32]);D=span([1,4,128]);betas=sorted(D-{0});wc={lin(WB,v):v for v in range(16)}
 EB=[basis({w for w in W if not dot(be,w)},[x])for be in betas];BE=[[sum(dot(b,wc[e])<<i for i,e in enumerate(eb))for b in range(16)]for eb in EB]
 assert A.radical(x)==W and rank([im[x][1<<i]for i in range(8)])==4
 R1=[sum(b<<(4*i)for i in range(5)if a>>i&1)for a in range(1,32)for b in range(1,16)];assert len(set(R1))==465
 contexts=[];exceptions=[];seen=set();hist=Counter()
 Q=sorted({tuple(sorted(span([a,b])-{0})[:2])for a,b in combinations(sorted(D-{0}),2)});assert len(Q)==7
 for(q,r),n1,n2 in product(Q,sorted(N),sorted(N)):
  S=[q^n1,r^n2];full=span(S);key=tuple(sorted(full));assert key not in seen;seen.add(key);assert full&N=={0}and all(not dot(s,x)for s in full)
  U={w for w in W if all(not dot(s,w)for s in S)};ub=basis(U,[x])[1:];assert len(ub)==1
  AS={a for a in range(256)if all(not dot(a,s)for s in S)};ab=basis(AS,[x]+ub)[1:];assert len(ab)==5
  cols=[sum(dot(im[a][b],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,b in enumerate(WB))for k in range(8)];jp=pivots(cols);hist[len(jp)]+=1;J=[jp[i]for i in sorted(jp,reverse=True)]
  if len(J)==6:
   assert not n1 and not n2;exceptions.append(dict(full_original_S_basis=S,actual_third_image_basis20=J,physical_AnnS_mod_x_basis=ab));continue
  assert len(J)==7
  _,solve,_=solver(cols);pre=[solve(j)for j in J];assert all(lin(cols,v)==j for v,j in zip(pre,J))
  physical=basis(range(256),[x]+ab);zs=physical[-2:];assert len(physical)==8;duals=[next(c for c in range(256)if all(dot(c,y)==int(i==j)for j,y in enumerate(physical)))for i in range(8)]
  known=[[[sum(dot(im[z][e],v)<<i for i,e in enumerate(eb))for v in pre]for z in zs]for eb in EB]
  contexts.append(dict(full_original_AH_S_basis=S,physical_AnnS_mod_x_basis=ab,all8_actual_third_slice_matrices20=cols,actual_third_image_basis20=J,physical_missing_first_inputs=zs,full_original_first_covector_dual_basis=duals,physical_U_mod_x_pair_representatives=ub,full_third_preimages_of_actual_J_basis=pre,all7_beta_two_known_first_maps=known))
 assert len(seen)==1792 and len(contexts)==1785 and len(exceptions)==7 and hist=={7:1785,6:7}
 central=[]
 for beta,eb in zip(betas,EB):
  rows=[im[e][1<<i]for e in eb for i in range(8)];assert span(rows)=={c for c in range(256)if not dot(c,x)}
  central.append(dict(beta=beta,physical_E_basis=eb,all24_actual_full_outer_image_rows=rows,positive_seven_minor=positive_minor(rows,7)))
 pointfloors=[]
 for q in sorted(W-{0}):
  rows=[im[q][1<<i]for i in range(8)];r=rank(rows);assert r in(4,6)
  pointfloors.append(dict(actual_W_point=q,actual_matrix_rows=rows,rank=r,positive_rank_minor=positive_minor(rows,r)))
 # All ordered original P5 source frames and all full common-C lifts.
 fhash=hashlib.sha256();count=0;matrix=sum(im[x][1<<i]<<(8*i)for i in range(8))
 for bs in product(sorted(N-{0}),repeat=4):
  if rank(bs)!=4:continue
  zs=[next(z for z in N if all(dot(b,z)==int(i==j)for i,b in enumerate(bs)))for j in range(4)];us=[im[x][z]for z in zs];assert rank(us)==4 and span(us)==N
  fifth=bs[0]^bs[1]^bs[2]^bs[3];bb=list(bs)+[fifth];assert rank(bb)==4 and [v for v in range(1,32)if lin(bb,v)==0]==[31]
  for c in [0]+[1<<i for i in range(8)]:
   cs=[u^c for u in us]+[c];t=0
   for cc,b in zip(cs,bb):t^=sum(b<<(8*i)for i in range(8)if cc>>i&1)
   assert t==matrix
  fhash.update(bytes(list(bs)+zs+us));count+=1
 assert count==20160
 # All full-rank defect maps onto S remain possible; no selected support cut.
 qmaps=[q for q in product(range(4),repeat=4)if rank(q)==2];assert len(qmaps)==210
 # Actual all-center simultaneous input and full dual-covector transport.
 gl=[]
 for cc in product(range(1,8),repeat=3):
  if rank(cc)!=3:continue
  g=[cc[j]>>i&1 for i,j in product(range(3),repeat=2)];ic=[next(v for v in range(1,8)if lin(cc,v)==1<<i)for i in range(3)];gi=[ic[j]>>i&1 for i,j in product(range(3),repeat=2)];gl.append((g,gi))
 assert len(gl)==168;transports=[]
 for xx in range(1,256):
  if A.mul(A.mat(xx),A.mat(xx))!=A.mat(xx)or rank([im[xx][1<<i]for i in range(8)])!=4:continue
  g,gi=next((g,gi)for g,gi in gl if A.mul(A.mul(g,A.mat(xx)),gi)==A.mat(x));imgs=[A.coord(A.mul(A.mul(g,A.mat(1<<i)),gi))for i in range(8)];invs=[A.coord(A.mul(A.mul(gi,A.mat(1<<i)),g))for i in range(8)];ds=[sum(dot(1<<i,invs[j])<<j for j in range(8))for i in range(8)]
  assert lin(imgs,xx)==x and rank(imgs)==8 and {lin(imgs,w)for w in A.radical(xx)}==W
  for a in range(256):
   for i in range(8):assert dot(lin(ds,a),imgs[i])==dot(a,1<<i)
  for i,j,k in product(range(8),repeat=3):assert dot(im[imgs[i]][imgs[j]],imgs[k])==dot(im[1<<i][1<<j],1<<k)
  transports.append(dict(original_actual_SEM_center=xx,physical_input_images=imgs,inverse_input_images=invs,full_covector_images=ds))
 assert len(transports)==28
 calibrations=dict(all20160_original_full_P5_source_frames_checked=count,complete_full_P5_source_frame_stream_sha256=fhash.hexdigest(),all210_surjective_full_defect_coordinate_maps= [list(q)for q in qmaps],all1792_disjoint_N_planes_checked=len(seen),all7_excluded_D_plane_diagnostics=exceptions,actual_third_image_rank_census={str(k):v for k,v in hist.items()},all28_actual_simultaneous_transports=transports,actual_transport_coefficient_checks=14336,all7_actual_central_E_full_outer_images=central,all15_actual_W_point_matrix_floors=pointfloors)
 return contexts,dict(canonical_x=x,physical_W_basis=WB,physical_N_basis=[2,8,16,32],physical_D_basis=[1,4,128],all7_even_selected_beta_values=betas,all7_physical_E_bases=EB,all7_middle_W_to_E_coordinate_maps=BE,all465_nonzero_effective_rankone_points=R1),calibrations,im
def quotient_input(contexts,geometry):
 out=[str(len(contexts))]
 for c in contexts:
  J=c['actual_third_image_basis20'];p=pivots(J);groups={}
  for v in geometry['all465_nonzero_effective_rankone_points']:groups.setdefault(rem(v,p),[]).append(v)
  inside=groups.pop(0,[]);out.append(' '.join(map(str,c['full_original_AH_S_basis']+[7]+J+[len(inside)]+inside+[len(groups)])))
  out.extend(' '.join(map(str,[q,len(vs)]+vs))for q,vs in sorted(groups.items()))
 return '\n'.join(out)+'\n'
def first_input(contexts,geometry,catalog):
 out=[str(len(contexts)),' '.join(map(str,geometry['all7_even_selected_beta_values']))]+[' '.join(map(str,be))for be in geometry['all7_middle_W_to_E_coordinate_maps']]
 for c,cat in zip(contexts,catalog):
  assert c['full_original_AH_S_basis']==cat['S_basis'];out.append(' '.join(map(str,c['full_original_AH_S_basis']+c['actual_third_image_basis20'])))
  out.extend(' '.join(map(str,ff[0]+ff[1]))for ff in c['all7_beta_two_known_first_maps']);out.append(str(cat['rank10_generated_extensions']))
  for pts in cat['all_extension_R1_points']:out.append(' '.join(map(str,[len(pts)]+pts)))
 return '\n'.join(out)+'\n'
