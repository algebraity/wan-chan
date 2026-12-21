"""Binary pencil (I4,N), N^2=0/rankN2: rank exactly6, hand-proof calibration."""
from pathlib import Path
from itertools import product,combinations_with_replacement
import json,hashlib,argparse,time
HERE=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()&1
def rank(vs):
 ps={}
 for v in vs:
  while v:
   k=(v&-v).bit_length()-1
   if k in ps:v^=ps[k]
   else:ps[k]=v;break
 return len(ps)
def lin(bs,v):
 out=0
 for i,b in enumerate(bs):
  if v>>i&1:out^=b
 return out
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={a^v for a in tuple(ss)}
 return bs
def action(rs,v):return sum(dot(r,v)<<i for i,r in enumerate(rs))
def mul(a,b):return[lin(b,r)for r in a]
def outer(u,p):return[p if u>>i&1 else 0 for i in range(4)]
def xor(a,b):return[x^y for x,y in zip(a,b)]
def compute():
 I=[1,2,4,8];N0=[2,0,8,0];zeros=[0]*4;records=[]
 for packed in range(1<<16):
  N=[packed>>(4*i)&15 for i in range(4)]
  if rank(N)!=2 or mul(N,N)!=zeros:continue
  im=basis([action(N,1<<i)for i in range(4)]);u,v=im
  assert {w for w in range(16)if action(N,w)==0}=={0,u,v,u^v}
  a=next(w for w in range(16)if action(N,w)==u);b=next(w for w in range(16)if action(N,w)==v)
  g=[u,a,v,b];assert rank(g)==4
  assert all(action(N,g[i])==lin(g,action(N0,1<<i))for i in range(4))
  assert rank(xor(I,N))==4
  records.append({'nilpotent_rows4':N,'conjugating_basis_columns4':g})
 assert len(records)==210
 # For5 binary terms, the rank floors4,2,4 leave just3 shared
 # invertible-slice terms and one term for each difference.
 firsts=[list(f)for f in combinations_with_replacement(range(1,4),5)]
 surviving=[]
 for f in firsts:
  ws=[sum(dot(q,v)for q in f)for v in(1,2,3)]
  if all(a>=b for a,b in zip(ws,(4,2,4))):surviving.append({'first':f,'weights':ws})
 assert surviving==[{'first':[1,1,1,2,3],'weights':[4,2,4]}]
 # Algebra primitive: A=u phi with phi(u)=1; independent columns u,v
 # and rows phi,psi imply (A+B)^2 !=0. The coefficient of column u
 # is phi + phi(v)psi, and cannot vanish for independent rows.
 tests=0
 for u,p,v,q in product(range(1,16),repeat=4):
  if not dot(p,u)or rank([u,v])<2 or rank([p,q])<2:continue
  A=outer(u,p);B=outer(v,q);N=xor(A,B);rr=mul(N,N)
  coefficient_u=p^(q if dot(p,v)else 0)
  coefficient_v=(p if dot(q,u)else 0)^(q if dot(q,v)else 0)
  assert rr==xor(outer(u,coefficient_u),outer(v,coefficient_v))
  assert coefficient_u and rr!=zeros and rank(N)==2;tests+=1
 assert tests==23520
 # Six explicit matrix-unit terms for (I4,N0); coefficient bit0 is I,
 # bit1 is N. Invertible simultaneous transformations give every N.
 terms=[{'first':1,'left':1<<i,'right':1<<i}for i in range(4)]+[{'first':2,'left':1,'right':2},{'first':2,'left':4,'right':8}]
 for v,M in[(1,I),(2,N0),(3,xor(I,N0))]:
  got=zeros
  for t in terms:
   if dot(t['first'],v):got=xor(got,outer(t['left'],t['right']))
  assert got==M
 return {'scope':'Every binary2x4x4 pencil with slicesI4,N, rankN2 andN^2zero has ordinaryrankexactly6.','field':'F2','source_sha256':sha(Path(__file__)),'all210_rank2_square_zero_binary_matrices':records,'all21_length5_first_multisets':firsts,'only_point_valid_first_profile':surviving[0],'point_rank_sum':10,'length4_weight_sum_upper':8,'independent_rank_one_coefficient_primitive_cases':tests,'canonical_nilpotent_rows4':N0,'canonical_six_term_control':terms,'lower_bound_by_general_hand_algebra_not_enumerated_GL8':True,'extension_field_lower_bound_claim':False,'tensor_global_claim':False,'solver_calls':0,'formal_pending':True}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BINARY_TWO_JORDAN_PENCIL_ORDINARY_RANK_EXACT6_HAND_SUPPORT_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'rank2_square_zero_matrices':210,'point_valid_first_profiles':1,'algebra_coefficient_tests':23520,'six_term_upper_control':True,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
