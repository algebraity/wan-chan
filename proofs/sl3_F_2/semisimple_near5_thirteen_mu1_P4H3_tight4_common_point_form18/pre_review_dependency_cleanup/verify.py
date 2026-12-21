"""Generic precise P4/H3 own-four common-point/translation/ordinary diagonal form."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_tight4_outside_C_rank7_18/data.json':'bf88000a70c8610d3fd95d5a276254837321077c46872b078b6849b65950212c',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_outside_C_rank7_18/verify.py':'95ee497d722697255fcf7bd85235d7531e955f3af522e840c4e3cb5e3174756b',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json':'2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'flag_near5_exclusion18/data.json':'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d',
 'semisimple_near5_thirteen_balanced_exclusion18/data.json':'f4b062035d33873de39d23321c068391a7b71394554743bc798e90dd3cba59d8',
 'semisimple_near5_thirteen_balanced_exclusion18/verify.py':'58c64bd0a520511870260ddea18403e25b1d96c59b7f62f83df0e85df52b1fa9'}
MON=[(0,0),(1,1),(2,2),(0,1),(0,2),(1,2)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def scalar_product(a,b):
 z=0
 for i,j in product(range(3),repeat=2):
  if a>>i&1 and b>>j&1:z^=1<<MON.index(tuple(sorted((i,j))))
 return z
def scalar_times_vector(s,v):return sum((v<<(8*i))for i in range(6)if s>>i&1)
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 sp=importlib.util.spec_from_file_location('common_point_form_actual',P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py');A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P4H3_tight4_remainders18/data.json')
 # All source point-five words, including both omission arrangements.
 near=[]
 for a,c in product(range(64),repeat=2):
  if a.bit_count()not in(5,6)or c.bit_count()not in(5,6)or a==c==63:continue
  aa,cc=a,c
  if aa==63:aa,cc=cc,aa
  r=next(i for i in range(6)if not(aa>>i&1));b=1<<r
  if cc>>r&1:outcome='UNIT_FULL_COLUMN_RELATION_FORCES_ZERO_ORIGINAL_G_FACTOR'
  else:assert cc==aa;outcome='SHARED_FIVE_SUPPORT_BALANCED_SEM13_OR_FLAG_LIVE14_CONTRADICTION'
  near.append({'A_point_word':a,'C_point_word':c,'forced_nonzero_B_point_word':b,'outcome':outcome})
 assert len(near)==48
 words=[]
 for b in range(64):
  if not b or b.bit_count()%2:outcome='NONZERO_EVEN_WORD_REQUIRED'
  elif b.bit_count()==2:outcome='EXACT_COMMON_FULL_A_C_PAIR_MERGE_GIVES_SEM_LIVE_AT_MOST12'
  else:assert b.bit_count()in(4,6);outcome='RETAINED'
  words.append({'B_R_y_word':b,'weight':b.bit_count(),'outcome':outcome})
 # Full N parts of beta*[(c+h1)dv+(h1+h2)b] cancel iff the two exact cases below hold.
 nmodels=[];ntests=0
 for mu,lam,dv,bn in product(range(1,8),range(8),range(1,16),range(16)):
  z=sum(((dv if lam>>i&1 else 0)^(bn if mu>>i&1 else 0))<<(4*i)for i in range(3))
  good=not z;assert good==((lam==0 and bn==0)or(lam==mu and bn==dv));ntests+=1
  if good:nmodels.append({'mu_bits':mu,'lambda_bits':lam,'nonzero_dv_N_bits':dv,'b_N_bits':bn})
 assert ntests==13440 and len(nmodels)==210
 records=[];comparisons=0;images=0;wtuples=0
 for ctx in old['all28_actual_tight4_remainder_covers']:
  x=ctx['SEM_input'];W=ctx['W_basis'];ws=A.span(W);D=A.span(ctx['full_D_basis']);N=A.span(ctx['AnnW_basis'])
  U=[]
  for w in W:
   if w not in A.span([x]+U):U.append(w)
  assert len(U)==3
  dbits={d:sum(A.dot(d,u)<<i for i,u in enumerate(U))for d in D};assert set(dbits.values())==set(range(8))
  for sy in ctx['all9_rank4_kernel_output_domains']:
   y=sy['kernel_input_y'];L=A.basis(d for d in D if not A.dot(d,y));ls=A.span(L)
   assert len(L)==2
   for w in ws:assert A.image(y,w)==((A.dot(L[0],w)*L[1])^(A.dot(L[1],w)*L[0]));images+=1
   rad={v for v in range(256)if not A.image(y,v)}
   aw={q for q in range(256)if all(not A.dot(q,v)for v in rad)}
   assert len(aw)==16 and len(N&aw)==4
   models=[]
   for hd,alpha,mu,beta in product(sorted(ls),sorted(D-{0}),sorted(D),sorted(D-{0})):
    # Actual ordinary outer repeated-input R polynomial, in all six quotient monomials.
    rpoly=0
    for i in range(3):rpoly^=A.image(y,U[i])<<(8*MON.index((i,i)))
    for i,j in product(range(3),repeat=2):
     if A.dot(hd,U[i]):rpoly^=A.image(y,U[j])<<(8*MON.index(tuple(sorted((i,j)))))
    rhs=scalar_times_vector(scalar_product(dbits[alpha],dbits[mu]),beta)
    comparisons+=1
    if rpoly!=rhs:continue
    assert hd==beta and beta in ls-{0} and alpha in ls-{0,beta} and mu==alpha^beta
    hlifts=sorted(hd^n for n in N&aw);assert len(hlifts)==4
    # All W restrictions c,h0,h1,h2 in the rank-seven outside C space.
    pointone=sorted(d for d in range(256)if A.dot(d,x)and not A.dot(d,y)and d in A.span(ctx['full_D_basis']+[next(q for q in range(256)if A.dot(q,x)and all(not A.dot(q,v)for v in U))]))
    # Use restrictions on literal W as four-bit masks, never a full-factor normalization.
    ones=sorted(q for q in range(16)if A.dot(q,sum(A.dot(z,x)<<i for i,z in enumerate(W))) ) if False else None
    masks=[q for q in range(16)if A.dot(q,sum((1<<i)for i,w in enumerate(W)if False))] if False else []
    coord={w:next(t for t in range(16)if A.lin(W,t)==w)for w in ws}
    oneforms=[q for q in range(16)if A.dot(q,coord[x])and not A.dot(q,coord[y])]
    mw=sum(A.dot(mu,w)<<i for i,w in enumerate(W));assert mw
    tuples=[]
    for c,h0,h1,h2 in product(oneforms,repeat=4):
     if A.rank([c,h0,h1,h2])!=3 or h1^h2!=mw:continue
     if c not in(h1,h2):continue
     tuples.append([c,h0,h1,h2])
    assert len(tuples)==16;wtuples+=len(tuples)
    models.append({'alpha_full_D_section':alpha,'beta_full_D_section':beta,'mu_full_D_section':mu,
     'translation_h_full_lifts':hlifts,'all16_outside_C_restriction_tuples':tuples,
     'case_c_equals_h1_forces_full_BH2_equals_beta_D':True,
     'case_c_equals_h2_forces_full_BH1_equals_beta_D':True})
   assert len(models)==6
   records.append({'SEM_input':x,'kernel_y':y,'W_basis':W,'W_quotient_basis':U,'L_basis':L,
    'all6_ordinary_full_D_factorizations':models,'all15_nonzero_dv_full_values':sorted(N-{0}),
    'selected_H0_never_in_D_since_du_not_in_span_dv':True})
 assert len(records)==252 and comparisons==395136 and images==4032 and wtuples==24192
 return {'scope':'Entire precise P4/H3 selected own-four branch: common outer point words six, full A_R=C_R+h, B_R six-circuit; exact ordinary full-output H-factor constraints. Necessary form, no whole branch exclusion.',
 'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
 'all48_near_five_outer_word_cases':near,'all64_middle_point_words':words,
 'all13440_full_N_linear_cases_checked':ntests,'all210_full_N_preimage_models':nmodels,
 'ordinary_quotient_monomial_index_pairs':list(map(list,MON)),
 'all252_common_point_records':records,'ordinary_full_D_comparisons':comparisons,
 'all_full_W_image_checks':images,'all_outside_C_projected_tuples':wtuples,
 'both_outer_R_point_words_all6':True,'full_middle_R_kernel_allones':True,
 'middle_point_word_weights_retained':[4,6],'full_middle_point_at_y_at_least6':True,
 'full_A_R_equals_full_C_R_plus_common_h_in_AnnWy':True,
 'alpha_and_beta_distinct_in_L_D_intersect_AnnWy':True,'beta_annihilates_y':True,
 'exactly_one_of_full_BH1_BH2_equals_actual_beta_D_section':True,
 'CH_and_all_other_full_lifts_retained':True,'no_global_optimality_or_minimum6_premise':True,
 'uses_analytic_FLAG14_SEM13_and_balanced_SEM13':True,
 'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_TIGHT4_COMMON_POINT_TRANSLATION_AND_FULL_H_SECTION_PASS','source_sha256':sha(H/'verify.py'),
  'data_sha256':sha(H/'data.json'),'actual_common_points':252,'ordinary_comparisons':395136,
  'full_N_preimage_tests':13440,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
