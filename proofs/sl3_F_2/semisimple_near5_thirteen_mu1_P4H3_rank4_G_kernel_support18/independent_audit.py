"""Independent full-coordinate rank-four-kernel support audit, Agent2."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DPIN='0304fadd65a5f7670a061bd3c39ea9720fcea75a891b46ec07927910685d805a'
VPIN='6ad0170c76ed82748d68c9109352c9ff69ca588a60d913f3efbf2604027b8881'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xx(vs):
 r=0
 for v in vs:r^=v
 return r
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def module(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m

def ordinary_raw(V):
 pp=V.polyprod
 vs=[[1<<(off+i)for i in range(8)]for off in(0,8,16,24,32,40,48,56)]
 e,s,c,a,*U=vs;count=0
 for delta in range(2):
  for eps in range(8):
   if eps.bit_count()%2!=delta:continue
   for zeta in(3,5,6):
    for i,j in product(range(8),repeat=2):
     left=pp(e[i],U[0][j])if delta else 0
     for k in range(3):
      left ^= pp(s[i]^U[k+1][i]^((eps>>k&1)*U[0][i])^((zeta>>k&1)*a[i]),c[j]^U[k+1][j])
     left ^= pp(s[i],c[j])
     q=xx(u[i]for u in U[1:])^delta*U[0][i]
     right=(pp(e[i],U[0][j])if delta else 0)^pp(s[i],xx(u[j]for u in U[1:]))^pp(q,c[j])^xx(pp(u[i],u[j])for u in U[1:])
     right ^= pp(U[0][i],xx(U[k+1][j]for k in range(3)if eps>>k&1))^pp(a[i],xx(U[k+1][j]for k in range(3)if zeta>>k&1))
     assert left==right;count+=1
 return count

def literal(U,a,delta,ps):
 e,s,c,h0,h1,h2=ps;u0=U[0];eps=delta;zeta=3
 AI=[e]+[s^U[j+1]^((eps>>j&1)*u0)^((zeta>>j&1)*a)for j in range(3)]+[s]
 CI=[u0]+[c^U[j+1]for j in range(3)]+[c]
 CH=[h0^(U[1]if delta else 0),h1^U[1]^U[2],h2]
 return xx(outer(ai,ci)for k,(ai,ci)in enumerate(zip(AI,CI))if k or delta)^xx(outer(ai,ci)for ai,ci in zip([u0,a,a^u0],CH))

def main():
 st=time.monotonic();assert sha(H/'data.json')==DPIN and sha(H/'verify.py')==VPIN
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 af=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py';assert sha(af)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 A=module('r4support_actual_alternate',af)
 V=module('r4support_independent_polynomial_helper',P/'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel_obstruction18/independent_audit.py')
 assert sha(P/'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel_obstruction18/independent_audit.py')=='fcdf09226b75a21d9c070df2b1aac0af1443366281eb05bf319a739a97b2fde4'
 old=json.loads((P/'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json').read_text())
 X=64;W=A.span([1,4,64,128]);N=A.span(A.rows(X));D=A.span([1,4,128]);AX=[1,2,4,8,16,32,128]
 points=[v for v in range(1,256)if v not in W and all(not A.dot(v,q)for q in D)and A.rank(A.rows(v))==4]
 assert len(points)==12 and points==[r['v']for r in d['all12_rank4_kernel_points']]
 for r in d['all12_rank4_kernel_points']:
  v=r['v'];rad={w for w in range(256)if not A.image(v,w)}
  assert sorted(rad&W)==r['radical_intersection_W']and len(rad&W)==4
  assert A.rank(list(N)+A.rows(v))==r['N_union_AnnWv_rank']==6
 expected={};support=Counter()
 for fi,f in enumerate(old['all840_unordered_P4_outside_B_frames']):
  B=f['outside_B_columns_i0_P1_P2_P3_P4']
  for v in points:
   bits=[A.dot(b,v)for b in B];support[sum(bits)]+=1;assert xx(bits[1:])==0 and any(bits)
   if bits[1:]==[1]*4:expected[fi,v]=bits[0]
 assert len(expected)==1344 and support=={1:672,2:4032,3:4032,4:672,5:672}
 assert {int(k):v for k,v in d['all_outside_support_counts'].items()}==dict(support)
 recs=d['all1344_frame_input_cases'];assert len(recs)==1344 and {(r['frame'],r['v'])for r in recs}==set(expected)
 leaves=pairings=rawgeneratorchecks=0;perdelta=Counter()
 for rec in recs:
  fi,v=rec['frame'],rec['v'];delta=expected[fi,v];assert delta==rec['delta']and rec['outside_point_support']==4+delta
  f=old['all840_unordered_P4_outside_B_frames'][fi];U=f['actual_dual_columns_u0_u1_u2_u3'];assert U==rec['U']
  u0=U[0];us=xx(U[1:]);q=us^(u0 if delta else 0);assert q==A.image(X,v)
  M=sum(A.image(v,1<<i)<<(8*i)for i in range(8));assert M==rec['actual_Mv']
  origin=outer(X,q)^outer(q,X)^xx(outer(u,u)for u in U[1:]);assert origin==rec['origin']
  assert {z[0]for z in rec['by_alpha']}==D-{0}and len(rec['by_alpha'])==7
  for alpha,hh in rec['by_alpha']:
   reps=[a for a in f['all56_full_H_second_columns_a_up_to_H1_H2_exchange']if a^alpha in N]
   assert [r[0]for r in hh]==reps and len(reps)==8 and {ap for a in reps for ap in[a,a^u0]}=={alpha^n for n in N}
   for a,h in hh:
    assert 0<h<1<<64 and A.dot(h,M^origin)==1
    for partner in[a,a^u0]:
     gens=([outer(n,u0)for n in AX]if delta else[])+[outer(n,us)for n in AX]+[outer(q,n)for n in AX]+[outer(u0,n)for n in AX]+[outer(partner,n)for n in AX]+[outer(partner^u0,n)for n in AX]
     assert len(gens)==35+7*delta and all(not A.dot(h,g)for g in gens);pairings+=len(gens)
    leaves+=1;perdelta[delta]+=1
   # Original-factor affine converse calibration for one a at EVERY frame/input/alpha.
   a=reps[0];assert literal(U,a,delta,[X]*6)==origin
   gens=([outer(n,u0)for n in AX]if delta else[])+[outer(n,us)for n in AX]+[outer(q,n)for n in AX]+[outer(u0,n)for n in AX]+[outer(a,n)for n in AX]+[outer(a^u0,n)for n in AX]
   gi=0
   for k in range(0 if delta else 1,6):
    for n in AX:
     ps=[X]*6;ps[k]^=n
     assert literal(U,a,delta,ps)^origin==gens[gi];gi+=1;rawgeneratorchecks+=1
 assert leaves==75264 and pairings==5795328 and perdelta=={0:37632,1:37632}
 assert ordinary_raw(V)==1536
 for r in d['all28_actual_SEM_transports']:
  fw,iv=r['full_input_forward_images8'],r['full_input_inverse_images8']
  assert A.lin(fw,X)==r['SEM_input']and all(A.lin(iv,A.lin(fw,z))==z for z in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.dot(A.image(fw[i],fw[j]),fw[k])==A.dot(A.image(1<<i,1<<j),1<<k)
 out={'status':'INDEPENDENT_RANK4_G_KERNEL_P2_SUPPORT_PASS','subject_data_sha256':DPIN,'subject_source_sha256':VPIN,
      'audit_source_sha256':sha(H/'independent_audit.py'),'complete_frame_input_cases':1344,'all_affine_separators':leaves,
      'full_generator_partner_pairings':pairings,'literal_original_factor_generator_checks':rawgeneratorchecks,
      'ordinary_raw_coefficients':1536,'outside_support_census':dict(support),'actual_transport_coefficients':14336,
      'remaining_supports_retained':[2,3],'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
