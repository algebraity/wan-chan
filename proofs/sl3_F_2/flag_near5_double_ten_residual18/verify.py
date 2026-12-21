"""Full-extension supports and complete 64-residual obstruction; no solver."""
from pathlib import Path
from itertools import product,combinations,permutations
from functools import reduce
import ast,re,hashlib,importlib.util,json,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA_SHA='baf71943c0eba81b3018d3b7eeb87e8e1993a0ff7902fe22e03b155c6cf4ff31'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
C=[4,16];X=[128,8];Y=[32,192];Z=[160,200];K=[192,8,32,64]
FULL_DUAL_BASIS=[1,2]+C+X+Y
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def app(H,x):return xor(v for i,v in enumerate(H) if x>>i&1)
def outer(a,b,n):return sum((a>>i&1)*(b>>j&1)<<(n*i+j) for i,j in product(range(n),repeat=2))
def wedge(a,b,n):return outer(a,b,n)^outer(b,a,n)
def tensor(a,b,c):return sum((a>>i&1)*(b>>j&1)*(c>>k&1)<<(16*i+4*j+k) for i,j,k in product(range(4),repeat=3))
def cell(T,i,j,k):return T>>(16*i+4*j+k)&1
def flatten(T,mode):
 others=[m for m in range(3) if m!=mode];out=[]
 for a in range(4):
  row=0
  for b,c in product(range(4),repeat=2):
   idx=[0]*3;idx[mode]=a;idx[others[0]]=b;idx[others[1]]=c
   row|=cell(T,*idx)<<(4*b+c)
  out.append(row)
 return out
def det(rows,cols):
 n=len(rows);assert n==len(cols)
 return xor(reduce(int.__mul__,((row>>cols[j]&1) for row,j in zip(rows,p)),1) for p in permutations(range(n)))
def minor(rows,rr,cc):return det([rows[i] for i in rr],cc)
def slice_rows(m):return [(m>>(4*i))&15 for i in range(4)]
def actual_matrix(p):
 b=[G.matrix(1<<i) for i in range(8)];mx=G.matrix(p)
 return [sum(G.tau(mx,a,c)<<j for j,c in enumerate(b)) for a in b]
def actual_tensor(K):
 m=[G.matrix(v) for v in K]
 return sum(G.tau(m[i],m[j],m[k])<<(16*i+4*j+k) for i,j,k in product(range(4),repeat=3))
def canonical_projections():
 inv={app(FULL_DUAL_BASIS,q):q for q in range(256)};assert len(inv)==256
 targets=[[0,0]+C+X+[0,0],[0,0]+C+[0,0]+Y,[0,0]+C+Z+[0,0]]
 return [[app(target,inv[1<<i]) for i in range(8)] for target in targets]
def q_bases():
 return ([tensor(1,q,2)^tensor(2,q,1) for q in (1,2)]+
         [tensor(4,8,q)^tensor(8,4,q) for q in (4,8)]+
         [tensor(q,5,10)^tensor(q,10,5) for q in (5,10)])
def restricted(v,K):return sum(G.dot(v,k)<<i for i,k in enumerate(K))

def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA
 d=json.loads((HERE/'data.json').read_text())
 for name,pins in d['dependencies'].items():
  for key,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[key]==sha(HERE.parent/name/file)
 assert d['actual_geometry_source_sha256']==sha(GP)
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';assert d['actual_aut_data_sha256']==sha(ap)
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1));assert len(aut)==336
 assert d['canonical_pair']==[1,2] and d['canonical_K4_inputs']==K
 assert d['common_image_covectors']==C and d['frame_image_branch_covectors']==[X,Y,Z]
 assert [restricted(q,K) for q in X+Y]==[1,2,4,8]
 assert all(not G.dot(c,k) for c,k in product(C,K)) and G.rank(K)==4
 projections=canonical_projections();assert projections==d['canonical_projection_basis_images']
 assert len(G.span(FULL_DUAL_BASIS))==256
 matrices={p:actual_matrix(p) for p in (1,2,3)}
 for p,branch,pi in zip((1,2,3),(X,Y,Z),projections):
  M=matrices[p];assert G.rank(M)==4 and G.span(M)==G.span(C+branch)
  packed=sum(row<<(8*i) for i,row in enumerate(M))
  assert packed==wedge(C[0],branch[0],8)^wedge(C[1],branch[1],8)
  assert all(app(pi,row)==row for row in M)
  assert G.span(pi)==G.span(M) and all(app(pi,app(pi,v))==app(pi,v) for v in range(256))
  assert all(not G.dot(c,k) for c,k in product(C,K))
  assert all(G.tau(G.matrix(p),G.matrix(a),G.matrix(b))==0 for a,b in product(K,repeat=2))
 H=actual_tensor(K);Qs=q_bases();assert d['actual_restricted_tensor64']==H and d['residual_Q_basis64']==Qs
 assert G.rank(Qs)==6
 definitions=d['frame_Q_definitions']
 assert [r['nonframe_modes'] for r in definitions]==[[0,2],[0,1],[1,2]]
 assert [r['frame_mode'] for r in definitions]==[1,2,0]
 for j,r in enumerate(definitions):
  assert r['frame_point']==j+1 and r['restricted_plane_basis']==([1,2],[4,8],[5,10])[j]
  slots=r['nonframe_modes'];plane=r['restricted_plane_basis'];got=set()
  # Complete2×2×2 coefficient space, symmetric and diagonal-zero in nonframe slots.
  for bits in range(256):
   small=lambda idx:bits>>(4*idx[0]+2*idx[1]+idx[2])&1
   good=True
   for idx in product(range(2),repeat=3):
    swapped=list(idx);swapped[slots[0]],swapped[slots[1]]=swapped[slots[1]],swapped[slots[0]]
    if small(idx)!=small(swapped) or (idx[slots[0]]==idx[slots[1]] and small(idx)):good=False;break
   if not good:continue
   T=0
   for idx in product(range(2),repeat=3):
    if small(idx):T^=tensor(*(plane[i] for i in idx))
   got.add(T)
  assert got==G.span(Qs[2*j:2*j+2]) and len(got)==4
  coeffs=r['coefficient_input_indices'];assert len(coeffs)==2
  assert [[cell(q,*idx) for idx in coeffs] for q in Qs[2*j:2*j+2]]==[[1,0],[0,1]]
 # All ordered actual pairs: explicit K vectors, all full tensor transport cells,
 #and complete projection maps are independently checked.
 flags=json.loads((HERE.parent/'flag_near5_live_profile18/data.json').read_text())['flag_records']
 fs=[r['x'] for r in flags];expected={(x,y) for x,y in permutations(fs,2) if G.mul(G.matrix(x),G.matrix(y))==G.mul(G.matrix(y),G.matrix(x))}
 records=d['all_ordered_actual_pair_transports'];keys=[(r['x'],r['y']) for r in records]
 assert len(keys)==len(set(keys))==len(expected)==84 and set(keys)==expected
 b=[G.matrix(1<<i) for i in range(8)];tau=[[[G.tau(a,c,e) for e in b] for c in b] for a in b]
 tensor_checks=projection_checks=0
 cache={p:actual_matrix(p) for p in fs}
 for r in records:
  h=aut[r['automorphism_index']];assert h==r['basis_images'] and app(h,1)==r['x'] and app(h,2)==r['y']
  assert G.rank(h)==8 and app(h,3)==r['z']==r['x']^r['y']
  mh=[G.matrix(v) for v in h]
  for i,j,k in product(range(8),repeat=3):assert G.tau(mh[i],mh[j],mh[k])==tau[i][j][k];tensor_checks+=1
  inputs=[app(h,k) for k in K];assert inputs==r['K4_inputs'] and G.rank(inputs)==4
  assert actual_tensor(inputs)==H
  pull=lambda v:sum(G.dot(v,a)<<i for i,a in enumerate(h))
  push={pull(v):v for v in range(256)};assert len(push)==256
  ct=[push[v] for v in C];branches=[[push[v] for v in branch] for branch in (X,Y,Z)]
  assert ct==r['common_image_covectors'] and branches==r['frame_image_branch_covectors']
  assert all(not G.dot(c,k) for c,k in product(ct,inputs))
  for p,branch,pi,plane in zip((r['x'],r['y'],r['z']),branches,r['projection_basis_images'],([1,2],[4,8],[5,10])):
   M=cache[p];assert G.rank(M)==4
   assert sum(row<<(8*i) for i,row in enumerate(M))==wedge(ct[0],branch[0],8)^wedge(ct[1],branch[1],8)
   assert G.span(pi)==G.span(M)
   for v in range(256):assert app(pi,v)==push[app(projections[(r['x'],r['y'],r['z']).index(p)],pull(v))];projection_checks+=1
   assert all(app(pi,row)==row for row in M)
   assert {restricted(v,inputs) for v in G.span(M)}==G.span(plane)
 # Exact64 masks and explicit positive lower-rank certificates.
 cases=d['residual_cases'];assert [r['mask'] for r in cases]==list(range(64))
 flatten_minors=zero_nonrankone=0
 for r in cases:
  mask=r['mask'];T=H^xor(q for i,q in enumerate(Qs) if mask>>i&1)
  assert T==r['tensor64']
  if mask:
   assert r['kind']=='FLATTENING_RANK4_MINOR'
   mode,cols=r['mode'],r['columns'];assert mode in (0,1,2) and len(cols)==len(set(cols))==4 and all(0<=c<16 for c in cols)
   assert det(flatten(T,mode),cols)==1;flatten_minors+=1
  else:
   assert r['kind']=='THREE_DIMENSIONAL_SLICE_SPACE_NO_RANK1'
   rows=flatten(T,0);basis=[rows[i] for i in r['basis_row_indices']]
   assert len(basis)==3 and len(set(r['basis_row_indices']))==3
   assert det(basis,r['independent_columns'])==1 and G.span(rows)==G.span(basis)
   hints=r['nonzero_slice_rank2_minors'];assert [z['basis_mask'] for z in hints]==list(range(1,8))
   for hint in hints:
    M=app(basis,hint['basis_mask']);rr=slice_rows(M)
    assert minor(rr,hint['rows'],hint['columns'])==1
    assert all(minor(rr,a,c)==0 for a,c in product(combinations(range(4),3),repeat=2));zero_nonrankone+=1
 assert flatten_minors==63 and zero_nonrankone==7
 report={'status':'DOUBLE_TEN_FULL_EXTENSION_RESIDUAL_OBSTRUCTION_PASS',
         'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
         'ordered_actual_pair_transports':84,'actual_tensor_transport_cells':tensor_checks,
         'projection_full_covector_checks':projection_checks,'frame_alternating_spaces':3,
         'binary_residual_cases':64,'rank4_flattening_minors':flatten_minors,
         'zero_case_non_rankone_slice_certificates':zero_nonrankone,
         'full_factor_extensions_retained':True,'universal_middle10_exclusion':False,
         'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,'seconds':time.monotonic()-start}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
