"""Independent saved-data review in actual bit coordinates; no discovery code."""
from pathlib import Path
import collections,datetime,hashlib,itertools,json,time
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
CERT=ROOT/'proofs/P_6_2/support_averaging_lower_bound/certificate.json'

def bits(word,n):return [(word//(2**i))%2 for i in range(n)]
def matmul(a,b):return [[sum(x*y for x,y in zip(row,col))%2 for col in zip(*b)] for row in a]
def identity(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def vector_mix(c,rows):return [sum(c[j]*rows[j][k] for j in range(len(rows)))%2 for k in range(len(rows[0]))]
def canonical_kernel(h,n):
 row=bits(h,n);p=row.index(1)
 return [[(int(k==j)+(row[j] if k==p else 0))%2 for k in range(n)] for j in range(n) if j!=p]
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()

if __name__=='__main__':
 start=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();before=digest(CERT);d=json.loads(CERT.read_text());level=d['levels'];assert d['field']==2 and d['format']==[6,6,11] and d['ordinary_input_factors_independent'];assert [len(level[str(n)]) for n in [2,3,4,5]]==[651,1395,651,63]
 sizes=collections.Counter();equations=collections.Counter()
 decoded={n:[[bits(v,6) for v in z['basis']] for z in level[str(n)]] for n in [2,3,4,5]}
 for n in [2,3,4,5]:
  for i,z in enumerate(level[str(n)]):
   assert len(z['basis'])==n and all(type(v)is int and 0<v<64 for v in z['basis']);vs=decoded[n][i]
   assert len({tuple(vector_mix(c,vs)) for c in itertools.product(range(2),repeat=n)})==2**n
 for i,z in enumerate(level['2']):
  a,b=decoded[2][i];q=z['minor_size'];rs=z['minor_rows'];cs=z['minor_columns'];assert 0<q<=11;assert len(rs)==len(set(rs))==len(cs)==len(set(cs))==q;assert all(0<=k<11 for k in rs) and all(0<=j<12 for j in cs)
  product=[[vs[k-j] if 0<=k-j<6 else 0 for vs in [a,b] for j in range(6)] for k in range(11)]
  small=[[product[k][j] for j in cs] for k in rs];inv=[bits(r,q) for r in z['output_inverse_rows']];assert len(inv)==q;assert matmul(small,inv)==identity(q) and matmul(inv,small)==identity(q);equations['product_minor_inverse']+=2*q*q
  irs=z['input_rows'];assert len(irs)==len(set(irs))==2 and all(0<=k<6 for k in irs);inp=[[a[k],b[k]] for k in irs];ii=[bits(r,2) for r in z['input_inverse_rows']];assert len(ii)==2;assert matmul(ii,inp)==identity(2) and matmul(inp,ii)==identity(2);equations['input_inverse']+=8;assert z['lower']==max(9,q)
 for n in [3,4,5]:
  for i,z in enumerate(level[str(n)]):
   parent=decoded[n][i];members=z['members'];assert [m['coordinate_row'] for m in members]==list(range(1,2**n));bounds=[]
   for m in members:
    idx=m['reference'];assert type(idx)is int and 0<=idx<len(decoded[n-1]);kernel=canonical_kernel(m['coordinate_row'],n);embedded=matmul(kernel,parent);coeff=m['inclusion_rows'];assert len(coeff)==n-1 and all(type(r)is int and 0<=r<2**(n-1) for r in coeff);matrix=[bits(r,n-1) for r in coeff];assert matmul(matrix,embedded)==decoded[n-1][idx];bounds.append(level[str(n-1)][idx]['lower']);equations['nested_field_inclusion']+=6*(n-1)
   cap=2**n-2;assert z['sum_bounds']==sum(bounds);assert cap*(z['lower']-1)<sum(bounds);assert z['lower']==(sum(bounds)+cap-1)//cap
 for n in range(2,7):
  cap=2**n-2;assert d['activity_caps'][str(n)]==cap;ks=[canonical_kernel(h,n) for h in range(1,2**n)]
  for c in itertools.product(range(2),repeat=n):
   active=sum(any(sum(x*y for x,y in zip(c,v))%2 for v in k) for k in ks);assert active==(cap if any(c) else 0);equations['coordinate_activity_rows']+=1
 hyp=d['hyperplanes'];assert [z['word'] for z in hyp]==list(range(1,64))
 for z in hyp:
  k=canonical_kernel(z['word'],6);idx=z['reference'];assert 0<=idx<63;coeff=[bits(r,5) for r in z['kernel_inclusion_rows']];assert len(coeff)==5;assert matmul(coeff,k)==decoded[5][idx];assert z['lower']==level['5'][idx]['lower'];assert all(sum(x*y for x,y in zip(bits(z['word'],6),v))%2==0 for v in k);equations['hyperplane_inclusion']+=30;equations['hyperplane_annihilation']+=5
 assert [z['word'] for z in hyp if z['lower']==14]==d['special_hyperplanes']==[1,27,32,45,54,63];assert all(z['lower']==(14 if z['word'] in d['special_hyperplanes'] else 15) for z in hyp);assert sum(z['lower'] for z in hyp)==d['hyperplane_lower_sum']==939>930;assert digest(CERT)==before
 result={'status':'INDEPENDENT_ACTUAL_F2_SAVED_CERTIFICATE_AUDIT_PASSED_PENDING_LEAN','started_utc':start,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'certificate':str(CERT.relative_to(ROOT)),'certificate_sha256':before,'reviewer_sha256':digest(Path(__file__)),'scope':'Actual modular matrix multiplication, all nested canonical kernel inclusions, all coordinate-functional activity rows and all63 ambient row links. No discovery generator, rank finder, author bound, compiler or solver invoked.','finite_domains':{'planes':651,'threes':1395,'fours':651,'five_lists':63,'hyperplanes':63},'equation_counts':dict(equations),'bound_distributions':{str(n):dict(collections.Counter(z['lower'] for z in level[str(n)])) for n in [2,3,4,5]},'weak_rows':[1,27,32,45,54,63],'lower_sum':939,'source_unchanged_during_check':True,'no_correctness_premise_from_literature':True}
 (HERE/'agent4_review.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
