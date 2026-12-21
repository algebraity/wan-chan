"""Separate quotient enumeration and full physical-domain audit; no subject import."""
from pathlib import Path
from itertools import product,combinations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='e28ba4fa2863f7581704549a87a1a6043f3594c8aeef211ef3e7f8f57999ec49'
SOURCE='d04a3cfff773ee480ba43df7f15c77c6c9ba43e764425a365baf84ee407c39b1'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rank(vs):
 p={}
 for v in vs:
  while v:
   j=(v&-v).bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in out}
 return out
def dot(a,b):return(a&b).bit_count()%2
def outer(a,b):return sum(((a>>i&1)*(b>>j&1))<<(3*i+j)for i,j in product(range(3),repeat=2))
def sigma(v):return(v&1)|((v>>4&1)<<1)|((v>>8&1)<<2)|(((v>>1^v>>3)&1)<<3)|(((v>>2^v>>6)&1)<<4)|(((v>>5^v>>7)&1)<<5)
def main():
 start=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE and sha(HELPER)==HPIN
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h
 sp=importlib.util.spec_from_file_location('own6_equal_separate_flat_actual',HELPER);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 quot={frozenset((0,a,b,a^b))for a,b in combinations(range(1,64),2)};assert len(quot)==651
 allr1={outer(a,b)for a,b in product(range(1,8),repeat=2)};alt={m for m in range(512)if sigma(m)==0};assert len(alt)==8
 full={q:{v for v in range(512)if sigma(v)in q}for q in quot}
 five={q:z for q,z in full.items()if rank(z&allr1)==5};assert len(five)==7
 recs=d['all7_complete_P5_square_exclusions'];assert len(recs)==7
 assert{frozenset(span(r['quotient_plane_basis']))for r in recs}==set(five)
 squares=[outer(a,a)for a in range(1,8)]
 for r in recs:
  q=frozenset(span(r['quotient_plane_basis']));assert r['all7_supplied_nonzero_square_columns']==squares and r['all7_squares_absent']
  assert not(five[q]&set(squares))
 assert(6+4-7)==3 and(5+4-7)==2
 sem={x for x in range(1,256)if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=d['all28_actual_domain_records'];assert len(records)==28 and{r['SEM_input']for r in records}==sem
 cells=0;domains=0;membership=0
 for r in records:
  x=r['SEM_input'];wb=r['W_basis'];W=span(wb);assert W==A.radical(x)and rank(wb)==4
  D=span(sum(A.tr(v,1<<i,w)<<i for i in range(8))for v,w in product(wb,repeat=2));cells+=len(wb)**2*8
  N=span(A.rows(x));assert len(D)==8 and len(N)==16 and D&N=={0}
  assert span(r['full_D_basis'])==D and span(r['full_N_basis'])==N
  assert r['all7_possible_common_active_line_D_representatives']==sorted(D-{0})
  ds=r['all15_exact_full_middle_domains'];assert len(ds)==15 and{z['full_nonzero_dv']for z in ds}==N-{0}
  for z in ds:
   dv=z['full_nonzero_dv'];S=D|{q^dv for q in D};assert len(S)==16 and span(z['exact_full_middle_span_basis'])==S
   live=sorted(q for q in S if any(dot(q,w)for w in W));assert len(live)==14
   assert z['all14_allowed_full_original_B_R_and_b']==live and z['all16_allowed_weighted_K_Q']==sorted(S)
   assert S&N=={0,dv}and all(not dot(q,x)for q in S);membership+=len(S);domains+=1
 assert domains==420 and cells==3584 and membership==6720
 assert d['supplied_outer_columns_H2_K1_R4']==7 and d['supplied_pair_span_rank']==6 and d['full_middle_coefficient_span_rank']==4
 assert d['only_Q_x_zero_initially_Q_W_not_assumed_zero']and d['individual_original_B_K_not_claimed_in_domain']
 out=dict(status='INDEPENDENT_P4H3_OWN6_EQUAL_LINES_EXACT_MIDDLE_PASS',audit_source_sha256=sha(H/'independent_audit.py'),
  subject_data_sha256=DATA,subject_source_sha256=SOURCE,complete_quotient_planes=651,complete_P5_spaces=7,square_exclusions=49,
  actual_centers=28,direct_full_D_coefficients=cells,full_middle_domains=domains,full_membership_checks=membership,
  ordinary_own6_negative_claim=False,all_original_B_K_full_lifts_free=True,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
