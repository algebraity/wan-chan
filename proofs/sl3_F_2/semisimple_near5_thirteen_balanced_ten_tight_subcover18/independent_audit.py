"""Independent256-cell domains, low-pivot affine converses, rectangular minors."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='fcaa6abadffc1e1629eee196079468a5d79aa2021663f383eb7efc7f2b7a21c7';SOURCE='bbdb06e04d58f2d5ffe08588a615129826edc92adaea717f1b56ed54f5bb9568';CERT='1e94d829d732ae28f0bb488d077386b39959402a526d89adfaf7b3c108c8ff37'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
OLD=P/'semisimple_minimal12_point6_minor_obstruction18/independent_audit.py'
assert sha(OLD)=='48a2a24e14e1f5623bc0962b0408e8c18589ced05a92c05080ca48e280f2095f'
O=mod(OLD,'independent_lowpivot_and_rectangular_polynomials');A=O.A
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={q^v for q in tuple(ss)}
 return bs
def system(first):
 W=[1,4,64,128];ranks={v:A.rank(A.rows(A.lin(W,v)))for v in range(1,16)}
 tight=[v for v in range(1,16)if sum(A.dot(q,v)for q in first)==ranks[v]]
 domains=[]
 for q in first:
  constraints={64}
  for v in tight:
   if A.dot(q,v):constraints|=A.radical(A.lin(W,v))
  allowed={a for a in range(256)if all(not A.dot(a,w)for w in constraints)}
  bs=basis(allowed);assert A.span(bs)==allowed and len(bs)==A.rank(bs);domains.append(bs)
 columns=[];offsets=[]
 for q,bs in zip(first,domains):
  offsets.append(len(columns))
  for a,c in product(bs,repeat=2):
   columns.append(sum((A.dot(a,1<<i)&A.dot(c,1<<k))<<(64*h+8*i+k)for h in range(4)if q>>h&1 for i,k in product(range(8),repeat=2)))
 n=len(columns);rows=[A.tr(1<<i,W[h],1<<k)<<n for h,i,k in product(range(4),range(8),range(8))]
 for j,col in enumerate(columns):
  for bit in O.bit_indices(col):rows[bit]|=1<<j
 return rows,n,domains,offsets,tight
def minors(values,m,domains,offsets,stats):
 labels=[]
 for off,bs in zip(offsets,domains):
  n=len(bs)
  for i,j in combinations(range(n),2):
   for k,l in combinations(range(n),2):labels.append((off,n,i,j,k,l))
 cache={};products={}
 def mul(a,b):
  key=(min(a,b),max(a,b))
  if key not in products:products[key]=O.bool_product(*key,m)
  return products[key]
 def get(index):
  if index not in cache:
   off,n,i,j,k,l=labels[index]
   cache[index]=mul(values[off+n*i+k],values[off+n*j+l])^mul(values[off+n*i+l],values[off+n*j+k]);stats['distinct_raw_minors_rebuilt']+=1
  return cache[index]
 return len(labels),get
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','certificates.json','verification.json']}
 d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['dependencies'].items():assert sha(ROOT/rel)==h
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text());W=[1,4,64,128]
 assert D['W_basis']==W
 assert D['actual_tau512']==sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3))
 for v in range(1,16):
  y=A.lin(W,v);rad=A.radical(y);assert A.rank(A.rows(y))==D['point_floors15'][v-1]
  assert A.span(A.rows(y))=={c for c in range(256)if all(not A.dot(c,w)for w in rad)}and y in rad and 64 in rad
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 norms=D['all28_actual_SEM_normalizations'];assert len(norms)==28 and {r['point']for r in norms}==sem
 for r in norms:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert {A.lin(im,w)for w in A.span(W)}==A.radical(r['point'])
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 cs=json.loads((HERE/'certificates.json').read_text());indices=[c['profile']for c in cs]
 assert len(indices)==len(set(indices))==60 and indices==d['excluded_profiles60']and all(0<=i<309 for i in indices)
 assert len(D['selected_profiles309'])==309 and len({tuple(f)for f in D['selected_profiles309']})==309
 stats=Counter();rounds=Counter();variables=[];domains_checked=0
 for c in cs:
  first=D['selected_profiles309'][c['profile']];assert len(first)==13 and all(0<q<16 for q in first)
  rows,n,ds,offs,tight=system(first);domains_checked+=13
  assert c['tight_locals']==tight and c['domain_bases']==ds and c['matrix_coordinates']==n
  stats[c['leaf']]+=1;variables.append(n)
  if c['leaf']=='LINEAR_TARGET':
   ids=O.hint_indices(c['hint'],256);assert O.xor(rows[i]for i in ids)==1<<n;stats['bounded_XOR_hints_checked']+=1;continue
  assert c['leaf']=='MINOR_CONSTANT_ONE'
  values=O.full_affine(rows,n,c['initial_free'],stats);m=len(c['initial_free'])
  for ri,r in enumerate(c['rounds']):
   assert r['parameters']==m;count,get=minors(values,m,ds,offs,stats);assert r['minor_count']==count
   if 'constant_one_hint'in r:
    assert ri==len(c['rounds'])-1
    ids=O.hint_indices(r['constant_one_hint'],count);assert O.xor(get(i)for i in ids)==1;stats['bounded_XOR_hints_checked']+=1;break
   assert 'contradiction_hint'not in r
   equations=[]
   for claimed in r['linear_consequences']:
    poly=int(claimed['linear'],16);assert 0<poly<1<<(m+1)
    ids=O.hint_indices(claimed['hint'],count);assert O.xor(get(i)for i in ids)==poly
    equations.append((poly>>1)|((poly&1)<<m));stats['bounded_XOR_hints_checked']+=1
   free=r['remaining_free'];assert len(free)<m
   sub=O.full_affine(equations,m,free,stats)
   values=[(v&1)^O.xor(sub[i]for i in O.bit_indices(v>>1))for v in values];m=len(free)
  else:raise AssertionError('missing final constantone')
  rounds[len(c['rounds'])]+=1
 assert stats['LINEAR_TARGET']==12 and stats['MINOR_CONSTANT_ONE']==48
 assert d['remaining_profiles']==249 and d['all_outside_frames_each']==168 and not d['complete_balanced_case_excluded']and d['global_rank_claim']is None and d['Lean_pending']
 # Independent Boolean multiplication primitive on every affine3-variable
 # pair, with different exponent positions from the subject proof.
 primitive=O.primitive_check()
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_BALANCED_SEM13_TEN60_TIGHT_DOMAIN_STATIC_SUBCOVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'certificates_sha256':CERT,'independent_source_sha256':sha(Path(__file__)),'reused_independent_affine_polynomial_source_sha256':sha(OLD),'actual_SEM_transports':28,'transport_tensor_coefficients':14336,'actual_input_tensor_cells':512,'complete_full_domain_intersections':domains_checked,'exact_excluded_profile_indices':indices,'excluded_profiles':60,'remaining_profiles_open':249,'excluded_frame_cases':10080,'matrix_variable_range':[min(variables),max(variables)],'leaves':{'LINEAR_TARGET':12,'MINOR_CONSTANT_ONE':48},'round_histogram':dict(rounds),'independent_certificate_checks':dict(stats),'independent_boolean_primitive':primitive,'all_full_domain_lifts_zero_products_repeats_retained':True,'all_affine_preimages_have_free_coordinate_converse':True,'boolean_squares_used_only_for_binary_coefficients':True,'solver_calls':0,'primary_files_and_receipt_unchanged':True,'formal_pending':True,'complete_balanced_case_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
