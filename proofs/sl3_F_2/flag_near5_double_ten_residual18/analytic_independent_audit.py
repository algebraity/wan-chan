"""Independent packed-matrix/full-transport replay; imports no primary verifier."""
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import hashlib,json,re,ast,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='baf71943c0eba81b3018d3b7eeb87e8e1993a0ff7902fe22e03b155c6cf4ff31'
SOURCE='a644d3882e4b8737d97bbf44bd42f0629054c5e3b9eb782c9d5d5ac1d6401a0f'
MAT=[2,4,8,32,64,128,17,272]
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def app(bs,x):return xor(b for i,b in enumerate(bs) if x>>i&1)
def span(bs):
 s={0}
 for x in bs:s|={y^x for y in tuple(s)}
 return s
def rank(bs):return len(span(bs)).bit_length()-1
def dot(a,b):return (a&b).bit_count()&1
def mm(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tr(a):return (a^(a>>4)^(a>>8))&1
def tau(x,y,z):
 a,b,c=(app(MAT,p) for p in (x,y,z));return tr(mm(a,mm(b,c)^mm(c,b)))
def tensor4(a,b,c):return sum((a>>i&1)*(b>>j&1)*(c>>k&1)<<(16*i+4*j+k) for i,j,k in product(range(4),repeat=3))
def actual4(bs):return sum(tau(a,b,c)<<(16*i+4*j+k) for i,a in enumerate(bs) for j,b in enumerate(bs) for k,c in enumerate(bs))
def outer(a,b,n):return sum((a>>i&1)*(b>>j&1)<<(n*i+j) for i,j in product(range(n),repeat=2))
def wedge(a,b,n):return outer(a,b,n)^outer(b,a,n)
def flat(T,axis):
 other=[a for a in range(3) if a!=axis];out=[]
 for a in range(4):
  row=0
  for b,c in product(range(4),repeat=2):
   idx=[0]*3;idx[axis]=a;idx[other[0]]=b;idx[other[1]]=c
   row|=(T>>(16*idx[0]+4*idx[1]+idx[2])&1)<<(4*b+c)
  out.append(row)
 return out
def determinant(rs,cs):
 out=0
 for p in permutations(range(len(rs))):
  bit=1
  for i,j in enumerate(p):bit&=rs[i]>>cs[j]&1
  out^=bit
 return out
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text())
 for name,pins in d['dependencies'].items():
  for key,f in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert sha(HERE.parent/name/f)==pins[key]
 K=[192,8,32,64];C=[4,16];X=[128,8];Y=[32,192];Z=[160,200]
 assert rank(K)==4 and [sum(dot(a,k)<<i for i,k in enumerate(K)) for a in X+Y]==[1,2,4,8]
 H=actual4(K);Q=[tensor4(1,q,2)^tensor4(2,q,1) for q in (1,2)]+[tensor4(4,8,q)^tensor4(8,4,q) for q in (4,8)]+[tensor4(q,5,10)^tensor4(q,10,5) for q in (5,10)]
 assert H==d['actual_restricted_tensor64']==162165399247651392 and Q==d['residual_Q_basis64']
 # Rebuild all projections using a distinct complete-coordinate inversion.
 F=[1,2]+C+X+Y;inverse={app(F,x):x for x in range(256)};assert len(inverse)==256
 targets=[[0,0]+C+X+[0,0],[0,0]+C+[0,0]+Y,[0,0]+C+Z+[0,0]]
 pis=[[app(t,inverse[1<<i]) for i in range(8)] for t in targets]
 assert pis==d['canonical_projection_basis_images']
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';assert sha(ap)==d['actual_aut_data_sha256']
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1))
 flags=[x for x in range(1,256) if mm(app(MAT,x),app(MAT,x))==0]
 assert len(flags)==21
 expected={(x,y) for x,y in permutations(flags,2) if mm(app(MAT,x),app(MAT,y))==mm(app(MAT,y),app(MAT,x))}
 records=d['all_ordered_actual_pair_transports'];assert len(records)==84 and {(r['x'],r['y']) for r in records}==expected
 transports=projections=factorizations=0
 base=[1<<i for i in range(8)]
 for r in records:
  h=r['basis_images'];assert h==aut[r['automorphism_index']] and rank(h)==8
  assert (app(h,1),app(h,2),app(h,3))==(r['x'],r['y'],r['z'])
  for i,j,k in product(range(8),repeat=3):assert tau(h[i],h[j],h[k])==tau(base[i],base[j],base[k]);transports+=1
  kk=[app(h,v) for v in K];assert kk==r['K4_inputs'] and actual4(kk)==H
  pull=lambda v:sum(dot(v,t)<<i for i,t in enumerate(h))
  push={pull(v):v for v in range(256)};assert len(push)==256
  cc=[push[v] for v in C];bb=[[push[v] for v in b] for b in (X,Y,Z)]
  assert cc==r['common_image_covectors'] and bb==r['frame_image_branch_covectors']
  for j,(p,branch,pi) in enumerate(zip((r['x'],r['y'],r['z']),bb,r['projection_basis_images'])):
   rows=[sum(tau(p,a,b)<<i for i,b in enumerate(base)) for a in base]
   assert rank(rows)==4 and sum(row<<(8*i) for i,row in enumerate(rows))==wedge(cc[0],branch[0],8)^wedge(cc[1],branch[1],8);factorizations+=64
   assert span(rows)==span(pi)
   for v in range(256):assert app(pi,v)==push[app(pis[j],pull(v))];projections+=1
   assert all(app(pi,row)==row for row in rows)
   assert all(not tau(p,a,b) for a,b in product(kk,repeat=2))
 # The three permitted coefficient spaces are checked independently on all256 tensors.
 for mode,plane in zip((1,2,0),((1,2),(4,8),(5,10))):
  other=[a for a in range(3) if a!=mode];got=set()
  for bits in range(256):
   cell=lambda idx:bits>>(4*idx[0]+2*idx[1]+idx[2])&1
   if any(cell(idx)!=cell(tuple(idx[other[1]] if j==other[0] else idx[other[0]] if j==other[1] else idx[j] for j in range(3))) or (idx[other[0]]==idx[other[1]] and cell(idx)) for idx in product(range(2),repeat=3)):continue
   got.add(xor(tensor4(*(plane[i] for i in idx)) for idx in product(range(2),repeat=3) if cell(idx)))
  qidx={1:0,2:2,0:4}[mode];assert got==span(Q[qidx:qidx+2]) and len(got)==4
 hist=Counter();assert [r['mask'] for r in d['residual_cases']]==list(range(64))
 for r in d['residual_cases']:
  m=r['mask'];T=H^app(Q,m);assert T==r['tensor64'];rr=[flat(T,j) for j in range(3)];hist[tuple(map(rank,rr))]+=1
  if m:
   axis=r['mode'];cols=r['columns'];assert axis in (0,1,2) and len(cols)==len(set(cols))==4 and all(0<=v<16 for v in cols)
   assert determinant(rr[axis],cols)==1
  else:
   idx=r['basis_row_indices'];bs=[rr[0][i] for i in idx];assert len(idx)==len(set(idx))==3 and determinant(bs,r['independent_columns'])==1
   assert span(bs)==span(rr[0]) and rank(rr[0])==3
   hints=r['nonzero_slice_rank2_minors'];assert [h['basis_mask'] for h in hints]==list(range(1,8))
   for h in hints:
    packed=app(bs,h['basis_mask']);rows=[packed>>(4*i)&15 for i in range(4)];assert rank(rows)==2
    assert determinant([rows[i] for i in h['rows']],h['columns'])==1
    assert all(determinant([rows[i] for i in ri],ci)==0 for ri,ci in product(combinations(range(4),3),repeat=2))
 report={'status':'ANALYTIC_INDEPENDENT_DOUBLE_TEN_FULL_EXTENSION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_transport_cells':transports,'full_covector_projection_identities':projections,'actual_contraction_factorization_entries':factorizations,'ordered_pairs':84,'binary_residuals':64,'rank4_positive_flattening_minors':63,'zero_case_rank2_nonzero_slices':7,'flattening_rank_histogram':{','.join(map(str,k)):v for k,v in hist.items()},'full_affine_preimage_argument_reviewed':True,'universal_middle10_excluded':False,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
