"""Separate physical-coordinate reconstruction; no primary catalogue/helper import."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
spec=importlib.util.spec_from_file_location('own_seven_geometry',H/'independent_geometry.py');G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);M=G.M
def xor(vs):
 out=0
 for v in vs:out^=v
 return out
def dot(a,b):return(a&b).bit_count()&1
def factor(p):
 b=next((p>>(4*i))&15 for i in range(5)if(p>>(4*i))&15);a=sum(bool((p>>(4*i))&15)<<i for i in range(5));assert p==xor(b<<(4*i)for i in range(5)if a>>i&1);return a,b
def codec(vs,targets=()):
 basis={};kernel=[]
 for i,v in enumerate(vs):
  z=1<<i
  while v:
   k=(v&-v).bit_length()-1
   if k in basis:v^=basis[k][0];z^=basis[k][1]
   else:basis[k]=(v,z);break
  if not v:kernel.append(z)
 words=[]
 for v in targets:
  z=0
  while v:
   k=(v&-v).bit_length()-1
   if k not in basis:return len(basis),kernel,None
   v^=basis[k][0];z^=basis[k][1]
  words.append(z)
 return len(basis),kernel,words
def obstruction(cols,target):
 b={}
 for v in cols:
  while v:
   j=(v&-v).bit_length()-1
   if j in b:v^=b[j]
   else:b[j]=v;break
 rem=target
 for j,v in sorted(b.items()):
  if rem>>j&1:rem^=v
 if not rem:return None
 witness=rem&-rem
 for j,v in sorted(b.items(),reverse=True):
  if dot(witness,v):witness^=1<<j
 assert all(not dot(witness,v)for v in cols)and dot(witness,target)
 return witness,len(b)
def pack(b,c):return xor(1<<(3*k+e)for k in range(8)if c>>k&1 for e in range(3)if b>>e&1)
def compute(T,contexts,catalog):
 st=time.monotonic();rows=[];total=Counter();X=M.ann([64]);WB=[1,4,64,128]
 for c,cat in zip(contexts,catalog):
  assert c['id']==cat['id'];ab=c['first_basis'];Q=M.span(c['Q_basis']);assert len(cat['P9_points'])==[21,10,21,10,21,10,9][c['id']]
  for beta in sorted(M.span([1,4,128])-{0},reverse=True):
   counts=Counter();ranks=Counter();digest=hashlib.sha256();eb=G.basis((w for w in M.span(WB)if not dot(beta,w)),[64]);assert len(eb)==3
   ys=c['ys'];lam=c['lambda0'];d=c['Q_ann_physical_u']^64;assert dot(lam,d)and all(not dot(q,d)for q in Q)
   target=xor(pack(1<<j,T[y][e])<<(24*h)for h,y in enumerate(ys)for j,e in enumerate(eb));vh=[sum(dot(T[y][e],d)<<j for j,e in enumerate(eb))for y in ys]
   assert M.rank(T[u][e]for u in[1<<k for k in range(8)]for e in eb)==7
   betaw=sum(dot(beta,w)<<j for j,w in enumerate(WB))
   def check(products,bws,typ):
    rank,kernel,zs=codec(products,c['J_slices'])
    if rank!=9:return
    assert len(kernel)==1 and zs is not None;kappa=kernel[0];counts[typ+'_rank9_profiles']+=1
    C0=[sum((z>>i&1)<<k for k,z in enumerate(zs))for i in range(10)];assert M.span(C0)==Q
    if any(v==0 and not(kappa>>i&1)for i,v in enumerate(C0)):counts[typ+'_forced_zero_full_C']+=1;return
    bs=[sum(dot(sum(w for k,w in enumerate(WB)if b>>k&1),e)<<j for j,e in enumerate(eb))for b in bws];assert all(bs)
    cb=[v^(lam if kappa>>i&1 else 0)for i,v in enumerate(C0)];cols=[pack(b,v)<<(24*h)for h in range(2)for b,v in zip(bs,cb)]+[pack(vh[0],q)|(pack(vh[1],q)<<24)for q in c['Q_basis']]
    cert=obstruction(cols,target);assert cert is not None,(c['id'],beta,typ,products);mask,rank=cert;ranks[str(rank)]+=1;counts[typ+'_combined_26variable_systems']+=1;counts[typ+'_inconsistent']+=1
    digest.update(bytes([{'distinct10':0,'double':1,'zero':2}[typ]]));digest.update(b''.join(p.to_bytes(3,'little')for p in products));digest.update(bytes(bws));digest.update(mask.to_bytes(6,'little'));digest.update(bytes([rank]))
   for points0 in cat['P9_points']:
    points=sorted(p for p in points0 if factor(p)[1]!=betaw)
    if M.rank(points)!=9:continue
    counts['allowed_rank9_pair_spaces']+=1
    for ps in combinations(points,10):check(ps,[factor(p)[1]for p in ps],'distinct10')
    for ps in combinations(points,9):
     if M.rank(ps)!=9:continue
     bs=[factor(p)[1]for p in ps]
     for p in reversed(ps):check(ps+(p,),bs+[factor(p)[1]],'double')
     for b in range(15,0,-1):
      if b!=betaw:check(ps+(0,),bs+[b],'zero')
   total.update(counts);row=dict(S=c['S'],beta=beta,census=dict(counts),combined_system_rank_census=dict(ranks),own_positive_XOR_digest=digest.hexdigest());rows.append(row)

 out=dict(status='SEPARATE_SEVEN_D2_SPACE_AND_FULL_LIFT_RECONSTRUCTION_PASS',own_actual_helper='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b',different_descending_AnnS_and_complement_bases=True,different_low_pivot_solver=True,different_interleaved_equation_coordinates=True,physical_d_u_plus_x=True,all40_full_B_N_bits_and20_first_S_bits_retained=True,all64_shared_full_C_lifts_retained=True,census=dict(total),rows=rows,negative_theorem_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 return out

