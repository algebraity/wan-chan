"""Independent exhaustive equal-plane extension and unique-kernel audit."""
from pathlib import Path
from itertools import combinations,product
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DATA='f843b1d33d3942d077b80d34c4c8fd0f0abd48872e824e6a7d14d0110327e4eb'
SOURCE='2515fa862f204459f8cbd88f3a869f49016f7d86a44e773744a58140ad18df62'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):return len(span(vs)).bit_length()-1
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('equal_plane_independent_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(H.parents[2]/rel)==pin
 planes={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,8),2)};r1={mat(a,c):(a,c)for a,c in product(range(1,8),repeat=2)}
 records=d['all7_equal_active_plane_extension_covers'];assert len(records)==7 and{tuple(r['equal_active_plane_points'])for r in records}==planes
 good=bad=contexts=models=wordchecks=0
 for r in records:
  pp=set(r['equal_active_plane_points']);pb=r['plane_basis'];assert span(pb)==pp|{0}
  K=[mat(a,c)for a,c in product(pb,repeat=2)];PP=span(K);E0=span(K+[10,68,160]);assert len(PP)==16 and len(E0)==64
  assert K==r['supplied_four_K_basis_products']and span(r['Alt3_plus_P_squared_basis'])==E0
  R0=set(r1)&E0;assert len(R0)==9 and span(R0)==PP and set(r['all9_rankone_points_in_rank6_space'])==R0
  expected={frozenset(E0|{v^w for w in E0})for v in range(512)if v not in E0};assert len(expected)==7
  exts=r['all7_rank7_extensions'];assert len(exts)==7 and{frozenset(span(z['space_basis']))for z in exts}==expected
  for e in exts:
   EE=span(e['space_basis']);v=e['extra_matrix'];assert v not in E0 and EE==E0|{v^w for w in E0}
   R=set(r1)&EE;stored={z['matrix']:(z['first'],z['third'])for z in e['rankone_points']}
   assert stored=={m:r1[m]for m in R};rrank=rank(R);assert rrank==e['rankone_span_rank']
   if not e['rankone_generated']:assert rrank==6 and len(R)==17;bad+=1;continue
   assert rrank==7 and len(R)==13;good+=1
   fibres={z['first']:set(z['all_permitted_nonzero_third'])for z in e['complete_first_factor_fibres']}
   assert fibres=={a:{c for m,(aa,c)in r1.items()if aa==a and m in R}for a in range(1,8)}
   for a in range(1,8):
    if a in pp:assert fibres[a]==pp
    else:assert len(fibres[a])==1 and not fibres[a]&pp
   hrs=e['all4_outside_alpha_contexts'];assert len(hrs)==4 and{z['alpha']for z in hrs}==set(range(1,8))-pp
   for h in hrs:
    a=h['alpha'];kap=h['unique_nonzero_third_kappa'];assert fibres[a]=={kap};contexts+=1
    exp=set()
    for m0,m1 in product(R,repeat=2):
     if rank([mat(a,kap),0]+K+[m0,m1])==7:
      for lm,mu in((0,kap),(kap,0),(kap,kap)):exp.add((lm,mu,m0,m1))
    assert len(exp)==18
    got=set()
    for z in h['all18_rank7_supplied_outer_lists']:
     lm,mu=z['lambda_mask'],z['mu_mask'];m0,m1=z['original_R_outer_products'];key=lm,mu,m0,m1;assert key in exp and key not in got;got.add(key)
     cols=[mat(a,lm),mat(a,mu)]+K+[m0,m1];images=[0]*256
     for u in range(1,256):
      low=u&-u;images[u]=images[u^low]^cols[low.bit_length()-1]
     ker=[u for u,v in enumerate(images)if not v];wordchecks+=256
     word=1 if lm==0 else 2 if mu==0 else 3;assert ker==[0,word]and z['outer_kernel_word']==word
     assert z['full_dv_nonzero_compatible']==bool(word&1);models+=1
    assert got==exp
 assert(good,bad,contexts,models,wordchecks)==(28,21,112,2016,516096)
 actual=d['all28_physical_D_representative_records'];sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 assert len(actual)==28 and{r['SEM_input']for r in actual}==sem
 for r in actual:
  x=r['SEM_input'];W=span(r['W_basis']);U=r['common_quotient_basis'];assert len(W)==16 and W=={v for v in range(256)if not A.image(x,v)}and rank([x]+U)==4
  D=span(A.image(a,c)for a,c in product(U,repeat=2));assert len(D)==8 and span(r['actual_full_middle_D_basis'])==D
  bs=r['all7_beta_full_representatives'];assert len(bs)==7 and{z['beta_on_common_quotient']for z in bs}==set(range(1,8))
  for z in bs:
   bd=z['unique_full_beta_D'];assert bd in D and sum(A.dot(bd,u)<<i for i,u in enumerate(U))==z['beta_on_common_quotient']
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_P4H3_OWN8_EQUAL_PLANE_MIDDLE_FORM_PASS','subject_source_sha256':SOURCE,'subject_data_sha256':DATA,
 'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,
 'complete_rank7_extensions':49,'positive_rankone_generated_extensions':good,'rejected_extensions':bad,
 'outside_alpha_contexts':contexts,'exact_supplied_outer_lists':models,'complete_kernel_word_checks':wordchecks,
 'actual_SEM_centers':28,'actual_full_beta_D_representatives':196,'primary_bytes_preserved':True,
 'no_subject_or_subject_actual_helper_import':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
