"""Separate literal actual geometry/physical ordinary coefficients/full-N preimages."""
from pathlib import Path
from itertools import product,combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='011d2cbc64267cce100874c60b0802ff01f79aa9bdb99023798c05e11332b22b';SOURCE='b712a538923c048cf090a2fdd493ed7fb46bf0ddd4ceec4020cf5a69a30acd90';ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bas(A,vs):
 b=[]
 for z in sorted(vs):
  if A.rank(b+[z])>len(b):b.append(z)
 return b
def img(A,u,v):return sum(A.tr(u,v,1<<j)<<j for j in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 s=importlib.util.spec_from_file_location('generic_common_actual_independent',af);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 near=[]
 for a,c in product(range(64),repeat=2):
  if a.bit_count()not in(5,6)or c.bit_count()not in(5,6)or a==c==63:continue
  aa,cc=(c,a)if a==63 else(a,c);om=next(i for i in range(6)if not aa>>i&1)
  out='UNIT_FULL_COLUMN_RELATION_FORCES_ZERO_ORIGINAL_G_FACTOR'if cc>>om&1 else'SHARED_FIVE_SUPPORT_BALANCED_SEM13_OR_FLAG_LIVE14_CONTRADICTION'
  assert cc>>om&1 or aa==cc
  near.append({'A_point_word':a,'C_point_word':c,'forced_nonzero_B_point_word':1<<om,'outcome':out})
 assert len(near)==48 and near==d['all48_near_five_outer_word_cases']
 words=[]
 for b in range(64):
  o='NONZERO_EVEN_WORD_REQUIRED'if not b or b.bit_count()%2 else'EXACT_COMMON_FULL_A_C_PAIR_MERGE_GIVES_SEM_LIVE_AT_MOST12'if b.bit_count()==2 else'RETAINED'
  words.append({'B_R_y_word':b,'weight':b.bit_count(),'outcome':o})
 assert words==d['all64_middle_point_words']
 nm=[];nchecks=0
 for mu,lam,dv,bn in product(range(1,8),range(8),range(1,16),range(16)):
  coefficients=[(dv if lam>>i&1 else 0)^(bn if mu>>i&1 else 0)for i in range(3)];good=coefficients==[0]*3
  assert good==((not lam and not bn)or(lam==mu and bn==dv));nchecks+=1
  if good:nm.append({'mu_bits':mu,'lambda_bits':lam,'nonzero_dv_N_bits':dv,'b_N_bits':bn})
 assert nchecks==13440 and nm==d['all210_full_N_preimage_models']and len(nm)==210
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected={(x,y)for x in sems for y in A.radical(x)-{0,x}if A.rank(A.rows(y))==4}
 rr=d['all252_common_point_records'];assert len(rr)==252 and{(r['SEM_input'],r['kernel_y'])for r in rr}==expected
 mon=list(combinations_with_replacement(range(4),2));comps=images=models=tuples=hlifts=0
 for r in rr:
  x,y=r['SEM_input'],r['kernel_y'];W=set(A.radical(x));WB=r['W_basis'];assert A.span(WB)==W
  D=set(A.span(bas(A,{img(A,u,v)for u,v in product(W,repeat=2)})));N=set(A.span(A.rows(x)));Ay=set(A.span(A.rows(y)));Ls=D&Ay;L=r['L_basis'];assert len(Ls)==4 and A.span(L)==Ls and len(N&Ay)==4
  assert len(r['all15_nonzero_dv_full_values'])==15 and set(r['all15_nonzero_dv_full_values'])==N-{0}
  for w in W:assert img(A,y,w)==((L[1]if A.dot(L[0],w)else 0)^(L[0]if A.dot(L[1],w)else 0));images+=1
  outs=[img(A,y,w)for w in WB];ex={}
  for hd,alpha,mu,beta in product(sorted(Ls),sorted(D-{0}),sorted(D),sorted(D-{0})):
   hv=[A.dot(hd,w)for w in WB];av=[A.dot(alpha,w)for w in WB];mv=[A.dot(mu,w)for w in WB]
   lhs=tuple((outs[i]if not hv[i]else 0)if i==j else((outs[j]if hv[i]else 0)^(outs[i]if hv[j]else 0))for i,j in mon)
   sc=[av[i]*mv[i]if i==j else(av[i]*mv[j])^(av[j]*mv[i])for i,j in mon];rhs=tuple(beta if z else 0 for z in sc);comps+=1
   if lhs!=rhs:continue
   assert hd==beta and beta in Ls-{0} and alpha in Ls-{0,beta} and mu==alpha^beta;ex[alpha,beta,mu]=hd
  zs=r['all6_ordinary_full_D_factorizations'];assert len(zs)==6 and{(z['alpha_full_D_section'],z['beta_full_D_section'],z['mu_full_D_section'])for z in zs}==set(ex)
  ix=next(i for i in range(16)if A.lin(WB,i)==x);iy=next(i for i in range(16)if A.lin(WB,i)==y);oneforms=[q for q in range(16)if A.dot(q,ix)and not A.dot(q,iy)]
  for z in zs:
   a,b,m=z['alpha_full_D_section'],z['beta_full_D_section'],z['mu_full_D_section'];hh={b^n for n in N&Ay};assert len(hh)==4 and set(z['translation_h_full_lifts'])==hh;hlifts+=len(hh)
   mw=sum(A.dot(m,w)<<i for i,w in enumerate(WB));ts={p for p in product(oneforms,repeat=4)if A.rank(p)==3 and p[2]^p[3]==mw and p[0]in(p[2],p[3])}
   assert len(ts)==16 and len(z['all16_outside_C_restriction_tuples'])==16 and{tuple(p)for p in z['all16_outside_C_restriction_tuples']}==ts;tuples+=len(ts);models+=1
 assert comps==395136 and images==4032 and models==1512 and tuples==24192 and hlifts==6048
 out={'status':'P4H3_COMMON_POINT_FULL_DIAGONAL_INDEPENDENT_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'near_supports':48,'middle_words':64,'full_N_tests':nchecks,'full_N_solutions':len(nm),'actual_pairs':252,'full_image_checks':images,'four_physical_variable_ordinary_comparisons':comps,'factorizations':models,'translation_preimages':hlifts,'C_restriction_tuples':tuples,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
