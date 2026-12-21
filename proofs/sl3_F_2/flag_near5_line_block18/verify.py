"""Finite supports of the full FLAG near-five line-block proof; no solver."""
from pathlib import Path
import json,itertools,hashlib,time,importlib.util,collections
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def rank(xs):return len(span(xs)).bit_length()-1
def dot(a,b):return (a&b).bit_count()%2
def mat(a,b):return sum((a>>i&1)*(b>>j&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2))
def sigma(m):return sum((m>>(3*i+i)&1)<<i for i in range(3))|sum(((m>>(3*i+j)&1)^(m>>(3*j+i)&1))<<(3+k) for k,(i,j) in enumerate(itertools.combinations(range(3),2)))
def evaluate(M,v):return sum(sum((M>>(3*i+j)&1)*(v>>j&1) for j in range(3))%2<<i for i in range(3))
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());pins={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']};assert pins==D['dependencies']
 assert D['flag_records']==json.loads((B/'flag_near5_live_profile18/data.json').read_text())['flag_records'] and len(D['flag_records'])==21
 S=span([10,68,160]);assert {m for m in range(512) if sigma(m)==0}==S
 R=[(a,c,mat(a,c)) for a,c in itertools.product(range(1,8),repeat=2)];fib=collections.Counter(sigma(m) for a,c,m in R);assert 0 not in fib and max(fib.values())==2
 assert all(rank(evaluate(M,v) for M in S)==2 for v in range(1,8))
 Gs=sorted({tuple(sorted(span(t))) for t in itertools.combinations(range(1,8),2)});assert len(Gs)==7
 rows=D['shared_line_quadratic_preimage_cover'];assert [(r['line'],tuple(r['other_plane'])) for r in rows]==list(itertools.product(range(1,8),Gs))
 checks=0
 for r in rows:
  a,G=r['line'],set(r['other_plane']);I=span(sigma(mat(a,g)) for g in G);assert len(I)==4 and sorted(I)==r['quadratic_image']
  rr=[{'a':b,'c':c,'matrix':m} for b,c,m in R if sigma(m) in I];assert rr==r['all_rankone_preimages']
  assert all(x['a']==a and x['c'] in G or x['c']==a and x['a'] in G for x in rr)
  assert rank(x['matrix'] for x in rr)==r['span_dimension']<=4
  checks+=49
 for k in range(6,14):
  pairs=[[p,q] for p,q in itertools.product(range(1,4),repeat=2) if p+q<=k-4];assert pairs==D['middle_active_rank_pairs'][str(k)]
  assert [[p,q] for p,q in pairs if k==6 or min(p,q)>=2]==D['remaining_after_line_obstruction'][str(k)]
  for p,q in pairs:
   if min(p,q)==1 and k>=7:
    h=max(p,q);assert (13-k)+h-3<=5 and (13-k)+1-3<=4
 assert D['remaining_after_line_obstruction']['7']==[] and D['remaining_after_line_obstruction']['6']==[[1,1]]
 AP=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',AP);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 T=json.loads((B/'flag_near5_tight_four_obstruction18/data.json').read_text());W=[1,2,32,64];U=[2,32,64]
 actual=[[[sum((w>>i&1)*(v>>j&1)*A.T[i][j][k] for i,j in itertools.product(range(8),repeat=2))%2 for k in range(8)] for v in W] for w in W];assert actual==T['actual_two_W_tensor_coefficients']
 assert all(sum((w>>i&1)*(v>>j&1)*(z>>k&1)*A.T[i][j][k] for i,j,k in itertools.product(range(8),repeat=3))%2==0 for w,v,z in itertools.product(W,repeat=3))
 pairspace=[]
 for k in range(8):pairspace.append(sum(sum((w>>i&1)*(v>>j&1)*A.T[i][j][k] for i,j in itertools.product(range(8),repeat=2))%2<<(3*r+s) for r,w in enumerate(U) for s,v in enumerate(U)))
 assert span(pairspace)==S
 report={'status':'FLAG_NEAR5_LINE_BLOCK18_SUPPORT_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'shared_line_plane_cases':49,'rankone_scalar_membership_checks':checks,'formal_polynomial_kernel_matrices':512,'rankone_products':49,'alternating_nonzero_evaluations':7,'flag_records':21,'middle_weight7_rank_pairs':3,'middle_weight7_remaining_pairs':0,'middle_weight6_remains':True,'global_rank19_claim':False,'formal_pending':True,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
