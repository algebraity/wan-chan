"""Full outside/circuit preimage for precise mu1 point-seven P3/H4."""
from pathlib import Path
from itertools import combinations, product
from functools import reduce
from operator import xor
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PINNED={
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_near5_thirteen_point7_one_two_reduction18/data.json':'71e39db4334428755a3be06900a40c2bbb25c19a639258851fa57c73a6a7a65a',
 'semisimple_near5_thirteen_point7_one_two_reduction18/verify.py':'90b2b84da51d13ff1ecae2120ccde384886d9b0e1116bfe578c0b63bacbca5fa',
 'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json':'24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96',
}
X=64;W=[1,4,64,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def mat(pairs):return reduce(xor,(outer(a,b)for a,b in pairs),0)
def add(*ps):
 out={}
 for p in ps:
  for m,v in p.items():out[m]=out.get(m,0)^v
 return {m:v for m,v in out.items()if v}
def coeffs(pairs):
 out={}
 for a,b in pairs:
  for m,v in a.items():
   for n,w in b.items():
    q=tuple(sorted(m+n));out[q]=out.get(q,0)^outer(v,w)
 return {m:v for m,v in out.items()if v}
def coordinates(bs,v):
 for z in range(1<<len(bs)):
  if reduce(xor,(b for i,b in enumerate(bs)if z>>i&1),0)==v:return z
 raise AssertionError('not in span')
def change_pair(U,u,v,delta):
 # D=U0*d0+U1*d1=u*du+v*dv. Each scalar row is solved exactly.
 xy=[coordinates(U,[u,v][i])for i in range(2)]
 inv=[coordinates(xy,1<<i)for i in range(2)]
 return [reduce(xor,(delta[i]for i in range(2)if inv[i]>>j&1),0)for j in range(2)]
def build(B,U,u,v,c,d,e0,e1,lam,b,bp):
 CI=[U[0],U[1],c^U[2],c^U[3],c]
 AI=[e0,e1,CI[2]^d^((lam&1)*U[0])^((lam>>1&1)*U[1]),
     CI[3]^d^((lam>>2&1)*U[0])^((lam>>3&1)*U[1]),c^d]
 delta=[B[0]^((lam&1)*B[2])^((lam>>2&1)*B[3]),
        B[1]^((lam>>1&1)*B[2])^((lam>>3&1)*B[3])]
 du,dv=change_pair(U[:2],u,v,delta)
 AH=[v,v^u,u,u];BH=[dv^du^b^bp,du^b^bp,b,bp]
 return AI,CI,AH,BH
def symbolic(B,U,u,v,annx):
 c={():X,**{(i,):z for i,z in enumerate(annx)}}
 d={(7+i,):z for i,z in enumerate(annx)}
 b={(14+i,):1<<i for i in range(8)};bp={(22+i,):1<<i for i in range(8)}
 lamids=range(30,34)
 CI=[{():U[0]},{():U[1]},add(c,{():U[2]}),add(c,{():U[3]}),c]
 AI=[{}, {},add(CI[2],d,{(30,):U[0],(31,):U[1]}),
     add(CI[3],d,{(32,):U[0],(33,):U[1]}),add(c,d)]
 delta=[{():B[0],(30,):B[2],(32,):B[3]},
        {():B[1],(31,):B[2],(33,):B[3]}]
 # Change the two output coordinates coefficient by coefficient.
 dp=[{},{}]
 for m in [(),(30,),(31,),(32,),(33,)]:
  cc=change_pair(U[:2],u,v,[z.get(m,0)for z in delta])
  for j in range(2):
   if cc[j]:dp[j][m]=cc[j]
 du,dv=dp;AH=[v,v^u,u,u]
 BH=[add(dv,du,b,bp),add(du,b,bp),b,bp]
 target=mat(zip(B[:4],U))
 assert coeffs([({():bi},ci)for bi,ci in zip(B,CI)])=={():target}
 assert coeffs(list(zip(AI[2:],[{():bi}for bi in B[2:]]))+
               [({():a},bb)for a,bb in zip(AH,BH)])=={():target}
 return True
def compute():
 for p,h in PINNED.items():assert sha(P/p)==h,p
 sp=importlib.util.spec_from_file_location('point7_P3H4_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py');A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 N=A.span(A.rows(X));ax=A.basis([z for z in range(256)if not A.dot(z,X)])
 target=sum(A.image(X,1<<i)<<(8*i)for i in range(8))
 triples=A.planes(N);assert len(triples)==35
 frames=[];symbols=controls=0
 # Literal W-dual section, with all N-lifts left free.
 section=[next(z for z in range(256)if sum(A.dot(z,w)<<i for i,w in enumerate(W))==q)for q in range(16)]
 qchoices=[(q,r)for q,r in product(range(1,16),repeat=2)if q!=r and (q&4 or r&4)]
 assert len(qchoices)==168
 for pp in triples:
  Y=A.span(pp)
  for b0,b1 in combinations(sorted(N-Y),2):
   if A.rank(list(pp)+[b0,b1])!=4:continue
   B=[b0,b1]+list(pp);bs=B[:4]
   inv={A.lin(bs,z):z for z in range(16)}
   U=[sum((inv[A.image(X,1<<i)]>>j&1)<<i for i in range(8))for j in range(4)]
   assert mat(zip(bs,U))==target and A.rank(U)==4
   S=A.span(U[:2]);assert len(S)==4
   ah=[]
   for u in sorted(S-{0}):
    v=min(S-{0,u});AH=[v,v^u,u,u]
    assert symbolic(B,U,u,v,ax);symbols+=1
    for seed in range(8):
     q,r=qchoices[(seed*23)%168]
     c=X^A.lin(ax,seed*13&127);d=A.lin(ax,seed*29&127)
     e0=X^A.lin(ax,seed*47&127);e1=X^A.lin(ax,seed*53&127)
     lam=seed*7&15;b=section[q]^A.lin(A.basis(N),seed&15)
     bp=section[r]^A.lin(A.basis(N),seed*11&15)
     AI,CI,AH1,BH=build(B,U,u,v,c,d,e0,e1,lam,b,bp)
     assert AH==AH1 and A.rank(AI[2:]+AH)==5 and A.rank(B[2:]+BH)==6
     assert mat(zip(B,CI))==target
     assert mat(zip(AI[2:],B[2:]))^mat(zip(AH,BH))==target
     assert A.rank(AH)==2 and A.rank(BH)==4
     assert A.rank([sum(A.dot(a,w)<<j for j,w in enumerate(W))for a in AI[2:]+AH])==1
     assert A.rank([sum(A.dot(a,w)<<j for j,w in enumerate(W))for a in B[2:]+BH])==2
     controls+=1
    ah.append({'repeated_AH_column_u':u,'other_AH_column_v':v,'whole_H_A_column_order':AH})
   frames.append({'outside_B_columns_two_missing_then_P3':B,'actual_dual_columns_U':U,
                  'fixed_full_AH_plane_basis':U[:2],'all3_repeated_column_choices':ah})
 assert len(frames)==1680 and symbols==5040 and controls==40320
 assert len({tuple(r['outside_B_columns_two_missing_then_P3'])for r in frames})==1680
 maps=[]
 for r in read(P/'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json')['all28_actual_SEM_transports']:
  fw,bw=r['full_input_forward_images8'],r['full_input_inverse_images8']
  assert A.lin(fw,X)==r['SEM_input']
  assert all(A.lin(bw,A.lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.dot(A.image(fw[i],fw[j]),fw[k])==A.dot(A.image(1<<i,1<<j),1<<k)
  maps.append(r)
 return {'scope':'Precise point7(1,2)/P3H4 full outside and H parameterization; no completion negative.',
         'source_sha256':sha(HERE/'verify.py'),
         'immutable_dependencies':{str((P/p).relative_to(ROOT)):h for p,h in PINNED.items()},
         'canonical_x':X,'canonical_W':W,'all1680_outside_B_frames':frames,
         'all168_ordered_H_radical_basis_pairs_not_both_annx':[list(z)for z in qchoices],
         'full_W_covector_section':section,'all28_actual_SEM_transports':maps,
         'raw_symbolic_checks':symbols,'partial_full_slice_controls':controls,
         'fixed_frame_repeat_beta_gamma_free_I_H_coordinates':68,
         'all_28_full_C_H_point_one_bits_retained':True,
         'both_outside_A_missing_columns_independently_point_one_14bits':True,
         'all_G9_full_factors_lifts_and_actual_equations_untouched':True,
         'all_full_N_lifts_retained':True,'no_mode_GL_normalization':True,
         'uses_global_optimality_after_P3H4_hypotheses':False,
         'partial_controls_not_full_algorithms':True,'solver_calls':0,
         'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(HERE/'data.json')
 out={'status':'MU1_POINT7_P3H4_FULL_FORM_PASS','data_sha256':sha(HERE/'data.json'),
      'source_sha256':sha(HERE/'verify.py'),'outside_B_frames':1680,'frame_H_geometries':5040,
      'raw_symbolic_slice_checks':5040,'partial_controls':40320,'actual_maps':28,
      'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
