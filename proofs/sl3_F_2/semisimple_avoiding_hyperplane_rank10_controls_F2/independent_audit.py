"""Independent actual-array replay of four algorithms and all168 transports."""
from pathlib import Path
from itertools import product
import hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent; ROOT=HERE.parents[2]; P=HERE.parent
DATA='cdad49c8ee9ec7f0d6c9269a8215fb183c37e8fa26791a6f4680ebf85ddc402a'
SOURCE='9b800a88f68058361ed2bedc7c6fa77dadb625ceec5d2e2f187538efd5abea2c'
INPUT='e2c10b1ae1eea65be0d3d058fd4e7b40883a83faa26b6e9f86af0b09a1cb57b7'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
AP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
assert sha(AP)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
sp=importlib.util.spec_from_file_location('independent_rank10_actual_arrays',AP)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def arr(n): return [n>>i&1 for i in range(9)]
def pack(a): return sum(v<<i for i,v in enumerate(a))
def check_algorithm(first,pairs,HB):
 assert len(first)==len(pairs)==10 and len(HB)==A.rank(HB)==3
 assert all(0<q<8 for q in first) and all(0<v<256 for p in pairs for v in p)
 for i,j,k in product(range(3),range(8),range(8)):
  assert A.tr(HB[i],1<<j,1<<k)==sum((q>>i&1)*(u>>j&1)*(v>>k&1)for q,(u,v)in zip(first,pairs))%2
 return 192
def main():
 st=time.monotonic(); assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'inputs.json')==INPUT
 keep={n:sha(HERE/n) for n in ['data.json','verify.py','inputs.json','verification.json']}
 d=json.loads((HERE/'data.json').read_text()); inp=json.loads((HERE/'inputs.json').read_text())
 for rel,h in d['immutable_dependencies'].items(): assert sha(ROOT/rel)==h
 parent=json.loads((P/'semisimple_avoiding_hyperplane_lower11_F2/data.json').read_text())
 expected={(r['SEM_input'],tuple(sorted(A.span(r['avoiding_hyperplane_basis3'])))):r for r in parent['all224_SEM_avoiding_hyperplane_records'] if r['kind']=='RETAINED_WITH_OLD_PENCIL_LOWER10'}
 assert len(expected)==168
 assert inp['SEM_input']==64 and inp['hyperplane_basis3']==[1,4,128]
 controls=inp['all4_actual_local_algorithms']; assert len(controls)==4 and controls==d['all4_canonical_actual_local_algorithms']
 source_cells=0
 for r in controls:
  assert all(not A.dot(v,64) for p in r['opposite_full_covector_pairs8'] for v in p)
  source_cells+=check_algorithm(r['first_covectors_on_H3'],r['opposite_full_covector_pairs8'],[1,4,128])
 # Construct GL3 independently from ordered column bases, rather than RREF of512 matrices.
 gl={}
 for cols in product(range(1,8),repeat=3):
  if A.rank(cols)!=3: continue
  invcols=[next(v for v in range(1,8) if A.lin(cols,v)==1<<i) for i in range(3)]
  g=[cols[j]>>i&1 for i,j in product(range(3),repeat=2)]
  gi=[invcols[j]>>i&1 for i,j in product(range(3),repeat=2)]
  assert A.mul(g,gi)==A.mul(gi,g)==arr(273)
  gl[pack(g)]=(g,gi)
 assert len(gl)==168
 records=d['all168_actual_transported_rank10_algorithms']; assert len(records)==168
 seen=set();used=set(); tensor_cells=local_cells=0
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 for r in records:
  gnum=r['inner_GL3_matrix9']; assert gnum in gl and gnum not in used;used.add(gnum)
  g,gi=gl[gnum]; assert pack(gi)==r['inner_GL3_inverse_matrix9']
  imgs=[A.coord(A.mul(A.mul(g,A.mat(1<<i)),gi)) for i in range(8)]
  inv=[A.coord(A.mul(A.mul(gi,A.mat(1<<i)),g)) for i in range(8)]
  assert imgs==r['full_input_forward_images8'] and inv==r['full_input_inverse_images8']
  assert A.rank(imgs)==A.rank(inv)==8
  for v in range(256): assert A.lin(inv,A.lin(imgs,v))==v
  for i,j,k in product(range(8),repeat=3):
   assert A.tr(imgs[i],imgs[j],imgs[k])==A.tr(1<<i,1<<j,1<<k);tensor_cells+=1
  x=A.lin(imgs,64);HB=[A.lin(imgs,v) for v in [1,4,128]]
  assert x==r['SEM_input'] and HB==r['hyperplane_basis3'] and x not in A.span(HB)
  assert A.mul(A.mat(x),A.mat(x))==A.mat(x) and A.rank(A.rows(x))==4
  assert A.span(HB)<A.radical(x)
  key=x,tuple(sorted(A.span(HB))); assert key in expected and key not in seen;seen.add(key)
  old=expected[key];assert r['normal_on_pinned_radical_basis']==old['normal_on_W']
  pairs=[[sum(A.dot(v,inv[j])<<j for j in range(8)) for v in p] for p in controls[0]['opposite_full_covector_pairs8']]
  assert pairs==r['opposite_full_covector_pairs8'] and r['first_covectors_on_H3']==controls[0]['first_covectors_on_H3']
  assert all(not A.dot(v,x) for p in pairs for v in p)
  local_cells+=check_algorithm(r['first_covectors_on_H3'],pairs,HB)
  witnesses=r['inherited_rank10_physical_pencils'];assert witnesses==old['all_rank10_pencils'] and witnesses
  for w in witnesses:
   points=tuple(w['physical_points']);assert all(v in A.span(HB) for v in points)
   assert pm[points]['rank']==10 and pm[points]['witness']==w['witness']
  assert r['ordinary_local_restriction_rank_exact']==10
 assert seen==set(expected) and used==set(gl)
 assert source_cells==d['source_control_full_cells_checked']==768
 assert tensor_cells==d['actual_full_tensor_transport_cells_checked']==86016
 assert local_cells==d['transported_local_full_cells_checked']==32256
 assert d['ordinary_restriction_rank_exact']==10 and not d['full_SEM13_or_18term_algorithm_claimed']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_ALL168_ACTUAL_HYPERPLANE_RANK10_CONTROLS_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'inputs_sha256':INPUT,'independent_source_sha256':sha(Path(__file__)),'canonical_algorithms':4,'canonical_actual_cells':source_cells,'complete_inner_GL3_maps':168,'actual_full_tensor_transport_cells':tensor_cells,'transported_actual_local_cells':local_cells,'all_168_retained_hyperplanes_covered_exactly_once':True,'all_full_opposite_coordinates_directly_checked':True,'matching_inherited_pencil_lower10':True,'no_full_SEM13_or_global18_completion_claim':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
