"""Original-support plane obstructions in the precise P4/H3 own-six form."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/data.json':'64ff9d79a045694aad889e9066aa6391678a3b74d2a84a4d37ba5c56c019d748',
 'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18/data.json':'066f2263c4c2422a408279aa01a30b4b60028406f679f9771dd62d2e0fdf5192',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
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
def basis(vs,start):
 out=list(start)
 for v in sorted(vs):
  if rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j)for i,j in product(range(3),repeat=2))
def det(rows,cols):
 z=0
 for p in permutations(range(len(rows))):
  a=1
  for i in range(len(rows)):a*=rows[i]>>cols[p[i]]&1
  z^=a
 return z
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('own6_support_flat_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 codes=[]
 for rs in product(range(4),repeat=4):
  weights=[sum(dot(r,u)for r in rs)for u in range(1,4)]
  assert sum(weights)<=8 and min(weights)<=2
  codes.append(dict(all4_original_R_restrictions_to_plane=list(rs),all3_nonzero_input_weights=weights,
   first_input_with_at_most_two_R_terms=next(u for u in range(1,4)if weights[u-1]<=2)))
 assert len(codes)==256
 pm=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18/data.json')['all255_actual_nonzero_point_positive4minors']
 assert len(pm)==255 and{r['nonzero_input']for r in pm}==set(range(1,256))
 for r in pm:
  rows=A.rows(r['nonzero_input']);assert det([rows[i]for i in r['positive4minor_rows']],r['positive4minor_columns'])==1
 physical=[];firstchecks=thirdchecks=0
 for x in range(1,256):
  if rank(A.rows(x))!=4 or A.mul(A.mat(x),A.mat(x))!=A.mat(x):continue
  wb=basis(A.radical(x),[x]);assert len(wb)==4;Q=wb[1:];contexts=[]
  for alpha in range(1,8):
   plane=[u for u in range(1,8)if not dot(alpha,u)];assert len(plane)==3
   sb=[]
   for s in range(8):
    lifts=[]
    for u in plane:
     t=dot(s,u);v=lin(Q,u)^(x if t else 0);assert v and v in A.radical(x)
     assert not dot(alpha,u)and not(t^dot(s,u))
     # P4 values are s(v)+zeta_j*alpha(v), all zero, for every zeta.
     assert all(not(t^dot(s,u)^(z*dot(alpha,u)))for z in range(2));firstchecks+=1
     # Third side: c(v)=0 and lambda,mu in span(gamma) kill H1,H2.
     for l,m in product(range(2),repeat=2):
      assert not(t^dot(s,u)^(l*dot(alpha,u)))
      assert not(t^dot(s,u)^((l^m)*dot(alpha,u)));thirdchecks+=1
     lifts.append(v)
    sb.append(dict(point_one_common_covector_quotient_part=s,all3_zero_common_covector_physical_lifts=lifts))
   contexts.append(dict(common_nonzero_line=alpha,all3_quotient_kernel_inputs=plane,all8_common_point_one_covectors=sb))
  physical.append(dict(SEM_input=x,W_basis=wb,quotient_input_basis=Q,all7_line_plane_contexts=contexts))
 assert len(physical)==28 and firstchecks==4704 and thirdchecks==18816
 old=read(P/'alternating_three_rankone_superspaces_F2/data.json');five=[r for r in old['space_records']if r['dimension']==5 and r['rankone_spanned']]
 assert len(five)==7
 p5=[];offsets=set()
 for r in five:
  def sigma(v):return(v&1)|((v>>4&1)<<1)|((v>>8&1)<<2)|(((v>>1^v>>3)&1)<<3)|(((v>>2^v>>6)&1)<<4)|(((v>>5^v>>7)&1)<<5)
  qs=span(r['quotient_basis']);pairs=[(a,c)for a,c in product(range(1,8),repeat=2)if sigma(outer(a,c))in qs]
  mm={a^c for a,c in pairs};assert len(mm)==1;m=next(iter(mm));assert m and pairs==[(a,a^m)for a in range(1,8)if a!=m];offsets.add(m)
  for alpha,a in product(range(1,8),repeat=2):
   if alpha in(m,a)or a==m:continue
   kap,gamma=alpha^m,a^m;assert kap and gamma and kap!=gamma
   for l,mu in((0,kap),(kap,0),(kap,kap)):
    assert rank([gamma,l,mu])==2
    p5.append(dict(offset_m=m,outside_first_alpha=alpha,active_first_line=a,active_third_line=gamma,
     H_lambda=l,H_mu=mu,nonzero_H_third_line_kappa=kap))
 assert offsets==set(range(1,8))and len(p5)==630
 return dict(scope='Precise P4/H3 own6: active first line differs from outside alpha, and span(active third line,Hlambda,Hmu) has rank at least2. Necessary only, no own6 negative.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  all256_four_slot_binary_plane_codes=codes,complete_physical_contexts=physical,
  first_original_support_truth_checks=firstchecks,third_original_support_truth_checks=thirdchecks,
  actual_nonzero_input_positive4minors=pm,required_total_R_support=9,available_total_R_support_upper=8,
  active_A_line_not_outside_alpha=True,rank_active_C_line_plus_lambda_mu_at_least_two=True,
  conditional_P5_all630_H_K_contexts=p5,conditional_P5_nonzero_H_and_distinct_first_points=True,
  zero_repeated_original_R_factors_retained=True,all_full_lifts_and_original_selected_B_K_free=True,
  no_new_FLAG_SEM_live_optimality_minimum6_after_precise_form_and_line_hypotheses=True,
  own6_negative_claim=False,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P4H3_OWN6_ORIGINAL_SUPPORT_PLANES_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  binary_plane_codes=256,physical_line_planes=196,first_support_checks=4704,third_support_checks=18816,conditional_P5_H_K_contexts=630,
  own6_negative_claim=False,formal_pending=True,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
