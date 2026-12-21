"""Independent quotient/Gram/actual Ny calibration and full-output ordinary AB audit."""
from pathlib import Path
from itertools import product,combinations_with_replacement,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='62ffde31732a18e1d4b57c433babd63d5f3d4686c82aa6b353b8c8f537bc7ad2';SOURCE='336f49e09d62c753504001208ca39235cc64d7bbe5b8c7672137594ea322e960';ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bas(A,vs):
 out=[]
 for z in sorted(vs):
  if A.rank(out+[z])>len(out):out.append(z)
 return out
def img(A,u,v):return sum(A.tr(u,v,1<<j)<<j for j in range(8))
def outer(a,b,n=8):return[b if a>>i&1 else 0 for i in range(n)]
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('generic_six_circuit_actual_independent',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 qc=d['all31_even_nonzero_kernel_quotient_calibrations'];assert len(qc)==31 and{r['kernel_word_b']for r in qc}=={b for b in range(1,64)if not b.bit_count()%2}
 nq=0
 for r in qc:
  b=r['kernel_word_b'];C=r['canonical_full_rank5_columns'];assert len(C)==6 and A.rank(C)==5 and{z for z in range(1,64)if not A.lin(C,z)}=={b}
  aa=[j for j in range(6)if b>>j&1];ii=[j for j in range(6)if not b>>j&1];assert r['inactive_indices']==ii and r['active_span_rank']==len(aa)-1
  P0=A.span([C[j]for j in aa]);assert len(P0)==1<<(len(aa)-1)
  ex=[[q,A.lin([C[j]for j in ii],q)]for q in range(1,1<<len(ii))];assert ex==r['all_nonzero_inactive_quotient_classes']and all(z not in P0 for q,z in ex);nq+=len(ex)
 C0=d['canonical_six_circuit_columns5'];G=d['canonical_six_circuit_Gram_rows5'];assert C0==[1,2,4,8,16,31]and G==[31^(1<<i)for i in range(5)]
 assert{z for z in range(1,32)if all(not A.dot(row,z)for row in G)}=={31}
 det=0
 for pi in permutations(range(4)):
  z=1
  for i,j in enumerate(pi):z&=G[i]>>j&1
  det^=z
 assert det==1
 for h in range(32):assert[xor(outer(c^h,c,5)[i]for c in C0)for i in range(5)]==G
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 pairs={(x,y)for x in sems for y in A.radical(x)-{0,x}if A.rank(A.rows(y))==4};records=d['all252_actual_kernel_records'];assert len(records)==252 and{(r['SEM_input'],r['kernel_y'])for r in records}==pairs
 images=certs=models=abtrials=0;mon=list(combinations_with_replacement(range(4),2))
 for r in records:
  x,y=r['SEM_input'],r['kernel_y'];W=set(A.radical(x));WB=r['W_basis'];assert A.span(WB)==W
  N=set(A.span(A.rows(x)));D=set(A.span(bas(A,{img(A,u,v)for u,v in product(W,repeat=2)})));Ay=set(A.span(A.rows(y)));L=r['L_basis'];Ny=r['Ny_basis'];assert A.span(L)==D&Ay and A.span(Ny)==N&Ay and len(L)==len(Ny)==2
  RL=[a^b for a,b in zip(outer(L[0],L[1]),outer(L[1],L[0]))];K0=[a^b for a,b in zip(A.rows(y),RL)];NK=[a^b for a,b in zip(outer(Ny[0],Ny[1]),outer(Ny[1],Ny[0]))]
  assert RL==r['full_L_alternator_rows']and K0==NK==r['unique_nonzero_Ny_alternator_K0_rows']and A.rows(y)==r['actual_My_rows']
  for MM,key in[(RL,'positive_L_two_minor'),(K0,'positive_K0_two_minor')]:
   i,j,k,l=r[key];assert 0<=i<j<8 and 0<=k<l<8 and((MM[i]>>k&1)*(MM[j]>>l&1))^((MM[i]>>l&1)*(MM[j]>>k&1))==1;certs+=1
  for w in W:assert img(A,y,w)==((L[1]if A.dot(L[0],w)else 0)^(L[0]if A.dot(L[1],w)else 0));images+=1
  outs=[img(A,y,w)for w in WB];expected={}
  # A nonzero ordinary scalar coefficient determines the ENTIRE eight-bit
  # candidate output delta. This covers all256 outputs without assuming D.
  for hd,alpha,beta in product(sorted(A.span(L)),sorted(D-{0}),sorted(D-{0})):
   hv=[A.dot(hd,w)for w in WB];av=[A.dot(alpha,w)for w in WB];bv=[A.dot(beta,w)for w in WB]
   lhs=tuple((outs[i]if not hv[i]else 0)if i==j else((outs[j]if hv[i]else 0)^(outs[i]if hv[j]else 0))for i,j in mon)
   sc=[av[i]*bv[i]if i==j else(av[i]*bv[j])^(av[j]*bv[i])for i,j in mon];assert any(sc)
   delta=lhs[next(i for i,z in enumerate(sc)if z)];abtrials+=1
   if lhs!=tuple(delta if z else 0 for z in sc):continue
   assert alpha in A.span(L)-{0}and beta in A.span(L)-{0,alpha}and hd==alpha^beta==delta
   expected[alpha,beta]=delta
  zs=r['all6_ordinary_AB_translation_factorizations'];assert len(zs)==6 and{(z['alpha_full_D_section'],z['beta_full_D_section'])for z in zs}==set(expected)
  for z in zs:
   a,b=z['alpha_full_D_section'],z['beta_full_D_section'];dd=expected[a,b];assert z['exact_full_CH1_plus_CH2']==dd and set(z['all4_full_AB_translation_h_lifts'])=={dd^n for n in N&Ay}and len(z['all4_full_AB_translation_h_lifts'])==4;models+=1
 assert images==4032 and certs==504 and models==1512 and abtrials==49392 and nq==270
 out={'status':'P4H3_SIX_CIRCUIT_ZERO_KY_FULL_TRANSLATION_INDEPENDENT_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'even_kernel_models':31,'inactive_quotient_nonzero_classes':nq,'canonical_Gram_translation_controls':32,'actual_pairs':252,'actual_positive_two_minors':certs,'actual_W_image_checks':images,'ordinary_AB_physical_four_variable_scalar_candidates':abtrials,'all256_full_output_values_covered_by_nonzero_coefficient':True,'AB_factorizations':models,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
