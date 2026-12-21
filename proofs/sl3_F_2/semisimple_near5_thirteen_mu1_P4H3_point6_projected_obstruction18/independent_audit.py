"""Independent complete RREF cover and original-point witness replay.

Imports no subject verifier. The tensor primitive is separately pinned packed
3x3 matrix multiplication; every support witness is reconstructed here.
"""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='21d2a571da61998ef1d442f49f2f8ff75191c0f79fc07dcc881b4d3b70684039'
SOURCE='52eab5143778d0bb18e6997a32ed2ca1aa065e6b4af7af4476341242f40b6775'
CERT='92d79cd7b34955418bb653ef405f26eb7b37a453fa7be8c935525c3c2a9b5ede'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rk(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def tensor(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def quotient(m):return sum(((m>>(3*i+i))&1)<<i for i in range(3))|sum((((m>>(3*i+j))^(m>>(3*j+i)))&1)<<(3+k)for k,(i,j)in enumerate(combinations(range(3),2)))
def rref_spaces(n,k):
 out=set()
 for piv in combinations(range(n),k):
  free=[(i,j)for i in range(k)for j in range(piv[i]+1,n)if j not in piv]
  for assignment in range(1<<len(free)):
   rows=[1<<p for p in piv]
   for t,(i,j)in enumerate(free):rows[i]|=((assignment>>t)&1)<<j
   s=frozenset(span(rows));assert s not in out;out.add(s)
 return out
def coordinates(basis):
 table={0:0}
 for i,v in enumerate(basis):
  additions={u^v:word|(1<<i)for u,word in table.items()}
  assert not table.keys()&additions.keys();table.update(additions)
 return table
def bad_point(n,opposite1,opposite2):
 return n<4 or(n==4 and bool(opposite1 or opposite2))or(n==5 and bool(opposite1 and opposite2))
def load_actual():
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 s=importlib.util.spec_from_file_location('own6_projected_independent_packed_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A);return A

def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE and sha(H/'point_witnesses.bin')==CERT
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json','point_witnesses.bin')}
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h,p
 A=load_actual();census=Counter();liftchecks=0
 for v in range(1,256):
  rows=A.rows(v);assert all(not dot(r,v)for r in rows)
  assert all(not(rows[i]>>i&1)for i in range(8))and all((rows[i]>>j&1)==(rows[j]>>i&1)for i,j in product(range(8),repeat=2))
  census[rk(rows)]+=1
 assert census=={4:49,6:206}
 actual=d['actual_geometry'];sems={x for x in range(1,256)if rk(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 recs=actual['all28_actual_volume_records'];assert len(recs)==28 and{r['SEM_input']for r in recs}==sems
 for r in recs:
  x=r['SEM_input'];Q=r['quotient_input_basis'];W={v for v in range(256)if not A.image(x,v)}
  assert span([x]+Q)==W and rk([x]+Q)==4
  vals=[A.tau(Q[i],Q[j],Q[k])for i,j,k in product(range(3),repeat=3)]
  assert r['volume_coefficients']==vals==[int(len({i,j,k})==3)for i,j,k in product(range(3),repeat=3)]
  # Every full point-one covector and every original physical quotient lift.
  for c in range(256):
   if not dot(c,x):continue
   for u in range(1,8):
    q=A.lin(Q,u);v=q^(x if dot(c,q)else 0)
    assert v in W-{0}and not dot(c,v)
    for f in range(256):
     if not dot(f,x):assert dot(f,v)==dot(f,q)
    liftchecks+=1
 assert len(sems)==28 and liftchecks==25088
 # All quotient spaces are generated independently by RREF, including negatives.
 quotient_spaces=rref_spaces(6,3);assert len(quotient_spaces)==1395
 pairs={tensor(a,c):(a,c)for a,c in product(range(1,8),repeat=2)}
 spaces=[]
 for q in sorted(quotient_spaces,key=lambda s:tuple(sorted(s))):
  ps=sorted(m for m in pairs if quotient(m)in q)
  if rk(ps)==6:spaces.append((q,ps))
 assert len(spaces)==218 and Counter(len(ps)for q,ps in spaces)=={6:56,7:8,8:84,9:42,12:28}
 stored=d['all218_rankone_generated_P6_spaces'];assert len(stored)==218
 for (q,ps),record in zip(spaces,stored):
  assert set(record['quotient_space_points'])==q
  assert record['rankone_points']==[dict(matrix=m,first=pairs[m][0],third=pairs[m][1])for m in ps]
  assert all(len([m for m in ps if pairs[m][0]==a])in(0,1,3)for a in range(1,8))
 # The three actual middle slices, reconstructed from the alternating tensor.
 target=[sum(int(len({i,j,k})==3)<<(3*i+k)for i,k in product(range(3),repeat=2))for j in range(3)]
 assert target==[160,68,10]
 stream=(H/'point_witnesses.bin').read_bytes();pos=0;stats=Counter();digest=hashlib.sha256();witnesses=Counter()
 for ei,(q,ps)in enumerate(spaces):
  fibres={a:[i for i,m in enumerate(ps)if pairs[m][0]==a]for a in range(1,8)}
  if not any(len(z)==3 for z in fibres.values()):continue
  for ids in combinations(range(len(ps)),6):
   basis=[ps[i]for i in ids]
   if rk(basis)!=6:continue
   inv=coordinates(basis);assert all(t in inv for t in target)
   middle=[sum(((inv[t]>>j)&1)<<k for k,t in enumerate(target))for j in range(6)]
   assert all(xx(basis[j]for j in range(6)if middle[j]>>k&1)==target[k]for k in range(3))
   if not all(middle):stats['six_bases_with_zero_middle_coefficient']+=1;continue
   stats['six_bases_with_all_middle_coefficients_nonzero']+=1
   original=[pairs[m]for m in basis]
   for hi,(alpha,mu)in enumerate(original):
    if len(fibres[alpha])!=3:continue
    for fi in fibres[alpha]:
     lam=pairs[ps[fi]][1]
     if lam==mu:continue
     assert rk([lam,mu])==2 and ps[fi]in inv
     beta=middle[hi]
     for ki,(a,gamma)in enumerate(original):
      if a==alpha:continue
      R=[j for j in range(6)if j not in(hi,ki)]
      u=next(v for v in range(1,8)if not dot(alpha,v)and not dot(a,v))
      active=[j for j in R if dot(original[j][0],u)]
      bflag=any(dot(middle[j],u)for j in active);cflag=any(dot(original[j][1],u)for j in active)
      first_fails=all(bad_point(len(active)+i0,bflag,cflag)for i0 in range(2))
      digest.update(bytes([ei,*ids,hi,ki,lam]));stats['contexts']+=1
      tag=stream[pos];pos+=1
      if tag==0:
       assert first_fails;stats['first_kernel']+=1;witnesses['first_I0_support_checks']+=2
      else:
       assert tag==1 and not first_fails;stats['third_plane']+=1
       packed=int.from_bytes(stream[pos:pos+2],'little');pos+=2
       plane=sorted(v for v in range(1,8)if not dot(gamma,v));assert len(plane)==3
       for t in range(8):
        pi=(packed>>(2*t))&3;assert pi<3;v=plane[pi]
        ractive=[j for j in R if dot(original[j][1],v)]
        h1,h2,h0=dot(lam,v),dot(lam^mu,v),dot(t,v)
        n=len(ractive)+h1+h2+h0
        aflag=any(dot(original[j][0],v)for j in ractive)or(bool(h1 or h2)and bool(dot(alpha,v)))
        bflag=any(dot(middle[j],v)for j in ractive)or(bool(h0 or h1 or h2)and bool(dot(beta,v)))
        assert bad_point(n,aflag,bflag);witnesses['third_t_covector_point_checks']+=1
 assert pos==len(stream)==347508 and dict(stats)==d['statistics']
 assert stats['contexts']==328020 and stats['first_kernel']==318276 and stats['third_plane']==9744
 assert digest.hexdigest()==d['ordered_context_digest']
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P4H3_OWN6_PROJECTED_SUPPORT_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  certificate_sha256=CERT,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  fresh_RREF_quotient_spaces=1395,rankone_generated_P6_spaces=218,**dict(stats),**dict(witnesses),
  actual_SEM_inputs=28,actual_cube_coefficients=756,actual_physical_full_covector_lifts=liftchecks,
  no_subject_verifier_import=True,primary_bytes_preserved=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
