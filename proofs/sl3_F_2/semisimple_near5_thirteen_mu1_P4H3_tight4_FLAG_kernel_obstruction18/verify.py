"""All FLAG common kernels in the precise P4/H3 own-four branch are impossible."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PINS={
'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/data.json':'011d2cbc64267cce100874c60b0802ff01f79aa9bdb99023798c05e11332b22b',
'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/verify.py':'b712a538923c048cf090a2fdd493ed7fb46bf0ddd4ceec4020cf5a69a30acd90',
'semisimple_near5_thirteen_mu1_P4H3_high_profile_translation18/data.json':'498cf85793808bd3a1e64a46eb8a425dd80e4fe3119edb7ae0a01cd6d517caa6',
'semisimple_near5_thirteen_mu1_P4H3_high_profile_translation18/verify.py':'54f9187d36d4b22817eff834c0b70744bd41a432d0ddad651b9a57a56bf3b9d5',
'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/data.json':'18023df243c4faa84fed87a6372de3829f805ee4097ed779ba5725b6165af61b',
'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/verify.py':'2439f93e4f19630016126ae6dc70fb9d77d6a5b922944278ada016e02450e164'}
X=64;Y=69;WB=[1,4,64,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def bas(A,vs):
 out=[]
 for v in sorted(vs):
  if A.rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def tensor(A,aa,bb,cc,u,v,w):return sum(A.dot(a,u)*A.dot(b,v)*A.dot(c,w)for a,b,c in zip(aa,bb,cc))%2
def minor2(rows):return next([i,j,k,l]for i,j in combinations(range(8),2)for k,l in combinations(range(8),2)if((rows[i]>>k&1)*(rows[j]>>l&1))^((rows[i]>>l&1)*(rows[j]>>k&1)))
def compute():
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('allFLAG_k4_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 deps={str(af.relative_to(ROOT)):ACT}
 for rel,pin in PINS.items():assert sha(P/rel)==pin;deps[str((P/rel).relative_to(ROOT))]=pin
 W=A.span(WB);D=A.span([1,4,128]);N=A.span(A.rows(X));Ay=A.span(A.rows(Y));L=D&Ay;Sy=A.span(bas(A,D|Ay));NY=N&Ay
 assert len(Sy)==32 and len(L)==len(NY)==4
 pts={q for q in Sy if A.dot(q,Y)};assert len(pts)==16
 My=sum(r<<(8*i)for i,r in enumerate(A.rows(Y)));Mx=A.rows(X)
 candidates=[];frames=[];hist=Counter()
 for B in combinations(sorted(pts),6):
  sm=xor(B)
  if sm:out=['NONZERO_SUM',next(i for i in range(8)if sm>>i&1)];hist['sum']+=1
  elif A.rank(B)<5:out=['EXTRA_RELATION',next(q for q in range(1,63)if not A.lin(B,q))];hist['relation']+=1
  else:
   gram=xor(outer(b,b)for b in B)
   if gram!=My:out=['GRAM_DIFFERS',next(i for i in range(64)if(gram^My)>>i&1)];hist['gram']+=1
   else:out=['RETAINED_FULL_FRAME'];hist['retained']+=1;frames.append(list(B))
  candidates.append([list(B),out])
 assert len(candidates)==8008 and len(frames)==16
 # The ordinary AB identity is reused ONLY after all three y-words are six.
 # Check the predecessor's complete canonical full-output factorizations.
 tdata=json.loads((P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_translation18/data.json').read_text())
 tc=next(r for r in tdata['all84_actual_SEM_FLAG_pair_records']if r['SEM_input']==X and r['FLAG_kernel_y']==Y);TL=tc['full_rank2_image_basis_L']
 abmods={(A.lin(TL,z['alpha_L_bits']),A.lin(TL,z['beta_L_bits']),z['full_dC_CH1_plus_CH2'])for z in tc['all6_diagonal_factorizations']}
 assert abmods=={(a,b,a^b)for a,b in product(L-{0},repeat=2)if a!=b}
 leaves=[]
 for beta in sorted(L-{0}):
  for alpha in sorted(L-{0,beta}):
   for nab,nac,B in product(sorted(NY),sorted(NY),frames):
    hab=alpha^beta^nab;hac=beta^nac;aa=[b^hab for b in B];cc=[a^hac for a in aa]
    assert A.rank(aa)==A.rank(B)==A.rank(cc)==5 and A.lin(aa,63)==A.lin(B,63)==A.lin(cc,63)==0
    assert all(A.dot(a,Y)and A.dot(b,Y)and A.dot(c,Y)for a,b,c in zip(aa,B,cc))
    bad=next(([u,1<<i,w]for u in sorted(W)if not A.dot(alpha,u)for i in range(8)for w in sorted(W)if A.tr(u,1<<i,w)!=tensor(A,aa,B,cc,u,1<<i,w)),None)
    rr={'alpha':alpha,'beta':beta,'hAB':hab,'hAC':hac,'AR':aa,'BR':B,'CR':cc}
    if bad is not None:rr.update(outcome='LITERAL_FIRST_PLANE_COEFFICIENT',inputs=bad,actual=A.tr(*bad),remainder=tensor(A,aa,B,cc,*bad))
    else:
     w=next(w for w in sorted(W)if not A.dot(alpha,w)and w not in A.span([X,Y]));R=[sum(tensor(A,aa,B,cc,w,1<<i,1<<j)<<j for j in range(8))for i in range(8)];cases=[]
     for bit in(0,1):
      mm=[a^b^(c if bit else 0)for a,b,c in zip(A.rows(w),R,Mx)];ij=minor2(mm);i,j,k,l=ij
      assert((mm[i]>>k&1)*(mm[j]>>l&1))^((mm[i]>>l&1)*(mm[j]>>k&1))==1
      cases.append({'s_value':bit,'full_matrix_rows':mm,'positive_two_minor':ij})
     rr.update(outcome='RANK_ONE_POSITIVE_TWO_MINOR',input_w=w,remainder_rows=R,all2_s_value_cases=cases)
    leaves.append(rr)
 assert len(leaves)==1536
 lh=Counter(r['outcome']for r in leaves);assert lh=={'LITERAL_FIRST_PLANE_COEFFICIENT':1152,'RANK_ONE_POSITIVE_TWO_MINOR':384}
 for beta in L-{0}:assert Counter(r['outcome']for r in leaves if r['beta']==beta)=={'LITERAL_FIRST_PLANE_COEFFICIENT':384,'RANK_ONE_POSITIVE_TWO_MINOR':128}
 # The rank-five six-circuit Gram is universally rank4 in its own output basis.
 gram5=[31^(1<<i)for i in range(5)];assert A.rank(gram5)==4 and all(A.dot(r,31)==0 for r in gram5)
 # All physical FLAG pairs and Ny zero-K proof calibrations.
 old=json.loads((P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/data.json').read_text());trs=old['all84_actual_SEM_FLAG_transports'];pairs=[]
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 flags={y for y in range(1,256)if A.rank(A.rows(y))==4 and not any(A.mul(A.mat(y),A.mat(y)))}
 assert len(trs)==84 and{(r['SEM_input'],r['FLAG_input'])for r in trs}=={(x,y)for x in sems for y in flags&A.radical(x)}
 for r in trs:
  x,y=r['SEM_input'],r['FLAG_input'];fw,iv=r['forward_input_basis_images'],r['inverse_input_basis_images'];assert A.lin(fw,X)==x and A.lin(fw,Y)==y
  assert A.rank(fw)==A.rank(iv)==8 and all(A.lin(fw,A.lin(iv,z))==A.lin(iv,A.lin(fw,z))==z for z in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)
  pull=lambda c:sum(A.dot(c,iv[i])<<i for i in range(8));NN=A.span(A.rows(x));DD={pull(c)for c in D};YY=A.span(A.rows(y));LL=bas(A,DD&YY);NYy=NN&YY
  assert len(NYy)==4 and len(LL)==2
  RL=[b if A.dot(LL[0],1<<i)else 0 for i,b in enumerate([LL[1]]*8)];RL=[a^(LL[0]if LL[1]>>i&1 else 0)for i,a in enumerate(RL)]
  K0=[a^b for a,b in zip(A.rows(y),RL)];assert A.rank(K0)==2 and A.span(K0)==NYy
  assert {pull(q)for q in NY}==NYy and{pull(q)for q in L}==set(A.span(LL))
  pairs.append({'SEM_x':x,'FLAG_y':y,'forward_basis_images':fw,'inverse_basis_images':iv,'full_N_intersect_AnnWy':sorted(NYy),'unique_nonzero_Ny_alternator_rows':K0,'full_L_basis':LL})
 return {'scope':'Precise P4/H3 own4: common outside kernel y cannot be FLAG. All6SEM y remain open. Analytic global predecessors explicit, no whole point7/global rank negative.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'canonical_x':X,'canonical_FLAG_y':Y,
 'all8008_complete_full_B_six_subsets':candidates,'six_frame_candidate_census':dict(hist),'all16_full_B_six_circuit_Gram_frames':frames,
 'all1536_full_R_product_frames_and_negative_witnesses':leaves,'negative_leaf_census':dict(lh),'all84_actual_pairs_and_transports':pairs,
 'six_circuit_canonical_Gram5_rows':gram5,'b4_exclusion_is_full_C_quotient_with_two_independent_inactive_classes':True,
 'b6_Ky_zero_uses_full_Gram_rank4_and_unique_nonzero_Ny_alternator':True,'all_three_FULL_y_point_words_six':True,
 'no_central_first_profile_or_two_tight_SEM_pair_premise':True,'all_full_hAB_hAC_N_lifts_retained':True,
 'all_original_outside_frame_and_factor_lifts_retained':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'P4H3_TIGHT4_ALL_FLAG_KERNELS_OBSTRUCTION_PASS','source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),'full_R_models':1536,'literal_negatives':1152,'positive_two_minors':768,'actual_pairs':84,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
