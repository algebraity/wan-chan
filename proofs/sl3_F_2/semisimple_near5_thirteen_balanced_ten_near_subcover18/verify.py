"""Complete static near-slice trees for24 additional balanced SEM13 profiles."""
from pathlib import Path
from itertools import product, combinations
from functools import lru_cache
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


@lru_cache(maxsize=1)
def load():
 d=json.loads((HERE/'data.json').read_text())
 assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 source=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_tight_subcover18/verify.py'
 spec=importlib.util.spec_from_file_location('frozen_balanced_tight_domains',source)
 F=importlib.util.module_from_spec(spec);spec.loader.exec_module(F)
 _,D,P,A=F.load()
 return d,F,D,P,A


def targets():
 _,F,D,P,A=load();W=D['W_basis']
 return sum(A.tr(1<<i,W[h],1<<k)<<(64*h+8*i+k)for h,i,k in product(range(4),range(8),range(8)))


def geometry():
 d,F,D,P,A=load();geo=F.geometry();W=D['W_basis'];coordinates={P.lin(W,v):v for v in range(16)}
 lookup={tuple(f):i for i,f in enumerate(D['selected_profiles309'])};maps=[]
 assert len(d['actual_automorphisms12'])==12
 for record in d['actual_automorphisms12']:
  images=record['images'];assert A.rank(images)==8 and P.lin(images,64)==64
  assert all(A.tr(images[i],images[j],images[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  wi=[coordinates[P.lin(images,w)]for w in W]
  assert wi==record['W_images_local']
  moved=[]
  for first in D['selected_profiles309']:
   code=tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in first))
   assert code in lookup;moved.append(lookup[code])
  assert len(set(moved))==309;maps.append(moved)
 assert set(d['representative_profiles'])=={17,20}
 members=[]
 for record in d['profile_transports24']:
  j,rep,aut=record['profile'],record['representative'],record['automorphism_to_representative']
  assert rep in d['representative_profiles']and 0<=aut<12 and maps[aut][j]==rep
  members.append(j)
 assert len(members)==len(set(members))==24 and sorted(members)==d['excluded_profiles24']
 previous=json.loads((ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_tight_subcover18/data.json').read_text())['excluded_profiles60']
 assert not(set(previous)&set(members))
 return dict(geo,actual_stabilizer_maps=12,stabilizer_tensor_cells=12*512,additional_profiles=24)


def points(ix):
 _,F,D,P,A=load();first=D['selected_profiles309'][ix]
 weights={v:sum(P.dot(q,v)for q in first)for v in range(1,16)}
 regular=[v for v in range(1,16)if D['point_floors15'][v-1]==6 and weights[v]==7]
 sem=[v for v in range(1,16)if D['point_floors15'][v-1]==4 and weights[v]==5]
 assert not(set(sem)&set(D['FLAG_locals']))
 return regular,sem


def initial_domains(ix,mask):
 _,F,D,P,A=load();first=D['selected_profiles309'][ix];regular,_=points(ix)
 assert 0<=mask<1<<len(regular)
 _,_,base,_,_=F.system(ix);da=list(base);dc=list(base)
 for i,v in enumerate(regular):
  radical=A.radical(P.lin(D['W_basis'],v));selected=da if mask>>i&1 else dc
  for t,q in enumerate(first):
   if P.dot(q,v):selected[t]=F.basis(c for c in P.span(selected[t])if all(not P.dot(c,w)for w in radical))
 return da,dc


@lru_cache(maxsize=None)
def near_spaces(v):
 _,F,D,P,A=load();rad=sorted(A.radical(P.lin(D['W_basis'],v)))
 N={c for c in range(256)if all(not P.dot(c,w)for w in rad)}
 reps={}
 for c in range(256):
  if P.dot(c,64):continue
  restriction=sum(P.dot(c,w)<<j for j,w in enumerate(rad))
  if restriction and restriction not in reps:reps[restriction]=c
 assert len(N)==16 and len(reps)==7
 return N,[reps[r]for r in sorted(reps)]


def refine(ix,da,dc,v,side,line):
 _,F,D,P,A=load();assert side in(0,1)and 0<=line<7
 N,reps=near_spaces(v);domains=[N,N|{c^reps[line]for c in N}]
 aa=list(da);cc=list(dc)
 for t,q in enumerate(D['selected_profiles309'][ix]):
  if P.dot(q,v):
   aa[t]=F.basis(P.span(aa[t])&domains[side])
   cc[t]=F.basis(P.span(cc[t])&domains[1-side])
 return aa,cc


def system(ix,da,dc):
 _,F,D,P,A=load();columns=[];offsets=[]
 for q,aa,cc in zip(D['selected_profiles309'][ix],da,dc):
  offsets.append(len(columns))
  for a,c in product(aa,cc):
   ac=sum(c<<(8*i)for i in P.bits(a));columns.append(P.xor(ac<<(64*h)for h in P.bits(q)))
 n=len(columns);target=targets()
 rows=[sum(((c>>r)&1)<<j for j,c in enumerate(columns))|(((target>>r)&1)<<n)for r in range(256)]
 return rows,n,offsets


def minors(values,m,da,dc,offsets):
 _,F,D,P,A=load();mixed={(i,j):m+1+t for t,(i,j)in enumerate(combinations(range(1,m+1),2))};out=[]
 for off,aa,cc in zip(offsets,da,dc):
  na,nc=len(aa),len(cc)
  for i,j in combinations(range(na),2):
   for k,l in combinations(range(nc),2):
    out.append(P.product_poly(values[off+nc*i+k],values[off+nc*j+l],mixed)^P.product_poly(values[off+nc*i+l],values[off+nc*j+k],mixed))
 return out


def certificate(ix,da,dc):
 _,F,D,P,A=load();rows,n,offsets=system(ix,da,dc);ar,bad=P.affine(rows,n)
 if ar is None:return {'leaf':'LINEAR_TARGET','hint':bad}
 values,free=ar;out={'initial_free':free,'rounds':[]};m=len(free)
 for iteration in range(16):
  polys=minors(values,m,da,dc,offsets);ls,conflict=P.linear_minor_witnesses(polys,m)
  if conflict is not None:
   out['rounds'].append({'parameters':m,'minor_count':len(polys),'constant_one_hint':conflict})
   return dict(out,leaf='MINOR_CONSTANT_ONE')
  if not ls:return None
  eq=[(int(r['linear'],16)>>1)|((int(r['linear'],16)&1)<<m)for r in ls];ar,bad=P.affine(eq,m)
  assert ar is not None and bad is None
  subs,newfree=ar;assert len(newfree)<m
  out['rounds'].append({'parameters':m,'minor_count':len(polys),'linear_consequences':ls,'remaining_free':newfree})
  values=[P.compose(v,subs)for v in values];m=len(newfree)
 raise AssertionError(('round limit',ix,m))


def build_tree(ix,da,dc,stage):
 cert=certificate(ix,da,dc)
 if cert is not None:return cert
 _,near=points(ix);assert stage<len(near),('open',ix,stage)
 v=near[stage]
 return {'split_point':v,'children':[build_tree(ix,*refine(ix,da,dc,v,side,line),stage+1)for side,line in product(range(2),range(7))]}


def check_tree(ix,da,dc,node,stage,counters):
 _,F,D,P,A=load();counters['tree_nodes']+=1
 if 'split_point'in node:
  _,near=points(ix);assert stage<len(near)and node['split_point']==near[stage]
  assert len(node['children'])==14;counters['complete_fourteen_way_splits']+=1
  for child,(side,line)in zip(node['children'],product(range(2),range(7))):
   check_tree(ix,*refine(ix,da,dc,near[stage],side,line),child,stage+1,counters)
  return
 rows,n,offsets=system(ix,da,dc);counters[node['leaf']]+=1
 if node['leaf']=='LINEAR_TARGET':
  assert P.witness_xor(rows,node['hint'])==1<<n;return
 assert node['leaf']=='MINOR_CONSTANT_ONE'
 ar,bad=P.affine(rows,n);assert ar is not None and bad is None
 values,free=ar;assert free==node['initial_free'];m=len(free)
 for ri,r in enumerate(node['rounds']):
  assert r['parameters']==m;polys=minors(values,m,da,dc,offsets)
  assert r['minor_count']==len(polys)
  if 'constant_one_hint'in r:
   assert ri==len(node['rounds'])-1 and P.witness_xor(polys,r['constant_one_hint'])==1
   return
  ls=r['linear_consequences'];assert ls
  for v in ls:
   poly=int(v['linear'],16);assert poly and poly.bit_length()<=m+1
   assert P.witness_xor(polys,v['hint'])==poly
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls]
  ar,bad=P.affine(eq,m);assert ar is not None and bad is None
  subs,newfree=ar;assert newfree==r['remaining_free']and len(newfree)<m
  values=[P.compose(v,subs)for v in values];m=len(newfree)
 raise AssertionError('missing terminal contradiction')


def main():
 p=argparse.ArgumentParser();p.add_argument('--generate',action='store_true');args=p.parse_args()
 st=time.monotonic();d,F,D,P,A=load();geo=geometry()
 if args.generate:
  assert not(HERE/'certificates.json').exists();records=[]
  for ix in d['representative_profiles']:
   regular,_=points(ix)
   records.append({'profile':ix,'regular_points':regular,'roots':[build_tree(ix,*initial_domains(ix,mask),0)for mask in range(1<<len(regular))]})
  (HERE/'certificates.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
 records=json.loads((HERE/'certificates.json').read_text())
 assert args.generate or sha(HERE/'certificates.json')==d['certificates_sha256']
 assert [r['profile']for r in records]==d['representative_profiles']
 counters=Counter()
 for record in records:
  ix=record['profile'];regular,_=points(ix)
  assert record['regular_points']==regular and len(record['roots'])==1<<len(regular)
  for mask,node in enumerate(record['roots']):check_tree(ix,*initial_domains(ix,mask),node,0,counters)
 out={'status':'STATIC_COMPLETE_NEAR_DOMAIN_TREES24_PROFILES_PASS_LEAN_PENDING','geometry':geo,
      'representative_profiles':d['representative_profiles'],'excluded_profiles':24,
      'additional_frame_cases_excluded':24*168,'previous_disjoint_profiles_excluded':60,
      'remaining_profiles_open':225,'counters':dict(counters),'full_lifts_and_zero_products_retained':True,
      'exact_affine_preimage_converses_retained':True,'solver_calls':0,'formal_pending':True,
      'complete_balanced_case_excluded':False,'global_rank_claim':None,
      'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
      'certificates_sha256':sha(HERE/'certificates.json'),'seconds':time.monotonic()-st}
 if not args.generate:(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))


if __name__=='__main__':main()
