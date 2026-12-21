"""All own-six supplied pair spans are rank6; exact compressed middle D+dv."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18/data.json':'8e3f683827327e0e2f1888480f34c31e44bb3b2b2862524f7677e35daa1be8fb',
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18/verify.py':'4b203273cdeacc5d2dc62c280a1c7cbb7f22222cd42f79b74fdb65ead8235a2b',
 'semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/data.json':'64ff9d79a045694aad889e9066aa6391678a3b74d2a84a4d37ba5c56c019d748',
 'semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/verify.py':'ccc65c34e789f94d55ad4e71267ed3e3a13df85dc7c86d2ea494634f48ae8fc5',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_point6_equal_lines_middle_domain18/data.json':'e28ba4fa2863f7581704549a87a1a6043f3594c8aeef211ef3e7f8f57999ec49',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def basis(vs,initial=()):
 out=list(initial)
 for v in sorted(vs):
  if rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j)for i,j in product(range(3),repeat=2))
def sigma(v):return(v&1)|((v>>4&1)<<1)|((v>>8&1)<<2)|(((v>>1^v>>3)&1)<<3)|(((v>>2^v>>6)&1)<<4)|(((v>>5^v>>7)&1)<<5)
def volume(i,j,k):return int(len({i,j,k})==3)
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('own6_rank6_flat_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 # Six binary plane columns: the four original R thirds, kappa and h0+c.
 balanced=[];codehist=Counter()
 for rs in product(range(4),repeat=6):
  ws=[sum(dot(r,u)for r in rs)for u in range(1,4)]
  assert sum(ws)<=12
  if min(ws)>=4:
   assert ws==[4,4,4]and all(rs)and Counter(rs)=={1:2,2:2,3:2}
   balanced.append(dict(all6_plane_columns=list(rs),all3_weights=ws));codehist['SATURATED_TIGHT4']+=1
  else:codehist['POINT_FLOOR_FAILURE']+=1
 assert codehist=={'POINT_FLOOR_FAILURE':4006,'SATURATED_TIGHT4':90}
 annihilators=[]
 for c,a in product(range(1,4),range(4)):
  active=[u for u in range(1,4)if dot(c,u)];assert len(active)==2 and rank(active)==2
  ok=all(not dot(a,u)for u in active);assert ok==(a==0)
  annihilators.append(dict(nonzero_active_covector=c,other_covector=a,active_inputs=active,vanishes_on_all_active_inputs=ok))
 old=read(P/'alternating_three_rankone_superspaces_F2/data.json');five=[r for r in old['space_records']if r['dimension']==5 and r['rankone_spanned']];assert len(five)==7
 spaces=[];target=sum(volume(i,j,k)<<(9*j+3*i+k)for i,j,k in product(range(3),repeat=3))
 for z in five:
  qs=span(z['quotient_basis']);pairs=[(r,c)for r,c in product(range(1,8),repeat=2)if sigma(outer(r,c))in qs]
  ms={r^c for r,c in pairs};assert len(ms)==1;m=next(iter(ms));assert m and pairs==[(r,r^m)for r in range(1,8)if r!=m]
  assert len(pairs)==6 and rank(outer(r,c)for r,c in pairs)==5
  assert all(rank(outer(r,c)for r,c in ps)==5 for ps in combinations(pairs,5))
  assert not xx(outer(r,c)for r,c in pairs)
  cubic=xx(sum(((r>>i&1)*(r>>j&1)*(c>>k&1))<<(9*j+3*i+k)for i,j,k in product(range(3),repeat=3))for r,c in pairs)
  assert cubic==target
  spaces.append(dict(offset_m=m,quotient_plane_basis=z['quotient_basis'],all6_first_factors=[r for r,c in pairs],
   full_six_term_volume_coefficients=hex(cubic),unique_six_product_relation=63))
 assert{r['offset_m']for r in spaces}==set(range(1,8))
 cases=[];hist=Counter();ordered=0;scalar=0
 for m in range(1,8):
  available=set(range(1,8))-{m}
  for alpha,a in permutations(sorted(available),2):
   kappa,gamma=alpha^m,a^m;assert kappa!=gamma
   u=next(v for v in range(1,8)if not dot(alpha,v)and not dot(a,v))
   for t in sorted(available-{a}):
    R=sorted(available-{a,t});assert len(R)==4
    assert rank([outer(a,gamma)]+[outer(r,r^m)for r in R])==5
    # Delete the missing point from the six-product identity. The five
    # full-W coefficient rows are r+t; the supplied dv has W value zero.
    cubic=xx(sum(((r>>i&1)*((r^t)>>j&1)*((r^m)>>k&1))<<(9*j+3*i+k)for i,j,k in product(range(3),repeat=3))for r in sorted(available-{t}))
    assert cubic==target
    mu,tu=dot(m,u),dot(t,u);ra=4-mu-tu;assert ra==sum(dot(r,u)for r in R)
    assert all(dot(r^t,u)==1^tu and dot(r^m,u)==1^mu for r in R if dot(r,u))
    for rr in permutations(R):
     ordered+=1
     for i0 in range(2):
      w=ra+i0;scalar+=1
      if w<4:kind='POINT_FLOOR'
      elif w==4:
       assert ra and((1^tu)or(1^mu));kind='TIGHT4_NONZERO_OPPOSITE'
      else:
       assert w==5 and ra==4 and mu==tu==0;kind='NEAR5_BOTH_OPPOSITES_NONZERO'
      hist[kind]+=1
    cases.append(dict(offset_m=m,outside_alpha=alpha,active_first_a=a,active_third_gamma=gamma,H_lambda=kappa,H_mu=0,
     missing_first_point=t,all4_R_first_points=R,kernel_quotient_input=u,m_at_kernel=mu,t_at_kernel=tu,
     original_R_A_weight=ra,each_A_active_R_B_value=1^tu,each_A_active_R_C_value=1^mu))
 assert len(cases)==1050 and ordered==25200 and scalar==50400
 # Literal actual D sections and full-middle six-product identities.
 physical=[];fullcells=0;domains=0
 olddomains=read(P/'semisimple_near5_thirteen_mu1_P4H3_point6_equal_lines_middle_domain18/data.json')['all28_actual_domain_records']
 for z in olddomains:
  x=z['SEM_input'];W=span(z['W_basis']);wb=basis(W,[x]);Q=wb[1:];assert len(Q)==3
  DD=span(sum(A.tr(v,1<<j,w)<<j for j in range(8))for v,w in product(Q,repeat=2));N=span(A.rows(x));assert len(DD)==8 and DD&N=={0}
  sections={r:next(d for d in DD if sum(dot(d,q)<<i for i,q in enumerate(Q))==r)for r in range(8)}
  assert sections[0]==0 and len(set(sections.values()))==8
  for m in range(1,8):
   for i,j,k in product(range(3),range(8),range(3)):
    value=xx(((r>>i&1)*dot(sections[r],1<<j)*((r^m)>>k&1))for r in range(1,8)if r!=m)
    assert value==A.tr(Q[i],1<<j,Q[k]);fullcells+=1
  ds=[]
  for dv in sorted(N-{0}):
   S=DD|{d^dv for d in DD};live=[v for v in sorted(S)if any(dot(v,w)for w in W)];assert len(S)==16 and len(live)==14;domains+=1
   ds.append(dict(nonzero_full_dv=dv,exact_middle_span_basis=basis(S),all14_original_BR_and_b_values=live,all16_weighted_K_Q_values=sorted(S)))
  physical.append(dict(SEM_input=x,W_basis=wb,common_quotient_input_basis=Q,full_D_sections_by_covector=[sections[r]for r in range(8)],
   all7_common_active_line_possibilities=list(range(1,8)),all15_exact_full_middle_domains=ds))
 assert len(physical)==28 and fullcells==14112 and domains==420
 census=Counter(rank(A.rows(x))for x in range(1,256));assert census=={4:49,6:206}
 return dict(scope='All precise P4/H3 own6 nonzero active-line cases have supplied pairspan6 and full compressed middle span exactlyD+dv; necessary form only, no wholeown6 negative.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  all4096_six_plane_code_census=dict(codehist),all90_saturated_codes=balanced,all12_linear_active_annihilator_truths=annihilators,
  all7_P5_six_product_volume_identities=spaces,all1050_mu_zero_basis_cases=cases,all24_original_R_orders=[list(z)for z in permutations(range(4))],
  complete_ordered_mu_zero_cases=ordered,complete_mu_zero_scalar_point_leaves=scalar,scalar_leaf_census=dict(hist),
  all28_full_middle_domain_records=physical,actual_full_middle_volume_cells=fullcells,full_middle_domains=domains,
  actual_nonzero_matrix_rank_census={str(k):v for k,v in census.items()},
  nonzero_mu_with_collinear_lambda_impossible=True,rank5_pairspan_excluded=True,supplied_pairspan_rank=6,full_middle_span_rank=4,
  original_B_R_b_and_weighted_K_Q_in_D_plus_dv=True,individual_original_B_K_not_constrained_to_domain=True,
  all_full_lifts_zero_repeated_projections_retained=True,no_new_FLAG_SEM_live_optimality_minimum6_after_line_hypotheses=True,
  own6_negative_claim=False,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P4H3_OWN6_PAIRS_RANK6_EXACT_MIDDLE_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  full_middle_domains=420,mu_zero_basis_cases=1050,original_ordered_cases=25200,scalar_point_leaves=50400,
  scalar_leaf_census=d['scalar_leaf_census'],actual_volume_coefficients=14112,own6_negative_claim=False,formal_pending=True,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
