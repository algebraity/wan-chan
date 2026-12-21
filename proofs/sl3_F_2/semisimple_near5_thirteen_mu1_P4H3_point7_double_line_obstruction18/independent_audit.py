"""Separate P5 enumeration, ordered original-support and actual-algebra audit."""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='066f2263c4c2422a408279aa01a30b4b60028406f679f9771dd62d2e0fdf5192'
SOURCE='4dd76b148975c602b78499fdd3ba642d81d5ec75c07c3684142e4f8e3853196a'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):return len(span(vs)).bit_length()-1
def dot(a,b):return(a&b).bit_count()&1
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def sym(m):
 return sum(((m>>(3*i+i))&1)<<i for i in range(3))|sum((((m>>(3*i+j))^(m>>(3*j+i)))&1)<<(3+k)for k,(i,j)in enumerate(combinations(range(3),2)))
def det(rs,cs):return sum(all((rs[i]>>cs[p[i]])&1 for i in range(len(rs)))for p in permutations(range(len(rs))))&1
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('own7_double_line_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 alt=span([10,68,160]);assert{v for v in range(512)if not sym(v)}==alt
 r1={mat(a,c):(a,c)for a,c in product(range(1,8),repeat=2)}
 qs={frozenset((0,a,b,a^b))for a,b in combinations(range(1,64),2)};assert len(qs)==651
 positive={q:{v for v in r1 if sym(v)in q}for q in qs if rank(v for v in r1 if sym(v)in q)==5};assert len(positive)==7
 spaces=d['all7_rankone_generated_P5_spaces'];assert len(spaces)==7 and{frozenset(z['quotient_plane_points'])for z in spaces}==set(positive)
 for z in spaces:
  m=z['nonzero_offset_m'];expected={(r,r^m)for r in range(1,8)if r!=m}
  assert{r1[v]for v in positive[frozenset(z['quotient_plane_points'])]}==expected
  assert{(v['first'],v['third'])for v in z['all6_rankone_points']}==expected
  points={mat(a,c)for a,c in expected};assert rank(points)==5 and all(rank(v)==5 for v in combinations(points,5))
  assert A.xor(points)==0 and z['unique_six_column_relation_word']==63
 cases=d['all5040_ordered_essential_product_cases'];expected={(m,tuple(ess))for m in range(1,8)for ess in permutations([r for r in range(1,8)if r!=m],5)}
 got=set();census=Counter()
 for z in cases:
  m=z['offset_m'];a=z['H_first_alpha'];k=z['K_first_line'];R=z['all3_original_R_first_covectors'];key=m,tuple([a,k]+R);assert key in expected and key not in got;got.add(key)
  kap=a^m;gam=k^m;t=next(iter(set(range(1,8))-{m,a,k,*R}))
  u=next(v for v in range(1,8)if not dot(v,a)and not dot(v,k));v=next(v for v in range(1,8)if not dot(v,kap)and not dot(v,gam))
  ar=[dot(u,r)for r in R];cr=[dot(u,r^m)for r in R];reverse=[dot(v,r^m)for r in R]
  assert(z['H_third_kappa'],z['K_third_line'],z['missing_first'],z['missing_third'])==(kap,gam,t,t^m)
  assert z['first_kernel_quotient_input']==u and z['third_kernel_quotient_input']==v
  assert z['first_original_R_A_values']==ar and z['first_original_R_C_values']==cr and z['third_original_R_C_values']==reverse
  if sum(ar)<3:kind='FIRST_POINT';assert 1+sum(ar)<4
  elif any(cr):kind='FIRST_TIGHT';assert ar==[1]*3
  else:kind='THIRD_POINT';assert dot(m,u)==1 and t==a^k and sum(reverse)<=2
  assert kind==z['contradiction'];census[kind]+=1
 assert got==expected and len(got)==5040 and census=={'FIRST_POINT':3024,'FIRST_TIGHT':1008,'THIRD_POINT':1008}
 physical=d['all28_actual_SEM_double_W_records'];sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 assert len(physical)==28 and{z['SEM_input']for z in physical}==sem
 cells=0
 for z in physical:
  x=z['SEM_input'];W=span(z['W_basis']);Q=z['common_quotient_basis'];assert W=={v for v in range(256)if not A.image(x,v)}and span([x]+Q)==W
  out=[sum(A.tau(Q[i],1<<j,Q[k])<<(3*i+k)for i,k in product(range(3),repeat=2))for j in range(8)]
  assert out==z['all8_full_middle_slice_matrices']and span(out)==alt;cells+=72
  D=span(A.image(a,c)for a,c in product(Q,repeat=2));N=span(A.rows(x));assert D==span(z['full_D_basis'])and N==span(z['N_basis'])and D&N=={0}
 assert cells==2016
 mins=d['all255_actual_nonzero_point_positive4minors'];assert len(mins)==255 and{z['nonzero_input']for z in mins}==set(range(1,256))
 for z in mins:
  v=z['nonzero_input'];rr=A.rows(v);ii=z['positive4minor_rows'];jj=z['positive4minor_columns'];assert det([rr[i]for i in ii],jj)==1
  assert all(not dot(r,v)for r in rr)
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_OWN7_DOUBLE_LINE_NEGATIVE_PASS','subject_source_sha256':SOURCE,'subject_data_sha256':DATA,
  'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,'complete_quotient_planes':651,
  'positive_P5_spaces':7,'all_ordered_original_support_cases':len(got),'support_census':dict(census),
  'actual_centers':28,'actual_double_W_cells':cells,'actual_positive4minors':255,
  'primary_bytes_preserved':True,'no_subject_or_subject_actual_helper_import':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
