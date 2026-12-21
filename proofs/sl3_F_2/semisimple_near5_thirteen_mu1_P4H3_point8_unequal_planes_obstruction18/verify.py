"""Complete full-lift static G10 obstruction for unequal own-eight planes."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json':'f0e33c69b13c50f694b6a49861f3358b8cb5e37d93b7b64046677ced8094ce98',
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/verify.py':'27fde25147efd6afa00ef8c485defa599fbbebdf3ad8fe6ae1b10db1172828df',
 'semisimple_near5_thirteen_mu1_P4H3_point8_no_regular_pair_kernel18/data.json':'8ea7c508936cc74d9171d83df8378f3c9277009a4e5fa8de9a1f451f0bb82128',
 'semisimple_near5_thirteen_mu1_P4H3_point8_no_regular_pair_kernel18/verify.py':'fe783dcf28a29a979030e2a8507f95cc0e2b58224b67a802ca99fcf85dc83522',
 'semisimple_central_hyperplane_ten_center_profiles_F2/data.json':'c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026',
 'semisimple_central_hyperplane_ten_center_profiles_F2/verify.py':'939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd',
 'semisimple_central_hyperplane_exact10_F2/data.json':'a921c4ad9243cc4a7b6c8d4102795b589ab4d6e3e6b0dd677a2fe8985ce5e314',
 'semisimple_central_hyperplane_exact10_F2/input.json':'b5a7774a4d2c5d3a50ab739d11548f520df2a5ef1f8e60d25a66f51059c5d9cf',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
X=64;E=[4,64,128];W=[1,4,64,128];U=[1,4,128]
FIRST=[2,2,3,3,6,6,7,7,1,5];NEAR=[128,132,192,196]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def basis(vs):
 out=[]
 for v in sorted(vs):
  if rank(out+[v])>len(out):out.append(v)
 return out
def lin(bs,v):return xor(bs[i]for i in bits(v))
def dot(a,b):return(a&b).bit_count()&1
def mat3(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def pull(q,inv):return sum(dot(q,v)<<i for i,v in enumerate(inv))
def actual():
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 sp=importlib.util.spec_from_file_location('own8_unequal_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A);return A
def geometry(A):
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
 classes=counts['canonical_profile_classes3'];assert[max(z['center_weight']for z in r['all_necessary_ten_term_first_profiles'])for r in classes]==[8,4,6]
 low=classes[0];assert low['E_basis']==E and low['center_coordinate']==2
 own8=[{'profile_index':i,**z}for i,z in enumerate(low['all_necessary_ten_term_first_profiles'])if z['center_weight']==8]
 assert[z['profile_index']for z in own8]==[15,67,162]
 retained=[]
 for z in own8:
  ff=[q for q,n in enumerate(z['first_counts_q1_to7'],1)for _ in range(n)];rr=[q for q in ff if not dot(q,2)]
  assert len(rr)==2
  z['two_R_restrictions_on_E']=rr;z['R_restrictions_distinct']=rr[0]!=rr[1]
  if rr[0]!=rr[1]:retained.append(z['profile_index'])
 assert retained==[67]and sorted(FIRST)==[q for q,n in enumerate(own8[1]['first_counts_q1_to7'],1)for _ in range(n)]
 planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,8),2)})
 alt=[10,68,160];abstract=[]
 for pp,qq in product(planes,repeat=2):
  K=[mat3(a,c)for a,c in product(basis(pp),basis(qq))];r=rank(K+alt)-rank(K)
  if pp!=qq:assert r==3
  abstract.append({'first_plane':list(pp),'third_plane':list(qq),'middle_flattening_rank_mod_block':r})
 rr=next(p for p in planes if all(not dot(q,7)for q in p));mixed=next(p for p in planes if all(not dot(q,2)for q in p))
 allowed=[p for p in planes if p not in(rr,mixed)];assert len(allowed)==5
 rad={v:{w for w in range(256)if not A.image(v,w)}for v in[68]+NEAR}
 assert rad[68]==span([4,64])and rank(A.rows(68))==6
 point=[]
 for t in range(1,8):
  v=lin(E,t);weight=sum(dot(q,t)for q in FIRST);point.append({'local_input':t,'physical_input':v,'selected_weight':weight,'actual_rank':rank(A.rows(v))})
  if v in NEAR:assert weight==5 and rank(A.rows(v))==4
 assert point[2]['selected_weight']==6
 # A/C opposite flattenings on E are concise on Ann(x): the common
 # input kernel is exactly <x>. This does not assert a selected-G rank.
 joint={w for w in range(256)if all(not A.image(v,w)for v in E)};assert joint=={0,X}
 imagecols=[sum(A.image(e,1<<i)<<(8*h)for h,e in enumerate(E))for i in range(8)];assert rank(imagecols)==7
 exact=read(P/'semisimple_central_hyperplane_exact10_F2/data.json');inp=read(P/'semisimple_central_hyperplane_exact10_F2/input.json');maps=inp['actual_input_maps168'];phys=[];seen=set()
 for z in exact['all196_exact_local_rank10_algorithms']:
  if z['seed']!=0:continue
  mi=z['actual_map_index'];m=maps[mi];im,inv=m['forward_images8'],m['inverse_images8'];x=z['SEM_input'];eb=z['central_E_basis']
  assert rank(im)==rank(inv)==8 and lin(im,X)==x and[lin(im,e)for e in E]==eb
  assert all(lin(im,lin(inv,1<<i))==lin(inv,lin(im,1<<i))==1<<i for i in range(8))
  assert all(A.tau(im[i],im[j],im[k])==A.tau(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  wb=[lin(im,w)for w in W];assert span(wb)=={w for w in range(256)if not A.image(x,w)}
  assert all(dot(pull(q,inv),lin(im,w))==dot(q,w)for q,w in product(range(256),W))
  key=x,tuple(sorted(span(eb)));assert key not in seen;seen.add(key)
  phys.append({'SEM_input':x,'central_E_basis':eb,'actual_map_index':mi,'forward_images8':im,'inverse_images8':inv,
   'W_basis':wb,'full_beta_D':pull(1,inv),'selected_tight_REG_input':lin(im,68),
   'all4_selected_near_SEM_inputs':[lin(im,v)for v in NEAR],
   'all5_allowed_active_plane_full_D_sections':[[pull(lin(U,q),inv)for q in p]for p in allowed]})
 expected={(z['SEM_input'],tuple(sorted(span(z['central_E_basis']))))for z in counts['actual196_center_weight_bounds']if z['canonical_profile_class']==0}
 assert seen==expected and len(phys)==84 and Counter(z['SEM_input']for z in phys)==Counter({x:3 for x in set(z['SEM_input']for z in phys)})
 return {'all3_complete_own8_low_center_profiles':own8,'only_unequal_plane_profile_index':67,
  'canonical_E_basis':E,'canonical_W_basis':W,'canonical_quotient_input_basis':U,
  'canonical_beta_D':1,'ordered_G_first_restrictions_on_E':FIRST,
  'whole_term_sort_to_K8_then_R_types1_and5':[1,2,3,4,6,7,8,9,0,5],
  'all49_quotient_block_ranks':abstract,'forbidden_RR_active_plane':list(rr),
  'forbidden_selected_tight_REG_active_plane':list(mixed),'all5_retained_active_planes':[list(p)for p in allowed],
  'all7_actual_selected_point_records':point,'actual_G_opposite_flattening_rank':7,
  'all84_low_central_actual_transports':phys,'actual_transport_tensor_cells':84*512,
  'all_full_factor_lifts_preserved_under_original_whole_term_order':True}
def domains(A,pp,qq,word):
 def upper(p):return{v for v in range(256)if not dot(v,X)and sum(dot(v,u)<<i for i,u in enumerate(U))in({0}|set(p))}
 annx={v for v in range(256)if not dot(v,X)}
 aa=[upper(pp)for _ in range(8)]+[set(annx)for _ in range(2)]
 cc=[upper(qq)for _ in range(8)]+[set(annx)for _ in range(2)]
 for v in[68]+NEAR:
  t=next(t for t in range(1,8)if lin(E,t)==v);rad={w for w in range(256)if not A.image(v,w)}
  ann={q for q in range(256)if all(not dot(q,w)for w in rad)}
  for j,q in enumerate(FIRST):
   if not dot(q,t):continue
   if v==68:aa[j]&=ann;cc[j]&=ann
   elif word>>NEAR.index(v)&1:cc[j]&=ann
   else:aa[j]&=ann
 return[basis(z)for z in aa],[basis(z)for z in cc]
def system(A,aa,cc):
 gs=[];off=[]
 for q,ab,cb in zip(FIRST,aa,cc):
  off.append(len(gs))
  for a,c in product(ab,cb):
   ac=A.outer(a,c);gs.append(xor(ac<<(64*k)for k in range(3)if q>>k&1))
 n=len(gs);target=sum(A.image(e,1<<i)<<(64*h+8*i)for h,e in enumerate(E)for i in range(8))
 rows=[sum(((g>>r)&1)<<j for j,g in enumerate(gs))|(((target>>r)&1)<<n)for r in range(192)]
 return rows,n,off
def affine(rows,n):
 piv={};hints={};mask=(1<<n)-1
 for i,rr in enumerate(rows):
  r=rr;h=1<<i
  while r&mask:
   j=(r&mask).bit_length()-1
   if j in piv:r^=piv[j];h^=hints[j]
   else:piv[j]=r;hints[j]=h;break
  else:
   if r>>n:assert xor(rows[j]for j in bits(h))==1<<n;return None,hex(h)
 free=[i for i in range(n)if i not in piv];inds={v:j+1 for j,v in enumerate(free)};vals=[0]*n
 for i in range(n):
  if i in inds:vals[i]=1<<inds[i]
  else:
   r=piv[i];assert xor(rows[j]for j in bits(hints[i]))==r
   vals[i]=((r>>n)&1)^xor(vals[j]for j in bits(r&((1<<i)-1)))
 assert all(xor(vals[j]for j in bits(r&mask))==r>>n for r in rows)
 assert all(vals[v]==1<<(j+1)for j,v in enumerate(free))
 # Completeness: these free coordinates are retained verbatim. Subtracting
 # a model with matching free coordinates and using the witnessed triangular
 # pivot equations forces every pivot coordinate to zero successively.
 return(vals,free),None
def product_poly(a,b,m,mixed):
 z=(a&b&1)
 av,bv=a>>1,b>>1
 z^=(((av if b&1 else 0)^(bv if a&1 else 0)^(av&bv))<<1)
 for i in bits(av):
  for j in bits(bv):
   if i!=j:z^=1<<mixed[min(i,j),max(i,j)]
 return z
def minors(vals,m,aa,cc,off):
 mixed={(i,j):m+1+k for k,(i,j)in enumerate(combinations(range(m),2))};out=[]
 for o,ab,cb in zip(off,aa,cc):
  nc=len(cb)
  for i,j in combinations(range(len(ab)),2):
   for k,l in combinations(range(nc),2):
    out.append(product_poly(vals[o+i*nc+k],vals[o+j*nc+l],m,mixed)^product_poly(vals[o+i*nc+l],vals[o+j*nc+k],m,mixed))
 return out
def consequences(polys,m):
 piv={};hints={}
 for i,rr in enumerate(polys):
  r=rr;h=1<<i
  while r:
   j=r.bit_length()-1
   if j in piv:r^=piv[j];h^=hints[j]
   else:piv[j]=r;hints[j]=h;break
 if 0 in piv:return None,hex(hints[0])
 return[{'linear':hex(piv[j]),'hint':hex(hints[j])}for j in sorted(piv)if j<=m],None
def compose(v,sub):return(v&1)^xor(sub[j]for j in bits(v>>1))
def generate(A,aa,cc):
 rows,n,off=system(A,aa,cc);ar,bad=affine(rows,n)
 if ar is None:return{'leaf':'LINEAR','dual':bad}
 vals,free=ar;m=len(free);record={'leaf':'MINOR','initial_free_coordinates':free,'rounds':[]}
 for _ in range(8):
  ps=minors(vals,m,aa,cc,off);ls,bad=consequences(ps,m)
  if bad is not None:record['rounds'].append({'parameters':m,'minor_count':len(ps),'constant_one_hint':bad});return record
  assert ls,('open',m)
  eq=[(int(z['linear'],16)>>1)|((int(z['linear'],16)&1)<<m)for z in ls];sub,bad=affine(eq,m);assert sub is not None and bad is None
  ss,ff=sub;record['rounds'].append({'parameters':m,'minor_count':len(ps),'linear_consequences':ls,'remaining_free_coordinates':ff})
  vals=[compose(v,ss)for v in vals];m=len(ff)
 raise AssertionError('round bound')
def verify_leaf(A,aa,cc,z,stats):
 rows,n,off=system(A,aa,cc)
 if z['leaf']=='LINEAR':
  h=int(z['dual'],16);assert h and h.bit_length()<=192 and xor(rows[j]for j in bits(h))==1<<n;stats['linear']+=1;return
 assert z['leaf']=='MINOR';stats['minor']+=1
 ar,bad=affine(rows,n);assert ar is not None and bad is None;vals,free=ar;assert free==z['initial_free_coordinates'];m=len(free);stats['affine_preimages']+=1
 for ri,r in enumerate(z['rounds']):
  assert r['parameters']==m;ps=minors(vals,m,aa,cc,off);assert len(ps)==r['minor_count'];stats['minor_rounds']+=1
  if 'constant_one_hint'in r:
   assert ri==len(z['rounds'])-1;h=int(r['constant_one_hint'],16);assert h and h.bit_length()<=len(ps)and xor(ps[j]for j in bits(h))==1;stats['xor_hints']+=1;return
  ls=r['linear_consequences'];assert ls
  for v in ls:
   h=int(v['hint'],16);poly=int(v['linear'],16);assert h and h.bit_length()<=len(ps)and poly and poly.bit_length()<=m+1
   assert xor(ps[j]for j in bits(h))==poly;stats['xor_hints']+=1
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls];ar,bad=affine(eq,m);assert ar is not None and bad is None
  sub,ff=ar;assert ff==r['remaining_free_coordinates']and len(ff)<m;stats['affine_preimages']+=1
  vals=[compose(v,sub)for v in vals];m=len(ff)
 raise AssertionError('no final contradiction')
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 A=actual();g=geometry(A);planes=g['all5_retained_active_planes'];keys=[(i,j,w)for i,j in product(range(5),repeat=2)if i!=j for w in range(16)]
 if args.freeze:
  assert not(H/'data.json').exists()and not(H/'certificates.json').exists();cert=[]
  for i,j,w in keys:cert.append({'first_plane_index':i,'third_plane_index':j,'near_orientation_word':w,**generate(A,*domains(A,planes[i],planes[j],w))})
  (H/'certificates.json').write_text(json.dumps(cert,indent=2)+'\n')
  d={'scope':'Precise P4/H3 own8 unequal active planes impossible. Complete profile, actual symmetry, full-affine slot-matrix and minor cover; equal planes separate.',
   'source_sha256':sha(H/'verify.py'),'certificates_sha256':sha(H/'certificates.json'),
   'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},'geometry':g,
   'complete_ordered_case_count':320,'all_individual_B_K_full_lifts_remain_free':True,
   'all_G_opposite_full_preimages_and_zero_repeated_factors_preserved':True,
   'only_G_local_E192_target_used_in_certificates':True,'no_solver_or_global_optimality_or_minimum6_premise':True,
   'own8_complete_negative_requires_separate_equal_plane_obstruction':True,'formal_pending':True,'global_rank_claim':None}
  (H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 d=read(H/'data.json');assert d['source_sha256']==sha(H/'verify.py')and d['certificates_sha256']==sha(H/'certificates.json')and d['geometry']==g
 cert=read(H/'certificates.json');assert[(z['first_plane_index'],z['third_plane_index'],z['near_orientation_word'])for z in cert]==keys
 stats=Counter()
 for z,(i,j,w)in zip(cert,keys):verify_leaf(A,*domains(A,planes[i],planes[j],w),z,stats)
 assert stats['linear']==318 and stats['minor']==2
 out={'status':'P4H3_OWN8_UNEQUAL_ACTIVE_PLANES_IMPOSSIBLE_PASS','data_sha256':sha(H/'data.json'),'source_sha256':sha(H/'verify.py'),
  'certificates_sha256':sha(H/'certificates.json'),'actual_transports':84,'cases':len(keys),'counters':dict(stats),
  'full_lifts_and_affine_converses_preserved':True,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
