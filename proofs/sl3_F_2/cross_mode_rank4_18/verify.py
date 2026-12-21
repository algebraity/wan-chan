"""Independent actual-matrix finite data and genuine19 controls."""
from pathlib import Path
import json,hashlib
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
MAT=[2,4,8,32,64,128,17,272]
def mul(a,b):return sum((sum(((a>>(3*i+h))&1)*((b>>(3*h+j))&1) for h in range(3))%2)<<(3*i+j) for i in range(3) for j in range(3))
def tr(a):return sum((a>>(3*i+i))&1 for i in range(3))%2
def dot(a,b):return (a&b).bit_count()%2
def actual(a):
 v=0
 for i,m in enumerate(MAT):
  if a>>i&1:v^=m
 return v
T=[[[tr(mul(mul(a,b)^mul(b,a),c)) for c in MAT] for b in MAT] for a in MAT]
def span(B):
 S={0}
 for b in B:S|={s^b for s in list(S)}
 return S
def rank(B):return len(span(B)).bit_length()-1
def basis(S):
 B=[];U={0}
 for v in sorted(S):
  if v not in U:B.append(v);U=span(B)
 assert U==set(S)
 return B

def main():
 data=[]
 for x in range(1,256):
  rows=[sum((sum(T[i][j][k]*((x>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
  if rank(rows)!=4:continue
  R=[y for y in range(256) if all(not dot(row,y) for row in rows)]
  assert len(R)==16 and x in R
  X=actual(x);xr=rank([sum((X>>(3*i+j)&1)<<j for j in range(3)) for i in range(3)])
  typ='rank_one_nilpotent' if xr==1 and mul(X,X)==0 else 'semisimple_rank_four'
  data.append({'x':x,'contraction_rank':4,'radical_basis':basis(R),'class':typ})
 assert len(data)==49 and sum(r['class']=='rank_one_nilpotent' for r in data)==21
 paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'))
 gram=[sum(tr(mul(a,b))<<j for j,b in enumerate(MAT)) for a in MAT]
 def pack(v):return sum(int(q)<<i for i,q in enumerate(v))
 def g(c):return sum(dot(row,c)<<i for i,row in enumerate(gram))
 controls=[]
 for p in paths:
  terms=[(pack(t['a']),pack(t['b']),g(pack(t['c']))) for t in json.loads(p.read_text())['terms']];assert len(terms)==19
  assert all(T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
  for mode in range(3):
   for r in data:
    x=r['x'];w=[sum(dot(t[m],x) for t in terms) for m in range(3)];assert all(v>=4 for v in w)
    for third in range(3):
     other=[m for m in range(3) if m!=third];assert w[other[0]]>=5 or w[other[1]]>=5 or w[third]>=6
   controls.append({'path':str(p.relative_to(ROOT)),'mode':mode,'all147_positive_clauses_checked':True,'actual512_coefficients_checked':True,'source_sha256':hashlib.sha256(p.read_bytes()).hexdigest()})
 (HERE/'directions.json').write_text(json.dumps({'status':'49_ACTUAL_RANK4_RADICALS_CHECKED','term_limit':19,'directions':data},indent=2)+'\n')
 out={'status':'EXACT_RANK4_FINITE_DATA_AND_CONTROLS_VERIFIED','directions':49,'positive19_modes':len(controls),'clauses':147,'controls':controls,'new_global_bound_admitted':False}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='controls'},indent=2))
if __name__=='__main__':main()
