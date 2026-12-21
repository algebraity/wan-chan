"""Full physical original-factor geometry for the H6 rank-seven stratum."""
from pathlib import Path
from itertools import combinations
import importlib.util
ROOT=Path(__file__).resolve().parents[3]
HELPER='proofs/sl3_F_2/semisimple_AnnS3_radical_J5_rank8_common_kernel_middle_obstruction18/verify.py'
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
M=load('H6_physical_geometry_helpers',ROOT/HELPER)
T,_=M.load('H6_actual_trace_tensor',ROOT/M.ACTUAL).actual()
def planes4():
 axes=[1,2,4,8,16,32,128]
 for ps in combinations(range(7),4):
  free=[(i,j)for i,p in enumerate(ps)for j in range(p+1,7)if j not in ps]
  for word in range(1<<len(free)):
   rows=[1<<p for p in ps]
   for k,(i,j)in enumerate(free):
    if word>>k&1:rows[i]|=1<<j
   yield [M.lin(axes,v)for v in rows]
def ac(a,c):
 z=sum(c<<(32*i)for i in range(8)if a>>i&1)
 return [z<<(8*j)for j in range(4)]
def fixed(S):
 cs=[]
 for a in M.UNITS:cs.append(sum(T[64][b]<<(32*i+8*j)for i in range(8)if a>>i&1 for j,b in enumerate(M.NB)))
 for c in M.UNITS:cs.append(sum(c<<(32*i+8*j)for i,a in enumerate(M.UNITS)for j,b in enumerate(M.NB)if M.dot(T[a][b],64)))
 for a in M.NB:
  for c in M.NB:cs.extend(ac(a,c))
 for a in S:
  for c in M.UNITS:cs.extend(ac(a,c))
 L=M.physical(M.span(S)&M.span(M.NB))
 for a in M.UNITS:
  for c in L:cs.extend(ac(a,c))
 assert len(cs)==208+32*len(L)
 return cs,L
def codec(bs):
 piv={}
 for i,v in enumerate(bs):
  tag=1<<i
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k][0];tag^=piv[k][1]
   else:piv[k]=(v,tag);break
  assert v
 def solve(v):
  orig=v;tag=0
  while v:
   k=v.bit_length()-1;assert k in piv;v^=piv[k][0];tag^=piv[k][1]
  assert M.lin(bs,tag)==orig;return tag
 return solve
def factor(p):
 chunks=[p>>(4*i)&15 for i in range(3)];b=next(v for v in chunks if v)
 assert all(v in (0,b)for v in chunks)
 a=sum(bool(v)<<i for i,v in enumerate(chunks))
 assert p==sum(b<<(4*i)for i in range(3)if a>>i&1)
 return a,b
def provided(S,cols,points):
 ab=M.physical(M.ann(S),[64])[1:];basis=[]
 for p in points:
  if M.rank(basis+[p])>len(basis):basis.append(p)
 assert len(basis)==7
 solve=codec(basis);codes=[solve(p)for p in points];words=[solve(v)for v in cols]
 full=M.physical(range(256),[64]+ab)
 inverse={sum(M.dot(v,u)<<i for i,u in enumerate(full)):v for v in range(256)}
 aa=[inverse[factor(p)[0]<<1]for p in points]
 cc=[sum(M.dot(v,ell)<<k for k,v in enumerate(words))for ell in range(128)]
 assert all(not M.dot(a,64)for a in aa)
 return dict(rankone_coordinate_basis=basis,rankone_point_codes=codes,
  all8_original_third_readout_words=words,one_full_first_lift_per_rankone_point=aa,
  all128_full_original_C_readouts=cc)
def middle_planes(S,points,pd,choice):
 codes=[pd['rankone_point_codes'][i]for i in choice];solve=codec(codes)
 ell=[sum((solve(1<<j)>>i&1)<<j for j in range(7))for i in range(7)]
 aa=[pd['one_full_first_lift_per_rankone_point'][i]for i in choice]
 bb=[factor(points[i])[1]for i in choice];cc=[pd['all128_full_original_C_readouts'][e]for e in ell]
 assert all(M.dot(codes[j],ell[i])==(i==j)for i in range(7)for j in range(7))
 full=M.physical(range(256),S);inv={sum(M.dot(v,u)<<i for i,u in enumerate(full)):v for v in range(256)}
 products=[sum(c<<(8*j)for j in range(4)if b>>j&1)for b,c in zip(bb,cc)]
 residual=[]
 for k in range(8):
  u=inv[1<<k];v=sum(T[u][w]<<(8*j)for j,w in enumerate(M.WB))
  for a,q in zip(aa,products):
   if M.dot(a,u):v^=q
  residual.append(v)
 assert residual[4:]==[0]*4
 planes={tuple(sorted(M.span([a,b]))):[a,b]for a,b in combinations(range(1,16),2)if a<b<a^b}
 assert len(planes)==35;checks=[]
 for key,E in sorted(planes.items()):
  generators=products+[sum((1<<k)<<(8*j)for j in range(4)if b>>j&1)for b in E for k in range(8)]
  f,v=M.positive(generators,residual[:4]);assert M.dot(f,v)and all(not M.dot(f,g)for g in generators)
  checks.append(dict(full_middle_plane_basis=E,all4_middle_plane_points=list(key),
    positive_functional=f,actual_residual_S_row=residual.index(v),actual_residual=v))
 return dict(original_G_basis_indices=choice,all7_full_first_lifts=aa,
  all7_restricted_middle_columns=bb,all7_full_original_third_columns=cc,
  all4_actual_residual_S_rows=residual[:4],all4_actual_nonS_residual_rows=residual[4:],
  all35_same_original_H_middle_plane_obstructions=checks)
