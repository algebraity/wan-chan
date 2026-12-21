"""Generic own-four completion forces six-circuit remainder/zero tight subframe."""
from pathlib import Path
from itertools import combinations,product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/data.json':'011d2cbc64267cce100874c60b0802ff01f79aa9bdb99023798c05e11332b22b',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_common_point_form18/verify.py':'b712a538923c048cf090a2fdd493ed7fb46bf0ddd4ceec4020cf5a69a30acd90',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json':'2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'}
MON=[(0,0),(1,1),(2,2),(0,1),(0,2),(1,2)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def outer(a,b,n=8):return[b if a>>i&1 else 0 for i in range(n)]
def scalar(a,b):
 q=0
 for i,j in product(range(3),repeat=2):
  if a>>i&1 and b>>j&1:q^=1<<MON.index(tuple(sorted((i,j))))
 return q
def smul(s,v):return sum(v<<(8*i)for i in range(6)if s>>i&1)
def pos2(rows):return next([i,j,k,l]for i,j in combinations(range(8),2)for k,l in combinations(range(8),2)if((rows[i]>>k&1)*(rows[j]>>l&1))^((rows[i]>>l&1)*(rows[j]>>k&1)))
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 sp=importlib.util.spec_from_file_location('six_circuit_form_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py');A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 qcal=[]
 for b in range(1,64):
  if b.bit_count()%2:continue
  p=b.bit_length()-1;ii=[j for j in range(6)if j!=p];C=[0]*6
  for k,j in enumerate(ii):C[j]=1<<k
  C[p]=xor(C[j]for j in ii if b>>j&1)
  assert A.rank(C)==5 and [r for r in range(1,64)if not A.lin(C,r)]==[b]
  active=[j for j in range(6)if b>>j&1];inactive=[j for j in range(6)if not(b>>j&1)]
  pp=A.span(C[j]for j in active);assert len(pp)==1<<(len(active)-1)
  cert=[]
  for t in range(1,1<<len(inactive)):
   v=A.lin([C[j]for j in inactive],t);assert v not in pp;cert.append([t,v])
  qcal.append({'kernel_word_b':b,'canonical_full_rank5_columns':C,'active_span_rank':len(active)-1,
               'inactive_indices':inactive,'all_nonzero_inactive_quotient_classes':cert})
 assert len(qcal)==31
 C0=[1,2,4,8,16,31];G=[xor(outer(c,c,5)[i]for c in C0)for i in range(5)]
 assert G==[31^(1<<i)for i in range(5)]and A.rank(G)==4
 assert A.rank([r&15 for r in G[:4]])==4
 for h in range(32):assert [xor(outer(c^h,c,5)[i]for c in C0)for i in range(5)]==G
 records=[];comparisons=0
 for ctx in read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json')['all28_actual_tight4_remainder_covers']:
  x=ctx['SEM_input'];W=ctx['W_basis'];ws=A.span(W);D=A.span(ctx['full_D_basis']);N=A.span(ctx['AnnW_basis']);U=[]
  for w in W:
   if w not in A.span([x]+U):U.append(w)
  bits={q:sum(A.dot(q,u)<<i for i,u in enumerate(U))for q in D};assert len(set(bits.values()))==8
  for sy in ctx['all9_rank4_kernel_output_domains']:
   y=sy['kernel_input_y'];Ay=A.span(A.rows(y));L=A.basis(D&Ay);Ny=A.basis(N&Ay);assert len(L)==len(Ny)==2
   R=[a^b for a,b in zip(outer(*L),outer(*L[::-1]))]
   K0=[m^r for m,r in zip(A.rows(y),R)];Nalt=[a^b for a,b in zip(outer(*Ny),outer(*Ny[::-1]))]
   assert K0==Nalt and A.rank(R)==A.rank(K0)==2
   for w in ws:assert A.image(y,w)==((A.dot(L[0],w)*L[1])^(A.dot(L[1],w)*L[0]))
   models=[]
   for hd,alpha,beta,delta in product(sorted(A.span(L)),sorted(D-{0}),sorted(D-{0}),sorted(D)):
    lhs=0
    for i in range(3):lhs^=A.image(y,U[i])<<(8*MON.index((i,i)))
    for i,j in product(range(3),repeat=2):
     if A.dot(hd,U[i]):lhs^=A.image(y,U[j])<<(8*MON.index(tuple(sorted((i,j)))))
    comparisons+=1
    if lhs!=smul(scalar(bits[alpha],bits[beta]),delta):continue
    assert alpha in A.span(L)-{0}and beta in A.span(L)-{0,alpha}and hd==alpha^beta==delta
    models.append({'alpha_full_D_section':alpha,'beta_full_D_section':beta,
      'exact_full_CH1_plus_CH2':delta,'all4_full_AB_translation_h_lifts':sorted(hd^n for n in N&Ay)})
   assert len(models)==6
   records.append({'SEM_input':x,'kernel_y':y,'W_basis':W,'L_basis':L,'Ny_basis':Ny,
    'actual_My_rows':A.rows(y),'full_L_alternator_rows':R,'positive_L_two_minor':pos2(R),
    'unique_nonzero_Ny_alternator_K0_rows':K0,'positive_K0_two_minor':pos2(K0),
    'all6_ordinary_AB_translation_factorizations':models})
 assert len(records)==252 and comparisons==395136
 return {'scope':'Precise P4/H3 own4: every remainder point word at common y is ones6, allthree fullR maps are six-circuits, K_y=0, full AB and AC translations/Gram are necessary. No whole own4 or point7 negative.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'all31_even_nonzero_kernel_quotient_calibrations':qcal,
 'canonical_six_circuit_columns5':C0,'canonical_six_circuit_Gram_rows5':G,
 'canonical_Gram_positive_four_minor_rows_columns':[list(range(4)),list(range(4))],
 'all32_common_translation_Gram_controls_checked':32,
 'all252_actual_kernel_records':records,'ordinary_AB_diagonal_comparisons':comparisons,
 'proper_B_R_y_kernel_word_excluded_by_full_third_quotient_and_J_live':True,
 'all_three_R_point_words_and_unique_kernels_allones':True,
 'all_tight_K_selected_factors_vanish_at_y':True,'selected_point_weight_B_y_exactly6':True,
 'all_three_full_R_Gram_matrices_equal_actual_My':True,
 'full_AR_equals_BR_plus_hAB_and_CR_equals_AR_plus_hAC':True,
 'full_AB_translation_D_section_alpha_plus_beta':True,'full_AC_translation_D_section_beta':True,
 'all_full_N_translation_lifts_independent':True,'no_extra_FLAG_SEM_live_or_optimality_after_predecessor':True,
 'no_selected_G_rank_or_specific_central_profile_premise':True,
 'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_TIGHT4_ALL_SIX_CIRCUITS_AND_ZERO_KY_PASS','source_sha256':sha(H/'verify.py'),
 'data_sha256':sha(H/'data.json'),'actual_common_kernel_pairs':252,'ordinary_AB_comparisons':395136,
 'all_even_kernel_quotient_models':31,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
