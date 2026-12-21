"""Exact affine row and Boolean minor operations, copied from reviewed generic helpers."""
from itertools import product,combinations

def parity(a,b):return (a&b).bit_count()&1

def xors(vs,mask):
 out=0
 while mask:
  b=mask&-mask;out^=vs[b.bit_length()-1];mask^=b
 return out

def mat(b,c):return sum(((b>>i&1)*(c>>j&1))<<(7*i+j) for i,j in product(range(7),repeat=2))

def row_system(rows,n):
 piv={}
 for i,r in enumerate(rows):
  h=1<<i
  while r>>1:
   p=r.bit_length()-1
   if p in piv:r^=piv[p][0];h^=piv[p][1]
   else:piv[p]=(r,h);break
  if r==1:raise ValueError('inconsistent affine equations')
 for p in sorted(piv):
  for j in sorted(piv):
   if j>p and piv[j][0]>>p&1:piv[j]=(piv[j][0]^piv[p][0],piv[j][1]^piv[p][1])
 free=[i for i in range(1,n+1) if i not in piv]
 return {'n':n,'free':free,'pivots':[{'pivot':p,'row':piv[p][0],'source_mask':piv[p][1]} for p in sorted(piv)]}

def check_system(rows,s):
 n=s['n'];free=s['free'];pivs=s['pivots'];ps=[r['pivot'] for r in pivs]
 assert free==[i for i in range(1,n+1) if i not in ps] and len(ps)==len(set(ps))
 sub=[1]+[0]*n
 for j,p in enumerate(free):sub[p]=1<<(j+1)
 for r in pivs:
  assert 0<r['source_mask']<(1<<len(rows));assert xors(rows,r['source_mask'])==r['row'];p=r['pivot']
  assert 1<=p<=n and r['row']>>p&1 and r['row'].bit_length()<=n+1
  assert [q for q in ps if r['row']>>q&1]==[p]
  z=r['row']^(1<<p);v=0
  while z:
   b=z&-z;v^=sub[b.bit_length()-1];z^=b
  sub[p]=v
 def subst(row):return xors(sub,row)
 assert all(subst(r)==0 for r in rows)
 assert all(sub[p]==1<<(j+1) for j,p in enumerate(free))
 return sub

def equations(gs,T):return [(T>>j&1)|sum(((g>>j)&1)<<(i+1) for i,g in enumerate(gs)) for j in range(196)]

def entries(labels,sub):
 out=[[0]*49 for _ in range(12)]
 for i,(t,m) in enumerate(labels):
  while m:
   b=m&-m;out[t][b.bit_length()-1]^=sub[i+1];m^=b
 return out

def minors(es,n):
 pos={};j=n+1
 for a in range(1,n+1):
  for b in range(a+1,n+1):pos[a,b]=j;j+=1
 def mul(a,b):
  out=(b if a&1 else 0)^(a if b&1 else 0)^((a&b)&1);aa=a>>1;bb=b>>1
  while aa:
   bit=aa&-aa;i=bit.bit_length();aa^=bit;bs=bb
   while bs:
    bit2=bs&-bs;k=bit2.bit_length();bs^=bit2;out^=1<<(i if i==k else pos[min(i,k),max(i,k)])
  return out
 return [mul(e[7*i+k],e[7*j+l])^mul(e[7*i+l],e[7*j+k]) for e in es for i,j in combinations(range(7),2) for k,l in combinations(range(7),2)]

def find_linear(ms,n):
 piv={};out=[]
 for i,r in enumerate(ms):
  h=1<<i
  while r:
   p=r.bit_length()-1
   if p in piv:r^=piv[p][0];h^=piv[p][1]
   else:piv[p]=(r,h);break
  if r and r.bit_length()<=n+1:
   out.append({'row':r,'minor_mask':h})
   if r==1:return [out[-1]]
 return out

def membership(gs,T):
 piv={}
 for g in gs:
  while g:
   p=g.bit_length()-1
   if p in piv:g^=piv[p]
   else:piv[p]=g;break
 r=T
 for p in sorted(piv,reverse=True):
  if r>>p&1:r^=piv[p]
 if not r:return None
 h=1<<(r.bit_length()-1)
 for p in sorted(piv):
  if parity(h,piv[p]):h|=1<<p
 assert parity(h,T) and all(not parity(h,g) for g in gs)
 return h
