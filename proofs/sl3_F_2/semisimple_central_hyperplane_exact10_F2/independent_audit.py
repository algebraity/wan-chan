"""Agent4 independent exact-set, literal tensor, and covector-transport audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='a921c4ad9243cc4a7b6c8d4102795b589ab4d6e3e6b0dd677a2fe8985ce5e314'
SOURCE='bd950e5ecd945f9eeafb9d12e98e02b66fa09b9e0d78a913e2ff254ea933f984'
INPUT='b5a7774a4d2c5d3a50ab739d11548f520df2a5ef1f8e60d25a66f51059c5d9cf'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
afile=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
assert sha(afile)==ACT
sp=importlib.util.spec_from_file_location('agent4_exact196_actual',afile)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def key(x,points):return (x,tuple(sorted(points)))
def bool_xor(vals):
 z=0
 for v in vals:z^=v
 return z

def main():
 st=time.monotonic()
 files=['data.json','verify.py','input.json','verification.json']
 before={f:sha(HERE/f)for f in files}
 assert before['data.json']==DATA and before['verify.py']==SOURCE and before['input.json']==INPUT
 d=json.loads((HERE/'data.json').read_text());inp=json.loads((HERE/'input.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 assert d['source_sha256']==SOURCE and d['input_sha256']==INPUT
 lower=P/'semisimple_central_hyperplane_lower10_F2'
 assert sha(lower/'data.json')=='fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47'
 assert sha(lower/'verify.py')=='c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d'
 # Reconstruct the entire physical centered-space set without reading a
 # classification table: seven nonzero functionals annihilate each center.
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(sems)==28
 expected=set();radical_dimension_checks=0
 for x in sems:
  W=A.radical(x);assert len(W)==16 and x in W
  # Enumerate all eight-dimensional physical functionals; quotient out
  # their identical restrictions by deduplicating kernel point sets.
  kernels={tuple(sorted(w for w in W if not A.dot(q,w)))for q in range(256)if not A.dot(q,x)}
  kernels={ps for ps in kernels if len(ps)==8};assert len(kernels)==7
  for ps in kernels:
   assert x in ps and A.rank(ps)==3
   assert all(not A.tr(x,w,1<<j)for w in ps for j in range(8))
   expected.add(key(x,ps));radical_dimension_checks+=1
 assert len(expected)==196
 old=json.loads((lower/'data.json').read_text())['all196_actual_central_E_records']
 assert len(old)==196 and {key(r['SEM_input'],r['central_E_points'])for r in old}==expected
 assert Counter(r['obstruction']['kind']for r in old)==Counter(INHERITED_PENCIL10=112,ACTUAL_TRANSPORT_OF_CANONICAL_NINE_OBSTRUCTION=84)
 # Recover all 168 actual input maps directly from inner conjugation by
 # GL3(F2). This is not an assumption about arbitrary GL8 orientations.
 inner=set()
 for cols in product(range(1,8),repeat=3):
  if A.rank(cols)!=3:continue
  m=[(cols[j]>>i)&1 for i,j in product(range(3),repeat=2)]
  invcols=[next(v for v in range(1,8)if A.lin(cols,v)==1<<j)for j in range(3)]
  invm=[(invcols[j]>>i)&1 for i,j in product(range(3),repeat=2)]
  ims=tuple(A.coord(A.mul(A.mul(m,A.mat(1<<j)),invm))for j in range(8))
  inner.add(ims)
 assert len(inner)==168
 maps=inp['actual_input_maps168'];assert len(maps)==168 and {tuple(r['forward_images8'])for r in maps}==inner
 images=[];inverses=[];mapcells=0;inverse_inputs=0
 for r in maps:
  im,iv=r['forward_images8'],r['inverse_images8']
  assert len(im)==len(iv)==8 and A.rank(im)==A.rank(iv)==8
  imtab=[A.lin(im,v)for v in range(256)];ivtab=[A.lin(iv,v)for v in range(256)]
  assert len(set(imtab))==256 and all(ivtab[imtab[v]]==imtab[ivtab[v]]==v for v in range(256));inverse_inputs+=256
  assert imtab[64]==r['SEM_input']in sems
  for i,j,k in product(range(8),repeat=3):
   assert A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k);mapcells+=1
  images.append(imtab);inverses.append(ivtab)
 seeds=inp['canonical_algorithms3'];assert d['canonical_algorithms3']==seeds
 assert [r['E']for r in seeds]==[[4,64,128],[5,64,128],[1,4,64]]
 canonical_cells=0;transport_cells=0;functional_cells=0;coordinate_cells=0
 orbitsets=[];all_transports={}
 def check(E,terms,x):
  assert len(E)==A.rank(E)==3 and x in A.span(E) and A.span(E)<=A.radical(x)
  assert len(terms)==10 and all(len(t)==3 and 0<t[0]<8 and 0<t[1]<256 and 0<t[2]<256 for t in terms)
  assert A.rank([t[1]for t in terms])==A.rank([t[2]for t in terms])==7
  assert all(not A.dot(t[1],x)and not A.dot(t[2],x)for t in terms)
  count=0
  for i,u,v in product(range(3),range(8),range(8)):
   rhs=bool_xor(((q>>i)&1)*((a>>u)&1)*((c>>v)&1)for q,a,c in terms)
   assert rhs==A.tr(E[i],1<<u,1<<v);count+=1
  return count
 for si,s in enumerate(seeds):
  E,terms=s['E'],s['terms'];canonical_cells+=check(E,terms,64)
  own=set()
  for mi,(imtab,ivtab)in enumerate(zip(images,inverses)):
   eb=[imtab[e]for e in E];xx=imtab[64];k=key(xx,A.span(eb));own.add(k)
   pulled=[]
   # Derive each inverse pullback from its complete truth table and check
   # that it remains the stated physical eight-bit linear functional.
   for q,a,c in terms:
    ac=[]
    for f in (a,c):
     truth=[A.dot(f,ivtab[v])for v in range(256)]
     fp=sum(truth[1<<j]<<j for j in range(8))
     assert all(A.dot(fp,v)==truth[v]for v in range(256));functional_cells+=256
     assert all(A.dot(fp,imtab[v])==A.dot(f,v)for v in range(256));functional_cells+=256
     ac.append(fp)
    pulled.append([q,*ac])
    for local in range(8):
     assert A.lin(eb,local)==imtab[A.lin(E,local)]
     # The first covector has the same coordinates on the transported
     # ordered basis; no free global extension is silently fixed.
     assert A.dot(q,local)==bool_xor((q>>j&1)*(local>>j&1)for j in range(3));coordinate_cells+=1
   transport_cells+=check(eb,pulled,xx)
   all_transports[(si,mi)]=(k,eb,pulled)
  orbitsets.append(own)
 assert list(map(len,orbitsets))==[84,84,28]
 assert all(not orbitsets[i]&orbitsets[j]for i in range(3)for j in range(i))
 assert set.union(*orbitsets)==expected
 records=d['all196_exact_local_rank10_algorithms'];seen=set();recordcells=0
 assert len(records)==196
 for r in records:
  si,mi=r['seed'],r['actual_map_index'];k,eb,ts=all_transports[(si,mi)]
  assert k not in seen;seen.add(k)
  assert r=={'SEM_input':k[0],'central_E_basis':eb,'seed':si,'actual_map_index':mi,'ordinary_terms':ts,'ordinary_rank_exact':10}
  recordcells+=check(eb,ts,k[0])
 assert seen==expected
 assert d['actual_orbit_sizes']==[84,84,28] and d['actual_full_input_maps']==168
 assert d['canonical_local_coefficients']==canonical_cells==576
 assert d['transported_local_coefficients']==recordcells==37632
 assert d['actual_transport_tensor_coefficients']==mapcells==86016
 assert d['ordinary_field']=='F2'and d['solver_calls']==0 and d['solver_result_used_as_premise']is False
 assert d['extension_field_claim']is False and d['full_tensor_rank18_witness_claim']is False and d['global_rank_claim']is None
 assert {f:sha(HERE/f)for f in files}==before
 out={'status':'INDEPENDENT_ALL196_CENTRAL_E_EXACT_RANK10_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'input_sha256':INPUT,'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'actual_SEM_inputs':28,'fresh_centered_space_set':len(expected),'fresh_centred_radical_checks':radical_dimension_checks,
      'actual_GL3_conjugation_maps':len(inner),'actual_full_tensor_map_cells':mapcells,'all256_inverse_inputs':inverse_inputs,
      'canonical_algorithms':3,'canonical_local_cells':canonical_cells,'all504_map_algorithms_local_cells':transport_cells,
      'published196_algorithms_local_cells':recordcells,'all_inverse_covector_truth_table_checks':functional_cells,
      'first_local_coordinate_checks':coordinate_cells,'exact_disjoint_orbit_sizes':[84,84,28],
      'reviewed_lower10_ancestor_composed':True,'all_full_physical_opposite_covectors_retained':True,
      'solver_calls':0,'subject_or_predecessor_verifier_imported':False,'primary_files_and_receipt_unchanged':True,
      'formal_pending':True,'ordinary_field':'F2','global_rank_claim':None,'global_certified_interval':[18,19],
      'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
