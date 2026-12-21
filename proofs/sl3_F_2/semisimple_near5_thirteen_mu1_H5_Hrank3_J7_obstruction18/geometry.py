"""Actual S3 geometry and full original eight-basis coefficient readouts."""
from pathlib import Path
from itertools import combinations
import hashlib,importlib.util
ROOT=Path(__file__).resolve().parents[3]
ACTUAL='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
ACTUAL_SHA='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
assert hashlib.sha256((ROOT/ACTUAL).read_bytes()).hexdigest()==ACTUAL_SHA
sp=importlib.util.spec_from_file_location('H5_J7_actual_sparse_trace',ROOT/ACTUAL);M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M)
WB=[1,4,64,128];NB=[2,8,16,32];UNITS=[1<<i for i in range(8)]
def planes3():
 for pivs in combinations(range(7),3):
  free=[(i,j)for i,p in enumerate(pivs)for j in range(p+1,7)if j not in pivs]
  for mask in range(1<<len(free)):
   rows=[1<<p for p in pivs]
   for k,(i,j)in enumerate(free):
    if mask>>k&1:rows[i]|=1<<j
   yield [M.lin([1,2,4,8,16,32,128],z)for z in rows]
def add(p,v):
 while v:
  k=v.bit_length()-1
  if k in p:v^=p[k]
  else:p[k]=v;return True
 return False
def reduce(p,v):
 for k in sorted(p,reverse=True):
  if v>>k&1:v^=p[k]
 return v
def witness(p,target):
 r=reduce(p,target);assert r;f=1<<(r.bit_length()-1)
 for k in sorted(p):
  if M.dot(f,p[k]):f^=1<<k
 assert M.dot(f,target)==1 and all(not M.dot(f,v)for v in p.values());return f
def certificate(columns,targets):
 p={}
 for v in columns:add(p,v)
 t=next(v for v in targets if reduce(p,v));f=witness(p,t)
 assert all(not M.dot(f,v)for v in columns)and M.dot(f,t)
 return dict(positive_functional=f,positive_target=t,rank=len(p))
def codec(columns):
 piv={}
 for i,v in enumerate(columns):
  tag=1<<i
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k][0];tag^=piv[k][1]
   else:piv[k]=v,tag;break
  assert v
 def solve(v):
  original=v;tag=0
  while v:
   k=v.bit_length()-1;assert k in piv;v^=piv[k][0];tag^=piv[k][1]
  assert M.lin(columns,tag)==original;return tag
 return solve
def factor(point):
 bs=[point>>(4*i)&15 for i in range(4)];b=next(v for v in bs if v)
 assert all(v in(0,b)for v in bs)
 return sum(bool(v)<<i for i,v in enumerate(bs)),b
def ac_columns(a,c):
 base=sum(c<<(32*i)for i in range(8)if a>>i&1)
 return [base<<(8*j)for j in range(4)]
def fixed_columns(T,S):
 cs=[]
 for a in UNITS:cs.append(sum(T[64][b]<<(32*i+8*j)for i in range(8)if a>>i&1 for j,b in enumerate(NB)))
 for c in UNITS:cs.append(sum(c<<(32*i+8*j)for i,a in enumerate(UNITS)for j,b in enumerate(NB)if M.dot(T[a][b],64)))
 for a in NB:
  for c in NB:cs.extend(ac_columns(a,c))
 for a in S:
  for c in UNITS:cs.extend(ac_columns(a,c))
 lb=M.physical_basis(M.span(S)&M.span(NB))
 for a in UNITS:
  for c in lb:cs.extend(ac_columns(a,c))
 assert len(cs)==176+32*len(lb);return cs,lb
def provided_data(row,points):
 pb={};basis=[]
 for point in points:
  if add(pb,point):basis.append(point)
 assert len(basis)==8
 solve=codec(basis);words=[solve(v)for v in row['all8_actual_full_third_slice_matrices']]
 physical=M.physical_basis(range(256),[64]+row['physical_AnnS_mod_x_basis']);assert len(physical)==8
 inverse={sum(M.dot(v,u)<<i for i,u in enumerate(physical)):v for v in range(256)}
 aa=[inverse[factor(p)[0]<<1]for p in points];codes=[solve(p)for p in points]
 readouts=[sum(M.dot(v,ell)<<k for k,v in enumerate(words))for ell in range(256)]
 assert all(not M.dot(a,64)for a in aa)and all(not M.dot(c,64)for c in readouts)
 return dict(one_rankone_basis=basis,rankone_point_coordinate_words=codes,one_zero_S_original_first_lift=aa,all256_full_original_C_dual_readouts=readouts,full_actual_J_columns_in_basis=words)
