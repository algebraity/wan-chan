"""Complete local G10 mixed-rank own-seven obstruction, strictly over F2."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PINNED_PACKAGES={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18':('1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa','2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'),
 'semisimple_central_hyperplane_ten_center_profiles_F2':('c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026','939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd'),
 'semisimple_central_hyperplane_exact10_F2':('a921c4ad9243cc4a7b6c8d4102795b589ab4d6e3e6b0dd677a2fe8985ce5e314','bd950e5ecd945f9eeafb9d12e98e02b66fa09b9e0d78a913e2ff254ea933f984'),
 'flag_near5_exclusion18':('a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d','7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad')}
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
INPUT_SHA='b5a7774a4d2c5d3a50ab739d11548f520df2a5ef1f8e60d25a66f51059c5d9cf'
X=64;E=[4,64,128];W=[1,4,64,128];U=[1,4,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def xx(vs):
 out=0
 for v in vs:out^=v
 return out
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,v):return xx(bs[i]for i in bits(v))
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
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(8*i+j)for i,j in product(range(8),repeat=2))
def compositions(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for t in compositions(n-a,k-1):yield(a,)+t
def pull(q,iv):return sum(dot(q,v)<<i for i,v in enumerate(iv))
def actual():
 assert sha(HELPER)==HELPER_SHA
 sp=importlib.util.spec_from_file_location('own7_mixed_array_actual',HELPER)
 a=importlib.util.module_from_spec(sp);sp.loader.exec_module(a);return a
def geometry(A):
 pins={f'proofs/sl3_F_2/{n}/{f}':h for n,hs in PINNED_PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 pins['proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py']=HELPER_SHA
 pins['proofs/sl3_F_2/semisimple_central_hyperplane_exact10_F2/input.json']=INPUT_SHA
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 old=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
 rebuilt=[];allns=list(compositions(10,7));assert len(allns)==8008
 for cl in old['canonical_profile_classes3']:
  eb=cl['E_basis'];rks=[rank(A.rows(lin(eb,t)))for t in range(1,8)]
  assert rks==cl['point_rank_floors'];pf=cl['pencil_rank_floors_by_normal'];good=[]
  for ns in allns:
   ws=[sum(n*dot(q,t)for q,n in enumerate(ns,1))for t in range(1,8)]
   if any(w<r for w,r in zip(ws,rks))or any(10-n<f for n,f in zip(ns,pf)):continue
   good.append(dict(first_counts_q1_to7=list(ns),all7_point_weights=ws,center_weight=ws[cl['center_coordinate']-1]))
  assert good==cl['all_necessary_ten_term_first_profiles'];rebuilt.append(good)
 assert list(map(len,rebuilt))==[281,6,21]
 assert[max(z['center_weight']for z in rs)for rs in rebuilt]==[8,4,6]
 assert old['canonical_profile_classes3'][0]['E_basis']==E and old['canonical_profile_classes3'][0]['center_coordinate']==2
 records=[];retained=[]
 for ix,z in enumerate(rebuilt[0]):
  if z['center_weight']!=7:continue
  first=[q for q,n in enumerate(z['first_counts_q1_to7'],1)for _ in range(n)]
  flag5=[lin(E,t)for t,w in enumerate(z['all7_point_weights'],1)if w==5 and not any(A.mul(A.mat(lin(E,t)),A.mat(lin(E,t))))]
  tight=[];near=[]
  for t,w in enumerate(z['all7_point_weights'],1):
   v=lin(E,t);r=rank(A.rows(v))
   if w==r:tight.append([v,t])
   elif w==r+1:near.append([v,t])
  rec=dict(profile_index=ix,**z,whole_term_sorted_first_restrictions=first,FLAG5_inputs=flag5,
   tight_physical_local_inputs=tight,near_physical_local_inputs=near)
  records.append(rec)
  if not flag5:retained.append(rec)
 assert len(records)==14 and[rec['profile_index']for rec in retained]==[39,54,68,69,116,143,163,164]
 assert[r['profile_index']for r in records if r['FLAG5_inputs']]==[9,16,56,71,149,171]
 assert all(r['FLAG5_inputs']==[4]for r in records if r['FLAG5_inputs'])
 planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,8),2)})
 assert len(planes)==7 and len({(s,l,p)for s,l,p in product(range(2),range(1,8),planes)})==98
 joint={v for v in range(256)if all(v in A.radical(e)for e in E)};assert joint=={0,X}
 mats=[sum(A.tr(e,1<<i,1<<j)<<(8*k+j)for k,e in enumerate(E)for j in range(8))for i in range(8)]
 assert rank(mats)==7
 inp=read(P/'semisimple_central_hyperplane_exact10_F2/input.json');ex=read(P/'semisimple_central_hyperplane_exact10_F2/data.json')
 maps=inp['actual_input_maps168'];phys=[];seen=set();tc=0;pc=0
 for z in ex['all196_exact_local_rank10_algorithms']:
  if z['seed']!=0:continue
  m=maps[z['actual_map_index']];im,iv=m['forward_images8'],m['inverse_images8'];x=z['SEM_input'];eb=z['central_E_basis']
  assert rank(im)==rank(iv)==8 and lin(im,X)==x and[lin(im,e)for e in E]==eb
  assert all(lin(im,lin(iv,1<<i))==lin(iv,lin(im,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k);tc+=1
  for q,w in product(range(256),W):assert dot(pull(q,iv),lin(im,w))==dot(q,w);pc+=1
  assert span(lin(im,w)for w in W)==A.radical(x)
  key=x,tuple(sorted(span(eb)));assert key not in seen;seen.add(key)
  phys.append(dict(SEM_input=x,central_E_basis=eb,actual_map_index=z['actual_map_index'],
   forward_images8=im,inverse_images8=iv,full_beta_D=pull(1,iv)))
 expected={(z['SEM_input'],tuple(sorted(span(z['central_E_basis']))))for z in old['actual196_center_weight_bounds']if z['canonical_profile_class']==0}
 assert seen==expected and len(phys)==84 and tc==43008 and pc==86016
 return dict(immutable_dependencies=pins,canonical_E=E,canonical_W=W,canonical_U=U,
  all_class_profile_counts=[281,6,21],all_class_center_caps=[8,4,6],complete_first_compositions_per_class=8008,
  all14_own7_profiles=records,all8_retained_profiles=retained,FLAG5_excluded_profiles=[9,16,56,71,149,171],
  all7_active_upper_planes=list(map(list,planes)),both_mixed_rank_domain_cases=98,
  full_G_opposite_flattening_rank=7,all84_actual_transports=phys,actual_tau_transport_cells=tc,full_covector_pullback_checks=pc)
def domains(A,rec,side,line,plane,word):
 annx={q for q in range(256)if not dot(q,X)}
 def up(ss):return{q for q in annx if sum(dot(q,u)<<i for i,u in enumerate(U))in({0}|set(ss))}
 al,cl=(up([line]),up(plane))if side==0 else(up(plane),up([line]))
 aa=[set(al)if dot(f,2)else set(annx)for f in rec['whole_term_sorted_first_restrictions']]
 cc=[set(cl)if dot(f,2)else set(annx)for f in rec['whole_term_sorted_first_restrictions']]
 for v,t in rec['tight_physical_local_inputs']+rec['near_physical_local_inputs']:
  ann={q for q in annx if all(not dot(q,w)for w in A.radical(v))}
  if[v,t]in rec['tight_physical_local_inputs']:sides=[aa,cc]
  else:sides=[cc if word>>rec['near_physical_local_inputs'].index([v,t])&1 else aa]
  for zz in sides:
   for j,f in enumerate(rec['whole_term_sorted_first_restrictions']):
    if dot(f,t):zz[j]&=ann
 return[basis(z)for z in aa],[basis(z)for z in cc]
def system(A,rec,aa,cc):
 generators=[];off=[]
 for f,ab,cb in zip(rec['whole_term_sorted_first_restrictions'],aa,cc):
  off.append(len(generators))
  for a,c in product(ab,cb):
   ac=outer(a,c);generators.append(xx(ac<<(64*k)for k in range(3)if f>>k&1))
 n=len(generators);target=sum(A.tr(1<<i,e,1<<j)<<(64*h+8*i+j)for h,e in enumerate(E)for i,j in product(range(8),repeat=2))
 return[sum(((g>>r)&1)<<j for j,g in enumerate(generators))|((target>>r&1)<<n)for r in range(192)],n,off
def affine(rows,n):
 piv={};hints={};mask=(1<<n)-1
 for i,rr in enumerate(rows):
  r=rr;h=1<<i
  while r&mask:
   j=(r&mask).bit_length()-1
   if j in piv:r^=piv[j];h^=hints[j]
   else:piv[j]=r;hints[j]=h;break
  else:
   if r>>n:assert xx(rows[j]for j in bits(h))==1<<n;return None,hex(h)
 free=[i for i in range(n)if i not in piv];inds={v:j+1 for j,v in enumerate(free)};vals=[0]*n
 for i in range(n):
  if i in inds:vals[i]=1<<inds[i]
  else:
   r=piv[i];assert xx(rows[j]for j in bits(hints[i]))==r
   vals[i]=((r>>n)&1)^xx(vals[j]for j in bits(r&((1<<i)-1)))
 assert all(xx(vals[j]for j in bits(r&mask))==r>>n for r in rows)
 assert all(vals[v]==1<<(j+1)for j,v in enumerate(free))
 return(vals,free),None
def product_poly(a,b,m,mixed):
 z=a&b&1;av,bv=a>>1,b>>1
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
 return[dict(linear=hex(piv[j]),hint=hex(hints[j]))for j in sorted(piv)if j<=m],None
def compose(v,sub):return(v&1)^xx(sub[j]for j in bits(v>>1))
def generate(A,rec,aa,cc):
 rows,n,off=system(A,rec,aa,cc);ar,bad=affine(rows,n)
 if ar is None:return dict(leaf='LINEAR',dual=bad)
 vals,free=ar;m=len(free);out=dict(leaf='MINOR',initial_free_coordinates=free,rounds=[])
 for _ in range(10):
  ps=minors(vals,m,aa,cc,off);ls,bad=consequences(ps,m)
  if bad is not None:out['rounds'].append(dict(parameters=m,minor_count=len(ps),constant_one_hint=bad));return out
  assert ls,('unresolved',rec['profile_index'],m)
  eq=[(int(z['linear'],16)>>1)|((int(z['linear'],16)&1)<<m)for z in ls];ar,bad=affine(eq,m);assert ar is not None and bad is None
  sub,free=ar;out['rounds'].append(dict(parameters=m,minor_count=len(ps),linear_consequences=ls,remaining_free_coordinates=free))
  vals=[compose(v,sub)for v in vals];m=len(free)
 raise AssertionError('round bound')
def verify_leaf(A,rec,aa,cc,z,stats):
 rows,n,off=system(A,rec,aa,cc)
 if z['leaf']=='LINEAR':
  h=int(z['dual'],16);assert h and h.bit_length()<=192 and xx(rows[j]for j in bits(h))==1<<n;stats['linear']+=1;return
 assert z['leaf']=='MINOR';stats['minor']+=1
 ar,bad=affine(rows,n);assert ar is not None and bad is None;vals,free=ar;assert free==z['initial_free_coordinates'];m=len(free);stats['affine_preimages']+=1
 for ri,r in enumerate(z['rounds']):
  assert r['parameters']==m;ps=minors(vals,m,aa,cc,off);assert len(ps)==r['minor_count'];stats['minor_rounds']+=1;stats['raw_minors']+=len(ps)
  if 'constant_one_hint'in r:
   h=int(r['constant_one_hint'],16);assert ri==len(z['rounds'])-1 and h and h.bit_length()<=len(ps)and xx(ps[j]for j in bits(h))==1;stats['xor_hints']+=1;return
  ls=r['linear_consequences'];assert ls
  for consequence in ls:
   h=int(consequence['hint'],16);poly=int(consequence['linear'],16);assert h and h.bit_length()<=len(ps)and poly and poly.bit_length()<=m+1 and xx(ps[j]for j in bits(h))==poly;stats['xor_hints']+=1
  eq=[(int(consequence['linear'],16)>>1)|((int(consequence['linear'],16)&1)<<m)for consequence in ls];ar,bad=affine(eq,m);assert ar is not None and bad is None
  sub,ff=ar;assert ff==r['remaining_free_coordinates']and len(ff)<m;stats['affine_preimages']+=1
  vals=[compose(v,sub)for v in vals];m=len(ff)
 raise AssertionError('missing final contradiction')
def keys(g):
 return[(r['profile_index'],s,l,p,w)for r in g['all8_retained_profiles']for s,l,p in product(range(2),range(1,8),g['all7_active_upper_planes'])for w in range(1<<len(r['near_physical_local_inputs']))]
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();A=actual();g=geometry(A);rs={r['profile_index']:r for r in g['all8_retained_profiles']};ks=keys(g)
 assert len(ks)==len({(i,s,l,tuple(p),w)for i,s,l,p,w in ks})==4704
 if args.freeze:
  assert not(HERE/'data.json').exists()and not(HERE/'certificates.json').exists();cert=[]
  for i,s,l,p,w in ks:
   rec=rs[i];aa,cc=domains(A,rec,s,l,p,w)
   cert.append(dict(profile_index=i,line_side=s,active_line=l,active_plane=p,near_orientation_word=w,**generate(A,rec,aa,cc)))
  (HERE/'certificates.json').write_text(json.dumps(cert,indent=2)+'\n')
 cert=read(HERE/'certificates.json');assert len(cert)==len(ks);stats=Counter();hist={i:Counter()for i in rs}
 for z,(i,s,l,p,w)in zip(cert,ks):
  assert(z['profile_index'],z['line_side'],z['active_line'],z['active_plane'],z['near_orientation_word'])==(i,s,l,p,w)
  aa,cc=domains(A,rs[i],s,l,p,w);verify_leaf(A,rs[i],aa,cc,z,stats);hist[i][z['leaf']]+=1
 assert stats['linear']==4528 and stats['minor']==176
 d=dict(scope='Precise P4/H3 own B(x)=7 with mixed active restriction ranks(1,2)/(2,1) is impossible overF2, conditional on analytic FLAG-no5.',
  field='F2',source_sha256=sha(HERE/'verify.py'),geometry=g,certificates_sha256=sha(HERE/'certificates.json'),complete_certificate_cases=4704,
  certificate_statistics=dict(stats),per_profile_leaf_counts={str(i):dict(z)for i,z in hist.items()},
  arbitrary_full_Annx_lifts_and_zero_projected_factors_retained=True,individual_original_B_K_lifts_free=True,
  Boolean_parameter_square_reduction_used=True,extension_field_claim=False,solver_calls=0,formal_pending=True,global_rank_claim=None)
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(HERE/'data.json')
 out=dict(status='P4H3_OWN7_MIXED_RANKS_IMPOSSIBLE_PASS',source_sha256=sha(HERE/'verify.py'),data_sha256=sha(HERE/'data.json'),certificates_sha256=sha(HERE/'certificates.json'),
  retained_profiles=8,FLAG5_profile_exclusions=6,complete_cases=4704,**dict(stats),formal_pending=True,seconds=time.monotonic()-st)
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
