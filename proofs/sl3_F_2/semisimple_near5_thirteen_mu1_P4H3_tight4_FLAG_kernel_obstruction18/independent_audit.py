"""Independent full FLAG-kernel six-frame cover and positive certificate audit."""
from pathlib import Path
from itertools import combinations,product
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DATA='cb4353ad5bd48629327f499ee64ba51a5d73a9d0a461be90697b712cc9950b8e'
SOURCE='60d5ba1cce6999f5d37e066c61eadf6123c8075baf19e84eea71c942219e1719'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('FLAG_generic_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(H.parents[2]/rel)==pin
 x,y=64,69;W=A.span([1,4,64,128]);D=A.span([1,4,128]);N=A.span(A.rows(x));Ay=A.span(A.rows(y));L=D&Ay;NY=N&Ay
 Sy={u^v for u in D for v in Ay};po=sorted(q for q in Sy if A.dot(q,y));assert len(po)==16
 My=A.xor(r<<(8*i)for i,r in enumerate(A.rows(y)))
 expected={tuple(z)for z in combinations(po,6)};cands=d['all8008_complete_full_B_six_subsets'];assert len(cands)==8008 and{tuple(z[0])for z in cands}==expected
 frames=set()
 for B,out in cands:
  if out[0]=='NONZERO_SUM':assert A.xor(B)>>out[1]&1
  elif out[0]=='EXTRA_RELATION':assert 0<out[1]<63 and not A.lin(B,out[1])
  elif out[0]=='GRAM_DIFFERS':assert(A.xor(A.outer(q,q)for q in B)^My)>>out[1]&1
  else:
   assert out[0]=='RETAINED_FULL_FRAME'and not A.xor(B)and A.rank(B)==5 and A.xor(A.outer(q,q)for q in B)==My
   frames.add(tuple(B))
 assert len(frames)==16 and frames==set(map(tuple,d['all16_full_B_six_circuit_Gram_frames']))
 expected={(a,b,a^b^na,b^nc,B)for a,b in product(L-{0},repeat=2)if a!=b for na,nc,B in product(NY,NY,frames)}
 seen=set();literal=0;minor=0
 for r in d['all1536_full_R_product_frames_and_negative_witnesses']:
  a,b,hab,hac=r['alpha'],r['beta'],r['hAB'],r['hAC'];B=r['BR'];aa=r['AR'];cc=r['CR'];key=a,b,hab,hac,tuple(B)
  assert key in expected and key not in seen;seen.add(key)
  assert aa==[q^hab for q in B]and cc==[q^hac for q in aa]
  assert all(A.rank(z)==5 and not A.xor(z)and all(A.dot(q,y)for q in z)for z in(aa,B,cc))
  if r['outcome']=='LITERAL_FIRST_PLANE_COEFFICIENT':
   u,v,w=r['inputs'];assert u in W and w in W and not A.dot(a,u)
   assert A.tau(u,v,w)==r['actual']and A.rcoef(aa,B,cc,u,v,w)==r['remainder']and r['actual']!=r['remainder'];literal+=1
  else:
   assert r['outcome']=='RANK_ONE_POSITIVE_TWO_MINOR';w=r['input_w'];assert w in W-A.span([x,y])and not A.dot(a,w)
   R=A.rrows(aa,B,cc,w);assert R==r['remainder_rows']
   assert{z['s_value']for z in r['all2_s_value_cases']}=={0,1}
   for z in r['all2_s_value_cases']:
    Q=[m^q^(n if z['s_value']else 0)for m,q,n in zip(A.rows(w),R,A.rows(x))];assert Q==z['full_matrix_rows']
    i,j,k,l=z['positive_two_minor'];assert i!=j and k!=l and((Q[i]>>k&1)*(Q[j]>>l&1))^((Q[i]>>l&1)*(Q[j]>>k&1))==1;minor+=1
 assert seen==expected and len(seen)==1536 and literal==1152 and minor==768
 sem={u for u in range(1,256)if A.rank(A.rows(u))==4 and A.mm(A.M[u],A.M[u])==A.M[u]}
 flag={u for u in range(1,256)if A.rank(A.rows(u))==4 and not A.mm(A.M[u],A.M[u])}
 target={(a,b)for a in sem for b in flag if not A.image(a,b)}
 trs=d['all84_actual_pairs_and_transports'];assert len(trs)==84 and{(r['SEM_x'],r['FLAG_y'])for r in trs}==target
 inner=set()
 for cols in product(range(1,8),repeat=3):
  if A.rank(cols)!=3:continue
  g=sum((cols[j]>>i&1)<<(3*i+j)for i,j in product(range(3),repeat=2));ic=[next(v for v in range(1,8)if A.lin(cols,v)==1<<j)for j in range(3)]
  gi=sum((ic[j]>>i&1)<<(3*i+j)for i,j in product(range(3),repeat=2));inner.add(tuple(A.COORD[A.mm(A.mm(g,m),gi)]for m in A.BS))
 assert len(inner)==168;cells=0
 for r in trs:
  a,b=r['SEM_x'],r['FLAG_y'];fw=r['forward_basis_images'];iv=r['inverse_basis_images'];assert tuple(fw)in inner and tuple(iv)in inner
  assert A.lin(fw,x)==a and A.lin(fw,y)==b and all(A.lin(iv,A.lin(fw,z))==A.lin(fw,A.lin(iv,z))==z for z in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.T[i][j][k];cells+=1
  pull=lambda q:sum(A.dot(q,iv[i])<<i for i in range(8));NN=A.span(A.rows(a));YY=A.span(A.rows(b));DD={pull(q)for q in D};LL=A.span(r['full_L_basis'])
  assert LL==DD&YY and set(r['full_N_intersect_AnnWy'])==NN&YY and len(NN&YY)==4
  l1,l2=r['full_L_basis'];RL=[(l2 if l1>>i&1 else 0)^(l1 if l2>>i&1 else 0)for i in range(8)]
  K=[m^q for m,q in zip(A.rows(b),RL)];assert K==r['unique_nonzero_Ny_alternator_rows']and A.rank(K)==2 and A.span(K)==NN&YY
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_P4H3_ALL_FLAG_KERNELS_OBSTRUCTION_PASS','subject_source_sha256':SOURCE,'subject_data_sha256':DATA,
  'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,
  'complete_full_B_candidates':8008,'complete_full_R_models':len(seen),'literal_coefficient_negatives':literal,
  'positive_two_minors':minor,'actual_transports':84,'actual_transport_cells':cells,
  'no_subject_or_subject_actual_helper_import':True,'primary_bytes_preserved':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
