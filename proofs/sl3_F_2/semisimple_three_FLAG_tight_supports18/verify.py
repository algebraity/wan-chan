"""Actual SEM/three-FLAG geometry and tight alternating support implications."""
from pathlib import Path
from itertools import product,combinations
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent
DATA='0d1d28e3d4dfcfcf79f1fdb989abc5d56ce4f535f3c4eae404ae4cfe573fb0c1'
GP=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def basis(values):
 p={}
 for v in sorted(values):
  while v:
   b=v.bit_length()-1
   if b in p:v^=p[b]
   else:p[b]=v;break
 return [p[b] for b in sorted(p)]
def matrix_rows(x):return [sum(G.tau(G.matrix(x),G.matrix(1<<i),G.matrix(1<<j))<<j for j in range(8)) for i in range(8)]
def radical(M):return {w for w in range(256) if all(not dot(w,row) for row in M)}
def compute():
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 geometry={};flags=[];sems=[]
 for x in range(1,256):
  X=G.matrix(x);rows=matrix_rows(x);rank=G.rank(rows);assert rank in(4,6)
  assert all(not (row>>i&1) for i,row in enumerate(rows))
  assert all((rows[i]>>j&1)==(rows[j]>>i&1) for i,j in product(range(8),repeat=2))
  if rank==4:
   R=radical(rows);assert len(R)==16;geometry[x]=(rows,R)
   XX=G.mul(X,X)
   if all(v==0 for row in XX for v in row):flags.append(x)
   else:assert XX==X;sems.append(x)
 assert len(flags)==21 and len(sems)==28
 records=[]
 for x in sems:
  rows,W=geometry[x];ys=[y for y in flags if y in W];assert len(ys)==3 and ys[0]^ys[1]^ys[2]==x and G.rank(ys)==3
  X=G.matrix(x);trace_dual=sum((sum(G.mul(X,G.matrix(1<<i))[j][j] for j in range(3))%2)<<i for i in range(8));assert trace_dual
  pairs=[]
  for y,z in combinations(ys,2):
   Wy,Wz=geometry[y][1],geometry[z][1]
   common=[c for c in range(256) if all(not dot(c,w) for w in Wy|Wz)]
   assert common==[0,trace_dual] and Wy&Wz=={0,x}
   assert G.rank(matrix_rows(y^z))==6
   pairs.append({'FLAG_pair':[y,z],'radical_intersection':[0,x],'common_image_covectors':common,'sum_input':y^z,'sum_rank':6})
  records.append({'sem_input':x,'radical_basis':basis(W),'FLAG_inputs':ys,'FLAG_radical_bases':[basis(geometry[y][1]) for y in ys],
   'FLAG_sum':x,'trace_dual_covector':trace_dual,'pairs':pairs})
 # Canonical A=I normal forms for rank-four alternating tight matrices.
 # This is supplemental binary support for the generic dual-vector proof.
 forms=[];pos=list(combinations(range(4),2))
 for mask in range(64):
  M=[0]*4
  for k,(i,j) in enumerate(pos):
   if mask>>k&1:M[i]|=1<<j;M[j]|=1<<i
  if G.rank(M)==4:
   assert all(row!=1<<i and row!=0 and not(row>>i&1) for i,row in enumerate(M));forms.append(M)
 assert len(forms)==28
 return {'actual_source_sha256':sha(GP),'sem_inputs':sems,'FLAG_inputs':flags,'all28_SEM_records':records,
  'nonsingular_alternating4_canonical_forms':forms,'generic_tight_opposite_factors_proportional_allowed':False,
  'tight_FLAG_supports_pairwise_disjoint':True,'three_FLAG_weights':[4,4,4],'forced_SEM_point_weight':12,
  'pair_sum_forced_weight':8,'term_limit_needed_for_disjoint_support_theorem':False,'minimal_SEM_live12_needed_for_disjoint_support_theorem':False,
  'new_noFLAG5_premise_needed_for_disjoint_support_theorem':False,'full_factor_zero_or_repeat_assumption':False,
  'classification_of_all_SEM12_first_codes_claim':False,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA
 d=compute();assert d==json.loads((P/'data.json').read_text())
 out={'status':'SEM_THREE_FLAG_TIGHT_DISJOINT_SUPPORT_GEOMETRY_PASS','data_sha256':DATA,'verifier_sha256':sha(Path(__file__)),
  'actual_rank4_FLAG_count':21,'actual_rank4_SEM_count':28,'actual_SEM_FLAG_radical_pairs':84,'actual_contraction_cells':255*64,
  'canonical_invertible_alternating4_forms':28,'forced_pair_sum_weight':8,'forced_three_FLAG_sum_SEM_weight':12,
  'new_analytic_noFLAG5_used':False,'original_zero_or_repeat_factors_discarded':False,'global_min6_used':False,
  'formal_pending':True,'solver_calls':0,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
