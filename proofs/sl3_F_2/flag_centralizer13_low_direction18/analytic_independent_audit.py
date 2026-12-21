"""Agent2 independent parity/Fourier proof review and actual-matrix control audit."""
from pathlib import Path
import hashlib,importlib.util,json,itertools,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('A',HERE.parent/'cross_mode_rank4_18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 v=0
 for x in xs:v^=x
 return v
def app(B,x):return xor(b for i,b in enumerate(B) if x>>i&1)
def main():
 st=time.monotonic();paths=[HERE/'data.json',HERE/'verify.py'];before=[sha(p) for p in paths];D=json.loads(paths[0].read_text());W=D['W_basis'];r4=[];reg=[]
 for y in range(1,16):
  x=app(W,y);M=[sum((sum(A.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)];rank=A.rank(M);assert rank in (4,6);(r4 if rank==4 else reg).append(y)
 assert r4==D['rank4_W_inputs'] and reg==D['regular_W_inputs'];candidates=0
 for p in range(16):
  ws=[0]+[(7 if y in r4 else 6)+((A.dot(p,y)-(7 if y in r4 else 6))%2) for y in range(1,16)];S=sum(ws);assert S>=104
  if S==104:
   candidates+=1;qs=[q for q in range(1,16) if (-sum((-1 if A.dot(q,y) else 1)*ws[y] for y in range(16)))%8]
   assert qs and -sum((-1 if A.dot(qs[0],y) else 1)*ws[y] for y in range(16))==4
 assert candidates==6
 for a,q in itertools.product(range(1,16),repeat=2):assert -sum((-1 if A.dot(q,y) else 1)*A.dot(a,y) for y in range(16))==(8 if a==q else 0)
 P=ROOT/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json';raw=json.loads(P.read_text());B=[128,16,8,4,32,192,2];T=[(a,app(B,b),app(B,c)) for a,b,c in raw['terms']];assert len(T)==13 and all(a for a,b,c in T)
 for i,j,k in itertools.product(range(4),range(8),range(8)):assert sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in T)%2==sum(A.T[h][j][k]*(W[i]>>h&1) for h in range(8))%2
 assert before==[sha(p) for p in paths]
 R={'status':'ANALYTIC_INDEPENDENT_LOCAL13_LOW_DIRECTION_PASS','primary_data_sha256':before[0],'primary_source_sha256':before[1],'actual_point_checks':15,'parity_cases':16,'integer_Fourier_contradictions':6,'signed_column_identities':225,'genuine_control_cells':256,'original_artifacts_unchanged':True,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(R,indent=2)+'\n');print(json.dumps(R,indent=2))
if __name__=='__main__':main()
