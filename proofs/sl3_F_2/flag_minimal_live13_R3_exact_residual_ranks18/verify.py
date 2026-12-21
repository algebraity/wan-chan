"""Exact five-block product ranks and a positive paired-slice control; no solver."""
from pathlib import Path
from itertools import product
from functools import reduce
import hashlib,importlib.util,json,time
P=Path(__file__).resolve().parent
DATA='7891b3e947bb793d4571cfb562f2dbb410ffa120896c46c4cbcc08dffdf8eb76'
GP=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def app(B,x):
 y=0
 for i,b in enumerate(B):
  if x>>i&1:y^=b
 return y
def basis(vs):
 out=[];span={0}
 for v in vs:
  if v not in span:out.append(v);span|={a^v for a in tuple(span)}
 return out
def outer_sum(pairs,n=7):return [reduce(int.__xor__,(b for a,b in pairs if a>>i&1),0) for i in range(n)]
def transpose(M,n=7):return [sum(((M[i]>>j)&1)<<i for i in range(n)) for j in range(n)]
def image(M,x):return sum(dot(row,x)<<i for i,row in enumerate(M))
def embed(a):return (a<<1)|((a>>3)&1)
def five_block(three):
 pairs=[(embed(a),embed(b)) for a,b in three]+[(1,1),(1,1)]
 # U=I+w w^T, w=23 has even weight, so U U^T=I.
 w=23;aa=app([a for a,b in pairs],w);cc=app([b for a,b in pairs],w)
 return [[a^(aa if w>>i&1 else 0),b^(cc if w>>i&1 else 0)] for i,(a,b) in enumerate(pairs)]
def compute():
 deps={
  'flag_minimal_live13_R3_independence18/data.json':'5a48da42ec436ac14bb770efc9952525c15226211f5f55774f08ff150deb5eca',
  'flag_minimal_live13_R3_independence18/verify.py':'946bf43e10432c8589f3ce03b16329991c057ea984a062972c841a1637ab592a',
  'rank4_segre_geometry_F2/verify.py':'452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'}
 for name,pin in deps.items():assert sha(P.parent/name)==pin
 Q=[2,4,8,16,32,64,128];Q6=Q[1:];y=17
 M={p:[sum(G.tau(G.matrix(p),G.matrix(a),G.matrix(b))<<j for j,b in enumerate(Q)) for a in Q] for p in (1,34,35)}
 assert [G.rank(M[p]) for p in (1,34,35)]==[4,6,6]
 assert [a^b for a,b in zip(M[34],M[35])]==M[1]
 base=[[[8,1],[16,6],[1,40]],[[32,4],[6,16],[5,32]],[[32,17],[4,50],[34,20]]]
 R=[[embed(a),embed(b)] for a,b in base[0]];S=five_block(base[1]);T=five_block(base[2])
 N=outer_sum(R);PS=outer_sum(S);PT=outer_sum(T)
 assert N==[2,81,0,0,2,12,0]
 assert [a^b for a,b in zip(N,PS)]==M[34] and [a^b for a,b in zip(N,PT)]==M[35]
 assert [G.rank(rows) for rows in (N,PS,PT)]==[3,3,3]
 assert image(N,y)==image(transpose(N),y)==0
 assert [G.rank([a for a,b in block]) for block in (R,S,T)]==[3,4,4]
 assert [G.rank([b for a,b in block]) for block in (R,S,T)]==[3,4,4]
 assert [G.rank([a for a,b in block+R]) for block in (S,T)]==[7,7]
 assert [G.rank([b for a,b in block+R]) for block in (S,T)]==[7,7]
 assert [sum(dot(a,y)<<i for i,(a,b) in enumerate(block)) for block in (S,T)]==[15,15]
 assert [sum(dot(b,y)<<i for i,(a,b) in enumerate(block)) for block in (S,T)]==[15,15]
 assert all(dot(a,y)==dot(b,y)==0 for a,b in R)
 projection=[1,2,2,8,0,8]
 assert G.rank(projection)==3 and all(app(projection,p)==p for p in projection)
 MY6=[sum(G.tau(G.matrix(34),G.matrix(a),G.matrix(b))<<j for j,b in enumerate(Q6)) for a in Q6]
 N6=outer_sum(base[0],6)
 assert [sum(dot(row,col)<<j for j,col in enumerate(projection)) for row in MY6]==N6
 # A five-column rank-four map with kernel <c> drops by one on a^perp
 # precisely when a dot c=0. Rebuild all such binary pairs independently.
 pairs=[]
 for a,c in product(range(1,32),repeat=2):
  kerC=basis([v for v in range(32) if dot(a,v)==0]);A=basis([v for v in range(32) if dot(c,v)==0])
  assert len(A)==len(kerC)==4
  rank=G.rank([sum(dot(row,v)<<i for i,row in enumerate(A)) for v in kerC])
  assert rank==3+dot(a,c)
  if dot(a,c)==0:pairs.append([a,c])
 assert len(pairs)==465
 for a,b in product(range(2),repeat=2):
  A=[1,2,4,8,16] if a else [0,1,2,4,8]
  C=[1,2,4,8,16] if b else [1,0,2,4,8]
  assert G.rank(A)==4+a and G.rank(C)==4+b
  assert G.rank(outer_sum(list(zip(A,C)),5))==3+a+b
 return {'dependency_sha256':deps,'canonical_x_y_z':[1,34,35],'opposite_input_quotient_basis':Q,'regular_input_quotient_coordinate':y,
  'actual_rows':{str(p):M[p] for p in (1,34,35)},'rank_formula':[
   {'Ny_nonzero':bool(a),'NTy_nonzero':bool(b),'rank_A_five':4+a,'rank_C_five':4+b,'both_residual_ranks':3+a+b} for a,b in product(range(2),repeat=2)],
  'both_rank4_orthogonal_nonzero_kernel_pairs':pairs,
  'positive_control':{'N_rows':N,'S_product_rows':PS,'T_product_rows':PT,'rank3_factorizations_6D':base,'Q6_inputs':Q6,
   'projection_columns_6D':projection,'R_three_pairs_7D':R,'S_five_pairs_7D':S,'T_five_pairs_7D':T,
   'regular_full_active_ranks_A_C':[7,7],'regular_inside_A_C_weights':[8,8],
   'scope':'Three actual plane contractions, block ranks and regular-point inside counts only; no full C13 or eighteen-term algorithm.'},
  'N_required_alternating':False,'full_N_coordinates_fixed_by_theorem':False,'branch_exclusion_claim':False}
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA
 d=compute();assert d==json.loads((P/'data.json').read_text())
 out={'status':'EXACT_R3_REGULAR_RESIDUAL_RANK_FORMULA_AND_POSITIVE_CONTROL_PASS','data_sha256':DATA,'verifier_sha256':sha(Path(__file__)),
  'actual_contraction_cells':147,'five_slot_kernel_pairs_checked':961,'orthogonal_nonzero_kernel_pairs':465,
  'formula_cases':4,'positive_control_N_and_residual_ranks':[3,3,3],'positive_control_regular_inside_weights':[8,8],
  'positive_control_full_active_factor_ranks':[7,7],'all_full_N_coordinates_free_in_theorem':True,
  'positive_control_full_tensor_claim':False,'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,'seconds':time.monotonic()-st}
 (P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
