"""Replay homogeneous rank-one-minor XORs; no solver or census enumeration."""
from pathlib import Path
import importlib.util,itertools,json,time,hashlib,functools
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
CP=ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/verify.py'
s=importlib.util.spec_from_file_location('C',CP);C=importlib.util.module_from_spec(s);s.loader.exec_module(C)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 v=0
 for x in xs:v^=x
 return v
def rb(xs):
 B={}
 for x in xs:
  while x:
   h=x.bit_length()-1
   if h not in B:B[h]=x;break
   x^=B[h]
 return list(B.values())
def matrix(T,x):return [xor((T>>(64*i+8*j))&255 for i in range(8) if x>>i&1) for j in range(8)]
def param_kernel(R,n):
 ps=[r['coefficient_mask'].bit_length()-1 for r in R];fs=[i for i in range(n) if i not in ps]
 assert len(set(ps))==len(ps) and all((r['coefficient_mask']>>p)&1==(p==ps[j]) for j,r in enumerate(R) for p in ps)
 return [(1<<f)|sum(((r['coefficient_mask']>>f)&1)<<p for p,r in zip(ps,R)) for f in fs],fs

def check_rref(rows,R,n):
 for r in R:assert r['rhs']==0 and xor(rows[i] for i in r['source_row_indices'])==r['coefficient_mask']
 K,fs=param_kernel(R,n);assert all(not C.dot(r,k) for r in rows for k in K)
 return K,fs

def minors(slots,K,n):
 m=len(K);ent=[sum(((k>>j)&1)<<i for i,k in enumerate(K)) for j in range(n)];mons=[(i,i) for i in range(m)]+list(itertools.combinations(range(m),2));mi={a:i for i,a in enumerate(mons)}
 @functools.lru_cache(None)
 def prod(a,b):
  v=0
  for i in range(m):
   if a>>i&1:
    for j in range(m):
     if b>>j&1:v^=1<<mi[tuple(sorted((i,j)))]
  return v
 P=[];desc=[]
 for sl in slots:
  d=len(sl['domain_basis']);M=[ent[j] for j in sl['coefficient_parameter_indices']]
  for a,b in itertools.combinations(range(d),2):
   for c,e in itertools.combinations(range(d),2):P.append(prod(M[a*d+c],M[b*d+e])^prod(M[a*d+e],M[b*d+c]));desc.append([sl['slot'],a,b,c,e])
 return P,desc,mons

def combination(rows,v):
 B={}
 for i,x in enumerate(rows):
  z=1<<i
  while x:
   h=x.bit_length()-1
   if h not in B:B[h]=(x,z);break
   r,k=B[h];x^=r;z^=k
 z=0
 while v:
  h=v.bit_length()-1;assert h in B;r,k=B[h];v^=r;z^=k
 return [i for i in range(len(rows)) if z>>i&1]

def main():
 st=time.monotonic();D=json.loads((HERE/'data.json').read_text());assert D['dependency_sha256']=={'intrinsic_helper':sha(CP),'canonical_codes':sha(C.CODE)}
 codes=json.loads(C.CODE.read_text())['canonical_codes'];total_minors=total_squares=entries=leafs=0
 for d in D['cases']:
  Q=codes[d['code_index']]['factor_columns'];assert Q==d['code_columns'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];assert Y==d['low_inputs'];E=d['exceptional_inputs'];GG=[]
  for t,sl in enumerate(d['slots']):
   assert t==sl['slot'];active=[y for y in Y if y not in E and C.dot(Q[t],y)];H=C.span(active);el=[b for b in range(256) if all(not C.dot(b,y) for y in H)];assert sl['domain_basis']==C.basis(el);ids=[]
   for a,b in itertools.product(sl['domain_basis'],repeat=2):ids.append(len(GG));GG.append(C.outer(Q[t],a,b))
   assert sl['coefficient_parameter_indices']==ids
  gb=[C.necessary(g)[0] for g in GG];rows=[sum(gb[t][j]<<t for t in range(len(GG))) for j in range(1088)];K,fs=check_rref(rows,d['source_rref_certificates'],len(GG));assert fs==d['source_free_coordinates']
  for r in d['rounds']:
   assert K==r['parameter_kernel_basis'];P,de,mo=minors(d['slots'],K,len(GG));assert P==r['minor_polynomials'] and de==r['minor_labels'] and [list(a) for a in mo]==r['raw_monomial_order'];L=r['pure_square_rows'];m=len(K)
   for a in L:
    assert 0<a['coefficient_mask']<(1<<m);assert xor(P[i] for i in a['source_minor_indices'])==a['coefficient_mask']
   KK,ff=check_rref([a['coefficient_mask'] for a in L],r['linear_rref_certificates'],m);assert KK==r['linear_kernel_basis'] and ff==r['linear_free_coordinates'];K=[xor(k for i,k in enumerate(K) if z>>i&1) for z in KK];total_minors+=len(P);total_squares+=len(L)
  assert K==d['final_kernel_basis'];Ts=[xor(g for i,g in enumerate(GG) if k>>i&1) for k in K]
  if d['obstruction_kind']=='direct_retained_radical':
   r=d['rounds'][-1];prevK=r['parameter_kernel_basis'];preTs=[xor(g for i,g in enumerate(GG) if k>>i&1) for k in prevK];L=[a['coefficient_mask'] for a in r['pure_square_rows']];x=d['radical_input'];W=d['radical_basis'];assert x in Y and x not in E and len(rb(W))==len(W)>=3
   for z in d['radical_entry_certificates']:
    j,w=z['matrix_row'],z['radical_vector'];assert w in W;target=sum(C.dot(matrix(T,x)[j],w)<<i for i,T in enumerate(preTs));assert target==z['coefficient_mask']==xor(L[i] for i in z['linear_row_indices']);entries+=1
   assert len(d['radical_entry_certificates'])==8*len(W)
   assert all(not C.dot(row,w) for T in Ts for row in matrix(T,x) for w in W)
  else:
   assert d['obstruction_kind']=='binary_tensor_image_leaf';TB=d['final_tensor_image_basis'];assert len(rb(TB))==len(TB)<=3
   assert len(d['tensor_image_coordinates'])==len(Ts)
   for T,z in zip(Ts,d['tensor_image_coordinates']):assert T==xor(t for i,t in enumerate(TB) if z>>i&1)
   ls=d['binary_leaf'];assert [a['image_coordinates'] for a in ls]==list(range(1<<len(TB)))
   for a in ls:
    T=xor(t for i,t in enumerate(TB) if a['image_coordinates']>>i&1);x=a['input'];W=a['radical_basis'];assert 0<x<256 and len(rb(W))==len(W)>=5 and all(not C.dot(row,w) for row in matrix(T,x) for w in W);leafs+=1
 print(json.dumps({'status':'HOMOGENEOUS_MINOR_OBSTRUCTIONS_VERIFIED','cases':len(D['cases']),'direct_field_independent_cases':9,'binary_image_cases':3,'raw_minor_polynomials':total_minors,'pure_square_xor_certificates':total_squares,'direct_radical_entry_certificates':entries,'binary_leaf_candidates':leafs,'seconds':time.monotonic()-st,'source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'global_interval':[18,19],'global_rank19_claim':False,'no_solver':True},indent=2))
if __name__=='__main__':main()
