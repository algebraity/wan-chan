"""Actual nonzero H/H/W restrictions and unreduced formal product calibration."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=P.parents[1]
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(vs):
  if v not in s:b.append(v);s|={z^v for z in tuple(s)}
 return b
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return (a&273).bit_count()%2
def tau(a,b,c):
 a,b,c=(lin(BS,u)for u in(a,b,c));return tr(mul(mul(a,b)^mul(b,a),c))
def poly(a,b,n=3):
 pairs=[(i,j)for i in range(n)for j in range(i,n)];out=0
 for i,j in product(range(n),repeat=2):
  if a>>i&1 and b>>j&1:out^=1<<pairs.index(tuple(sorted((i,j))))
 return out
def build():
 names=['semisimple_minimal12_active_lines18/data.json','semisimple_minimal12_active_lines18/verify.py','minimal_restriction_live18/data.json']
 deps={str((P/n).relative_to(ROOT)):sha(P/n)for n in names};ds=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions'];rs=[]
 for r in ds:
  if r['type']!='semisimple_rank_four':continue
  x=r['x'];wb=r['radical_basis'];W=span(wb);assert len(W)==16 and x in W and all(tau(x,v,1<<j)==0 for v in W for j in range(8))
  xc=next(u for u in range(16)if lin(wb,u)==x);ls=[]
  for alpha in range(1,16):
   if dot(alpha,xc):continue
   H={lin(wb,u)for u in range(16)if not dot(alpha,u)};assert len(H)==8 and x in H
   w=next((a,b,c)for a,b,c in product(sorted(H),sorted(H),sorted(W))if tau(a,b,c))
   assert len(span([x,w[0],w[1]]))==8
   ls.append({'active_line_W4':alpha,'H_basis':basis(H),'nonzero_actual_triple':list(w),'target':1})
  assert len(ls)==7;rs.append({'SEM_input':x,'W_basis':wb,'all7_active_line_kernels':ls})
 assert len(rs)==28
 # Every three-variable binary linear form has eight coefficient lists.
 products=[{'a3':a,'b3':b,'homogeneous_product6':poly(a,b)}for a,b in product(range(8),repeat=2)]
 assert len(products)==64 and all((z['homogeneous_product6']==0)==(not z['a3']or not z['b3'])for z in products)
 return {'scope':'OrdinarySEM12selectedpoint6forcesbothfulloppositeR6ranksatmost5;notbranchnegative','dependencies':deps,'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':rs,'all64_unreduced_formal_products':products,'opposite_full_R_rank_upper':5,'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0}
def main():
 st=time.monotonic();d=build()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT6_FULL_REMAINDER_RANKS_AT_MOST_FIVE_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'actual_SEM_inputs':28,'complete_H_line_witnesses':196,'unreduced_formal_products':64,'full_R_rank_upper_each':5,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
