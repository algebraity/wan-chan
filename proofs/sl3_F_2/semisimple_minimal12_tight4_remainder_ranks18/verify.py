"""Formal quadratic fibres and actual SEM quotient-volume checks."""
from pathlib import Path
from itertools import product
from collections import defaultdict
import json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='85ad5396b4434e4ba87387be1649667f2186c780270654b20d6375a502ac9b61'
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
MON=[(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)]
def quadratic(a,b):
 out=0
 for i,j in product(range(3),repeat=2):
  if (a>>i&1)*(b>>j&1):out^=1<<MON.index(tuple(sorted((i,j))))
 return out
def compute():
 fibres=defaultdict(list);table=[]
 for a,b in product(range(1,8),repeat=2):
  h=quadratic(a,b);assert h;fibres[h].append([a,b]);table.append({'first_linear_form':a,'second_linear_form':b,'formal_quadratic6':h})
 for h,ps in fibres.items():
  a,b=ps[0];assert sorted(ps)==sorted([[a,b]] if a==b else [[a,b],[b,a]])
  assert rank([v for pair in ps for v in pair])<=2
 assert len(table)==49 and len(fibres)==28
 lp=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
 assert sha(lp)=='d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'
 records=[]
 for r in json.loads(lp.read_text())['directions']:
  if r['type']!='semisimple_rank_four':continue
  x,W=r['x'],r['radical_basis'];assert r['slice_rank']==4 and r['restriction_rank_lower']==12
  mx=[sum(tr(x,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
  assert rank(mx)==4 and {v for v in range(256) if all(not dot(v,row) for row in mx)}==span(W)
  Q=[];S={0,x}
  for w in W:
   if w not in S:Q.append(w);S=span([x]+Q)
  assert len(Q)==3 and S==span(W) and tr(*Q)==1
  tensor=[tr(a,b,c) for a,b,c in product(Q,repeat=3)]
  assert tensor==[int(len({i,j,k})==3) for i,j,k in product(range(3),repeat=3)]
  assert all(tr(x,w,1<<i)==0 for w in W for i in range(8))
  records.append({'sem_input':x,'radical_basis':W,'quotient_basis':Q,'quotient_tensor27':tensor,'quotient_flattening_ranks':[3,3,3]})
 assert len(records)==28
 return {'scope':'Necessaryfullremaindercolumnranksatmost6forSEMminimal12withselectedpointweight4; noexclusion',
  'quadratic_monomial_order':[list(m) for m in MON],'all49_formal_linear_products':table,
  'all28_quadratic_fibres':[{'quadratic6':h,'factor_pairs':ps} for h,ps in sorted(fibres.items())],
  'all28_actual_SEM_quotients':records,'selected_W_live':12,'selected_point_weight':4,'remainder_slots':8,
  'full_opposite_remainder_rank_upper':6,'common_remainder_kernel_has_vector_outside_W':True,
  'inherited_lower_source_sha256':sha(lp),'near5_premise_used':False,'new_noFLAG5_or_allFLAGlive14_used':False,
  'Boolean_square_reduction_used':False,'global_min6_used':False,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;assert compute()==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM_MINIMAL12_TIGHT4_REMAINDER_RANK_DATA_PASS','data_sha256':DATA,'verifier_sha256':sha(Path(__file__)),
  'formal_linear_product_pairs':49,'formal_quadratic_fibres':28,'actual_SEM_quotients':28,'actual_quotient_coefficients':28*27,
  'full_opposite_remainder_rank_upper':6,'Boolean_square_reduction_used':False,'near5_premise_used':False,
  'new_noFLAG5_or_allFLAGlive14_used':False,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
