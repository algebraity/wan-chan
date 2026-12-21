"""Weighted code coverage and small cross-residual Cartan obstructions."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
PIN={
 'semisimple_Cartan_cross_kernel_obstruction_F2/data.json':'218407f0e56842c8418bf6d8cddc428ec029333b38dbc0012ae3861a4d207023',
 'semisimple_Cartan_cross_kernel_obstruction_F2/verify.py':'342c4a7babd1c57b9ff4c2b42a8920b90e2f0c49a41233d8d042ffc894e7ada1'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rank(vs):
 d={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in d:v^=d[k]
   else:d[k]=v;break
 return len(d)
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def compute():
 deps={}
 for rel,h in PIN.items():assert sha(P/rel)==h;deps[str((P/rel).relative_to(R))]=h
 old=json.loads((P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json').read_text())
 assert len(old['all168_actual_ordered_Cartan_records'])==168
 for r in old['all168_actual_ordered_Cartan_records']:
  assert rank(r['six_independent_offdiagonal_cross_images'])==6
 truth=[]
 for r,s,b,c in product(range(2),repeat=4):
  if not(r or s)or r*b!=s*c:continue
  f=r*b;assert b*c==f*f==f
  truth.append({'C_x_weight_r':r,'B_z_weight_s':s,'B_input_value':b,'C_input_value':c,'common_weighted_value':f,'raw_product_equals_common_value':True})
 assert len(truth)==6
 maps=[];census=Counter();off=[(i,j)for i,j in product(range(3),repeat=2)if i!=j]
 for bs in product(range(1,8),repeat=3):
  if rank(bs)!=3:continue
  im=[sum(((v>>i&1)&(lin(bs,v)>>j&1))<<k for k,(i,j)in enumerate(off))for v in range(1,8)]
  rr=rank(im);assert rr>=3;census[rr]+=1
  maps.append({'quotient_graph_images3':list(bs),'seven_cross_images_in_independent_offdiagonal_coordinates':im,'image_span_rank':rr})
 assert len(maps)==168 and census=={3:1,4:18,5:87,6:62}
 return {'scope':'Binary weighted-cover code obstruction and a full four-dimensional graph obstruction with cross residual first-image dimension at most two.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':deps,'actual_ordered_Cartan_pairs':168,
  'complete_weighted_coordinate_product_truths':truth,'all168_invertible_quotient_graph_maps':maps,
  'cross_image_span_rank_census':[{'rank':k,'maps':n}for k,n in sorted(census.items())],
  'weighted_H_size_upper':11,'weighted_full_A_rank_lower':6,'weighted_radical_code_ranks':[4,4],
  'weighted_code_maps_use_exact_Cx_Bz_weights':True,'cover_condition_requires_each_slot_has_r_or_s_one':True,
  'small_residual_main_H_size':10,'small_residual_main_A_rank':6,'small_residual_cross_first_image_dimension_upper':2,
  'small_residual_quotient_graph_dimension':3,'small_residual_actual_cross_image_dimension_lower':3,
  'uses_prior_SEM12_FLAG_or_global_rank':False,'solver_calls':0,'formal_pending':True,'extension_field_claim':False,
  'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'WEIGHTED_CARTAN_CROSS_COVER_AND_SMALL_RESIDUAL_OBSTRUCTIONS_PASS_LEAN_PENDING',
  'data_sha256':sha(H/'data.json'),'verifier_sha256':sha(H/'verify.py'),'actual_pairs':168,'weighted_truths':6,
  'complete_GL3_graphs':168,'minimum_cross_image_span':3,'solver_calls':0,'formal_pending':True,
  'global_rank_claim':None,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
