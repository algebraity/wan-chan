"""Effective residual version of the original full Cartan code argument."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

H=Path(__file__).resolve().parent
P=H.parent
ROOT=H.parents[2]
PINS={
 'semisimple_Cartan_cross_kernel_obstruction_F2/data.json':'218407f0e56842c8418bf6d8cddc428ec029333b38dbc0012ae3861a4d207023',
 'semisimple_Cartan_cross_kernel_obstruction_F2/verify.py':'342c4a7babd1c57b9ff4c2b42a8920b90e2f0c49a41233d8d042ffc894e7ada1',
 'semisimple_Cartan_cross_kernel_weighted_obstruction_F2/data.json':'722725923339d31b575a3900be0f27ebf500c6501af1fd1372a94996e54aba0c',
 'semisimple_Cartan_cross_kernel_weighted_obstruction_F2/verify.py':'a11400f74b96f0ea17816d7c25641b10e3095aa3e47b5b4fbef4a3d91ce45f0c',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}


def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def dot(a,b): return (a&b).bit_count()%2


def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s


def basis(vs):
 piv={};out=[]
 for v in sorted(set(vs)):
  z=v
  while z:
   k=z.bit_length()-1
   if k in piv:z^=piv[k]
   else:piv[k]=z;out.append(v);break
 return out


def lin(vs,t):
 z=0
 for i,v in enumerate(vs):
  if t>>i&1:z^=v
 return z


def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
 spec=importlib.util.spec_from_file_location('effective_Cartan_actual',hp)
 A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 old=read(P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json')
 sem={x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected={(x,z)for x,z in product(sem,repeat=2)if x!=z and z in A.radical(x)}
 assert len(expected)==168
 records=[];seen=set();cells=0
 for r in old['all168_actual_ordered_Cartan_records']:
  x,z=r['SEM_x'],r['SEM_z'];assert(x,z)in expected and(x,z)not in seen;seen.add((x,z))
  Wx=A.radical(x);Wz=A.radical(z)
  ann={a for a in range(256)if not dot(a,x)and not dot(a,z)}
  def image(b,c):return sum(A.tr(b,c,1<<i)<<i for i in range(8))
  actual=span(image(b,c)for b,c in product(basis(Wx),basis(Wz)))
  assert actual==ann and len(actual)==64
  bb,cc=r['B_matching_axes'],r['C_matching_axes']
  cross=[image(bb[i],cc[j])for i,j in product(range(3),repeat=2)if i!=j]
  assert cross==r['six_independent_offdiagonal_cross_images']and len(basis(cross))==6
  for b,c in product(basis(Wx),basis(Wz)):
   f=image(b,c);assert not dot(f,x)and not dot(f,z);cells+=1
  q=basis(ann)[:2];f=next(a for a in range(256)if not dot(a,x)and dot(a,z))
  Z=span(q+[f]);effective=Z&ann
  assert len(Z)==8 and effective==span(q)and len(effective)==4
  records.append(dict(SEM_x=x,SEM_z=z,full_cross_image_Ann_E_basis=basis(actual),
   actual_six_offdiagonal_images=cross,control_Z_three_space_basis=q+[f],
   control_Z_effective_intersection_basis=q,control_nonzero_restriction_covector=f))
 assert seen==expected and cells==2688
 maps=[];census=Counter();off=[(i,j)for i,j in product(range(3),repeat=2)if i!=j]
 for bs in product(range(1,8),repeat=3):
  if len(basis(bs))!=3:continue
  values=[sum(((v>>i&1)&(lin(bs,v)>>j&1))<<k for k,(i,j)in enumerate(off))for v in range(1,8)]
  rank=len(basis(values));assert rank>=3;census[rank]+=1
  maps.append(dict(quotient_graph_images3=list(bs),cross_image_span_rank=rank))
 assert len(maps)==168 and census=={3:1,4:18,5:87,6:62}
 return dict(scope='Conditional ten-term Cartan code obstruction when residual first image Z has dim(Z intersect Ann(E)) at most2; no application or global exclusion assumed.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all168_actual_effective_cross_records=records,actual_cross_basis_pairs_checked=cells,
  all168_invertible_quotient_graphs=maps,cross_image_rank_census={str(k):v for k,v in sorted(census.items())},
  ten_original_H_terms=10,full_A_H_rank=6,radical_code_ranks=[4,4],common_kernel_dimension=4,
  effective_residual_first_image_upper=2,actual_graph_cross_image_lower=3,
  same_nonzero_restriction_rank_nullity_cases=[dict(full_Z_rank=r,restriction_rank=1,effective_image_rank=r-1)for r in [1,2,3]],
  all_original_full_factors_and_lifts_retained=True,binary_square_identity_explicit=True,
  no_application_hypotheses_assumed=True,solver_calls=0,formal_pending=True,
  extension_field_claim=False,global_rank_claim=None,global_certified_interval=[18,19])


def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 value=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(value,indent=2)+'\n')
 else:assert value==read(H/'data.json')
 report=dict(status='CARTAN_EFFECTIVE_RESIDUAL_INTERSECTION_OBSTRUCTION_PASS',
  data_sha256=sha(H/'data.json'),source_sha256=sha(H/'verify.py'),actual_ordered_pairs=168,
  actual_cross_basis_pairs=2688,invertible_graphs=168,minimum_actual_graph_image=3,
  solver_calls=0,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))


if __name__=='__main__':main()
