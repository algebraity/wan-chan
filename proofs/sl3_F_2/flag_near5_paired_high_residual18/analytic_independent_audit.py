"""Independent packed actual tensor/static superspace replay; no primary imports."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import json,hashlib,time
H=Path(__file__).resolve().parent
DATA='4791c18a38876f8f0a0d4638cf629d648765f98fef400a3b7f990d610163db3f'
SOURCE='2e2495321ec24dc54165be2372741f49e4188ff4745eb02cd6ba6e5d8d458cf4'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 v=0
 for x in xs:v^=x
 return v
def app(B,x):return xor(v for i,v in enumerate(B) if x>>i&1)
def span(B):
 s={0}
 for v in B:s|={x^v for x in tuple(s)}
 return s
def dot(a,b):return (a&b).bit_count()&1
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(x,y,z):
 a,b,c=(app(MAT,v) for v in (x,y,z));p=mul(a,mul(b,c)^mul(c,b));return (p^(p>>4)^(p>>8))&1
def tensor(a,b,c):return sum((a>>i&1)*(b>>j&1)*(c>>k&1)<<(16*i+4*j+k) for i,j,k in product(range(4),repeat=3))
def flat(T,mode):
 other=[i for i in range(3) if i!=mode];out=[]
 for a in range(4):
  row=0
  for b,c in product(range(4),repeat=2):
   ids=[0]*3;ids[mode]=a;ids[other[0]]=b;ids[other[1]]=c;row|=(T>>(16*ids[0]+4*ids[1]+ids[2])&1)<<(4*b+c)
  out.append(row)
 return out
def det(rs,cs):
 ans=0
 for p in permutations(range(len(rs))):
  bit=1
  for i,j in enumerate(p):bit&=rs[i]>>cs[j]&1
  ans^=bit
 return ans
def outer(a,b):return sum((a>>i&1)*(b>>j&1)<<(4*i+j) for i,j in product(range(4),repeat=2))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE;D=json.loads((H/'data.json').read_text())
 for name,pins in D['dependencies'].items():
  assert sha(H.parent/name/'data.json')==pins['data_sha256'] and sha(H.parent/name/'verify.py')==pins['source_sha256']
 base=json.loads((H.parent/'flag_near5_double_ten_residual18/data.json').read_text())
 K=[192,8,32,64];K6=[1,2]+K;T=sum(tau(a,b,c)<<(16*i+4*j+k) for i,a in enumerate(K) for j,b in enumerate(K) for k,c in enumerate(K))
 Q=[tensor(1,q,2)^tensor(2,q,1) for q in (1,2)]+[tensor(4,8,q)^tensor(8,4,q) for q in (4,8)]
 assert D['canonical_K6_inputs']==K6 and D['H_tensor64']==T and D['two_frame_Q_basis64']==Q
 assert D['paired_middle_weight_cases']==[[11,11],[11,12],[12,11],[12,12]]
 entries=0
 assert len(D['all84_K6_transports'])==84
 for r,b in zip(D['all84_K6_transports'],base['all_ordered_actual_pair_transports']):
  assert (r['x'],r['y'])==(b['x'],b['y']);ks=[b['x'],b['y']]+b['K4_inputs'];assert r['K6_inputs']==ks and len(span(ks))==64
  for i,j,k in product(range(6),repeat=3):
   want=0 if min(i,j,k)<2 else T>>(16*(i-2)+4*(j-2)+k-2)&1
   assert tau(ks[i],ks[j],ks[k])==want;entries+=1
  for p,a,c in product((b['x'],b['y'],b['z']),ks,ks):assert tau(p,a,c)==0
 points=sorted({outer(a,b) for a,b in product(range(1,16),repeat=2)});assert len(points)==225 and points==D['all225_rankone_matrices'];pointset=set(points)
 pairs=[(0,0)]+list(combinations([0]+points,2));assert len(pairs)==25426
 cases=D['all15_nonzero_residuals'];assert [c['mask'] for c in cases]==list(range(1,16));leaves=checks=0
 for r in cases:
  A=T^app(Q,r['mask']);assert A==r['tensor64'];assert r['flattening_mode'] in (0,1,2);rows=flat(A,r['flattening_mode']);assert det(rows,r['positive_rank4_columns'])==1
  S=span(rows);assert len(S)==16;hints=r['all25426_separating_functionals'];assert len(hints)==len(pairs)
  for (a,b),h in zip(pairs,hints):
   assert 0<h<65536;E=S|{v^a for v in S}|{v^b for v in S}|{v^a^b for v in S};R=E&pointset
   assert any(dot(h,s) for s in rows) and all(not dot(h,v) for v in R);leaves+=1;checks+=len(R)
 assert leaves==381390
 terms=D['zero_mask_rank5_control']['rankone_factors'];assert len(terms)==5 and xor(tensor(*t) for t in terms)==T
 expected={p for p in combinations(range(1,16),5) if xor(p)==0 and len(span(p))==16};frames=D['all168_five_frames'];assert len(frames)==168 and {tuple(r['frame_columns']) for r in frames}==expected
 hist=Counter()
 for r in frames:
  p=r['frame_columns'];a=r['particular_nonframe_columns'];assert len(a)==5
  assert [xor(p[t] for t in range(5) if a[t]>>i&1) for i in range(4)]==[4,8,1,2]
  got=xor(tensor(v>>2,w>>2,v>>2) for v,w in zip(a,p));m=r['Q_mask'];assert m in range(4) and got==app(Q[:2],m)
  live=sum(bool(v>>2) for v in p);assert live==r['other_radical_projected_live'];hist[(m,live)]+=1
 assert dict(hist)=={(0,3):48,(0,4):72,(1,5):16,(2,5):16,(3,5):16}
 report={'status':'ANALYTIC_INDEPENDENT_PAIRED_HIGH_RESIDUAL_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_K6_entries':entries,'residual_nonzero_masks':15,'candidate_superspaces_per_mask':25426,'static_separator_leaves':leaves,'rankone_scalar_checks':checks,'full_frame_preimages':168,'zero_residual_rank5_control':True,'two_absorptions_reviewed':True,'full_paired_branch_excluded':False,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (H/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
