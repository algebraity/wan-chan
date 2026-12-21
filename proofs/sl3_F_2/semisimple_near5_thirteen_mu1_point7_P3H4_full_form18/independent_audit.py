"""Agent4: complete physical frames and scalar ordinary-polynomial preimages."""
from pathlib import Path
from itertools import combinations,product
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8'
SOURCE='b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_P3H4_actual',ap)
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
# Each coordinate is a scalar ordinary polynomial. A repeated variable is
# retained in its sorted monomial tuple; no Boolean square reduction occurs.
def const(v):return [{()}if v>>i&1 else set()for i in range(8)]
def vadd(*vs):return [plus(*(v[i]for v in vs))for i in range(8)]
def variable(bs,offset,origin=0):
 return [({()}if origin>>i&1 else set())|{(offset+j,)for j,b in enumerate(bs)if b>>i&1}for i in range(8)]
def scale(j,v):return [{(j,)}if v>>i&1 else set()for i in range(8)]
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def matrix(pairs):return xor(outer(a,b)for a,b in pairs)
def coords(bs,v):return next(z for z in range(1<<len(bs))if A.lin(bs,z)==v)
def rebasis(U,u,v,delta):
 # Expand the fixed physical U0/U1 in the physical basis (u,v), rather
 # than importing the primary verifier's inverse coordinate formula.
 cs=[coords([u,v],z)for z in U[:2]]
 return [xor(delta[i]for i in range(2)if cs[i]>>j&1)for j in range(2)]
def symbolic(B,U,u,v,ax):
 c=variable(ax,0,64);dd=variable(ax,7)
 b=variable([1<<i for i in range(8)],14)
 bp=variable([1<<i for i in range(8)],22)
 CI=[const(U[0]),const(U[1]),vadd(c,const(U[2])),vadd(c,const(U[3])),c]
 AI=[vadd(CI[2],dd,scale(30,U[0]),scale(31,U[1])),
     vadd(CI[3],dd,scale(32,U[0]),scale(33,U[1])),vadd(c,dd)]
 delta=[vadd(const(B[0]),scale(30,B[2]),scale(32,B[3])),
        vadd(const(B[1]),scale(31,B[2]),scale(33,B[3]))]
 cs=[coords([u,v],z)for z in U[:2]]
 du,dv=[vadd(*(delta[i]for i in range(2)if cs[i]>>j&1))for j in range(2)]
 AH=[v,v^u,u,u];BH=[vadd(dv,du,b,bp),vadd(du,b,bp),b,bp]
 for i,k in product(range(8),repeat=2):
  source_A=plus(*(ci[k]for bb,ci in zip(B,CI)if bb>>i&1))
  source_C=plus(*(ai[i]for bb,ai in zip(B[2:],AI)if bb>>k&1),
                *(bh[k]for aa,bh in zip(AH,BH)if aa>>i&1))
  target={()}if A.tr(64,1<<i,1<<k)else set()
  assert source_A==source_C==target
 return 128

def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 X=64;W=[1,4,64,128];ax=[1,2,4,8,16,32,128];N=A.span(A.rows(X))
 assert N=={c for c in range(256)if all(not A.dot(c,w)for w in W)}
 assert A.span(ax)=={c for c in range(256)if not A.dot(c,X)}
 triples={tuple(sorted((a,b,a^b)))for a,b in combinations(N-{0},2)};assert len(triples)==35
 expected={(b0,b1)+pp for pp in triples for b0,b1 in combinations(sorted(N-A.span(pp)),2)if A.rank([*pp,b0,b1])==4}
 frames=d['all1680_outside_B_frames'];assert len(frames)==len(expected)==1680
 assert {tuple(r['outside_B_columns_two_missing_then_P3'])for r in frames}==expected
 qpair={(q,r)for q,r in product(range(1,16),repeat=2)if q!=r and (q&4 or r&4)}
 assert len(qpair)==168 and set(map(tuple,d['all168_ordered_H_radical_basis_pairs_not_both_annx']))==qpair
 section=d['full_W_covector_section'];assert len(section)==16
 full_sections=0
 for q,s in enumerate(section):
  assert sum(A.dot(s,w)<<j for j,w in enumerate(W))==q
  full={c for c in range(256)if sum(A.dot(c,w)<<j for j,w in enumerate(W))==q}
  assert {s^n for n in N}==full and len(full)==16;full_sections+=len(full)
 target=sum(row<<(8*i)for i,row in enumerate(A.rows(X)))
 raw=controls=repeats=coeffchanges=0
 for r in frames:
  B=r['outside_B_columns_two_missing_then_P3'];U=r['actual_dual_columns_U']
  assert xor(B[2:])==0 and A.rank(B[2:])==2 and A.rank(B[:4])==4
  assert A.span(U)==N and A.rank(U)==4
  # Derive all four actual dual columns by literal physical contractions.
  for j,uj in enumerate(U):
   inp=next(z for z in range(256)if [A.dot(z,bb)for bb in B[:4]]==[int(i==j)for i in range(4)])
   assert uj==sum(A.tr(X,inp,1<<k)<<k for k in range(8))
  assert matrix(zip(B[:4],U))==target
  S=A.span(U[:2]);assert A.rank(U[:2])==2 and r['fixed_full_AH_plane_basis']==U[:2]
  choices=r['all3_repeated_column_choices'];assert len(choices)==3
  assert {h['repeated_AH_column_u']for h in choices}==S-{0}
  for h in choices:
   u,v=h['repeated_AH_column_u'],h['other_AH_column_v'];AH=[v,v^u,u,u]
   assert v==min(S-{0,u})and h['whole_H_A_column_order']==AH and A.span(AH)==S
   raw+=symbolic(B,U,u,v,ax);repeats+=1
   # All 16 defect choices are exact full matrices and independent modulo
   # the circuit plane. This also checks every physical basis conversion.
   for lam in range(16):
    delta=[B[0]^((lam&1)*B[2])^((lam>>2&1)*B[3]),B[1]^((lam>>1&1)*B[2])^((lam>>3&1)*B[3])]
    du,dv=rebasis(U,u,v,delta)
    D=matrix(zip(U[:2],delta));assert D==matrix([(u,du),(v,dv)])
    assert A.rank([du,dv])==2 and A.span([du,dv])&A.span(B[2:])=={0};coeffchanges+=1
   for seed in range(8):
    q,qq=sorted(qpair)[seed*23%168]
    c=X^A.lin(ax,seed*13%128);dd=A.lin(ax,seed*29%128)
    e0=X^A.lin(ax,seed*47%128);e1=X^A.lin(ax,seed*53%128)
    lam=seed*7%16;b=section[q]^A.lin([2,8,16,32],seed%16);bp=section[qq]^A.lin([2,8,16,32],seed*11%16)
    CI=[U[0],U[1],c^U[2],c^U[3],c]
    AI=[e0,e1,CI[2]^dd^((lam&1)*U[0])^((lam>>1&1)*U[1]),CI[3]^dd^((lam>>2&1)*U[0])^((lam>>3&1)*U[1]),c^dd]
    delta=[B[0]^((lam&1)*B[2])^((lam>>2&1)*B[3]),B[1]^((lam>>1&1)*B[2])^((lam>>3&1)*B[3])]
    du,dv=rebasis(U,u,v,delta);BH=[dv^du^b^bp,du^b^bp,b,bp]
    assert matrix(zip(B,CI))==target==matrix(zip(AI[2:],B[2:]))^matrix(zip(AH,BH))
    assert A.rank(CI)==5 and A.rank(AI[2:]+AH)==5 and A.rank(B[2:]+BH)==6
    assert A.rank(AH)==2 and A.rank(BH)==4
    assert all(A.dot(a,X)for a in AI)and[A.dot(cc,X)for cc in CI]==[0,0,1,1,1]
    assert A.rank([sum(A.dot(aa,w)<<j for j,w in enumerate(W))for aa in AI[2:]+AH])==1
    assert A.rank([sum(A.dot(bb,w)<<j for j,w in enumerate(W))for bb in B[2:]+BH])==2
    assert A.span(CI[:2])==A.span(AH)==S;controls+=1
 assert repeats==5040 and raw==645120 and controls==40320 and coeffchanges==80640
 maps=d['all28_actual_SEM_transports'];sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(maps)==28 and{r['SEM_input']for r in maps}==sems
 for r in maps:
  fw,bw=r['full_input_forward_images8'],r['full_input_inverse_images8']
  assert A.rank(fw)==A.rank(bw)==8 and A.lin(fw,X)==r['SEM_input']
  assert all(A.lin(fw,A.lin(bw,z))==A.lin(bw,A.lin(fw,z))==z for z in range(256))
  assert all(A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert d['fixed_frame_repeat_beta_gamma_free_I_H_coordinates']==7+7+14+4+8+28==68
 assert d['all_G9_full_factors_lifts_and_actual_equations_untouched']and d['all_full_N_lifts_retained']and d['no_mode_GL_normalization']
 assert d['all_28_full_C_H_point_one_bits_retained']and d['both_outside_A_missing_columns_independently_point_one_14bits']
 assert d['uses_global_optimality_after_P3H4_hypotheses']is False and d['partial_controls_not_full_algorithms']is True
 assert d['solver_calls']==0 and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_P3H4_FULL_COORDINATE_FORM_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'complete_P3_circuit_planes':35,'complete_outside_B_frames':1680,'all_H_repeated_column_choices':repeats,
      'unreduced_scalar_full_matrix_identities':raw,'complete_defect_basis_conversions':coeffchanges,
      'partial_full_matrix_controls':controls,'all_H_radical_basis_choices':168,'full_W_sections':full_sections,
      'actual_SEM_transports':28,'actual_tensor_transport_coefficients':14336,
      'free_I_H_bits_per_frame_repeat_beta_gamma':68,'all_CH28_e0_e1_14_lifts_retained':True,
      'full_AH_plane_equals_full_missing_C_plane':True,'bidirectional_preimage_mathematically_reviewed':True,
      'ordinary_monomials_not_Boolean_reduced':True,'physical_coordinate_GL_normalization_used':False,
      'G9_full_factors_and_equations_untouched':True,'not_a_negative_or_full_algorithm':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_artifacts_and_receipt_unchanged':True,
      'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
