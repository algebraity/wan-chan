"""High central profile3: complete six-frame cover and literal slice witnesses."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PINS={
'semisimple_near5_thirteen_mu1_P4H3_high_profile_translation18/data.json':'498cf85793808bd3a1e64a46eb8a425dd80e4fe3119edb7ae0a01cd6d517caa6',
'semisimple_near5_thirteen_mu1_P4H3_high_profile_translation18/verify.py':'54f9187d36d4b22817eff834c0b70744bd41a432d0ddad651b9a57a56bf3b9d5',
'semisimple_near5_thirteen_mu1_P4H3_tight4_outside_C_rank7_18/data.json':'bf88000a70c8610d3fd95d5a276254837321077c46872b078b6849b65950212c',
'semisimple_near5_thirteen_mu1_P4H3_tight4_outside_C_rank7_18/verify.py':'95ee497d722697255fcf7bd85235d7531e955f3af522e840c4e3cb5e3174756b',
'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json':'2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b',
'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa'}
X=64;Y=69;WB=[1,4,64,128];EB=[5,64,128];BETA=5

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def bas(A,vs):
 out=[]
 for v in sorted(vs):
  if A.rank(out+[v])>len(out):out.append(v)
 return out
def tensor(A,aa,bb,cc,u,v,w):return sum(A.dot(a,u)*A.dot(b,v)*A.dot(c,w)for a,b,c in zip(aa,bb,cc))%2
def matR(A,aa,bb,cc,w):return [sum(tensor(A,aa,bb,cc,w,1<<i,1<<j)<<j for j in range(8))for i in range(8)]
def positive_minor(rows):
 return next([i,j,k,l]for i,j in combinations(range(8),2)for k,l in combinations(range(8),2)if((rows[i]>>k&1)*(rows[j]>>l&1))^((rows[i]>>l&1)*(rows[j]>>k&1)))
def compute():
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('high_profile_negative_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 deps={str(af.relative_to(ROOT)):ACT}
 for rel,pin in PINS.items():assert sha(P/rel)==pin;deps[str((P/rel).relative_to(ROOT))]=pin
 W=A.span(WB);D=A.span([1,4,128]);N=A.span(A.rows(X));Ay=A.span(A.rows(Y));Sy=A.span(bas(A,D|Ay));pointone={b for b in Sy if A.dot(b,Y)}
 assert len(Sy)==32 and len(pointone)==16 and N==A.span([2,8,16,32])and len(N&Ay)==4
 Z=[128,192];J=set(A.span(A.rows(Z[0])))&set(A.span(A.rows(Z[1])));assert J==A.span([1,4])and{a for a in J if A.dot(a,Y)}=={1,4}
 assert BETA in J and not A.dot(BETA,Y)
 Mx=A.rows(X);My64=sum(r<<(8*i)for i,r in enumerate(A.rows(Y)))
 profiles=[];candidates=Counter();sixframes=[];leaves=[]
 for alpha in(128,133):
  for n in sorted(N&Ay):
   h=alpha^BETA^n;pair={1^h,4^h};assert pair<=pointone
   row={'alpha':alpha,'h':h,'special_BR_pair':sorted(pair),'all1001_other_four_candidates':[],'all2_six_frames':[]}
   for rest in combinations(sorted(pointone-pair),4):
    B=sorted(pair|set(rest));sm=xor(B)
    if sm:
     out=['NONZERO_FULL_COLUMN_SUM',next(i for i in range(8)if sm>>i&1)];candidates['sum']+=1
    elif A.rank(B)<5:
     rel=next(q for q in range(1,63)if not A.lin(B,q));out=['EXTRA_FULL_COLUMN_RELATION',rel];candidates['relation']+=1
    else:
     gram=xor(outer(b,b)for b in B)
     if gram!=My64:
      out=['GRAM_COEFFICIENT_DIFFERS',next(i for i in range(64)if (gram^My64)>>i&1)];candidates['gram']+=1
     else:
      out=['RETAINED_COMPLETE_FULL_SIX_FRAME'];candidates['retained']+=1;row['all2_six_frames'].append(B);sixframes.append((alpha,h,B))
    row['all1001_other_four_candidates'].append([list(rest),out])
   assert len(row['all1001_other_four_candidates'])==1001 and len(row['all2_six_frames'])==2
   profiles.append(row)
 assert len(profiles)==8 and sum(candidates.values())==8008 and candidates['retained']==16
 for alpha,h,B in sixframes:
  aa=[b^h for b in B]
  for t in(0,1):
   cc=[a^(BETA if t else 0)for a in aa];assert all(A.dot(c,Y)for c in cc)and A.rank(aa)==A.rank(B)==A.rank(cc)==5
   assert A.lin(aa,63)==A.lin(B,63)==A.lin(cc,63)==0
   fail=next(([u,1<<i,w]for u in sorted(W)if not A.dot(alpha,u)for i in range(8)for w in sorted(W)if A.tr(u,1<<i,w)!=tensor(A,aa,B,cc,u,1<<i,w)),None)
   rr={'alpha':alpha,'h':h,'C_equals_A_plus_t_beta':t,'AR':aa,'BR':B,'CR':cc}
   if fail is not None:
    rr.update(outcome='FIRST_PLANE_COEFFICIENT',inputs=fail,actual_coefficient=A.tr(*fail),remainder_coefficient=tensor(A,aa,B,cc,*fail))
   else:
    w=next(w for w in sorted(W)if not A.dot(alpha,w)and w not in A.span([X,Y]));R=matR(A,aa,B,cc,w);Ls=[]
    for bit in(0,1):
     rows=[m^r^(q if bit else 0)for m,r,q in zip(A.rows(w),R,Mx)];ij=positive_minor(rows);i,j,k,l=ij
     assert((rows[i]>>k&1)*(rows[j]>>l&1))^((rows[i]>>l&1)*(rows[j]>>k&1))==1
     Ls.append({'unknown_s_value':bit,'full_matrix_rows':rows,'positive_two_by_two_minor':ij})
    rr.update(outcome='RANK_ONE_MATRIX_HAS_POSITIVE_TWO_MINOR',input_w=w,remainder_matrix_rows=R,all2_scalar_cases=Ls)
   leaves.append(rr)
 hist=Counter(r['outcome']for r in leaves);assert len(leaves)==32 and hist=={'FIRST_PLANE_COEFFICIENT':28,'RANK_ONE_MATRIX_HAS_POSITIVE_TWO_MINOR':4}
 # Actual inner maps cover precisely all84 SEM/FLAG pairs and their unique
 # middle central hyperplane; only whole-R term permutations were used above.
 sems={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 flags={v for v in range(1,256)if A.rank(A.rows(v))==4 and not any(A.mul(A.mat(v),A.mat(v)))}
 expected={(x,y)for x in sems for y in flags if y in A.radical(x)};assert len(expected)==84
 transport={}
 for cols in product(range(1,8),repeat=3):
  if A.rank(cols)!=3:continue
  inv=[next(v for v in range(1,8)if A.lin(cols,v)==1<<i)for i in range(3)]
  g=[cols[j]>>i&1 for i,j in product(range(3),repeat=2)];gi=[inv[j]>>i&1 for i,j in product(range(3),repeat=2)]
  fw=[A.coord(A.mul(A.mul(g,A.mat(1<<i)),gi))for i in range(8)];x,y=A.lin(fw,X),A.lin(fw,Y)
  if(x,y)in transport:continue
  iv=[next(v for v in range(256)if A.lin(fw,v)==1<<i)for i in range(8)]
  assert A.rank(fw)==A.rank(iv)==8 and all(A.lin(fw,A.lin(iv,v))==A.lin(iv,A.lin(fw,v))==v for v in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)
  pull=lambda c:sum(A.dot(c,iv[i])<<i for i in range(8));WW={A.lin(fw,w)for w in W};EE={A.lin(fw,e)for e in A.span(EB)};beta=pull(BETA)
  assert WW==A.radical(x)and EE=={w for w in WW if not A.dot(beta,w)}
  classes=Counter('REG'if A.rank(A.rows(v))==6 else'FLAG'if v in flags else'SEM'for v in EE-{0});assert classes=={'REG':3,'FLAG':1,'SEM':3}
  zz=sorted((EE&sems)-{x});assert len(zz)==2 and zz[0]^zz[1]==x
  jj=set(A.span(A.rows(zz[0])))&set(A.span(A.rows(zz[1])));one={q for q in jj if A.dot(q,y)}
  assert len(jj)==4 and one=={pull(1),pull(4)}and jj=={pull(j)for j in J}and xor(one)==beta
  transport[x,y]={'SEM_input':x,'FLAG_input':y,'forward_input_basis_images':fw,'inverse_input_basis_images':iv,'middle_E_basis':[A.lin(fw,e)for e in EB],
   'selected_beta_full_section':beta,'two_tight_SEM_points':zz,'exact_full_special_pair':sorted(one)}
 assert set(transport)==expected and len(transport)==84
 return {'scope':'Precise point7 P4/H3 own4 with middle central first profile3 is impossible. General outsideC7 theorem plus complete32 high-profile R frames; no whole P4H3 or global rank exclusion.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'canonical_x':X,'canonical_FLAG_kernel_y':Y,'canonical_middle_E_basis':EB,'selected_beta':BETA,
 'all8_h_cases_and_complete8008_six_frame_candidates':profiles,'candidate_census':dict(candidates),'all32_complete_R_product_frames_and_negative_witnesses':leaves,'negative_leaf_census':dict(hist),
 'all84_actual_SEM_FLAG_transports':[transport[k]for k in sorted(transport)],'actual_transport_coefficients':43008,
 'full_C_equals_AR_or_AR_plus_beta_both_retained':True,'no_new_full_AH_plane_or_CH_difference_assumption':True,
 'rank_one_slice_full_outside_lifts_retained':True,'no_selected_G_rank_or_kernel_premise':True,'uses_analytic_FLAG_no5_and_SEM12_only_via_translation_predecessor':True,
 'no_global_minimum6_or_optimality':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'P4H3_HIGH_MIDDLE_PROFILE3_OBSTRUCTION_PASS','source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),'complete_R_frames':32,'coefficient_negatives':28,'positive_two_minor_cases':8,'actual_transports':84,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
