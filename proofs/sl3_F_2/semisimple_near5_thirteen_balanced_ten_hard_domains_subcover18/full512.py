"""Static full512-cell certificates retaining each outside frame separately.

Uses the frozen complete rectangular layout and affine14 outside expansion.
No equality of full outside affine families is assumed.
"""
from pathlib import Path
from itertools import product,combinations
import importlib.util
ROOT=Path(__file__).resolve().parents[3]
source=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_full_output_subcover18/verify.py'
spec=importlib.util.spec_from_file_location('hard_full512_frozen_layout',source)
K=importlib.util.module_from_spec(spec);spec.loader.exec_module(K)

def rows(state,m,da,dc,offsets):
 _,G,N,F,D,P,A,Q=K.load();values,bs,outs,xi=state
 mixed={(i,j):m+1+t for t,(i,j)in enumerate(combinations(range(1,m+1),2))}
 result=N.minors(values,m,da,dc,offsets)
 for i,j,k in product(range(8),repeat=3):
  r=64*i+8*j+k
  result.append(outs[r]^((D['actual_tau512']>>r)&1)^P.xor(P.product_poly(bs[t][j],xi[t][8*i+k],mixed)for t in range(13)))
 return result

def certificate(profile,frame,da,dc):
 _,G,N,F,D,P,A,Q=K.load();values,bs,outs,xi,m,offsets,free=K.layout(profile,frame,da,dc)
 state=(values,bs,outs,xi);out={'initial_free':free,'rounds':[]}
 for _ in range(20):
  polys=rows(state,m,da,dc,offsets);ls,conflict=P.linear_minor_witnesses(polys,m)
  rec={'parameters':m,'polynomial_count':len(polys)}
  if conflict is not None:
   out['rounds'].append(dict(rec,constant_one_hint=conflict));return out
  if not ls:return None
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls];ar,bad=P.affine(eq,m)
  assert ar is not None and bad is None
  subs,free=ar;assert len(free)<m
  out['rounds'].append(dict(rec,linear_consequences=ls,remaining_free=free))
  state=K.substitute(state,subs);m=len(free)
 raise AssertionError('full512 round limit')

def check(profile,frame,da,dc,cert,counters):
 _,G,N,F,D,P,A,Q=K.load();values,bs,outs,xi,m,offsets,free=K.layout(profile,frame,da,dc)
 assert cert['initial_free']==free;state=(values,bs,outs,xi)
 for ri,rec in enumerate(cert['rounds']):
  assert rec['parameters']==m;polys=rows(state,m,da,dc,offsets);assert rec['polynomial_count']==len(polys)
  counters['full512_rounds']+=1;counters['full512_tensor_equations']+=512
  if 'constant_one_hint'in rec:
   assert ri==len(cert['rounds'])-1 and P.witness_xor(polys,rec['constant_one_hint'])==1
   counters['full512_frame_constant_one']+=1;return
  ls=rec['linear_consequences'];assert ls
  for item in ls:
   row=int(item['linear'],16);assert row and row.bit_length()<=m+1 and P.witness_xor(polys,item['hint'])==row
  counters['full512_affine_consequences']+=len(ls)
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls];ar,bad=P.affine(eq,m)
  assert ar is not None and bad is None
  subs,free=ar;assert free==rec['remaining_free']and len(free)<m
  state=K.substitute(state,subs);m=len(free)
 raise AssertionError('missing full512 contradiction')
