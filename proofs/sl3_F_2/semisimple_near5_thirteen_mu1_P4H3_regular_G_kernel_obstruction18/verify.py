"""No regular common G kernel in the precise P4/H3 form: full affine slices."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=HERE.parents[2]
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/data.json':'1118385630789ad276d57bd6f8a8d4b22e509822db6b1ed9ba7b4326deb225a7',
 'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/verify.py':'b744f0edad32810962755e29dbdf509cff1cdc014e55f79381357d964506a884',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c'}
X=64;WB=[1,4,64,128];AX=[1,2,4,8,16,32,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def outer(a,c):return sum(c<<(8*i)for i in range(8)if a>>i&1)
def basis(A,vs):
 out=[]
 for v in sorted(vs):
  if A.rank(out+[v])>len(out):out.append(v)
 return out
def columns(u0,us,q,a):
 return [outer(n,u0)for n in AX]+[outer(n,us)for n in AX]+[outer(q,n)for n in AX]+[outer(u0,n)for n in AX]+[outer(a,n)for n in AX]+[outer(a^u0,n)for n in AX]
def dual(cols,target):
 # Solve for a POSITIVE separator. Only the resulting42zero+one pairing
 # checks below constitute the contradiction, not a negative rank result.
 piv={}
 for row,rhs in [(v,0)for v in cols]+[(target,1)]:
  while row:
   j=(row&-row).bit_length()-1
   if j in piv:row^=piv[j][0];rhs^=piv[j][1]
   else:piv[j]=(row,rhs);break
  assert row or not rhs
 h=0
 for j,(row,rhs)in sorted(piv.items(),reverse=True):
  if rhs^((row&h).bit_count()&1):h|=1<<j
 assert all((h&g).bit_count()%2==0 for g in cols)and(h&target).bit_count()%2==1
 return h
# Separate ordinary monomials, including repeated variables.
def plus(*ps):
 out=set()
 for p in ps:out.symmetric_difference_update(p)
 return out
def mul(p,q):
 out=set()
 for a,b in product(p,q):
  m=tuple(sorted(a+b))
  if m in out:out.remove(m)
  else:out.add(m)
 return out
def raw_identity():
 # Eight full vectors: e0,s,c,a,U0,U1,U2,U3 =64 ordinary variables.
 vec=lambda off:[{(off+i,)}for i in range(8)]
 e,s,c,a=map(vec,(0,8,16,24));U=[vec(off)for off in(32,40,48,56)]
 checked=0
 for eps,zeta in product((1,2,4,7),(3,5,6)):
  for i,j in product(range(8),repeat=2):
   I=mul(e[i],U[0][j])
   for k in range(3):
    ai=plus(s[i],U[k+1][i],U[0][i]if eps>>k&1 else set(),a[i]if zeta>>k&1 else set())
    ci=plus(c[j],U[k+1][j]);I=plus(I,mul(ai,ci))
   I=plus(I,mul(s[i],c[j]))
   us=[plus(*(U[k+1][t]for k in range(3)))for t in range(8)]
   ue=plus(*(U[k+1][j]for k in range(3)if eps>>k&1));uz=plus(*(U[k+1][j]for k in range(3)if zeta>>k&1))
   rhs=plus(mul(e[i],U[0][j]),mul(s[i],us[j]),mul(plus(U[0][i],us[i]),c[j]),
            *(mul(U[k+1][i],U[k+1][j])for k in range(3)),mul(U[0][i],ue),mul(a[i],uz))
   assert I==rhs;checked+=1
 assert mul({(40,)},{(40,)})=={(40,40)}
 return checked

def compute(generate=False):
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('regular_G_affine_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 deps={str(af.relative_to(ROOT)):ACT}
 for rel,pin in PINS.items():assert sha(P/rel)==pin;deps[str((P/rel).relative_to(ROOT))]=pin
 old=json.loads((P/'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json').read_text())
 reg=json.loads((P/'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/data.json').read_text())
 cached=None if generate else json.loads((HERE/'data.json').read_text())
 existing={}if generate else{(r['outside_frame_index'],c['regular_input'],c['a_representative']):c for r in cached['all216_complete_frame_records']for c in r['all16_affine_separators']}
 N=A.span(A.rows(X));W=A.span(WB);assert N==A.span([2,8,16,32])
 matrices={v:sum(r<<(8*i)for i,r in enumerate(A.rows(v)))for v in range(1,256)}
 selected=[r for r in reg['all840_frame_kernel_cases']if r['regular_kernel_status']=='UNIQUE_ALPHA_NECESSARY_ONLY'];assert len(selected)==216
 frames=[];leafcount=pairings=liftcount=0
 for rr in selected:
  fi=rr['outside_frame_index'];f=old['all840_unordered_P4_outside_B_frames'][fi]
  B=f['outside_B_columns_i0_P1_P2_P3_P4'];U=f['actual_dual_columns_u0_u1_u2_u3'];u0=U[0];us=xor(U[1:]);q=u0^us
  alpha=rr['all_allowed_alpha_cases'][0]['alpha_section']
  fulla=sorted(alpha^n for n in N);aa=[a for a in f['all56_full_H_second_columns_a_up_to_H1_H2_exchange']if a^alpha in N]
  assert len(aa)==8 and {a for z in aa for a in(z,z^u0)}==set(fulla)and len(fulla)==16
  const=outer(X,q)^outer(q,X)^xor(outer(u,u)for u in U[1:])
  certs=[];normal=[]
  for v in rr['all_I_active_candidate_pair']:
   assert A.rank(A.rows(v))==6 and all(A.dot(v,b)for b in B)
   tpoints=sorted(A.radical(v)&W);assert len(tpoints)==2;t=tpoints[1]
   S={z for z in range(256)if not A.dot(z,t)}
   expectedS=A.span(basis(A,N|{r for r in A.rows(v)}));assert len(S)==128 and expectedS==S
   cfull=[z for z in range(256)if A.dot(z,X)and not A.dot(z,t)];assert len(cfull)==64
   H={w for w in W if not A.dot(alpha,w)};forced=rr['all_allowed_alpha_cases'][0]['forced_two_covector_restrictions']
   e0=[z for z in range(256)if all(A.dot(z,r['H_input'])==r['A_I0_value']for r in forced)]
   ss=[z for z in range(256)if all(A.dot(z,r['H_input'])==r['A_P4_value']for r in forced)]
   assert len(e0)==len(ss)==32
   bf=[]
   for beta in sorted(A.span([1,4,128])-{0}):
    full=[b for b in range(256)if b^beta in N and A.dot(b,v)]
    assert len(full)==8;bf.append({'beta_section':beta,'all8_full_b_lifts':full})
   liftcount+=len(e0)+len(ss)+len(cfull)+sum(len(z['all8_full_b_lifts'])for z in bf)
   normal.append({'regular_input':v,'common_IH_kernel_t':t,'t_actual_rank':A.rank(A.rows(t)),
                  'full_common_IH_span_basis7':basis(A,S),'all64_full_c_point_one_ann_t':cfull,
                  'all32_full_e0_preimages':e0,'all32_full_s_preimages':ss,'all7_selected_beta_b_fibres':bf})
   assert q==sum(A.tr(X,v,1<<i)<<i for i in range(8))
   for a in aa:
    cs=columns(u0,us,q,a);target=matrices[v]^const
    h=dual(cs,target)if generate else existing[fi,v,a]['separator64']
    assert 0<h<(1<<64)and A.dot(h,target)==1
    for partner in(a,a^u0):
     assert all(A.dot(h,g)==0 for g in columns(u0,us,q,partner));pairings+=42
    certs.append({'regular_input':v,'a_representative':a,'a_partner':a^u0,'separator64':h,
                  'actual_regular_matrix64':matrices[v],'affine_origin64':const,'target_pairing':1,
                  'six_point_one_covectors':6,'all_free_bits':42,'all42_generator_pairings_zero':True})
    leafcount+=1
  assert len(certs)==16
  frames.append({'outside_frame_index':fi,'outside_B_columns':B,'actual_dual_columns_U':U,'alpha_section':alpha,
                 'all16_full_a_lifts':fulla,'all8_a_representatives':aa,'both_regular_input_normal_forms':normal,
                 'all16_affine_separators':certs})
 assert leafcount==3456 and pairings==290304 and liftcount==79488
 raw=raw_identity();assert raw==768
 maps=old['all28_actual_SEM_transports'];sems={v for v in range(1,256)if A.mul(A.mat(v),A.mat(v))==A.mat(v)and A.rank(A.rows(v))==4}
 assert len(maps)==28 and{r['SEM_input']for r in maps}==sems
 for r in maps:
  fw,iv=r['full_input_forward_images8'],r['full_input_inverse_images8'];assert A.lin(fw,X)==r['SEM_input']
  assert A.rank(fw)==A.rank(iv)==8 and all(A.lin(fw,A.lin(iv,z))==A.lin(iv,A.lin(fw,z))==z for z in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)
 return {'scope':'No regular full selected G kernel in the precise mu1 Cx7 P4/H3 full-coordinate form; rank7 kernels must be rank4 after the separate G>=7 theorem.',
         'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,
         'canonical_x':X,'canonical_W_basis':WB,'full_Annx_parameter_basis':AX,
         'all216_complete_frame_records':frames,'raw64_parameter_ordinary_matrix_identities':raw,
         'complete_discrete_epsilon_values':[1,2,4,7],'complete_discrete_zeta_values':[3,5,6],
         'full_BH_on_regular_input':[1,1,1],'full_IH_span_dimension':7,
         'full_IH_span_is_Ann_common_t':True,'CH1_plus_CH2_in_N_not_full_equality':True,
         'full_IH_double_W_single_product':'alpha tensor dv tensor (c+h1)',
         'all_original_full_N_lifts_retained':True,'six_arbitrary_point_one_covectors_per_affine_case':42,
         'complete_affine_separator_cases':leafcount,'positive_generator_and_partner_pairings':pairings,
         'normal_form_full_lift_memberships':liftcount,'all28_actual_SEM_transports':maps,
         'transport_tensor_coefficients':14336,'no_global_optimality_or_min6_after_precise_form_hypotheses':True,
         'no_G_rank7_premise_required_for_regular_kernel_negative':True,'no_boolean_square_reduction':True,
         'not_full_point7_exclusion':True,'remaining_R4_kernel_or_full_rank8_alternatives':True,
         'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute(a.freeze)
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'P4H3_REGULAR_FULL_G_KERNEL_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),
      'source_sha256':sha(HERE/'verify.py'),'complete_frames':216,'positive_affine_separators':3456,
      'full_covector_free_bits_per_case':42,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
