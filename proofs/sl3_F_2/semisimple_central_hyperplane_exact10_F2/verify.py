"""All196 central SEM three-space restrictions have ordinary rank exactly10."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('all_central_exact10_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def terms_check(E,terms,x):
 assert len(terms)==10 and all(0<q<8 and 0<a<256 and 0<c<256 for q,a,c in terms)
 assert all(not A.dot(a,x)and not A.dot(c,x)for q,a,c in terms)
 assert rank([a for q,a,c in terms])==rank([c for q,a,c in terms])==7
 for j,e in enumerate(E):
  for i,k in product(range(8),repeat=2):
   assert A.tr(e,1<<i,1<<k)==sum(((q>>j)&1)*((a>>i)&1)*((c>>k)&1)for q,a,c in terms)%2
def compute():
 deps={str(ACT.relative_to(ROOT)):APIN}
 lower=P/'semisimple_central_hyperplane_lower10_F2'
 for f,h in [('data.json','fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47'),
             ('verify.py','c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d')]:
  assert sha(lower/f)==h;deps[str((lower/f).relative_to(ROOT))]=h
 d=json.loads((HERE/'input.json').read_text());seeds=d['canonical_algorithms3'];maps=d['actual_input_maps168']
 assert len(seeds)==3 and [r['E']for r in seeds]==[[4,64,128],[5,64,128],[1,4,64]]
 assert len(maps)==168 and len({tuple(r['forward_images8'])for r in maps})==168
 for r in maps:
  im,inv=r['forward_images8'],r['inverse_images8'];assert len(im)==len(inv)==rank(im)==rank(inv)==8
  assert A.lin(im,64)==r['SEM_input']
  assert all(A.lin(im,A.lin(inv,1<<i))==A.lin(inv,A.lin(im,1<<i))==1<<i for i in range(8))
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 records=[];seen=set();orbits=[]
 for index,seed in enumerate(seeds):
  E,base=seed['E'],seed['terms'];terms_check(E,base,64);own=set()
  for mi,r in enumerate(maps):
   im,inv=r['forward_images8'],r['inverse_images8'];x=r['SEM_input'];eb=[A.lin(im,v)for v in E]
   assert rank(eb)==3 and 64 in A.span(E)
   key=(x,tuple(sorted(A.span(eb))))
   if key in own:continue
   own.add(key);assert key not in seen;seen.add(key)
   terms=[[q,sum(A.dot(a,v)<<j for j,v in enumerate(inv)),sum(A.dot(c,v)<<j for j,v in enumerate(inv))]for q,a,c in base]
   terms_check(eb,terms,x)
   records.append({'SEM_input':x,'central_E_basis':eb,'seed':index,'actual_map_index':mi,'ordinary_terms':terms,'ordinary_rank_exact':10})
  orbits.append(len(own))
 assert orbits==[84,84,28]
 old=json.loads((lower/'data.json').read_text());expected={(r['SEM_input'],tuple(r['central_E_points']))for r in old['all196_actual_central_E_records']}
 assert seen==expected and len(records)==196
 return {'scope':'Exact ordinary binary rank10 of every196 centered three-space inside an actual SEM radical; not the full tensor rank.',
  'source_sha256':sha(HERE/'verify.py'),'input_sha256':sha(HERE/'input.json'),'immutable_dependencies':deps,
  'canonical_algorithms3':seeds,'actual_orbit_sizes':[84,84,28],'all196_exact_local_rank10_algorithms':records,
  'actual_full_input_maps':168,'actual_transport_tensor_coefficients':86016,'canonical_local_coefficients':576,
  'transported_local_coefficients':37632,'all_full_opposite_coordinates_retained':True,
  'upper_bound_uses_only_explicit_terms_and_actual_tensor_maps':True,'lower_bound_source':'semisimple_central_hyperplane_lower10_F2',
  'solver_result_used_as_premise':False,'solver_calls':0,'ordinary_field':'F2','formal_pending':True,
  'extension_field_claim':False,'full_tensor_rank18_witness_claim':False,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ALL196_CENTRAL_SEM_THREE_SPACES_ORDINARY_RANK_EXACT10_PASS_LEAN_PENDING',
  'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'input_sha256':sha(HERE/'input.json'),
  'actual_spaces':196,'exact_local_rank':10,'canonical_algorithms':3,'actual_orbit_sizes':[84,84,28],
  'full_actual_tensor_map_cells':86016,'explicit_local_cells':38208,'solver_calls':0,'formal_pending':True,
  'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
