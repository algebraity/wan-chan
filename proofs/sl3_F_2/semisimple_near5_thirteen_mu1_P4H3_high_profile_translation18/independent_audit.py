"""Independent physical4-variable ordinary diagonal and full-lift audit."""
from pathlib import Path
from itertools import product,combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='498cf85793808bd3a1e64a46eb8a425dd80e4fe3119edb7ae0a01cd6d517caa6';SOURCE='54f9187d36d4b22817eff834c0b70744bd41a432d0ddad651b9a57a56bf3b9d5';ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bas(A,vs):
 out=[]
 for q in sorted(vs):
  if A.rank(out+[q])>len(out):out.append(q)
 return out
def img(A,u,v):return sum(A.tr(u,v,1<<j)<<j for j in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('translation_independent_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 matrices={v:A.rows(v)for v in range(1,256)};sems={v for v in matrices if A.rank(matrices[v])==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 flags={v for v in matrices if A.rank(matrices[v])==4 and not any(A.mul(A.mat(v),A.mat(v)))}
 expected={(x,y)for x in sems for y in flags if A.tr(x,y,1)==0 and all(not A.tr(x,y,1<<i)for i in range(8))}
 assert len(expected)==84
 records=d['all84_actual_SEM_FLAG_pair_records'];assert len(records)==84 and{(r['SEM_input'],r['FLAG_kernel_y'])for r in records}==expected
 comparisons=matching=preimages=liftcount=identities=0
 for r in records:
  x,y=r['SEM_input'],r['FLAG_kernel_y'];WB=r['W_basis'];W=set(A.radical(x));Wy=set(A.radical(y));N=set(A.span(matrices[x]));Ay=set(A.span(matrices[y]))
  assert A.span(WB)==W and W&Wy==A.span([x,y])
  D=A.span(bas(A,{img(A,w,z)for w,z in product(W,repeat=2)}));Lset=D&Ay;L=r['full_rank2_image_basis_L'];assert A.span(L)==Lset and len(Lset)==4
  l1,l2=L;Sy=A.span(bas(A,D|Ay));assert len(Sy)==32 and Sy&Ay==Ay and len(N&Ay)==4
  for w in W:
   assert img(A,y,w)==((l2 if A.dot(l1,w)else 0)^(l1 if A.dot(l2,w)else 0));identities+=1
  mon=list(combinations_with_replacement(range(4),2));assert len(mon)==10
  outputs=[img(A,y,w)for w in WB]
  expected_models={}
  for hb,ab,bb in product(range(4),range(1,4),range(1,4)):
   h=A.lin(L,hb);a=A.lin(L,ab);b=A.lin(L,bb)
   hv=[A.dot(h,w)for w in WB];av=[A.dot(a,w)for w in WB];bv=[A.dot(b,w)for w in WB]
   # Actual4-variable coefficient vectors retain all square positions.
   lhs=tuple((outputs[i]if not hv[i]else 0)if i==j else((outputs[j]if hv[i]else 0)^(outputs[i]if hv[j]else 0))for i,j in mon)
   sc=[av[i]*bv[i]if i==j else(av[i]*bv[j])^(av[j]*bv[i])for i,j in mon]
   matches=[]
   for dc in range(256):
    rhs=tuple(dc if c else 0 for c in sc)
    if rhs==lhs:matches.append(dc)
    comparisons+=1
   if matches:
    assert hb and ab!=bb and ab^bb==hb and matches==[h]
    expected_models[hb,ab,bb]=h;matching+=1
  rr=r['all6_diagonal_factorizations'];assert len(rr)==6 and{(z['h_W_bits'],z['alpha_L_bits'],z['beta_L_bits'])for z in rr}==set(expected_models)
  for z in rr:
   key=z['h_W_bits'],z['alpha_L_bits'],z['beta_L_bits'];dc=expected_models[key];assert z['full_dC_CH1_plus_CH2']==dc
   hl={h for h in Ay if all(A.dot(h,w)==A.dot(dc,w)for w in WB)};assert len(hl)==4 and set(z['all4_full_translation_h_lifts'])==hl and hl=={dc^n for n in N&Ay};liftcount+=len(hl)
   pairs={(c,c^dc)for c in range(256)if A.dot(c,x)};assert len(pairs)==128 and{tuple(v)for v in z['all128_full_CH1_CH2_pairs']}==pairs and len(z['all128_full_CH1_CH2_pairs'])==128
   assert all(A.dot(c,x)and A.dot(e,x)for c,e in pairs);preimages+=len(pairs)
 assert comparisons==774144 and matching==504 and preimages==64512 and liftcount==2016 and identities==1344
 words=[]
 for q in range(64):
  if not q or q.bit_count()%2:o='NONZERO_EVEN_WORD_REQUIRED'
  elif q.bit_count()==2:o='COMMON_FULL_A_B_PAIR_MERGE_REDUCES_SELECTED_SEM_LIVE_TO12'
  else:o='RETAINED';assert q.bit_count()in(4,6)
  words.append({'C_R_y_word':q,'weight':q.bit_count(),'outcome':o})
 assert words==d['all64_remainder_point_words']and Counter(r['weight']for r in words if r['outcome']=='RETAINED')=={4:15,6:1}
 # Abstract six-column rank5: a weight-two common kernel gives equal full
 # columns, and the exact whole-tensor merge retains every third factor.
 mergechecks=0
 for aa,bb,cc,dd in product(range(4),repeat=4):
  left=sum(((aa>>i&1)&(bb>>j&1))*(((cc^dd)>>k&1))<<(4*i+2*j+k)for i,j,k in product(range(2),repeat=3))
  def out(c):return sum(((aa>>i&1)&(bb>>j&1)&(c>>k&1))<<(4*i+2*j+k)for i,j,k in product(range(2),repeat=3))
  assert left==out(cc)^out(dd);mergechecks+=1
 out={'status':'P4H3_HIGH_PROFILE_TRANSLATION_INDEPENDENT_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_SEM_FLAG_pairs':84,'literal_actual_image_identities':identities,'physical_four_variable_ordinary_comparisons':comparisons,'full_factorizations':matching,'full_translation_preimages':liftcount,'full_CH_pair_preimages':preimages,'remainder_words':64,'exact_two_term_merge_controls':mergechecks,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
