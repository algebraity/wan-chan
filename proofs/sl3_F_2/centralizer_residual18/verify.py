from pathlib import Path
import json,hashlib,importlib.util
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=HERE.parent/'cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('packed',p);V=importlib.util.module_from_spec(s);s.loader.exec_module(V);T=V.T
FREE=[2,3,4,7];W=[1,2,32,64];B=[128,16,8,4,32,192,2]
def lift(b):
 v=0
 for i,u in enumerate(B):
  if b>>i&1:v^=u
 return v

def profile(target,K,A,delta):
 Q=[]
 for vi,i in enumerate(FREE):
  rows=[sum((target[i][j][k]^(sum(A[vi][t]*(b>>j&1)*(c>>k&1) for t,(b,c) in enumerate(K))%2)^((delta>>j&1)*T[0][i][k]))<<k for k in range(8)) for j in range(8)]
  assert all((rows[j]>>k&1)==(rows[k]>>j&1) for j in range(8) for k in range(8));Q.append(rows)
 ranks=[]
 for v in range(1,16):
  rows=[0]*8
  for vi in range(4):
   if v>>vi&1:rows=[a^b for a,b in zip(rows,Q[vi])]
  ranks.append(V.rank(rows))
 return ranks

def main():
 data=json.loads((HERE/'certificate.json').read_text());p=ROOT/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json';assert hashlib.sha256(p.read_bytes()).hexdigest()==data['compatible_model_source_sha256']
 J=data['compatible_model'];K=[(lift(b),lift(c)) for a,b,c in J['terms']];A=J['first_extensions'];delta=J['common_difference'];assert not(delta&1)
 orig=[(sum((a>>q&1)*w for q,w in enumerate(W))+sum(A[q][t]<<i for q,i in enumerate(FREE)),lift(b),lift(c)) for t,(a,b,c) in enumerate(J['terms'])]
 for wi,w in enumerate(W):
  i=w.bit_length()-1
  for j in range(8):
   for k in range(8):assert T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in orig)%2
 for vi,i in enumerate(FREE):
  for y in range(256):
   m=sum(T[0][i][j]*((y>>j)&1) for j in range(8))%2
   assert sum(A[vi][t]*V.dot(b,y)*V.dot(c,y) for t,(b,c) in enumerate(K))%2==(1^V.dot(delta,y))*m
 actual=profile(T,K,A,delta);assert actual.count(6)==11 and actual.count(4)==3 and actual.count(8)==1
 terms=data['synthetic_positive_control_terms'];assert terms[:13]==[list(t) for t in orig]
 target=[[[sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for k in range(8)] for j in range(8)] for i in range(8)]
 assert all(target[0][i][j]==T[0][i][j] for i in range(8) for j in range(8))
 assert all(target[i][0][j]==T[i][0][j] and target[i][j][0]==T[i][j][0] for i in range(8) for j in range(8))
 assert all(target[i][j][k]==T[i][j][k] for i in [0,1,5,6] for j in range(8) for k in range(8))
 assert all(target[i][j][k]==target[i][k][j] for i in range(8) for j in range(8) for k in range(8))
 assert all(not target[i][j][j] for i in range(8) for j in range(8))
 control=profile(target,K,A,delta);assert control.count(2)==10 and control.count(4)==5
 P=[a for a,b,c in terms[13:]];C=[c for a,b,c in terms[13:]];assert V.rank(P)==4 and V.rank(C)==5
 assert all(b==c^delta and c&1 for a,b,c in terms[13:])
 out={'status':'ACTUAL_COMPATIBLE_MODEL_PROFILE_FAILURE_AND_FULL_CONTROL_VERIFIED','actual_model_residual_ranks':actual,'actual_model_rank_profile_passes':False,'synthetic_control_residual_ranks':control,'synthetic_control_rank_profile_passes':True,'actual_restriction_coefficients_checked':256,'actual_contraction_coefficients_checked':64,'compatible_diagonal_evaluations_checked':1024,'new_global_bound_admitted':False}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
