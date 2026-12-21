"""All precise P4/H3 own-four SEM common-kernel cases: complete full six-frame proof."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_tight4_six_circuit_form18/data.json':'62ffde31732a18e1d4b57c433babd63d5f3d4686c82aa6b353b8c8f537bc7ad2',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_six_circuit_form18/verify.py':'336f49e09d62c753504001208ca39235cc64d7bbe5b8c7672137594ea322e960',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/data.json':'011d2cbc64267cce100874c60b0802ff01f79aa9bdb99023798c05e11332b22b',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa'}
X=64;Y=128;WB=[1,4,64,128];DB=[1,4,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def pos2(rows):return next([i,j,k,l]for i,j in combinations(range(8),2)for k,l in combinations(range(8),2)if((rows[i]>>k&1)*(rows[j]>>l&1))^((rows[i]>>l&1)*(rows[j]>>k&1)))
def compute():
 helper=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(helper)==HELP
 sp=importlib.util.spec_from_file_location('SEM_kernel_full_actual',helper);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 deps={str(helper.relative_to(ROOT)):HELP}
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel;deps[str((P/rel).relative_to(ROOT))]=pin
 W=A.span(WB);N=A.span(A.rows(X));Ay=A.span(A.rows(Y));D=A.span(DB);Sy={d^a for d in D for a in Ay}
 L=D&Ay;Ny=N&Ay;assert len(L)==len(Ny)==4 and len(Sy)==32
 po=sorted(q for q in Sy if A.dot(q,Y));assert len(po)==16
 my=A.xor(v<<(8*i)for i,v in enumerate(A.rows(Y)));Mx=A.rows(X)
 candidates=[];grams=[];ch=Counter()
 for cc in combinations(po,6):
  sm=A.xor(cc)
  if sm:out=['NONZERO_FULL_COLUMN_SUM',next(i for i in range(8)if sm>>i&1)]
  elif A.rank(cc)!=5:out=['EXTRA_FULL_COLUMN_RELATION',next(u for u in range(1,63)if not A.lin(cc,u))]
  else:
   diff=A.xor(A.outer(q,q)for q in cc)^my
   if diff:out=['ACTUAL_FULL_GRAM_COEFFICIENT_DIFFERS',next(i for i in range(64)if diff>>i&1)]
   else:out=['RETAINED_COMPLETE_FULL_SIX_FRAME'];grams.append(list(cc))
  candidates.append([list(cc),out]);ch[out[0]]+=1
 assert len(candidates)==8008 and len(grams)==16
 leaves=[];hist=Counter()
 for beta,alpha in product(sorted(L-{0}),repeat=2):
  if alpha==beta:continue
  w=next(w for w in sorted(W-A.span([X,Y]))if not A.dot(alpha,w))
  for nab,nac,gi in product(sorted(Ny),sorted(Ny),range(16)):
   hab=alpha^beta^nab;hac=beta^nac;B=grams[gi];aa=[q^hab for q in B];cc=[a^hac for a in aa]
   assert all(A.rank(z)==5 and not A.xor(z)and all(A.dot(q,Y)for q in z)for z in(aa,B,cc))
   R=A.rrows(aa,B,cc,w);delta=[m^r for m,r in zip(A.rows(w),R)]
   r={'alpha_D':alpha,'beta_D':beta,'full_hAB':hab,'full_hAC':hac,'full_B_six_frame_index':gi,'first_input_w':w}
   fail=next(([i,z]for i in range(8)for z in sorted(W)if A.dot(delta[i],z)),None)
   if fail:
    i,z=fail;r.update(outcome='LITERAL_FIRST_PLANE_COEFFICIENT',inputs=[w,1<<i,z],actual_coefficient=A.tau(w,1<<i,z),remainder_coefficient=A.rcoef(aa,B,cc,w,1<<i,z))
    assert r['actual_coefficient']!=r['remainder_coefficient']
   else:
    cases=[]
    for s in(0,1):
     Q=[d^(m if s else 0)for d,m in zip(delta,Mx)];cert=pos2(Q);i,j,k,l=cert
     assert((Q[i]>>k&1)*(Q[j]>>l&1))^((Q[i]>>l&1)*(Q[j]>>k&1))==1
     cases.append({'unknown_s_value':s,'full_matrix_rows':Q,'positive_two_minor':cert})
    r.update(outcome='OUTSIDE_RANK_ONE_SLICE_HAS_POSITIVE_TWO_MINOR',all2_unknown_s_cases=cases)
   hist[r['outcome']]+=1;leaves.append(r)
 assert len(leaves)==1536 and hist=={'LITERAL_FIRST_PLANE_COEFFICIENT':1152,'OUTSIDE_RANK_ONE_SLICE_HAS_POSITIVE_TWO_MINOR':384}
 # Every ordered pair of distinct commuting SEMs is an actual inner image.
 sem={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mm(A.M[v],A.M[v])==A.M[v]}
 expected={(x,y)for x,y in product(sem,repeat=2)if x!=y and not A.image(x,y)}
 assert len(expected)==168
 maps=[];keys=set()
 for cols in product(range(1,8),repeat=3):
  if A.rank(cols)!=3:continue
  g=sum(((cols[j]>>i)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
  ic=[next(v for v in range(1,8)if A.lin(cols,v)==1<<j)for j in range(3)]
  gi=sum(((ic[j]>>i)&1)<<(3*i+j)for i,j in product(range(3),repeat=2));assert A.mm(g,gi)==273==A.mm(gi,g)
  fw=[A.COORD[A.mm(A.mm(g,m),gi)]for m in A.BS];iv=[A.COORD[A.mm(A.mm(gi,m),g)]for m in A.BS]
  x,y=A.lin(fw,X),A.lin(fw,Y);assert(x,y)not in keys;keys.add((x,y))
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.T[i][j][k]
  assert all(A.lin(iv,A.lin(fw,v))==A.lin(fw,A.lin(iv,v))==v for v in range(256))
  WW={A.lin(fw,w)for w in W};assert WW=={v for v in range(256)if not A.image(x,v)}
  pull=lambda q:sum(A.dot(q,iv[i])<<i for i in range(8))
  DD={pull(d)for d in D};AA=A.span(A.rows(y));SS={a^d for a in AA for d in DD}
  assert {pull(q)for q in Sy}==SS and{pull(q)for q in L}==DD&AA
  maps.append({'SEM_center_x':x,'distinct_commuting_SEM_kernel_y':y,'inner_GL3_columns':list(cols),
    'forward_input_basis_images':fw,'inverse_input_basis_images':iv,
    'transported_W_basis':[A.lin(fw,w)for w in WB],
    'transported_full_D_basis':[pull(q)for q in DB]})
 assert keys==expected and len(maps)==168
 return {'scope':'Precise P4/H3 own-four with SEM common kernel y is impossible. Complete full six-frame cover/ordinary factors and actual168transports; FLAG kernel cases and own6/7/8 separate.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,
 'canonical_SEM_x':X,'canonical_SEM_y':Y,'canonical_W_basis':WB,'canonical_D_basis':DB,
 'all8008_full_point_one_six_subsets':candidates,'full_candidate_census':dict(ch),
 'all16_full_Gram_six_frames':grams,'all1536_full_R_models_and_negative_certificates':leaves,
 'negative_leaf_census':dict(hist),'positive_two_minor_count':768,
 'all168_actual_ordered_SEM_pair_transports':maps,'actual_transport_coefficients':86016,
 'all_independent_full_hAB_hAC_N_lifts_retained':True,
 'all840_outside_B_frames_and_all_full_AH_lifts_covered_by_rank_one_identity':True,
 'no_additional_selected_G_rank_or_central_profile_assumption':True,
 'no_extra_global_live_optimality_or_minimum6_after_predecessors':True,
 'all_old_genuine_local_controls_unchanged':True,'solver_calls':0,'formal_pending':True,
 'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'P4H3_TIGHT4_ALL_SEM_COMMON_KERNELS_OBSTRUCTION_PASS','source_sha256':sha(H/'verify.py'),
 'data_sha256':sha(H/'data.json'),'complete_full_R_models':1536,'literal_negatives':1152,
 'positive_two_minors':768,'actual_transports':168,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
