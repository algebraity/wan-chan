"""Direct sparse-dual audit, independently reconstructing actual trace tensor."""
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
# Basis E12,E13,E21,E23,E31,E32,E11+E22,E22+E33.
# Packed actual matrices, independent of the project tensor construction.
MAT=[2,4,8,32,64,128,17,272]
def mul(a,b):return sum((sum(((a>>(3*i+h))&1)*((b>>(3*h+j))&1) for h in range(3))%2)<<(3*i+j) for i in range(3) for j in range(3))
def tr(a):return sum((a>>(3*i+i))&1 for i in range(3))%2
def tensor(i,j,k):return tr(mul(mul(MAT[i],MAT[j])^mul(MAT[j],MAT[i]),MAT[k]))
T=[[[tensor(i,j,k) for k in range(8)] for j in range(8)] for i in range(8)]
def dot(a,b):return (a&b).bit_count()%2
def rank(rows):
 span={0}
 for row in rows:span|={q^row for q in list(span)}
 assert len(span)&(len(span)-1)==0
 return len(span).bit_length()-1

def audit():
 data=json.loads((HERE/'certificate.json').read_text());W=data['centralizer_basis'];B=data['quotient_basis'];assert W==[1,2,32,64]
 assert hashlib.sha256((ROOT/'proofs/sl3_F_2/centralizer_glue18/variants.json').read_bytes()).hexdigest()==data['variants_source_sha256']
 assert rank([sum(T[0][i][j]<<j for j in range(8)) for i in range(8)])==4
 assert all(T[i][j][k]==T[j][i][k]==T[i][k][j] for i in range(8) for j in range(8) for k in range(8))
 assert all(T[i][j][j]==0 for i in range(8) for j in range(8))
 def lift(b):
  v=0
  for q,u in enumerate(B):
   if b>>q&1:v^=u
  return v
 FREE=[2,3,4,7];out=[]
 for cert in data['certificates']:
  terms=cert['terms'];assert len(terms)==13
  K=[(a,lift(b),lift(c)) for a,b,c in terms];assert all(not(b&1 or c&1) for a,b,c in K)
  for wi,w in enumerate(W):
   i=w.bit_length()-1
   for j in range(8):
    for k in range(8):
     assert T[i][j][k]==sum((a>>wi&1)*(b>>j&1)*(c>>k&1) for a,b,c in K)%2
  lhs=rhs=0
  for i,y in cert['selected_evaluation_equations']:
   assert i in FREE and y and y<256 and not(y&1)
   iv=FREE.index(i)
   for t,(a,b,c) in enumerate(K):
    if dot(b,y)*dot(c,y):lhs^=1<<(13*iv+t)
   m=sum(T[0][i][j]*((y>>j)&1) for j in range(8))%2
   if m:lhs^=(y>>1)<<52
   rhs^=m
  assert lhs==0 and rhs==1
  out.append({'variant':cert['variant'],'selected_equations':len(cert['selected_evaluation_equations']),'direct_dual_checked':True,'restricted196_coefficients_checked':True})
 # Positive synthetic five-term diagonal identity, exhaustive all v,y.
 P=[4,8,16,128,4^8^16^128];assert rank(P)==4 and sum(1 for _ in P)==5
 delta=42 # vanishes at x=e0
 C=[1,7,11,19,129];pairs=[(c^delta,c) for c in C]
 assert all(b&1 and c&1 for b,c in pairs)
 for v in range(256):
  for y in range(256):
   m=sum(dot(p,v)*dot(c,y) for p,c in zip(P,C))%2
   diagonal=sum(dot(p,v)*dot(b,y)*dot(c,y) for p,(b,c) in zip(P,pairs))%2
   assert diagonal==(1^dot(delta,y))*m
 report={'status':'257_SPARSE_LINEAR_DUALS_VERIFIED','certificates':len(out),'actual_tensor_packed_matrix_reconstruction':True,'rank4_exhaustive_row_span':True,'synthetic_five_term_identity_evaluations':65536,'reports':out}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps({k:v for k,v in report.items() if k!='reports'},indent=2))
 return report
if __name__=='__main__':audit()
