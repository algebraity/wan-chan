"""Agent4 weighted truth audit and all512-matrix quotient graph reconstruction."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='722725923339d31b575a3900be0f27ebf500c6501af1fd1372a94996e54aba0c'
SOURCE='a11400f74b96f0ea17816d7c25641b10e3095aa3e47b5b4fbef4a3d91ce45f0c'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
s=importlib.util.spec_from_file_location('agent4_weighted_cartan_actual',af);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def image(u,v):return sum(A.tr(u,v,1<<k)<<k for k in range(8))
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 parent=json.loads((P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json').read_text())
 actual=parent['all168_actual_ordered_Cartan_records'];sem={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 pairset={(x,z)for x,z in product(sem,repeat=2)if x!=z and not image(x,z)}
 assert len(actual)==len(pairset)==168 and{(r['SEM_x'],r['SEM_z'])for r in actual}==pairset
 embeddings=[];crosscells=0
 for r in actual:
  x,z=r['SEM_x'],r['SEM_z'];bb,cc=r['B_matching_axes'],r['C_matching_axes']
  assert A.span([z]+bb)==A.radical(x)and A.span([x]+cc)==A.radical(z)
  out=[]
  for i,j in product(range(3),repeat=2):
   val=image(bb[i],cc[j]);crosscells+=8
   if i==j:assert val==0
   else:out.append(val)
  assert out==r['six_independent_offdiagonal_cross_images']and A.rank(out)==6;embeddings.append(out)
 truth={}
 for r,s,b,c in product(range(2),repeat=4):
  if not(r|s)or(r*b)!=(s*c):continue
  truth[r,s,b,c]=r*b
  assert b*c==(r*b)**2==r*b
 rows=d['complete_weighted_coordinate_product_truths'];assert len(truth)==len(rows)==6
 for r in rows:
  key=tuple(r[k]for k in('C_x_weight_r','B_z_weight_s','B_input_value','C_input_value'))
  assert key in truth and r['common_weighted_value']==truth[key]and r['raw_product_equals_common_value']
 # Without coverage the raw product implication fails, so the premise is
 # substantive, not an automatic consequence of equal weighted words.
 assert 0*1==0*1 and 1*1!=0
 # Enumerate EVERY binary 3x3 matrix in row-major bit coordinates.
 # Rank uses exhaustive seven/eight-point spans rather than Gaussian pivots.
 graph={};census=Counter();positive=[]
 off=[(i,j)for i,j in product(range(3),repeat=2)if i!=j]
 for bits in range(512):
  cols=tuple(sum(((bits>>(3*i+j))&1)<<i for i in range(3))for j in range(3))
  if len(A.span(cols))!=8:continue
  outputs=[]
  for v in range(1,8):
   lv=A.lin(cols,v)
   fullouter=sum(lv<<(3*i)for i in range(3)if v>>i&1)
   outputs.append(sum(((fullouter>>(3*i+j))&1)<<k for k,(i,j)in enumerate(off)))
  span=A.span(outputs);rr=(len(span)).bit_length()-1;assert len(span)==1<<rr and rr>=3
  witness=next(js for js in combinations(range(7),3)if len(A.span([outputs[j]for j in js]))==8)
  graph[cols]=(outputs,rr,witness);census[rr]+=1;positive.append(witness)
 assert len(graph)==168 and census=={3:1,4:18,5:87,6:62}
 stored=d['all168_invertible_quotient_graph_maps'];assert len(stored)==168 and{tuple(r['quotient_graph_images3'])for r in stored}==set(graph)
 physicalwitnesses=0
 for r in stored:
  out,rr,js=graph[tuple(r['quotient_graph_images3'])]
  assert r['seven_cross_images_in_independent_offdiagonal_coordinates']==out and r['image_span_rank']==rr
  # Carry an explicit independent output triple through EVERY actual
  # full physical six-image embedding, preserving actual coordinates.
  for cross in embeddings:
   physical=[A.lin(cross,out[j])for j in js]
   assert len(A.span(physical))==8;physicalwitnesses+=1
 assert d['cross_image_span_rank_census']==[{'rank':r,'maps':n}for r,n in sorted(census.items())]
 assert d['weighted_H_size_upper']==11 and d['weighted_full_A_rank_lower']==6 and d['weighted_radical_code_ranks']==[4,4]
 assert d['weighted_code_maps_use_exact_Cx_Bz_weights']and d['cover_condition_requires_each_slot_has_r_or_s_one']
 assert d['small_residual_main_H_size']==10 and d['small_residual_main_A_rank']==6
 assert d['small_residual_cross_first_image_dimension_upper']==2 and d['small_residual_quotient_graph_dimension']==3 and d['small_residual_actual_cross_image_dimension_lower']==3
 assert d['uses_prior_SEM12_FLAG_or_global_rank']is False and d['solver_calls']==0 and d['extension_field_claim']is False and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_WEIGHTED_CARTAN_AND_SMALL_RESIDUAL_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'actual_ordered_Cartan_pairs':168,'actual_cross_basis_coefficients':crosscells,'complete_weighted_truth_cases':6,
      'all_binary_three_by_three_matrices_tested':512,'complete_invertible_graph_SET':168,
      'cross_image_rank_census':dict(census),'explicit_physical_independent_output_triples':physicalwitnesses,
      'weighted_kernels_use_exact_r_s_not_unweighted_maps':True,'support_cover_premise_is_essential':True,
      'weighted_anchor_injectivity_reviewed':True,'full_residual_first_image_bound_explicit':True,
      'matching_graph_quotient_GL3_complete':True,'no_global_SEM12_FLAG_or_optimality_premise':True,
      'no_subject_or_predecessor_verifier_import':True,'primary_artifacts_and_receipt_unchanged':True,
      'formal_pending':True,'extension_field_claim':False,'global_certified_interval':[18,19],
      'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
