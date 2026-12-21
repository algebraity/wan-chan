"""Independent actual matrix/circuit audit using packed 3x3 reconstruction.

No subject verifier or its actual helper is imported.
"""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DATA='81283479369feb1e02d7e7db108c154409fb2b149d1b929e95e039291049d32d'
SOURCE='7a420040fddb700aae5ac0b4327c89e166ff7decb9162cefb5ed8cb3bf33b8e3'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')}
 helper=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(helper)==HELP
 sp=importlib.util.spec_from_file_location('packed_own_peer_algebra',helper);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 def add(mats):return[A.xor(z)for z in zip(*mats)]
 def outer(a,b,n=8):return[b if a>>i&1 else 0 for i in range(n)]
 def positive(rows,cert,n):
  ii,jj=cert;assert len(ii)==len(jj)==n and len(set(ii))==len(set(jj))==n
  cut=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(jj))for i in ii]
  assert A.rank(cut)==n
 controls=d['all168_ordered_rank3_four_circuits'];expected={cols+(A.xor(cols),)for cols in product(range(1,8),repeat=3)if A.rank(cols)==3}
 assert len(controls)==168 and{tuple(r['four_active_full_columns'])for r in controls}==expected
 translations=0
 for r in controls:
  cc=r['four_active_full_columns'];G=add([outer(c,c,3)for c in cc]);assert G==r['rank2_Gram_rows']and A.rank(G)==2
  assert all(not(G[i]>>i&1)for i in range(3));positive(G,r['positive_two_minor'],2)
  for h in range(8):assert add([outer(c^h,c,3)for c in cc])==G;translations+=1
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 flag={y for y in range(1,256)if A.rank(A.rows(y))==4 and not A.mm(A.M[y],A.M[y])}
 expected={(x,y)for x in sem for y in flag if not A.image(x,y)}
 rr=d['all84_actual_SEM_FLAG_matrix_obstructions'];assert len(rr)==84 and{(r['SEM_x'],r['FLAG_y'])for r in rr}==expected
 Dcache={};images=0;positive4=0
 for r in rr:
  x,y=r['SEM_x'],r['FLAG_y'];Mx=A.rows(x);My=A.rows(y);assert Mx==r['actual_Mx_rows']and My==r['actual_My_rows']
  W={v for v in range(256)if not A.image(x,v)};N=A.span(Mx);Ay=A.span(My)
  if x not in Dcache:Dcache[x]=A.span(list({A.image(u,v)for u,v in product(W,repeat=2)}))
  D=Dcache[x];L=A.span(r['full_L_basis']);assert len(D)==8 and D&N=={0}and L==D&Ay and len(L)==4
  assert {A.image(y,w)for w in W}==L;images+=len(W)
  l1,l2=r['full_L_basis'];R=add([outer(l1,l2),outer(l2,l1)]);assert R==r['unique_alternating_R_rows']
  positive(R,r['R_positive_two_minor'],2);assert A.rank(R)==2
  K=[a^b for a,b in zip(My,R)];assert K==r['forced_K_rows'];positive(K,r['K_positive_two_minor'],2)
  two=r['K_explicit_two_products'];assert len(two)==2 and all(a in N and c in N for a,c in two)
  assert add([outer(a,c)for a,c in two])==K
  comp=[a^b for a,b in zip(Mx,K)];assert comp==r['actual_Mx_plus_K_rows'];positive(comp,r['positive_four_minor'],4);positive4+=1
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_SEM_FLAG_TIGHT_FRAME_COMPLEMENT_PASS',
  'subject_source_sha256':SOURCE,'subject_data_sha256':DATA,'audit_source_sha256':sha(H/'independent_audit.py'),
  'packed_actual_helper_sha256':HELP,'ordered_circuits':168,'full_translation_controls':translations,
  'actual_pairs':84,'full_W_image_checks':images,'positive_four_minors':positive4,
  'no_subject_or_subject_actual_helper_import':True,'primary_bytes_preserved':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
