"""Small finite supports of the seven-slot double-quotient proof."""
from pathlib import Path
import itertools,json,hashlib,time
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def dot(a,b):return (a&b).bit_count()%2
def xor(xs):
 v=0
 for x in xs:v^=x
 return v
def mat(a,c,n=3):return sum((a>>i&1)*(c>>j&1)<<(n*i+j) for i,j in itertools.product(range(n),repeat=2))
def sigma(m):return sum((m>>(3*i+i)&1)<<i for i in range(3))|sum(((m>>(3*i+j)&1)^(m>>(3*j+i)&1))<<(3+k) for k,(i,j) in enumerate(itertools.combinations(range(3),2)))
def app(Q,x):return sum(dot(q,x)<<i for i,q in enumerate(Q))
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']}
 S=span([10,68,160]);assert {m for m in range(512) if sigma(m)==0}==S;spaces={tuple(sorted(span(t))) for t in itertools.combinations(range(1,64),2)};assert len(spaces)==651;positive=0
 for G in spaces:
  preimage={m for m in range(512) if sigma(m) in G};assert len(preimage)==32 and S<=preimage
  R=[(a,c,mat(a,c)) for a,c in itertools.product(range(1,8),repeat=2) if sigma(mat(a,c)) in G]
  if len(span(m for a,c,m in R))!=32:continue
  assert len(R)==6;missing=set(range(1,8))-{a for a,c,m in R};assert len(missing)==1;m=missing.pop();assert all(c==a^m for a,c,_ in R)
  assert {mask for mask in range(64) if xor(m for i,(a,c,m) in enumerate(R) if mask>>i&1)==0}=={0,63}
  # Every five independent and all six sum zero prove the exact one-dimensional kernel.
  allsum=0
  for a,c,x in R:allsum^=x
  assert allsum==0 and all(len(span(R[i][2] for i in ids))==32 for ids in itertools.combinations(range(6),5));positive+=1
 assert positive==7
 rows=D['all_ordered_line_double_quotients'];assert [(r['first_line'],r['second_line']) for r in rows]==list(itertools.product(range(1,8),repeat=2))
 for r in rows:
  a,h=r['first_line'],r['second_line'];Q,R=r['first_quotient_rows'],r['second_quotient_rows'];assert len(span(Q))==len(span(R))==4 and all(not dot(q,a) for q in Q) and all(not dot(q,h) for q in R)
  images=[mat(app(Q,1<<i),app(R,1<<j),2)^mat(app(Q,1<<j),app(R,1<<i),2) for i,j in ((0,1),(0,2),(1,2))];assert images==r['alternating_images'];d=len(span(images)).bit_length()-1;assert d==r['image_dimension']==(1 if a==h else 3)
 patterns=[]
 for ns in itertools.product(range(1,4),repeat=5):
  if sum(ns)>7:continue
  for ne in range(8-sum(ns)):
   nz=7-sum(ns)-ne;b=sum(n-1 for n in ns)+nz;assert b==2-ne<=2;patterns.append({'mandatory_group_sizes':list(ns),'e_slots':ne,'zero_AC_slots':nz,'double_quotient_span_upper':b})
 assert patterns==D['all_seven_slot_group_count_patterns'] and len(patterns)==28
 out={'status':'FLAG_NEAR5_SIX_SHORT_DOUBLE_QUOTIENT_SUPPORT_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'P5_superspaces':651,'positive_six_point_spaces':7,'line_double_quotient_pairs':49,'seven_slot_group_size_cases':28,'long_57071_separator_leaf_not_used':True,'global_rank19_claim':False,'formal_pending':True,'production_admitted':False,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
