"""Static binary tight-slice obstructions for60 balanced SEM13 profiles.

No solver, sampling inference, or completed global case cover is used.
"""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
from functools import lru_cache
import argparse,hashlib,importlib.util,json,time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m


@lru_cache(maxsize=1)
def load():
 d=json.loads((HERE/'data.json').read_text())
 assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 Q=module('tight_subcover_query',ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18/query.py')
 D=Q.load_input()
 P=module('tight_subcover_minors',ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/proof.py')
 A=module('tight_subcover_actual',ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py')
 return d,D,P,A


def basis(vs):
 bs=[];sp={0}
 for v in sorted(vs):
  if v not in sp:bs.append(v);sp|={w^v for w in tuple(sp)}
 assert len(sp)==1<<len(bs)
 return bs


def geometry():
 d,D,P,A=load();W=D['W_basis']
 actual=sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3))
 assert actual==D['actual_tau512']
 for v in range(1,16):
  y=P.lin(W,v);rows=A.rows(y);rad=A.radical(y)
  assert A.rank(rows)==D['point_floors15'][v-1]
  image=P.span(rows)
  assert image=={c for c in range(256)if all(not P.dot(c,w)for w in rad)}
  assert 64 in rad and y in rad
 sem={v for v in range(1,256)if A.mul(A.mat(v),A.mat(v))==A.mat(v)and A.rank(A.rows(v))==4}
 transports=D['all28_actual_SEM_normalizations']
 assert len(transports)==28 and{r['point']for r in transports}==sem
 for r in transports:
  images=r['images'];assert A.rank(images)==8 and P.lin(images,64)==r['point']
  assert P.span(P.lin(images,w)for w in W)==A.radical(r['point'])
  assert all(A.tr(images[i],images[j],images[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 return {'actual_tensor_coefficients':512,'actual_tight_slice_images':15,'actual_SEM_transports':28,'transport_coefficients':28*512}


def system(ix):
 d,D,P,A=load();first=D['selected_profiles309'][ix];W=D['W_basis'];x=64
 weights={v:sum(P.dot(q,v)for q in first)for v in range(1,16)}
 tight=[v for v in range(1,16)if weights[v]==D['point_floors15'][v-1]]
 domains=[]
 for q in first:
  constraints={x}
  for v in tight:
   if P.dot(q,v):constraints|=A.radical(P.lin(W,v))
  full={c for c in range(256)if all(not P.dot(c,w)for w in constraints)}
  bs=basis(full);assert P.span(bs)==full
  domains.append(bs)
 columns=[];offsets=[]
 for q,bs in zip(first,domains):
  offsets.append(len(columns))
  for a,c in product(bs,repeat=2):
   ac=sum(c<<(8*i)for i in P.bits(a))
   columns.append(P.xor(ac<<(64*h)for h in P.bits(q)))
 target=sum(A.tr(1<<i,W[h],1<<k)<<(64*h+8*i+k)for h,i,k in product(range(4),range(8),range(8)))
 n=len(columns)
 rows=[sum(((c>>r)&1)<<j for j,c in enumerate(columns))|(((target>>r)&1)<<n)for r in range(256)]
 return rows,n,domains,offsets,tight


def minors(values,m,domains,offsets):
 d,D,P,A=load()
 mixed={(i,j):m+1+t for t,(i,j)in enumerate(combinations(range(1,m+1),2))}
 out=[]
 for off,bs in zip(offsets,domains):
  n=len(bs)
  for i,j in combinations(range(n),2):
   for k,l in combinations(range(n),2):
    out.append(P.product_poly(values[off+n*i+k],values[off+n*j+l],mixed)^P.product_poly(values[off+n*i+l],values[off+n*j+k],mixed))
 return out


def certificate(ix):
 d,D,P,A=load();rows,n,domains,offsets,tight=system(ix)
 out={'profile':ix,'tight_locals':tight,'domain_bases':domains,'matrix_coordinates':n}
 ar,bad=P.affine(rows,n)
 if ar is None:
  return dict(out,leaf='LINEAR_TARGET',hint=bad)
 values,free=ar;m=len(free);out['initial_free']=free;out['rounds']=[]
 for iteration in range(16):
  polys=minors(values,m,domains,offsets);ls,conflict=P.linear_minor_witnesses(polys,m)
  if conflict is not None:
   out['rounds'].append({'parameters':m,'minor_count':len(polys),'constant_one_hint':conflict})
   return dict(out,leaf='MINOR_CONSTANT_ONE')
  if not ls:return None
  eq=[(int(r['linear'],16)>>1)|((int(r['linear'],16)&1)<<m)for r in ls]
  ar,bad=P.affine(eq,m)
  if ar is None:
   out['rounds'].append({'parameters':m,'minor_count':len(polys),'linear_consequences':ls,'contradiction_hint':bad})
   return dict(out,leaf='DERIVED_LINEAR_TARGET')
  subs,newfree=ar;assert len(newfree)<m
  out['rounds'].append({'parameters':m,'minor_count':len(polys),'linear_consequences':ls,'remaining_free':newfree})
  values=[P.compose(v,subs)for v in values];m=len(newfree)
 raise AssertionError(('round limit',ix,m))


def check(c):
 d,D,P,A=load();rows,n,domains,offsets,tight=system(c['profile'])
 assert c['tight_locals']==tight and c['domain_bases']==domains and c['matrix_coordinates']==n
 if c['leaf']=='LINEAR_TARGET':
  assert P.witness_xor(rows,c['hint'])==1<<n
  return
 ar,bad=P.affine(rows,n);assert ar is not None and bad is None
 values,free=ar;assert free==c['initial_free'];m=len(free)
 for ri,r in enumerate(c['rounds']):
  assert r['parameters']==m
  polys=minors(values,m,domains,offsets);assert r['minor_count']==len(polys)
  if 'constant_one_hint'in r:
   assert ri==len(c['rounds'])-1 and c['leaf']=='MINOR_CONSTANT_ONE'
   assert P.witness_xor(polys,r['constant_one_hint'])==1
   return
  ls=r['linear_consequences'];assert ls
  for v in ls:
   poly=int(v['linear'],16);assert poly and poly.bit_length()<=m+1
   assert P.witness_xor(polys,v['hint'])==poly
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls]
  if 'contradiction_hint'in r:
   assert ri==len(c['rounds'])-1 and c['leaf']=='DERIVED_LINEAR_TARGET'
   assert P.witness_xor(eq,r['contradiction_hint'])==1<<m
   return
  ar,bad=P.affine(eq,m);assert ar is not None and bad is None
  subs,newfree=ar;assert newfree==r['remaining_free']and len(newfree)<m
  values=[P.compose(v,subs)for v in values];m=len(newfree)
 raise AssertionError('missing terminal contradiction')


def main():
 parser=argparse.ArgumentParser();parser.add_argument('--generate',action='store_true');args=parser.parse_args()
 st=time.monotonic();d,D,P,A=load();geo=geometry()
 if args.generate:
  assert not (HERE/'certificates.json').exists()
  records=[c for i in range(309)if(c:=certificate(i))is not None]
  assert len(records)==60
  (HERE/'certificates.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
 records=json.loads((HERE/'certificates.json').read_text())
 assert sha(HERE/'certificates.json')==d['certificates_sha256']or args.generate
 assert len(records)==60 and [c['profile']for c in records]==d['excluded_profiles60']
 for c in records:check(c)
 out={'status':'STATIC_TIGHT_DOMAIN_PARTIAL_SUBCOVER_PASS_LEAN_PENDING','geometry':geo,
      'excluded_selected_profiles':60,'remaining_selected_profiles':249,
      'excluded_full_outside_frame_cases':60*168,'leaves':dict(Counter(c['leaf']for c in records)),
      'full_factor_lifts_and_zero_slots_retained':True,'certificate_storage':'static algebraic XOR identities; no CDCL history',
      'seconds':time.monotonic()-st,'complete_balanced_case_excluded':False,'global_rank_claim':None,
      'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
      'certificates_sha256':sha(HERE/'certificates.json')}
 if not args.generate:(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))


if __name__=='__main__':main()
