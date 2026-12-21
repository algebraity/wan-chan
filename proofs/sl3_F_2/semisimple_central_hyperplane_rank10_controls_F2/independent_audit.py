"""Agent4 direct positive-control audit; no subject/SEM12 verifier imports."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='6b458d13be6f5cfb8d1509bd388a7933925c40d53edaf4d38c85188a23dc7a13'
SOURCE='b7f0f9a7a4861bd912b19563db58f6ada0e860a6cc16bd2beb1903b501f9f0c2'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_central10_positive_actual',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def product_bits(a,b,width):return sum(b<<(width*i)for i in range(a.bit_length())if a>>i&1)
def verify(E,terms,x):
 assert len(E)==3 and A.rank(E)==3 and len(terms)==10
 assert all(0<q<8 and 0<a<256 and 0<c<256 for q,a,c in terms)
 assert A.span([a for q,a,c in terms])==A.span([c for q,a,c in terms])=={v for v in range(256)if not A.dot(v,x)}
 assert A.span([q for q,a,c in terms])==set(range(8))
 cells=0
 for j,e in enumerate(E):
  for i,k in product(range(8),repeat=2):
   value=0
   for q,a,c in terms:value^=((q>>j)&1)*((a>>i)&1)*((c>>k)&1)
   assert value==A.tr(e,1<<i,1<<k);cells+=1
 # Literal1024-mask spans instead of the primary Gaussian rank function.
 for ps in ([product_bits(a,c,8)for q,a,c in terms],
            [product_bits(a,q,3)for q,a,c in terms],
            [product_bits(c,q,3)for q,a,c in terms]):
  assert len(A.span(ps))==1024
 return cells
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 E=d['canonical_E'];terms=d['canonical_ordinary_terms'];assert E==[4,64,128]
 assert sum(A.dot(q,2)for q,a,c in terms)==d['canonical_center_first_weight']==5
 canonical_cells=verify(E,terms,64)
 lower=P/'semisimple_central_hyperplane_lower10_F2'
 low=json.loads((lower/'data.json').read_text());maps=json.loads((lower/'transports.json').read_text())['literal84_transport_records']
 expected={(r['SEM_input'],frozenset(r['central_E_points']))for r in low['all196_actual_central_E_records']if r['obstruction']['kind']=='ACTUAL_TRANSPORT_OF_CANONICAL_NINE_OBSTRUCTION'}
 supplied=d['all84_exact_rank10_controls'];assert len(supplied)==len(maps)==len(expected)==84
 assert {(r['SEM_input'],frozenset(A.span(r['central_E_basis'])))for r in supplied}==expected
 by={(r['SEM_input'],frozenset(A.span(r['central_E_basis']))):r for r in supplied}
 localcells=0;mapcells=0;functional=0;seen=set()
 for r in maps:
  im,inv=r['full_input_forward_images8'],r['full_input_inverse_images8'];x=r['SEM_input']
  assert len(im)==len(inv)==A.rank(im)==A.rank(inv)==8
  assert all(A.lin(im,A.lin(inv,v))==A.lin(inv,A.lin(im,v))==v for v in range(256))
  assert A.lin(im,64)==x
  moved=[A.lin(im,v)for v in E];key=x,frozenset(A.span(moved));assert key in expected and key not in seen;seen.add(key)
  cr=by[key];assert cr['central_E_basis']==moved
  out=cr['ordinary_terms'];assert len(out)==10
  for (q,a,c),(p,b,e)in zip(terms,out):
   assert p==q
   # Check the pullback as a functional identity on every physical input,
   # independently of the primary inverse-image bit construction.
   for v in range(256):
    assert A.dot(b,A.lin(im,v))==A.dot(a,v)
    assert A.dot(e,A.lin(im,v))==A.dot(c,v);functional+=2
  for i,j,k in product(range(8),repeat=3):
   assert A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k);mapcells+=1
  localcells+=verify(moved,out,x)
  assert cr['ordinary_rank_lower']==cr['ordinary_rank_upper']==10
 assert seen==expected and localcells==16128 and mapcells==43008
 assert d['full192_cells_per_algorithm']==192 and d['all_three_pair_product_spans_rank10']is True
 assert d['explicit_positive_terms_are_only_local_controls']is True and d['global_rank18_completion_claim']is False
 assert d['extension_field_claim']is False and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_ALL84_CENTRAL_LOCAL_EXACT10_CONTROLS_PASS','data_sha256':DATA,
      'primary_source_sha256':SOURCE,'independent_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':ACT,'canonical_actual_coefficients':canonical_cells,
      'transported_actual_coefficients':localcells,'actual_full_transport_coefficients':mapcells,
      'full_covector_pullback_functional_checks':functional,'exact_local_algorithms':84,
      'all_three_pair_product_1024_mask_spans_checked':85*3,'opposite_spans_equal_full_Annx7':True,
      'canonical_selected_center_weight':5,'all256_inverse_inputs_per_map':True,
      'no_subject_or_SEM12_verifier_import':True,'explicit_upper_bounds_independent_of_discovery':True,
      'scope_only84_lowcentral_spaces':True,'high112_rank_upper_not_claimed':True,
      'full18_completion_claim':False,'extension_field_claim':False,
      'primary_files_and_receipt_unchanged':True,'formal_pending':True,
      'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
