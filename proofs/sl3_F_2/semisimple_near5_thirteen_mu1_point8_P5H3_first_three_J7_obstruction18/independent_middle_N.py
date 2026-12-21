"""Full middle-N necessary superspace with changed physical row ordering."""
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def generators(T,As,Cs,S,units=None,NB=None):
 if units is None:units=[1<<i for i in range(7,-1,-1)]
 if NB is None:NB=[32,16,8,2]
 def tensor(a,b,c):return xor(1<<(32*i+8*j+k)for i,u in enumerate(units)if dot(a,u)for j,v in enumerate(NB)if dot(b,v)for k,w in enumerate(units)if dot(c,w))
 target=xor(dot(T[u][v],w)<<(32*i+8*j+k)for i,u in enumerate(units)for j,v in enumerate(NB)for k,w in enumerate(units))
 columns=[tensor(a,b,c)for a,c in zip(As,Cs)for b in NB]
 columns += [xor((dot(a,u)*dot(T[64][v],w))<<(32*i+8*j+k)for i,u in enumerate(units)for j,v in enumerate(NB)for k,w in enumerate(units))for a in units]
 columns += [xor((dot(T[u][v],64)*dot(c,w))<<(32*i+8*j+k)for i,u in enumerate(units)for j,v in enumerate(NB)for k,w in enumerate(units))for c in units]
 columns += [tensor(a,b,c)for a in S for b in NB for c in units]
 columns += [tensor(a,b,c)for a in NB for b in NB for c in NB]
 assert len(columns)==184
 return columns,target
def positive(columns,target):
 p={}
 for v in columns:
  while v:
   bit=v&-v
   if bit in p:v^=p[bit]
   else:p[bit]=v;break
 missing=target
 for bit,v in sorted(p.items()):
  if missing&bit:missing^=v
 assert missing,'A full-middle-N superspace solution survived'
 f=1<<(missing.bit_length()-1)
 for bit,v in sorted(p.items(),reverse=True):
  if dot(f,v):f^=bit
 assert dot(f,target)and all(not dot(f,v)for v in columns)
 return len(p),f
