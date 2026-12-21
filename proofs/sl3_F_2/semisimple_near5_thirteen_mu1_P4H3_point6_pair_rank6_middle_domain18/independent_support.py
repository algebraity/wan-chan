"""Independent binary support/volume primitives; imports no primary checker."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import hashlib,importlib.util,json,time
P=Path(__file__).resolve().parent.parent;ROOT=P.parents[1]
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=(v&-v).bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def lin(bs,v):return xx(b for i,b in enumerate(bs)if v>>i&1)
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def sigma(v):return sum(((v>>(3*i+i))&1)<<i for i in range(3))|sum((((v>>(3*i+j))^(v>>(3*j+i)))&1)<<(3+k)for k,(i,j)in enumerate(combinations(range(3),2)))
ALT=[160,68,10]
def actual():
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('own6_chain_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A);return A
def p5():
 qs={frozenset((0,a,b,a^b))for a,b in combinations(range(1,64),2)};assert len(qs)==651
 r1={mat(a,c):(a,c)for a,c in product(range(1,8),repeat=2)};good={q:{v for v in r1 if sigma(v)in q}for q in qs if rank(v for v in r1 if sigma(v)in q)==5};assert len(good)==7
 for q,vs in good.items():
  pairs={r1[v]for v in vs};ms={a^c for a,c in pairs};assert len(ms)==1;m=next(iter(ms));assert m and pairs=={(r,r^m)for r in range(1,8)if r!=m}
  assert len(vs)==6 and xx(vs)==0 and all(rank(z)==5 for z in combinations(vs,5))
  assert [xx(mat(r,r^m)for r in range(1,8)if r!=m and r>>j&1)for j in range(3)]==ALT
 return good
def point_bad(count,first,second):
 if count<4:return True
 if count==4:return bool(first or second)
 if count==5:return bool(first and second)
 return False
def point_kind(count):return'POINT_FLOOR'if count<4 else'TIGHT4_NONZERO_OPPOSITE'if count==4 else'NEAR5_BOTH_OPPOSITES_NONZERO'
def inspect(H,data,source):
 assert sha(H/'data.json')==data and sha(H/'verify.py')==source
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 return d,before
def preserved(H,before):assert before=={n:sha(H/n)for n in before}
def pairs_audit(H,data,source):
 st=time.monotonic();d,before=inspect(H,data,source);A=actual();good=p5()
 sat=[];census=Counter()
 for rs in product(range(4),repeat=6):
  ws=[sum(dot(r,u)for r in rs)for u in range(1,4)];assert sum(ws)<=12
  if min(ws)>=4:assert ws==[4]*3 and Counter(rs)=={1:2,2:2,3:2};sat.append(tuple(rs));census['SATURATED_TIGHT4']+=1
  else:census['POINT_FLOOR_FAILURE']+=1
 assert census==d['all4096_six_plane_code_census']and{tuple(z['all6_plane_columns'])for z in d['all90_saturated_codes']}==set(sat)and len(sat)==90
 truths=d['all12_linear_active_annihilator_truths'];assert len(truths)==12
 for z in truths:
  c,a=z['nonzero_active_covector'],z['other_covector'];act=[u for u in range(1,4)if dot(c,u)];assert z['active_inputs']==act and rank(act)==2
  assert z['vanishes_on_all_active_inputs']==all(not dot(a,u)for u in act)==(a==0)
 assert{(z['nonzero_active_covector'],z['other_covector'])for z in truths}==set(product(range(1,4),range(4)))
 ss=d['all7_P5_six_product_volume_identities'];assert len(ss)==7 and{z['offset_m']for z in ss}==set(range(1,8))
 for z in ss:
  m=z['offset_m'];assert frozenset(span(z['quotient_plane_basis']))in good and z['all6_first_factors']==[r for r in range(1,8)if r!=m]
  cubic=sum(int(len({i,j,k})==3)<<(9*j+3*i+k)for i,j,k in product(range(3),repeat=3));assert int(z['full_six_term_volume_coefficients'],16)==cubic
 cases=d['all1050_mu_zero_basis_cases'];expected={(m,al,a,t)for m in range(1,8)for al,a in permutations([r for r in range(1,8)if r!=m],2)for t in range(1,8)if t not in(m,a)};got=set();hist=Counter();leaves=0
 for z in cases:
  m,al,a,t=z['offset_m'],z['outside_alpha'],z['active_first_a'],z['missing_first_point'];key=m,al,a,t;assert key in expected and key not in got;got.add(key)
  R=sorted(set(range(1,8))-{m,a,t});u=next(u for u in range(1,8)if not dot(al,u)and not dot(a,u));assert len(R)==4
  assert z['all4_R_first_points']==R and z['kernel_quotient_input']==u and(z['H_lambda'],z['H_mu'])==(al^m,0)and z['active_third_gamma']==a^m
  cols=[mat(r,r^m)for r in range(1,8)if r not in(m,t)];assert rank(cols)==5
  assert[xx(mat(r,r^m)for r in range(1,8)if r not in(m,t)and(r^t)>>j&1)for j in range(3)]==ALT
  e,f=dot(m,u),dot(t,u);ra=sum(dot(r,u)for r in R);assert(z['m_at_kernel'],z['t_at_kernel'],z['original_R_A_weight'])==(e,f,ra)
  for order in permutations(R):
   active=[r for r in order if dot(r,u)];bf=any(dot(r^t,u)for r in active);cf=any(dot(r^m,u)for r in active)
   assert all(dot(r^t,u)==1^f and dot(r^m,u)==1^e for r in active)
   for i0 in range(2):assert point_bad(ra+i0,bf,cf);hist[point_kind(ra+i0)]+=1;leaves+=1
 assert got==expected and len(got)==1050 and leaves==50400 and dict(hist)==d['scalar_leaf_census']
 sem={x for x in range(1,256)if rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]};phys=d['all28_full_middle_domain_records'];assert len(phys)==28 and{z['SEM_input']for z in phys}==sem
 cells=domains=membership=0
 for z in phys:
  x=z['SEM_input'];Q=z['common_quotient_input_basis'];W=span(z['W_basis']);assert span(Q+[x])==W=={v for v in range(256)if not A.image(x,v)}
  D=span(A.image(v,w)for v,w in product(Q,repeat=2));N=span(A.rows(x));assert len(D)==8 and len(N)==16 and D&N=={0}
  sec=z['full_D_sections_by_covector'];assert len(sec)==8 and set(sec)==D
  assert all(sum(dot(s,q)<<j for j,q in enumerate(Q))==r for r,s in enumerate(sec))
  for m in range(1,8):
   for i,k in product(range(3),repeat=2):assert xx(sec[r]for r in range(1,8)if r!=m and r>>i&1 and(r^m)>>k&1)==A.image(Q[i],Q[k]);cells+=8
  ds=z['all15_exact_full_middle_domains'];assert len(ds)==15 and{r['nonzero_full_dv']for r in ds}==N-{0}
  for r in ds:
   dv=r['nonzero_full_dv'];S=D|{v^dv for v in D};assert S==span(r['exact_middle_span_basis'])==set(r['all16_weighted_K_Q_values'])
   live=sorted(v for v in S if any(dot(v,w)for w in W));assert r['all14_original_BR_and_b_values']==live and len(live)==14;domains+=1;membership+=16
 assert cells==14112 and domains==420
 census=Counter(rank(A.rows(v))for v in range(1,256));assert census=={4:49,6:206}
 preserved(H,before)
 return{'status':'INDEPENDENT_OWN6_PAIR_RANK6_EXACT_MIDDLE_PASS','subject_data_sha256':data,'subject_source_sha256':source,'fresh_P5_quotient_planes':651,
  'all_six_column_plane_codes':4096,'saturated_codes':90,'active_annihilator_truths':12,'complete_basis_contexts':1050,
  'all_original_scalar_point_leaves':leaves,'scalar_leaf_census':dict(hist),'physical_centers':28,'actual_full_volume_cells':cells,
  'exact_full_domains':domains,'domain_memberships':membership,'primary_bytes_preserved':True,'seconds':time.monotonic()-st}
def nonzero_audit(H,data,source):
 st=time.monotonic();d,before=inspect(H,data,source);A=actual();good=p5();ss=d['all7_complete_P5_spaces'];assert len(ss)==7
 for z in ss:
  m=z['nonzero_offset_m'];assert frozenset(span(z['quotient_plane_basis']))in good and{tuple(p)for p in z['all6_rankone_pairs']}=={(r,r^m)for r in range(1,8)if r!=m}
 cases=d['all1260_minimal_five_support_contexts'];expected={(m,f,g,t)for m in range(1,8)for f in range(1,8)if f!=m for g in range(1,8)if g!=f for t in range(1,8)if t not in(m,f)};got=set();hist=Counter();leaves=0
 for z in cases:
  m,f,g,t=z['offset_m'],z['five_term_extra_first_factor'],z['other_killed_first_line'],z['missing_point'];key=m,f,g,t;assert key in expected and key not in got;got.add(key)
  R=sorted(set(range(1,8))-{m,f,t});u=next(u for u in range(1,8)if not dot(f,u)and not dot(g,u));assert z['four_original_R_first_factors']==R and z['quotient_input_killing_both_first_lines']==u
  assert rank([mat(r,r^m)for r in range(1,8)if r not in(m,t)])==5
  assert[xx(mat(r,r^m)for r in range(1,8)if r not in(m,t)and(r^t)>>j&1)for j in range(3)]==ALT
  active=[r for r in R if dot(r,u)];bf=any(dot(r^t,u)for r in active);cf=any(dot(r^m,u)for r in active);e,h=dot(m,u),dot(t,u)
  assert z['original_R_A_weight']==len(active)==4-e-h and z['m_at_input']==e and z['t_at_input']==h
  for order in permutations(R):
   for i0 in range(2):assert point_bad(len(active)+i0,bf,cf);hist[point_kind(len(active)+i0)]+=1;leaves+=1
 assert got==expected and len(got)==1260 and leaves==60480 and dict(hist)==d['generic_scalar_leaf_census']
 phys=d['all28_actual_volume_records'];sem={x for x in range(1,256)if rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]};assert len(phys)==28 and{z['SEM_input']for z in phys}==sem;cells=0
 for z in phys:
  x=z['SEM_input'];Q=z['common_quotient_basis'];assert span(Q+[x])=={v for v in range(256)if not A.image(x,v)}
  vals=[A.tau(Q[i],Q[j],Q[k])for i,j,k in product(range(3),repeat=3)];assert z['all27_volume_coefficients']==vals==[int(len({i,j,k})==3)for i,j,k in product(range(3),repeat=3)];cells+=27
 assert d['weighted_full_Q_W_NONZERO']and d['mu_NONZERO']and d['independent_of_pair_rank6_middle_theorem']
 preserved(H,before)
 return{'status':'INDEPENDENT_OWN6_NONZERO_COMPRESSED_PRODUCTS_PASS','subject_data_sha256':data,'subject_source_sha256':source,'fresh_P5_quotient_planes':651,
  'complete_minimal_five_contexts':1260,'original_scalar_point_leaves':leaves,'scalar_leaf_census':dict(hist),'physical_centers':28,
  'actual_cube_coefficients':cells,'full_N_lifts_and_individual_K_factors_preserved':True,'primary_bytes_preserved':True,'seconds':time.monotonic()-st}
