"""A rank-four common G kernel activates precisely two P circuit slots."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=HERE.parents[2]
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PINS={
'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c'}
X=64;WB=[1,4,64,128];AX=[1,2,4,8,16,32,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 out=0
 for v in vs:out^=v
 return out
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def cols(u0,us,q,a,delta):
 return ([outer(n,u0)for n in AX]if delta else[])+[outer(n,us)for n in AX]+[outer(q,n)for n in AX]+[outer(u0,n)for n in AX]+[outer(a,n)for n in AX]+[outer(a^u0,n)for n in AX]
def dual(gs,t):
 piv={}
 for r,b in [(g,0)for g in gs]+[(t,1)]:
  while r:
   j=(r&-r).bit_length()-1
   if j in piv:r^=piv[j][0];b^=piv[j][1]
   else:piv[j]=(r,b);break
  assert r or b==0
 h=0
 for j,(r,b)in sorted(piv.items(),reverse=True):
  if b^((r&h).bit_count()%2):h|=1<<j
 return h
def plus(*ps):
 out=set()
 for p in ps:out.symmetric_difference_update(p)
 return out
def mul(a,b):
 out=set()
 for p,q in product(a,b):
  z=tuple(sorted(p+q))
  if z in out:out.remove(z)
  else:out.add(z)
 return out
def raw():
 vec=lambda off:[{(off+i,)}for i in range(8)]
 e,s,c,a=map(vec,(0,8,16,24));U=[vec(o)for o in(32,40,48,56)];n=0
 for delta in(0,1):
  for eps in range(8):
   if eps.bit_count()%2!=delta:continue
   for zet in(3,5,6):
    for i,j in product(range(8),repeat=2):
     lhs=mul(e[i],U[0][j])if delta else set()
     for k in range(3):
      ai=plus(s[i],U[k+1][i],U[0][i]if eps>>k&1 else set(),a[i]if zet>>k&1 else set())
      lhs=plus(lhs,mul(ai,plus(c[j],U[k+1][j])))
     lhs=plus(lhs,mul(s[i],c[j]));us_i=plus(*(U[k+1][i]for k in range(3)));us_j=plus(*(U[k+1][j]for k in range(3)))
     rhs=plus(mul(e[i],U[0][j])if delta else set(),mul(s[i],us_j),mul(plus(us_i,U[0][i]if delta else set()),c[j]),*(mul(U[k+1][i],U[k+1][j])for k in range(3)),mul(U[0][i],plus(*(U[k+1][j]for k in range(3)if eps>>k&1))),mul(a[i],plus(*(U[k+1][j]for k in range(3)if zet>>k&1))))
     assert lhs==rhs;n+=1
 assert mul({(1,)},{(1,)})=={(1,1)}
 return n
def compute(generate=False):
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('rank4_G_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 deps={str(af.relative_to(ROOT)):ACT}
 for rel,pin in PINS.items():assert sha(P/rel)==pin;deps[str((P/rel).relative_to(ROOT))]=pin
 old=json.loads((P/'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json').read_text())
 saved={}if generate else{(r['frame'],r['v']):r for r in json.loads((HERE/'data.json').read_text())['all1344_frame_input_cases']}
 W=A.span(WB);N=A.span([2,8,16,32]);D=A.span([1,4,128]);Dp={v for v in range(256)if all(not A.dot(v,d)for d in D)}
 points=sorted(v for v in Dp-W if A.rank(A.rows(v))==4);assert len(points)==12
 geom=[]
 for v in points:
  WV=W&A.radical(v);assert len(WV)==4
  geom.append({'v':v,'actual_type':'SEM'if A.mul(A.mat(v),A.mat(v))==A.mat(v)else'FLAG','radical_intersection_W':sorted(WV),'N_union_AnnWv_rank':A.rank(list(N)+A.rows(v))})
  assert geom[-1]['N_union_AnnWv_rank']==6
 rows=[];nleaf=npair=0;support=Counter();ncover=0
 for fi,f in enumerate(old['all840_unordered_P4_outside_B_frames']):
  B=f['outside_B_columns_i0_P1_P2_P3_P4'];U=f['actual_dual_columns_u0_u1_u2_u3'];u0=U[0];us=xor(U[1:])
  for v in points:
   bits=[A.dot(b,v)for b in B];support[sum(bits)]+=1
   assert xor(bits[1:])==0
   if bits[1:]!=[1]*4:continue
   delta=bits[0];q=us^(u0 if delta else 0);assert q==sum(A.tr(X,v,1<<j)<<j for j in range(8))
   M=sum(r<<(8*i)for i,r in enumerate(A.rows(v)));origin=outer(X,q)^outer(q,X)^xor(outer(u,u)for u in U[1:]);byalpha=[]
   for alpha in sorted(D-{0}):
    aa=[a for a in f['all56_full_H_second_columns_a_up_to_H1_H2_exchange']if a^alpha in N];assert len(aa)==8 and{z for a in aa for z in(a,a^u0)}=={alpha^n for n in N}
    hs=[]
    for ai,a in enumerate(aa):
     gs=cols(u0,us,q,a,delta);h=dual(gs,M^origin)if generate else saved[fi,v]['by_alpha'][len(byalpha)][1][ai][1]
     assert 0<h<1<<64 and A.dot(h,M^origin)==1
     for ap in(a,a^u0):
      assert all(A.dot(h,g)==0 for g in cols(u0,us,q,ap,delta));npair+=len(gs)
     hs.append([a,h]);nleaf+=1
    byalpha.append([alpha,hs]);ncover+=16
   rows.append({'frame':fi,'v':v,'outside_point_support':sum(bits),'delta':delta,'U':U,'actual_Mv':M,'origin':origin,'by_alpha':byalpha})
 assert len(rows)==1344 and nleaf==75264 and npair==5795328 and ncover==150528
 assert dict(support)=={1:672,2:4032,3:4032,4:672,5:672}
 rawcount=raw();assert rawcount==1536
 maps=old['all28_actual_SEM_transports'];sems={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 assert len(maps)==28 and{r['SEM_input']for r in maps}==sems
 for r in maps:
  fw,iv=r['full_input_forward_images8'],r['full_input_inverse_images8'];assert A.lin(fw,X)==r['SEM_input']and A.rank(fw)==A.rank(iv)==8
  assert all(A.lin(fw,A.lin(iv,z))==A.lin(iv,A.lin(fw,z))==z for z in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)
 return {'scope':'Precise P4/H3 form: any actual rank-four common full G kernel has exactly two active selected P4 circuit columns; i0 may act or vanish. No full P4/H3 exclusion.',
 'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'canonical_x':X,'canonical_W_basis':WB,'all12_rank4_kernel_points':geom,
 'all_outside_support_counts':{str(k):v for k,v in sorted(support.items())},'all1344_frame_input_cases':rows,'complete_positive_affine_separators':nleaf,'all_generator_and_partner_pairings':npair,
 'all_full_a_lift_memberships':ncover,'raw_ordinary_polynomial_identities':rawcount,'fullH_support_for_P4_or_I5':[1,1,1],
 'free_point_one_covector_bits_by_outside_support':{'4':35,'5':42},'all28_actual_SEM_transports':maps,'transport_tensor_coefficients':14336,
 'no_G_rank7_or_noFLAG5_or_min6_premise':True,'no_boolean_square_reduction':True,'remaining_P2_and_i0optional':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute(a.freeze)
 if a.freeze:assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'P4H3_RANK4_G_KERNEL_P2_SUPPORT_PASS','source_sha256':sha(HERE/'verify.py'),'data_sha256':sha(HERE/'data.json'),'affine_separators':d['complete_positive_affine_separators'],'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
