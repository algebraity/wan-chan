"""The H and weighted K projected cube terms cannot vanish at own-six."""
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/data.json':'64ff9d79a045694aad889e9066aa6391678a3b74d2a84a4d37ba5c56c019d748',
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18/data.json':'8e3f683827327e0e2f1888480f34c31e44bb3b2b2862524f7677e35daa1be8fb',
 'semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18/verify.py':'4b203273cdeacc5d2dc62c280a1c7cbb7f22222cd42f79b74fdb65ead8235a2b',
 'alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18/data.json':'066f2263c4c2422a408279aa01a30b4b60028406f679f9771dd62d2e0fdf5192',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def xx(vs):
 z=0
 for v in vs:z^=v
 return z
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j)for i,j in product(range(3),repeat=2))
def sigma(v):return(v&1)|((v>>4&1)<<1)|((v>>8&1)<<2)|(((v>>1^v>>3)&1)<<3)|(((v>>2^v>>6)&1)<<4)|(((v>>5^v>>7)&1)<<5)
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 old=read(P/'alternating_three_rankone_superspaces_F2/data.json');five=[r for r in old['space_records']if r['dimension']==5 and r['rankone_spanned']];assert len(five)==7
 target=sum(int(len({i,j,k})==3)<<(9*j+3*i+k)for i,j,k in product(range(3),repeat=3));p5=[]
 for z in five:
  qs=span(z['quotient_basis']);pts=[(r,c)for r,c in product(range(1,8),repeat=2)if sigma(outer(r,c))in qs]
  offsets={r^c for r,c in pts};assert len(offsets)==1;m=next(iter(offsets));assert m and pts==[(r,r^m)for r in range(1,8)if r!=m]
  assert not xx(outer(r,c)for r,c in pts)
  assert all(rank(outer(r,c)for r,c in sub)==5 for sub in combinations(pts,5))
  p5.append(dict(nonzero_offset_m=m,quotient_plane_basis=z['quotient_basis'],all6_rankone_pairs=[list(t)for t in pts]))
 assert{z['nonzero_offset_m']for z in p5}==set(range(1,8))
 cases=[];hist=Counter();scalar=0
 for m in range(1,8):
  avail=set(range(1,8))-{m}
  for f in sorted(avail):
   for g in range(1,8):
    if g==f:continue
    u=next(v for v in range(1,8)if not dot(f,v)and not dot(g,v))
    for t in sorted(avail-{f}):
     R=sorted(avail-{f,t});assert len(R)==4
     assert rank([outer(f,f^m)]+[outer(r,r^m)for r in R])==5
     val=xx(sum(((r>>i&1)*((r^t)>>j&1)*((r^m)>>k&1))<<(9*j+3*i+k)for i,j,k in product(range(3),repeat=3))for r in sorted(avail-{t}))
     assert val==target
     e,h=dot(m,u),dot(t,u);wR=4-e-h;assert wR==sum(dot(r,u)for r in R)
     for r in R:
      if dot(r,u):assert dot(r^t,u)==1^h and dot(r^m,u)==1^e
     for order in permutations(R):
      for i0 in range(2):
       scalar+=1;w=wR+i0
       if w<4:kind='POINT_FLOOR'
       elif w==4:assert(1^e)or(1^h);kind='TIGHT4_NONZERO_OPPOSITE'
       else:assert w==5 and wR==4 and not e and not h;kind='NEAR5_BOTH_OPPOSITES_NONZERO'
       hist[kind]+=1
     cases.append(dict(offset_m=m,five_term_extra_first_factor=f,other_killed_first_line=g,missing_point=t,
      four_original_R_first_factors=R,quotient_input_killing_both_first_lines=u,m_at_input=e,t_at_input=h,
      original_R_A_weight=wR,each_A_active_R_B_evaluation=1^h,each_A_active_R_C_evaluation=1^e))
 assert len(cases)==1260 and scalar==60480
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('own6_live_compression_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 source=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18/data.json')['all28_actual_SEM_double_W_records']
 physical=[];cells=0
 for z in source:
  q=z['common_quotient_basis'];x=z['SEM_input'];assert rank(q+[x])==4 and span(q+[x])==A.radical(x)
  actual=[A.tr(q[i],q[j],q[k])for i,j,k in product(range(3),repeat=3)]
  assert actual==[int(len({i,j,k})==3)for i,j,k in product(range(3),repeat=3)];cells+=27
  physical.append(dict(SEM_input=x,W_basis=z['W_basis'],common_quotient_basis=q,all27_volume_coefficients=actual))
 assert len(physical)==28 and cells==756
 return dict(scope='Precise P4/H3 own6: both original H_mu and weighted_K projected cube terms are nonzero; mu!=0 and Q|W!=0. Necessary only, no own6 negative.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  all7_complete_P5_spaces=p5,all1260_minimal_five_support_contexts=cases,all24_original_R_orders=[list(t)for t in permutations(range(4))],
  generic_scalar_point_leaves=scalar,generic_scalar_leaf_census=dict(hist),all28_actual_volume_records=physical,actual_volume_coefficients=cells,
  both_applications=[dict(vanishing_term='weighted_K_Q_restricted_to_W',five_term_extra_first_factor='outside_alpha',other_killed_first_line='active_a'),
   dict(vanishing_term='H_mu',five_term_extra_first_factor='active_a',other_killed_first_line='outside_alpha')],
  weighted_full_Q_W_NONZERO=True,mu_NONZERO=True,full_Q_N_lift_and_individual_B_K_lifts_retained=True,
  independent_of_pair_rank6_middle_theorem=True,no_new_FLAG_SEM_live_optimality_minimum6_after_precise_form_and_line_hypotheses=True,
  own6_negative_claim=False,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P4H3_OWN6_NONZERO_COMPRESSED_PRODUCTS_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_generic_contexts=1260,complete_generic_scalar_leaves=60480,scalar_leaf_census=d['generic_scalar_leaf_census'],
  physical_centers=28,mu_nonzero=True,weighted_Q_W_nonzero=True,own6_negative_claim=False,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
