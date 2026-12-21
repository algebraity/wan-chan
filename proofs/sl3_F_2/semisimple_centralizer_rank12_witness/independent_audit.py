"""Separate flat-matrix/full256-cell replay of all36 positive controls."""
from pathlib import Path
from itertools import product
import hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='4b105ed58784178136d74902167fbc4b146da1c88e1c09816d47db0dc238f9db'
SOURCE='165949ea64216bcc273f0204d19efe1a876626dc0fb247abba88fe4fd45c1b86'
LOWER='d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(bs):return {lin(bs,v) for v in range(1<<len(bs))}
def rank(vs):
 s={0};d=0
 for v in vs:
  if v not in s:s|={z^v for z in s};d+=1
 return d
def mat(x):return [x>>6&1,x&1,x>>1&1,x>>2&1,(x>>6^x>>7)&1,x>>3&1,x>>4&1,x>>5&1,x>>7&1]
def mul(a,b):return [sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i,j in product(range(3),repeat=2)]
def tr(x,y,z):
 a,b,c=mat(x),mat(y),mat(z);p=mul(a,b);q=mul(b,a);r=mul([v^w for v,w in zip(p,q)],c);return r[0]^r[4]^r[8]
def outer(a,b,n):return sum((a>>i&1)*(b>>j&1)<<(n*i+j) for i,j in product(range(n),repeat=2))
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==SOURCE
 assert d['matrix_basis_row_major']==[sum(v<<j for j,v in enumerate(mat(1<<i))) for i in range(8)]
 W=d['restriction_basis8'];assert W==[1,4,64,128] and len(span(W))==16
 assert d['semisimple_direction8']==64 and mul(mat(64),mat(64))==mat(64)
 mx=[sum(tr(64,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
 assert rank(mx)==4 and {v for v in range(256) if all(not dot(v,row) for row in mx)}==span(W)
 target=[tr(w,1<<i,1<<j) for w in W for i,j in product(range(8),repeat=2)]
 assert target==d['target256'] and sum(target)==d['target_nonzero_cells']
 first=d['first_covectors4'];assert first==[2,2,3,4,5,9,10,11,11,12,13,14] and rank(first)==4
 algorithms=d['algorithms'];assert len(algorithms)==36
 assert len({tuple(map(tuple,a['opposite_covectors8'])) for a in algorithms})==36
 rank_records=[];cells=0
 for alg in algorithms:
  pairs=alg['opposite_covectors8'];assert len(pairs)==12
  assert all(isinstance(v,int) and 0<v<256 and not dot(v,64) for pair in pairs for v in pair)
  coeff=[]
  for h,i,j in product(range(4),range(8),range(8)):
   coeff.append(sum((q>>h&1)*(a>>i&1)*(c>>j&1) for q,(a,c) in zip(first,pairs))%2);cells+=1
  assert coeff==target
  # An independent bit-packed outer-product reconstruction checks the same
  # full restriction without quotienting out either physical input coordinate.
  packed=0
  for q,(a,c) in zip(first,pairs):
   m=outer(a,c,8)
   for h in range(4):
    if q>>h&1:packed^=m<<(64*h)
  assert packed==sum(v<<i for i,v in enumerate(target))
  pair_ab=[sum((q>>h&1)*(a>>i&1)<<(8*h+i) for h,i in product(range(4),range(8))) for q,(a,c) in zip(first,pairs)]
  pair_bc=[sum((q>>h&1)*(c>>i&1)<<(8*h+i) for h,i in product(range(4),range(8))) for q,(a,c) in zip(first,pairs)]
  assert rank(pair_ab)==rank(pair_bc)==12
  rank_records.append([rank([a for a,c in pairs]),rank([c for a,c in pairs]),rank(pair_ab),rank(pair_bc)])
 rec=d['lower_bound_record'];lp=ROOT/rec['path'];assert sha(lp)==rec['sha256']==LOWER
 rr=next(r for r in json.loads(lp.read_text())['directions'] if r['x']==64)
 assert rr==rec['record'] and rr['restriction_rank_lower']==12 and rr['radical_basis']==W
 out={'status':'INDEPENDENT_SEM_RESTRICTION_RANK12_POSITIVE_CONTROL_PASS','data_sha256':DATA,'primary_verifier_sha256':SOURCE,
  'independent_verifier_sha256':sha(Path(__file__)),'distinct_algorithms':36,'full_actual_cells_per_algorithm':256,
  'actual_coefficient_identities':cells,'independent_packed_outer_product_reconstructions':36,
  'all_opposite_factors_annihilate_sem_input':True,'minimal_restricted_pair_ranks':[12,12],
  'opposite_factor_and_pair_rank_records':rank_records,'inherited_lower_bound':12,'local_rank_exactly12_over_F2':True,
  'new_lower_bound_proved_here':False,'no_full_eighteen_term_algorithm_claim':True,'solver_calls':0,'formal_pending':True,
  'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
