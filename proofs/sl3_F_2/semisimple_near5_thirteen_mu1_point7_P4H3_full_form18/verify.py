"""Full-coordinate P4/H3 mu1 point-seven form, no completion negative."""
from pathlib import Path
from itertools import combinations, product
from functools import reduce
from operator import xor
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent
PINNED={
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':'849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':'6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
 'semisimple_near5_thirteen_mu1_double_line_obstruction18/data.json':'6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358',
 'semisimple_near5_thirteen_mu1_double_line_obstruction18/verify.py':'713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c',
 'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json':'24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96',
}
X=64
W=[1,4,64,128]


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def mat(ps):return reduce(xor,(outer(a,b)for a,b in ps),0)


def coefficient_control(B,U,annx):
 """Literal coefficients of BOTH full x-slice identities, no reduction."""
 b0,b1,b2,b3,b4=B;u0,u1,u2,u3=U
 target=mat(zip(B[:4],U))
 # All free c/d/b/a coordinates are independent formal variables.
 cids=range(7);dids=range(7,14);aids=range(14,21)
 epsids=range(21,24);zetaids=range(24,27);bids=range(27,34)
 c={():X};d={};a={};b={}
 for i,v in enumerate(annx):
  c[(cids[i],)]=v;d[(dids[i],)]=v
  a[(aids[i],)]=v;b[(bids[i],)]=v
 def plus(*ps):
  out={}
  for p in ps:
   for m,v in p.items():out[m]=out.get(m,0)^v
  return {m:v for m,v in out.items()if v}
 def scalar_times_a(var):return {tuple(sorted((var,)+m)):v for m,v in a.items()}
 CI=[{():u0}]+[plus(c,{():u})for u in U[1:]]+[c]
 AI=[{}]+[plus(CI[j+1],d,{(epsids[j],):u0},scalar_times_a(zetaids[j]))for j in range(3)]+[plus(c,d)]
 AH=[{():u0},a,plus(a,{():u0})]
 BH=[plus(b,{():b0},*[{(epsids[j],):B[j+1]}for j in range(3)]),
     plus(b,*[{(zetaids[j],):B[j+1]}for j in range(3)]),b]
 def tensor_sum(pairs):
  out={}
  for pp,qq in pairs:
   for m,v in pp.items():
    for n,w in qq.items():
     mon=tuple(sorted(m+n));out[mon]=out.get(mon,0)^outer(v,w)
  return {m:v for m,v in out.items()if v}
 bc=tensor_sum([({():bi},ci)for bi,ci in zip(B,CI)])
 ab=tensor_sum(list(zip(AI[1:],[{():v}for v in B[1:]]))+list(zip(AH,BH)))
 assert bc==ab=={():target}
 return {'formal_parameter_count':34,'formal_squares_reduced':False,
         'A_x_slice_only_constant_matrix':target,
         'C_x_slice_only_constant_matrix':target,
         'all_nonconstant_coefficients_zero':True}


def build(B,U,a,c,d,e,eps,zeta,b):
 """All columns in the exact slot order i0,P1,P2,P3,P4 and H0,H1,H2."""
 u0,u1,u2,u3=U
 CI=[u0,c^u1,c^u2,c^u3,c]
 AI=[e]+[CI[j+1]^d^((eps>>j&1)*u0)^((zeta>>j&1)*a)for j in range(3)]+[c^d]
 AH=[u0,a,u0^a]
 BH=[b^B[0]^reduce(xor,(B[j+1]for j in range(3)if eps>>j&1),0),
     b^reduce(xor,(B[j+1]for j in range(3)if zeta>>j&1),0),b]
 return AI,CI,AH,BH


def compute():
 for rel,pin in PINNED.items():assert sha(P/rel)==pin,rel
 sp=importlib.util.spec_from_file_location('point7_full_form_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py')
 A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 N=A.span(A.rows(X));annx=[q for q in range(256)if not A.dot(q,X)]
 axbasis=A.basis(annx)
 assert len(N)==16 and len(axbasis)==7
 target=sum(A.image(X,1<<i)<<(8*i)for i in range(8))
 circuits=[list(p)for p in combinations(sorted(N-{0}),4)if reduce(xor,p)==0 and A.rank(p)==3]
 assert len(circuits)==105
 frames=[];hsets=set();controls=0
 for pp in circuits:
  assert A.rank(pp[:3])==3
  for b0 in sorted(N-A.span(pp)):
   B=[b0]+pp;bs=B[:4]
   inv={A.lin(bs,z):z for z in range(16)}
   U=[sum((inv[A.image(X,1<<i)]>>j&1)<<i for i in range(8))for j in range(4)]
   assert mat(zip(bs,U))==target and A.rank(U)==4 and A.span(U)==N
   u0=U[0]
   assert u0 in A.span(pp)-{0}
   hs=sorted({min(a,a^u0)for a in annx if a not in N})
   assert len(hs)==56
   for a in hs:
    assert A.rank([u0,a])==2 and len(A.span([u0,a])&N)==2
    hsets.add(tuple(sorted(A.span([u0,a])-{0})))
   symbolic=coefficient_control(B,U,axbasis)
   assert symbolic['A_x_slice_only_constant_matrix']==target
   # Deterministic full-lift controls include zero and mixed parameters.
   a=hs[0];c=X;d=e=eps=0;zeta=1;b=hs[-1]
   for seed in range(16):
    c=X^A.lin(axbasis,(seed*37)&127)
    d=A.lin(axbasis,(seed*53)&127);e=X^A.lin(axbasis,(seed*79)&127)
    eps=seed&7;zeta=1+seed%7;b=hs[(seed*11)%56]
    AI,CI,AH,BH=build(B,U,a,c,d,e,eps,zeta,b)
    assert all(A.dot(q,X)for q in AI)and all(A.dot(q,X)for q in CI[1:])
    assert not A.dot(CI[0],X)
    assert A.rank(AI[1:]+AH)==6 and A.rank(B[1:]+BH)==5
    assert mat(zip(B,CI))==target
    assert mat(zip(AI[1:],B[1:]))^mat(zip(AH,BH))==target
    assert A.rank(AH)==2 and A.rank(BH)==3
    D=mat(zip(AH,BH))
    assert A.rank([(D>>(8*i))&255 for i in range(8)])==2
    assert A.rank([sum(A.dot(v,w)<<j for j,w in enumerate(W))for v in AI[1:]+AH])==2
    assert A.rank([sum(A.dot(v,w)<<j for j,w in enumerate(W))for v in B[1:]+BH])==1
    controls+=1
   frames.append({'outside_B_columns_i0_P1_P2_P3_P4':B,
                  'actual_dual_columns_u0_u1_u2_u3':U,
                  'all56_full_H_second_columns_a_up_to_H1_H2_exchange':hs,
                  'all_unreduced_symbolic_slice_coefficients_checked':True})
 assert len(frames)==840 and len(hsets)==840 and controls==13440
 assert len({tuple(r['outside_B_columns_i0_P1_P2_P3_P4'])for r in frames})==840
 maps=[]
 for r in read(P/'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json')['all28_actual_SEM_transports']:
  fw,bw=r['full_input_forward_images8'],r['full_input_inverse_images8']
  assert all(A.lin(bw,A.lin(fw,1<<i))==1<<i for i in range(8))
  assert A.lin(fw,X)==r['SEM_input']
  for i,j,k in product(range(8),repeat=3):
   assert A.dot(A.image(fw[i],fw[j]),fw[k])==A.dot(A.image(1<<i,1<<j),1<<k)
  maps.append(r)
 assert len(maps)==28
 return {'scope':'Precise mu1 Cx7/P4H3 common selected H line beta(x)0: complete full-coordinate frame/circuit form; no branch exclusion.',
         'source_sha256':sha(HERE/'verify.py'),
         'immutable_dependencies':{str((P/p).relative_to(ROOT)):v for p,v in PINNED.items()},
         'canonical_x':X,'canonical_W':W,'N_basis':A.basis(N),'Annx_basis':axbasis,
         'all840_unordered_P4_outside_B_frames':frames,
         'all840_possible_full_AH_planes':sorted([list(p)for p in hsets]),
         'all28_actual_SEM_transports':maps,
         'full_point_slice_controls':controls,
         'continuous_free_binary_coordinates':{'c_point_one':7,'d_annx':7,'e_point_one':7,
                                             'epsilon':3,'zeta_nonzero':3,'b_fixed_beta_lift':4,
                                             'full_C_H_each_point_one':21},
         'zeta_values_retained':[1,2,3,4,5,6,7],
         'full_G_A_C_columns_in_Annx_remain_arbitrary':True,
         'all_full_G_selected_factor_lifts_retained':True,
         'original_BH_beta_all7_nonzero_even_W_forms_retained':True,
         'no_mode_GL4_normalization':True,'only_actual_input_maps_and_whole_term_permutations':True,
         'original_factor_zeros_not_removed_except_rank_forced_nonzeros':True,
         'unreduced_symbolic_coefficients_checked':True,
         'uses_global_optimality_after_P4H3_hypotheses':False,
         'partial_controls_are_not_full_algorithms':True,'solver_calls':0,
         'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}


def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(HERE/'data.json')
 out={'status':'MU1_POINT7_P4H3_FULL_FORM_PASS','source_sha256':sha(HERE/'verify.py'),
      'data_sha256':sha(HERE/'data.json'),'outside_B_frames':840,'H_full_plane_choices_per_frame':56,
      'raw_symbolic_slice_checks':840,'partial_slice_controls':13440,'actual_input_maps':28,
      'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()
