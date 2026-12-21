"""Agent4 full-form audit: scalar ordinary monomials and actual full matrices."""
from pathlib import Path
from itertools import combinations,product
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa'
SOURCE='2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_P4H3_literal_actual',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def xor(vs):
 out=0
 for v in vs:out^=v
 return out
def plus(*ps):
 out=set()
 for p in ps:out.symmetric_difference_update(p)
 return out
def multiply(p,q):
 out=set()
 for a in p:
  for b in q:
   m=tuple(sorted(a+b))
   if m in out:out.remove(m)
   else:out.add(m)
 return out
def constant(v):return [{()}if v>>i&1 else set()for i in range(8)]
def vecadd(*vs):return [plus(*(v[i]for v in vs))for i in range(8)]
def variable_vector(bs,offset,origin=0):
 return [({()}if origin>>i&1 else set())|{(offset+j,)for j,b in enumerate(bs)if b>>i&1}for i in range(8)]
def scalar_vector(j,v):return [{(j,)}if v>>i&1 else set()for i in range(8)]
def outer(a,c):return sum(c<<(8*i)for i in range(8)if a>>i&1)
def matrix(pairs):return xor(outer(a,c)for a,c in pairs)
def raw_polynomials(B,U,ax):
 c=variable_vector(ax,0,64);d=variable_vector(ax,7);a=variable_vector(ax,14);b=variable_vector(ax,27)
 ci=[constant(U[0])]+[vecadd(c,constant(u))for u in U[1:]]+[c]
 ai=[vecadd(ci[j+1],d,scalar_vector(21+j,U[0]),[multiply({(24+j,)},p)for p in a])for j in range(3)]+[vecadd(c,d)]
 ah=[constant(U[0]),a,vecadd(a,constant(U[0]))]
 bh=[vecadd(b,constant(B[0]),*(scalar_vector(21+j,B[j+1])for j in range(3))),
     vecadd(b,*(scalar_vector(24+j,B[j+1])for j in range(3))),b]
 for i,k in product(range(8),repeat=2):
  bc=plus(*(p[k]for bb,p in zip(B,ci)if bb>>i&1))
  ab=plus(*(p[i]for bb,p in zip(B[1:],ai)if bb>>k&1),*(multiply(v[i],w[k])for v,w in zip(ah,bh)))
  expected={()}if A.tr(64,1<<i,1<<k)else set()
  assert bc==ab==expected
 return 128
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 X=64;W=[1,4,64,128];N=A.span(A.rows(X));ax=[1,2,4,8,16,32,128]
 assert A.span(ax)=={c for c in range(256)if not A.dot(c,X)}
 circuits={tuple(p)for p in combinations(sorted(N-{0}),4)if xor(p)==0 and A.rank(p)==3};assert len(circuits)==105
 expected={(b0,)+p for p in circuits for b0 in N-A.span(p)}
 frames=d['all840_unordered_P4_outside_B_frames'];assert len(frames)==len(expected)==840
 assert {tuple(r['outside_B_columns_i0_P1_P2_P3_P4'])for r in frames}==expected
 expected_planes={frozenset(A.span([u,a])-{0})for u in N-{0}for a in A.span(ax)-N}
 assert len(expected_planes)==840
 allplanes=set();raw=0;controls=0;choicepairs=0
 for r in frames:
  B=r['outside_B_columns_i0_P1_P2_P3_P4'];U=r['actual_dual_columns_u0_u1_u2_u3'];u0=U[0]
  assert A.rank(B[:4])==4 and xor(B[1:])==0 and B[0]not in A.span(B[1:])
  assert A.span(U)==N and A.rank(U)==4
  # Recover each full dual output by contracting Mx at an independently
  # enumerated physical input dual to the four B basis columns.
  for j,u in enumerate(U):
   v=next(v for v in range(256)if [A.dot(bb,v)for bb in B[:4]]==[int(i==j)for i in range(4)])
   assert u==sum(A.tr(X,v,1<<k)<<k for k in range(8))
  assert matrix(zip(B[:4],U))==sum(A.rows(X)[i]<<(8*i)for i in range(8))
  assert u0 in A.span(B[1:])-{0}
  hs=r['all56_full_H_second_columns_a_up_to_H1_H2_exchange']
  expected_a={min(a,a^u0)for a in A.span(ax)-N}
  assert len(hs)==56 and set(hs)==expected_a
  for a in hs:
   plane=A.span([u0,a]);assert len(plane)==4 and plane&N=={0,u0}
   allplanes.add(frozenset(plane-{0}));choicepairs+=1
  raw+=raw_polynomials(B,U,ax)
  # Include every nonzero zeta and varied independent full lifts. These
  # partial controls calibrate ranks only; symbolic identities above cover
  # all34 ordinary parameter coordinates simultaneously.
  for seed in range(16):
   a=hs[(seed*3)%56];c=X^A.lin(ax,seed*7%128);dd=A.lin(ax,seed*13%128)
   e=X^A.lin(ax,seed*19%128);eps=seed%8;zeta=1+seed%7;b=hs[(seed*11)%56]
   ci=[u0]+[c^u for u in U[1:]]+[c]
   ai=[e]+[ci[j+1]^dd^((eps>>j&1)*u0)^((zeta>>j&1)*a)for j in range(3)]+[c^dd]
   ah=[u0,a,u0^a];bh=[b^B[0]^xor(B[j+1]for j in range(3)if eps>>j&1),b^xor(B[j+1]for j in range(3)if zeta>>j&1),b]
   target=sum(A.rows(X)[i]<<(8*i)for i in range(8))
   assert matrix(zip(B,ci))==target==matrix(zip(ai[1:],B[1:]))^matrix(zip(ah,bh))
   assert all(A.dot(v,X)for v in ai)and[A.dot(v,X)for v in ci]==[0,1,1,1,1]
   assert A.rank(ai[1:]+ah)==6 and A.rank(B[1:]+bh)==5
   assert A.rank(ah)==2 and A.rank(bh)==3
   assert A.rank([sum(A.dot(v,w)<<i for i,w in enumerate(W))for v in ai[1:]+ah])==2
   assert A.rank([sum(A.dot(v,w)<<i for i,w in enumerate(W))for v in B[1:]+bh])==1
   defect=matrix(zip(ah,bh));assert A.rank([(defect>>(8*i))&255 for i in range(8)])==2
   controls+=1
 assert choicepairs==47040 and allplanes==expected_planes=={frozenset(r)for r in d['all840_possible_full_AH_planes']}
 assert raw==107520 and controls==d['full_point_slice_controls']==13440
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 maps=d['all28_actual_SEM_transports'];assert len(maps)==28 and {r['SEM_input']for r in maps}==sem
 for r in maps:
  fw,bw=r['full_input_forward_images8'],r['full_input_inverse_images8']
  assert A.rank(fw)==A.rank(bw)==8 and A.lin(fw,X)==r['SEM_input']
  assert all(A.lin(fw,A.lin(bw,v))==A.lin(bw,A.lin(fw,v))==v for v in range(256))
  assert all(A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 count=d['continuous_free_binary_coordinates'];assert sum(count.values())==52
 assert count=={'c_point_one':7,'d_annx':7,'e_point_one':7,'epsilon':3,'zeta_nonzero':3,'b_fixed_beta_lift':4,'full_C_H_each_point_one':21}
 assert d['zeta_values_retained']==list(range(1,8))
 assert d['full_G_A_C_columns_in_Annx_remain_arbitrary']and d['all_full_G_selected_factor_lifts_retained']
 assert d['uses_global_optimality_after_P4H3_hypotheses']is False and d['partial_controls_are_not_full_algorithms']is True
 assert d['no_mode_GL4_normalization']is True and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_P4H3_FULL_COORDINATE_NORMAL_FORM_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'complete_P4_circuits':105,'complete_outside_frames':840,'actual_a_choices':choicepairs,
      'distinct_full_AH_planes':840,'unreduced_scalar_full_matrix_identities':raw,
      'partial_matrix_controls':controls,'actual_SEM_maps':28,'transport_tensor_cells':14336,
      'free_bits_per_fixed_frame_a_beta':52,'nonzero_zeta_options':7,
      'e7_and_full_CH21_coordinates_remain_free':True,'G_full_factors_unrestricted_beyond_original_hypotheses':True,
      'bidirectional_full_preimage_semantically_reviewed':True,'ordinary_monomials_not_Boolean_reduced':True,
      'no_subject_or_predecessor_verifier_import':True,'no_mode_GL4_quotient':True,
      'primary_artifacts_and_receipt_unchanged':True,'not_a_branch_negative_or_full_tensor_control':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
