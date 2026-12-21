"""Construct exact actual-pencil SAT relaxations for every ordered live13 case."""
import importlib.util,itertools,json,random,sys,hashlib
from pathlib import Path
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
qp=ROOT/'code/sl3_F_2/plane65_colored_live13_query.py'
if not qp.exists():qp=ROOT/'.work/analytic/plane65_colored_live13_query.py'
s=importlib.util.spec_from_file_location('Q',qp);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
N=[[0,40,51,1,26,26],[12,28,48,48,48,0],[8,8,35,0,62,8]]
def dot(a,b):return (a&b).bit_count()%2
def inv(A,n):
 W=[r|1<<(n+i) for i,r in enumerate(A)]
 for j in range(n):
  p=next((i for i in range(j,n) if W[i]>>j&1),None)
  if p is None:return None
  W[j],W[p]=W[p],W[j]
  for i in range(n):
   if i!=j and W[i]>>j&1:W[i]^=W[j]
 return [r>>n for r in W]
def mv(A,v):return sum(dot(a,v)<<i for i,a in enumerate(A))
def mul(A,B):return [sum((sum((a>>j&1)*(b>>k&1) for j,b in enumerate(B))%2)<<k for k in range(len(B))) for a in A]
def fromcols(B,n):return [sum((b>>i&1)<<j for j,b in enumerate(B)) for i in range(n)]
def cols(A,n):return [sum((a>>j&1)<<i for i,a in enumerate(A)) for j in range(n)]
def trans(A,n):return cols(A,n)
def factor(A,n):
 B=[]
 for b in cols(A,n):
  if b not in Q.span(B):B.append(b)
 co={mv(fromcols(B,n),v):v for v in range(1<<len(B))}
 C=fromcols([co[b] for b in cols(A,n)],len(B));return list(zip(B,C))
def findG(alpha,beta):
 rng=random.Random(17)
 for _ in range(100000):
  G=[rng.randrange(32) for i in range(5)];GI=inv(G,5)
  if GI is not None and G[3]^G[4]==alpha and mv(G,beta)==24:return G
 raise AssertionError('no G')
G5={(a,b):findG(a,b) for a,b in ((31,15),(15,31),(15,15))}
def extended(A,m,rb,rc,alpha=None,beta=None):
 fs=[(b<<2,c<<2) for b,c in factor(A,6)];assert len(fs)==3
 if m==3:return fs
 if m==4:
  fs += [(rb,rc)]
  G=[9,10,12,8] if rb==0 else [1,2,4,15]
 else:
  fs += [(rb,rc)]*2;G=G5[alpha,beta]
 GI=inv(G,m);assert GI is not None
 B=mul(fromcols([b for b,c in fs],8),G);C=mul(fromcols([c for b,c in fs],8),trans(GI,m))
 out=list(zip(cols(B,m),cols(C,m)))
 assert all(sum((b>>i&1)*(c>>j&1) for b,c in out)%2==(A[i-2]>>(j-2)&1 if i>=2 and j>=2 else 0) for i in range(8) for j in range(8))
 return out

def main():
 basis=Q.basis_for(0);basis_inv=inv(basis,8);records=[]
 for counts in Q.CASES:
  if sorted(counts)==[3,5,5]:
   h=counts.index(3)+1;a,b=[u for u in range(1,4) if u!=h]
   block={h:extended(N[h-1],3,0,0),a:extended(N[a-1],5,1,1,31,15),b:extended(N[b-1],5,2,2,15,31)}
   outside=[(2,1)]+[(3,3)]*4
  else:
   h=counts.index(5)+1;a,b=[u for u in range(1,4) if u!=h]
   block={a:extended(N[a-1],4,0,1),b:extended(N[b-1],4,1,0),h:extended(N[h-1],5,2,2,15,15)}
   outside=[(2,2)]+[(3,3)]*4
  order=lambda t:tuple((v>>j)&1 for v in t for j in range(8))
  terms=sum([sorted(block[u],key=order) for u in range(1,4)],[])+sorted(outside,key=order)
  e,f,c,T,meta=Q.build(0,counts);raw={}
  for t,term in zip(f,terms):
   for vs,value in zip(t,term):
    for j,v in enumerate(vs):
     bit=bool(value>>j&1)
     if isinstance(v,bool):assert v==bit
     else:raw[v]=bit
  assert len(raw)==meta['raw_factor_variables'] and Q.verify(Q.decode(raw,f),c,T)
  physical=[[mv(basis_inv,v) for v in term] for term in terms]
  weights=[[sum(dot(t[m],x) for t in terms) for x in (1,2,3)] for m in (0,1)]
  lives=[sum(bool(t[m]&3) for t in terms) for m in (0,1)]
  violations=[]
  for m in (0,1):
   for x in range(1,256):
    floor=Q.rank2([Q.pack(r) for r in Q.contraction(Q.TAU,0,x)])
    w=sum(dot(t[m],x) for t in physical)
    if w<floor:violations.append({'mode':m+1,'direction':x,'weight':w,'actual_rank_floor':floor})
  records.append({'counts':counts,'adapted_terms':terms,'physical_opposite_terms':physical,'raw_assignment':raw,'metadata':meta,'opposite_lives':lives,'opposite_point_weights':weights,'actual128_coefficients_verified':True,'all_local_orientation_cuts_verified':True,'other_direction_floor_violations':violations,'full_tensor_decomposition':False})
 out={'status':'ALL_SIX_COLORED_PLANE13_CASES_HAVE_EXACT_LOCAL_RELAXATIONS','plane_index':0,'plane':Q.PLANES[0],'basis':basis,'rank3_group_matrices':N,'G5_transforms':{f'{a},{b}':G for (a,b),G in G5.items()},'encoder_sha256':hashlib.sha256(qp.read_bytes()).hexdigest(),'records':records,'new_global_rank_bound':None}
 (HERE/'relaxation_certificate.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({'status':out['status'],'cases':[(r['counts'],r['opposite_lives'],len(r['other_direction_floor_violations'])) for r in records]},indent=2))
if __name__=='__main__':main()
