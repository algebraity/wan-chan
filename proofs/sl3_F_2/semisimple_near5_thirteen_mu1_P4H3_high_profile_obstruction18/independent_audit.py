"""Independent packed-3x3 reconstruction, exhaustive full-frame cover and positive leaves.

No subject source or actual helper is imported. Highest-pivot elimination and
full packed coefficient evaluation differ from the subject implementation.
"""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,json,time
H=Path(__file__).resolve().parent
DATA='18023df243c4faa84fed87a6372de3829f805ee4097ed779ba5725b6165af61b'
SOURCE='2439f93e4f19630016126ae6dc70fb9d77d6a5b922944278ada016e02450e164'
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def lin(bs,u):return xor(b for i,b in enumerate(bs)if u>>i&1)
def span(bs):return{lin(bs,u)for u in range(1<<len(bs))}
def rank(bs):
 piv={}
 for q in bs:
  while q:
   i=q.bit_length()-1
   if i in piv:q^=piv[i]
   else:piv[i]=q;break
 return len(piv)
def mm(a,b):return sum((sum(((a>>(3*i+k))&1)*((b>>(3*k+j))&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return sum((a>>i)&1 for i in(0,4,8))%2
M=[lin(BS,u)for u in range(256)];COORD={m:u for u,m in enumerate(M)}
T=[[[tr(mm(mm(BS[i],BS[j])^mm(BS[j],BS[i]),BS[k]))for k in range(8)]for j in range(8)]for i in range(8)]
def image(a,b):return xor(sum(T[i][j][k]<<k for k in range(8))for i,j in product(range(8),repeat=2)if a>>i&1 and b>>j&1)
def tau(a,b,c):return dot(image(a,b),c)
def rows(a):return[image(a,1<<i)for i in range(8)]
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def rcoef(aa,bb,cc,u,v,w):return sum(dot(a,u)*dot(b,v)*dot(c,w)for a,b,c in zip(aa,bb,cc))%2
def rrows(aa,bb,cc,u):
 mat=xor(outer(b,c)for a,b,c in zip(aa,bb,cc)if dot(a,u))
 return[(mat>>(8*i))&255 for i in range(8)]
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('verify.py','data.json','verification.json')};d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(H.parents[2]/rel)==pin
 x,y=64,69;W=span([1,4,64,128]);N=span(rows(x));Ay=span(rows(y));D=span([1,4,128]);Sy={a^b for a in D for b in Ay};po={q for q in Sy if dot(q,y)}
 assert len(Sy)==32 and len(po)==16 and N==span([2,8,16,32])
 assert span(rows(128))&span(rows(192))==span([1,4])
 My=xor(r<<(8*i)for i,r in enumerate(rows(y)))
 expected_h={(alpha,alpha^5^n)for alpha in(128,133)for n in N&Ay}
 assert{(r['alpha'],r['h'])for r in d['all8_h_cases_and_complete8008_six_frame_candidates']}==expected_h
 circuitsets=set();census=Counter();candidate_tests=0
 for r in d['all8_h_cases_and_complete8008_six_frame_candidates']:
  alpha,h=r['alpha'],r['h'];special={1^h,4^h}
  assert set(r['special_BR_pair'])==special and special<=po
  allrest={tuple(s)for s in combinations(sorted(po-special),4)}
  stored={tuple(z[0]):z[1]for z in r['all1001_other_four_candidates']}
  assert len(stored)==1001 and set(stored)==allrest
  retained=set()
  for rest,out in stored.items():
   B=sorted(special|set(rest));word=out[0];candidate_tests+=1
   if word=='NONZERO_FULL_COLUMN_SUM':assert xor(B)>>out[1]&1
   elif word=='EXTRA_FULL_COLUMN_RELATION':assert 0<out[1]<63 and not lin(B,out[1])
   elif word=='GRAM_COEFFICIENT_DIFFERS':assert(xor(outer(b,b)for b in B)^My)>>out[1]&1
   else:
    assert word=='RETAINED_COMPLETE_FULL_SIX_FRAME'and not xor(B)and rank(B)==5 and xor(outer(b,b)for b in B)==My
    retained.add(tuple(B));circuitsets.add((alpha,h,tuple(B)))
   census[word]+=1
  assert len(retained)==2 and retained==set(map(tuple,r['all2_six_frames']))
 assert candidate_tests==8008 and len(circuitsets)==16
 keys=set();posminors=0;literal=0
 for r in d['all32_complete_R_product_frames_and_negative_witnesses']:
  alpha,h,t=r['alpha'],r['h'],r['C_equals_A_plus_t_beta'];B=r['BR'];aa=r['AR'];cc=r['CR']
  assert(alpha,h,tuple(B))in circuitsets and t in(0,1)
  key=alpha,h,tuple(B),t;assert key not in keys;keys.add(key)
  assert aa==[q^h for q in B]and cc==[q^(5 if t else 0)for q in aa]
  assert all(rank(z)==5 and not xor(z)for z in(aa,B,cc))and all(dot(c,y)for c in cc)
  if r['outcome']=='FIRST_PLANE_COEFFICIENT':
   u,v,w=r['inputs'];assert u in W and not dot(alpha,u)and w in W
   assert tau(u,v,w)==r['actual_coefficient']and rcoef(aa,B,cc,u,v,w)==r['remainder_coefficient']
   assert r['actual_coefficient']!=r['remainder_coefficient'];literal+=1
  else:
   assert r['outcome']=='RANK_ONE_MATRIX_HAS_POSITIVE_TWO_MINOR'
   w=r['input_w'];assert w in W-span([x,y])and not dot(alpha,w)
   R=rrows(aa,B,cc,w);assert R==r['remainder_matrix_rows']
   assert{z['unknown_s_value']for z in r['all2_scalar_cases']}=={0,1}
   for z in r['all2_scalar_cases']:
    bit=z['unknown_s_value'];Q=[a^b^(c if bit else 0)for a,b,c in zip(rows(w),R,rows(x))]
    assert Q==z['full_matrix_rows'];i,j,k,l=z['positive_two_by_two_minor']
    assert i!=j and k!=l and(dot(Q[i],1<<k)*dot(Q[j],1<<l))^(dot(Q[i],1<<l)*dot(Q[j],1<<k))==1
    posminors+=1
 assert keys=={(a,h,B,t)for a,h,B in circuitsets for t in(0,1)}and literal==28 and posminors==8
 # Recover every actual inner action independently from all168 packed GL3 matrices.
 maps=set()
 for cols in product(range(1,8),repeat=3):
  if rank(cols)!=3:continue
  g=sum(((cols[j]>>i)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
  ic=[next(v for v in range(1,8)if lin(cols,v)==1<<j)for j in range(3)]
  gi=sum(((ic[j]>>i)&1)<<(3*i+j)for i,j in product(range(3),repeat=2));assert mm(g,gi)==273==mm(gi,g)
  maps.add(tuple(COORD[mm(mm(g,m),gi)]for m in BS))
 assert len(maps)==168
 sems={u for u in range(1,256)if rank(rows(u))==4 and mm(M[u],M[u])==M[u]}
 flags={u for u in range(1,256)if rank(rows(u))==4 and mm(M[u],M[u])==0}
 expected={(a,b)for a in sems for b in flags if not image(a,b)}
 stored=d['all84_actual_SEM_FLAG_transports'];assert len(stored)==84 and{(r['SEM_input'],r['FLAG_input'])for r in stored}==expected
 transportcells=0
 for r in stored:
  fw=r['forward_input_basis_images'];iv=r['inverse_input_basis_images'];a,b=r['SEM_input'],r['FLAG_input']
  assert tuple(fw)in maps and tuple(iv)in maps and lin(fw,x)==a and lin(fw,y)==b
  assert all(lin(iv,lin(fw,u))==lin(fw,lin(iv,u))==u for u in range(256))
  for i,j,k in product(range(8),repeat=3):assert tau(fw[i],fw[j],fw[k])==T[i][j][k];transportcells+=1
  EE={lin(fw,e)for e in span([5,64,128])};assert span(r['middle_E_basis'])==EE
  beta=r['selected_beta_full_section'];assert all(dot(beta,fw[i])==dot(5,1<<i)for i in range(8))
  zs=r['two_tight_SEM_points'];assert len(zs)==2 and all(z in sems and z in EE for z in zs)and zs[0]^zs[1]==a
  JJ=span(rows(zs[0]))&span(rows(zs[1]));special={q for q in JJ if dot(q,b)}
  assert special==set(r['exact_full_special_pair'])and len(special)==2 and xor(special)==beta
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_HIGH_MIDDLE_PROFILE3_FULL_OBSTRUCTION_PASS',
  'subject_source_sha256':SOURCE,'subject_data_sha256':DATA,'audit_source_sha256':sha(H/'independent_audit.py'),
  'complete_full_B_candidates':candidate_tests,'complete_R_product_frames':len(keys),
  'literal_negatives':literal,'positive_two_minors':posminors,'actual_transports':84,
  'independently_recovered_inner_GL3_actions':168,'actual_transport_cells':transportcells,
  'no_subject_or_actual_helper_import':True,'primary_bytes_preserved':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
