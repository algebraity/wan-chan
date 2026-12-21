"""Explicit ordinary10 controls for the84 new low central restrictions."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
E=[4,64,128]
TERMS=[(1,133,1),(6,2,48),(7,18,32),(5,4,128),(4,1,133),
       (5,5,163),(5,21,34),(2,56,10),(3,48,2),(2,24,42)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('central10_positive_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def outer(a,b,dim):return sum(b<<(dim*i)for i in range(8)if a>>i&1)
def check_terms(eb,terms,x):
 assert len(terms)==10 and all(0<q<8 and 0<a<256 and 0<c<256 for q,a,c in terms)
 assert all(not A.dot(a,x)and not A.dot(c,x)for q,a,c in terms)
 assert rank([a for q,a,c in terms])==rank([c for q,a,c in terms])==7
 for j,e in enumerate(eb):
  for i,k in product(range(8),repeat=2):
   assert A.tr(e,1<<i,1<<k)==sum(((q>>j)&1)*((a>>i)&1)*((c>>k)&1)for q,a,c in terms)%2
 assert rank([outer(a,c,8)for q,a,c in terms])==10
 assert rank([outer(q,a,8)for q,a,c in terms])==rank([outer(q,c,8)for q,a,c in terms])==10
def compute():
 deps={str(ACT.relative_to(ROOT)):APIN}
 pins={'data.json':'fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47',
       'verify.py':'c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d',
       'transports.json':'cfba27141f4fede7ea8d2001a5eaea7eb90408d735a182778870129b7d5ee3ad'}
 lower=P/'semisimple_central_hyperplane_lower10_F2'
 for f,h in pins.items():assert sha(lower/f)==h;deps[str((lower/f).relative_to(ROOT))]=h
 low=json.loads((lower/'data.json').read_text());assert low['uses_SEM12_FLAG_live_floor_or_global_r18']is False
 check_terms(E,TERMS,64)
 records=[];seen=set()
 for tr in json.loads((lower/'transports.json').read_text())['literal84_transport_records']:
  im,inv=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input'];eb=[A.lin(im,v)for v in E]
  assert all(A.lin(im,A.lin(inv,1<<i))==A.lin(inv,A.lin(im,1<<i))==1<<i for i in range(8))
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  terms=[(q,sum(A.dot(a,v)<<j for j,v in enumerate(inv)),sum(A.dot(c,v)<<j for j,v in enumerate(inv)))for q,a,c in TERMS]
  check_terms(eb,terms,x);key=(x,tuple(sorted(A.span(eb))));assert key not in seen;seen.add(key)
  records.append({'SEM_input':x,'central_E_basis':eb,'ordinary_terms':[list(t)for t in terms],'ordinary_rank_lower':10,'ordinary_rank_upper':10})
 expected={(r['SEM_input'],tuple(r['central_E_points']))for r in low['all196_actual_central_E_records']if r['obstruction']['kind']=='ACTUAL_TRANSPORT_OF_CANONICAL_NINE_OBSTRUCTION'}
 assert seen==expected and len(records)==84
 return {'scope':'Exact ordinary binary rank10 of84 low centralSEM restrictions; full global rank is unresolved.',
  'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'canonical_E':E,'canonical_ordinary_terms':[list(t)for t in TERMS],
  'canonical_center_first_weight':sum(A.dot(q,2)for q,a,c in TERMS),'all84_exact_rank10_controls':records,
  'full192_cells_per_algorithm':192,'all16128_local_tensor_coefficients_checked':True,
  'full_opposite_covectors_retained':True,'all_three_pair_product_spans_rank10':True,
  'explicit_positive_terms_are_only_local_controls':True,'ordinary_field':'F2','solver_calls':0,
  'global_rank18_completion_claim':False,'extension_field_claim':False,'formal_pending':True,'global_rank_claim':None}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ALL84_LOW_CENTRAL_SEM_ORDINARY_RANK_EXACT10_CONTROLS_PASS_LEAN_PENDING',
  'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'explicit_algorithms':84,
  'actual_local_cells_checked':16128,'exact_local_rank':10,'canonical_center_first_weight':5,
  'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
