"""Independent actual packed tensor and homogeneous-degree bit-polynomial audit."""
from pathlib import Path
from itertools import product,combinations,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DATA='dc2b84394b2d4e56773507590fb52806ec11713edb9b4fcfcbdef61a9ff29cf6'
SOURCE='b422074bcf68f5ca16f23d2c51243b9433c66719daf017119fc1e08b67771285'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def poly_mul(a,b):
 da,aa=a;db,bb=b;z=0
 for i,j in product(range(da+1),range(db+1)):
  if aa>>i&1 and bb>>j&1:z^=1<<(i+j)
 return da+db,z
def linear(q):return 1,((q&1)<<1)|((q>>1)&1)
def volume(a,b,c):
 return sum(((a>>p[0])&1)*((b>>p[1])&1)*((c>>p[2])&1)for p in permutations(range(3)))%2

def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('own8_packed_independent',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(H.parents[2]/rel)==pin
 plans=d['all7_abstract_volume_plane_restrictions'];expected={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,8),2)}
 assert len(plans)==7 and{tuple(r['quotient_plane_points'])for r in plans}==expected
 bypoints={};uppercontrols=0
 for r in plans:
  bs=r['plane_basis'];pts=tuple(sorted(A.span(bs)-{0}));assert pts==tuple(r['quotient_plane_points'])and A.rank(bs)==2
  sl=[[[volume(u,1<<i,1<<j)for j in range(3)]for i in range(3)]for u in bs];assert sl==r['two_matrix_slices']
  flatb=[sum(sl[a][b][c]<<(3*a+c)for a,c in product(range(2),range(3)))for b in range(3)]
  flatc=[sum(sl[a][b][c]<<(3*a+b)for a,b in product(range(2),range(3)))for c in range(3)]
  assert A.rank(flatb)==A.rank(flatc)==3 and[flatb,flatc]==r['other_flattening_rows']
  determinant=0
  for pi in permutations(range(3)):
   pol=(0,1)
   for i,j in enumerate(pi):pol=poly_mul(pol,(1,(sl[0][i][j]<<1)|sl[1][i][j]))
   determinant^=pol[1]
  assert determinant==0 and r['ordinary_formal_determinant_monomials']==[]
  full=r['full_quotient_basis'];dual=r['dual_basis'];assert A.rank(full)==3 and full[:2]==bs
  assert all(A.dot(q,v)==(i==j)for i,q in enumerate(dual)for j,v in enumerate(full))
  terms=r['explicit_four_product_upper'];assert len(terms)==4
  for a,b,c in product(range(4),range(8),range(8)):
   target=volume(A.lin(bs,a),b,c);got=sum(A.dot(f,a)*A.dot(g,b)*A.dot(h,c)for f,g,h in terms)%2
   assert target==got;uppercontrols+=1
  bypoints[pts]=sl
 formrecs=d['all27_nonzero_ordinary_formal_products'];assert len(formrecs)==27 and{tuple(r['linear_form_masks'])for r in formrecs}==set(product(range(1,4),repeat=3))
 for r in formrecs:
  pol=(0,1)
  for q in r['linear_form_masks']:pol=poly_mul(pol,linear(q))
  assert pol[1]
  exps=sorted((i,3-i)for i in range(4)if pol[1]>>i&1);assert exps==list(map(tuple,r['unreduced_product_monomials']))
 # Exact actual SEM set and all four-space coefficients, with pair image cache.
 sem={u for u in range(1,256)if A.rank(A.rows(u))==4 and A.mm(A.M[u],A.M[u])==A.M[u]}
 records=d['all28_actual_SEM_quotient_cubes'];assert len(records)==28 and{r['SEM_input']for r in records}==sem
 cubecells=0;planecells=0
 for r in records:
  x=r['SEM_input'];bs=r['W_basis'];Q=r['quotient_basis'];W={u for u in range(256)if not A.image(x,u)}
  assert len(bs)==4 and bs[0]==x and bs[1:]==Q and A.rank(bs)==4 and A.span(bs)==W
  for a,b in product(range(16),repeat=2):
   image=A.image(A.lin(bs,a),A.lin(bs,b))
   for c in range(16):assert A.dot(image,A.lin(bs,c))==volume(a>>1,b>>1,c>>1);cubecells+=1
  prs=r['all7_physical_first_kernel_planes'];assert len(prs)==7 and{tuple(z['quotient_plane_points'])for z in prs}==expected
  for z in prs:
   ps=z['physical_plane_basis'];qq=tuple(z['quotient_plane_points']);assert set(A.span([x]+ps))==set(A.span(z['physical_first_kernel_basis']))
   local=[next(t for t in range(8)if A.lin(Q,t)==u)for u in ps];assert tuple(sorted(A.span(local)-{0}))==qq
   sl=bypoints[qq]
   for a,b,c in product(range(2),range(3),range(3)):assert A.tau(ps[a],Q[b],Q[c])==sl[a][b][c];planecells+=1
 assert cubecells==114688 and planecells==3528
 ranks=d['complete_active_rank_pair_cover'];assert len(ranks)==16 and{(r['active_A_radical_rank'],r['active_C_radical_rank'])for r in ranks}==set(product(range(4),repeat=2))
 for r in ranks:
  p,q=r['active_A_radical_rank'],r['active_C_radical_rank'];assert r['retained']==(p>=2 and q>=2 and p+q<=4)
 assert[(r['active_A_radical_rank'],r['active_C_radical_rank'])for r in ranks if r['retained']]==[(2,2)]
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_P4H3_OWN8_ACTIVE_RANKS_TWO_TWO_PASS','subject_source_sha256':SOURCE,'subject_data_sha256':DATA,
  'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,
  'actual_SEM_centers':28,'actual_W_cube_coefficients':cubecells,'actual_plane_coefficients':planecells,
  'ordinary_formal_nonzero_products':27,'abstract_four_product_controls':uppercontrols,
  'active_rank_pairs':16,'forced_radical_ranks':[2,2],
  'no_subject_or_subject_actual_helper_import':True,'primary_bytes_preserved':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
