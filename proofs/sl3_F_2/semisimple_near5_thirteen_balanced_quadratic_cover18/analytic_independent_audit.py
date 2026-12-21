"""Independent direct-array review of the binary 63-form necessary cover."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
DATA='8284bfb5d28ce14ccbda75eca34cc5c7f86e706a19af19bbc87f92f0ea1b9a07'
SOURCE='1a8ed715caae582e53d1d811b3c259cb8dda837731353034ea6d3df8bd536e5b'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def parity(v):return v.bit_count()%2
def dot(a,b):return parity(a&b)
def span(vs):
 out={0}
 for v in vs:out|={z^v for z in tuple(out)}
 return out
def rank(vs):return len(span(vs)).bit_length()-1
def lin(vs,u):
 out=0
 for i,v in enumerate(vs):
  if u>>i&1:out^=v
 return out
def mm(a,b):return [[sum(a[i][k]*b[k][j]for k in range(3))%2 for j in range(3)]for i in range(3)]
def add(a,b):return [[a[i][j]^b[i][j]for j in range(3)]for i in range(3)]
def tr(a):return sum(a[i][i]for i in range(3))%2
B=[]
for packed in [2,4,8,32,64,128,17,272]:B.append([[(packed>>(3*i+j))&1 for j in range(3)]for i in range(3)])
TT=[[[tr(mm(add(mm(a,b),mm(b,a)),c))for c in B]for b in B]for a in B]
def mat(v):
 out=[[0]*3 for _ in range(3)]
 for i,a in enumerate(B):
  if v>>i&1:out=add(out,a)
 return out
def rows(v):return [sum((sum(TT[i][j][k] for i in range(8)if v>>i&1)%2)<<k for k in range(8))for j in range(8)]
def bil(H,a,b):return sum(((a>>i)&1)*H[i][j]*((b>>j)&1)for i,j in product(range(3),repeat=2))%2

def main():
 st=time.monotonic()
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text())
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h
 gl=[b for b in product(range(1,8),repeat=3)if rank(b)==3]
 assert len(gl)==168
 hist=Counter();pairings=0;congruences=0
 assert {r['mask6']for r in d['all63_symmetric_forms']}==set(range(1,64))
 for r in d['all63_symmetric_forms']:
  h=r['mask6'];H=[[0]*3 for _ in range(3)]
  for i in range(3):H[i][i]=(h>>i)&1
  for k,(i,j)in enumerate(combinations(range(3),2),3):H[i][j]=H[j][i]=(h>>k)&1
  rr=[sum(H[i][j]<<j for j in range(3))for i in range(3)]
  assert rr==r['symmetric_rows3']
  rk=rank(rr);alt=all(H[i][i]==0 for i in range(3));hist[rk,alt]+=1
  assert (rk,alt)==(r['rank'],r['alternating'])
  allowed=[]
  for a,b in product(range(8),repeat=2):
   # Ordinary coefficient dictionary: three squares and three cross terms.
   cf=[((a>>i)&1)*((b>>i)&1)for i in range(3)]
   cf.extend((((a>>i)&1)*((b>>j)&1))^(((a>>j)&1)*((b>>i)&1))for i,j in combinations(range(3),2))
   assert bil(H,a,b)==dot(h,sum(v<<i for i,v in enumerate(cf)))
   pairings+=1
   if not bil(H,a,b):allowed.append([a,b])
  assert allowed==r['all_zero_retaining_allowed_pairs']
  products=[sum((((a>>i)&1)*((b>>j)&1))<<(3*i+j)for i,j in product(range(3),repeat=2))for a,b in allowed if a and b]
  assert rank(products)==r['rank_one_pair_span']==8
  assert len(products)==r['nonzero_pair_count']
  orbit={tuple(sum(bil(H,bs[i],bs[j])<<j for j in range(3))for i in range(3))for bs in gl}
  assert len(orbit)==r['intrinsic_congruence_orbit_size'];congruences+=len(gl)
 assert hist=={(1,False):7,(2,True):7,(2,False):21,(3,False):28}
 assert pairings==4032
 sem=[]
 for x in range(1,256):
  if rank(rows(x))==4 and mm(mat(x),mat(x))==mat(x):sem.append(x)
 assert len(sem)==28 and {r['SEM_input']for r in d['all28_actual_SEM_rank1_calibrations']}==set(sem)
 actual=0
 for r in d['all28_actual_SEM_rank1_calibrations']:
  x=r['SEM_input'];W={v for v in range(256)if all(not dot(q,v)for q in rows(x))}
  Q=r['quotient_basis3'];assert rank(Q+[x])==4 and span(Q+[x])==W
  assert {u['quotient_input']for u in r['all7_rank1_physical_cases']}==set(range(1,8))
  counts=Counter();flags=[]
  for u in r['all7_rank1_physical_cases']:
   v=u['quotient_input'];a=lin(Q,v);b=a^x;assert [a,b]==u['physical_pair']
   ranks=[rank(rows(a)),rank(rows(b))];assert ranks==u['contraction_ranks']
   fs=[z for z in (a,b)if mm(mat(z),mat(z))==[[0]*3 for _ in range(3)]]
   if fs:
    assert len(fs)==1 and sorted(ranks)==[4,6] and u['FLAG_input']==fs[0]
    assert x in {z for z in range(256)if all(not dot(q,z)for q in rows(fs[0]))}
    kind='FLAG_REG';flags+=fs
   elif ranks==[6,6]:kind='REG_REG'
   else:assert ranks==[4,4];kind='SEM_SEM'
   assert kind==u['kind'];counts[kind]+=1
   h=sum(((v>>i)&1)<<i for i in range(3))
   h|=sum((((v>>i)&1)*((v>>j)&1))<<k for k,(i,j)in enumerate(combinations(range(3),2),3))
   assert h==u['rank1_form_mask']
   if kind=='REG_REG':assert h==r['excluded_REG_rank1_mask']
   actual+=1
  assert counts=={'FLAG_REG':3,'REG_REG':1,'SEM_SEM':3}
  assert flags[0]^flags[1]^flags[2]==x
  assert r['remaining_symmetric_form_masks']==[h for h in range(1,64)if h!=r['excluded_REG_rank1_mask']]
 scalar=[]
 for ea,ec,a,c in product(range(2),range(2),range(14),range(14)):
  if a<6+ea or c<6+ec or a+c>13:continue
  scalar.append((ea,ec,a,c))
 assert set(scalar)=={(0,0,6,6),(0,0,6,7),(0,0,7,6),(1,0,7,6),(0,1,6,7)}
 assert {(z['outside_FLAG_bits'][0],z['outside_FLAG_bits'][1],z['inside_counts'][0],z['inside_counts'][1])for z in d['all_rank1_FLAG_scalar_cases_after_floor_and_disjointness']}==set(scalar)
 for ea,ec,a,c in scalar:
  if not(ea or ec):assert (a-1)+(c-1)-4+(13-a-c)==7
 assert d['formal_squares_reduced'] is False and d['whole_balanced_point10_excluded'] is False
 out={'status':'INDEPENDENT_BINARY63_FORM_COVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'forms':63,'formal_coefficient_pairings':pairings,'abstract_congruence_checks':congruences,'actual_SEM_inputs':28,'actual_rank1_cases':actual,'FLAG_scalar_cases':len(scalar),'formal_squares_reduced':False,'conditional_FLAG_refinement_only':True,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

if __name__=='__main__':main()
