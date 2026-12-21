"""Agent2 independent packed-bit replay; does not import the primary verifier."""
from pathlib import Path
import json,hashlib,itertools,time,importlib.util
P=Path(__file__).resolve().parent
DPIN='7891b3e947bb793d4571cfb562f2dbb410ffa120896c46c4cbcc08dffdf8eb76';SPIN='3a7aa27bf718295a220d18f4bce01de72682cb1f11263f7c89a2f7d14ae1343c'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def rank(vs):
 piv={}
 for v in vs:
  while v:
   p=(v&-v).bit_length()-1
   if p in piv:v^=piv[p]
   else:piv[p]=v;break
 return len(piv)
def span(bs):
 out={0}
 for b in bs:out|={v^b for v in tuple(out)}
 return out
def app(bs,x):
 a=0
 for i,b in enumerate(bs):
  if x>>i&1:a^=b
 return a
def rows(pairs,n=7):return [app([b if a>>i&1 else 0 for a,b in pairs],(1<<len(pairs))-1) for i in range(n)]
def image(m,x):return sum(dot(r,x)<<i for i,r in enumerate(m))
def main():
 st=time.monotonic();assert sha(P/'data.json')==DPIN and sha(P/'verify.py')==SPIN;d=json.loads((P/'data.json').read_text());c=d['positive_control'];R,S,T=[c[k] for k in ('R_three_pairs_7D','S_five_pairs_7D','T_five_pairs_7D')]
 N,L,M=map(rows,(R,S,T));assert N==c['N_rows'] and L==c['S_product_rows'] and M==c['T_product_rows'];assert [rank(a) for a in (N,L,M)]==[3,3,3];assert image(N,17)==0 and all(dot(17,col)==0 for col in [sum(((N[i]>>j)&1)<<i for i in range(7)) for j in range(7)])
 assert [rank([p[i] for p in b]) for b in (R,S,T) for i in range(2)]==[3,3,4,4,4,4]
 assert all(rank([p[i] for p in B+R])==7 for B in (S,T) for i in range(2))
 assert all(sum(dot(p[i],17) for p in B+R)==4 for B in (S,T) for i in range(2))
 for p,B in ((34,S),(35,T)):
  assert [a^b for a,b in zip(rows(B),N)]==d['actual_rows'][str(p)]
 # Direct matrix-bracket actual tensor, independent of primary helper.
 mats=[2,4,8,32,64,128,17,272]
 def mm(a,b):return sum((sum(((a>>(3*i+k))&1)*((b>>(3*k+j))&1) for k in range(3))&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2))
 def mat(x):return app(mats,x)
 def tau(a,b,c):
  v=mm(mat(a),mm(mat(b),mat(c))^mm(mat(c),mat(b)));return ((v>>0)^(v>>4)^(v>>8))&1
 Q=d['opposite_input_quotient_basis'];cells=0
 for p in (1,34,35):
  actual=[sum(tau(p,a,b)<<j for j,b in enumerate(Q)) for a in Q];assert actual==d['actual_rows'][str(p)];cells+=49
 orth=[]
 for a,c0 in itertools.product(range(1,32),repeat=2):
  U=[x for x in range(32) if not dot(a,x)];A=[x for x in range(32) if not dot(c0,x)];images=[sum(dot(r,x)<<j for j,r in enumerate(A)) for x in U]
  assert rank(images)==3+dot(a,c0)
  if not dot(a,c0):orth.append([a,c0])
 assert orth==d['both_rank4_orthogonal_nonzero_kernel_pairs']
 out={'status':'ANALYTIC_INDEPENDENT_PASS','data_sha256':DPIN,'source_sha256':SPIN,'audit_sha256':sha(Path(__file__)),'direct_actual_cells':cells,'kernel_pairs':961,'orthogonal_pairs':len(orth),'scope':'Exact local rank formula and partial plane-slice control; no C13 or full18 control','seconds':time.monotonic()-st}
 (P/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
