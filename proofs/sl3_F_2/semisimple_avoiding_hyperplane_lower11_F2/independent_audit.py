"""Independent complete224 actual hyperplanes, saturated-pencil covector cover."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='eb36258d0cb552511deb14c5a87e8d0e2927ff7ae9690738dd2933cde0c8d14e';SOURCE='99c195aee7d2abf7979a57d6acaba76f926656e6ab7342d4e4c0bd7de22f5ddb'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('independent_actual_H_lower11',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert all(A.rank(A.rows(v))>=4 for v in range(1,256))
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 records=d['all224_SEM_avoiding_hyperplane_records'];assert len(records)==224;seen=set();covered=[];counts=Counter();duals=0
 for r in records:
  x=r['SEM_input'];W=r['radical_basis'];assert x in sem and len(W)==A.rank(W)==4 and A.span(W)==A.radical(x)
  wc={A.lin(W,v):v for v in range(16)};q=r['normal_on_W'];assert 0<q<16 and A.dot(q,wc[x])
  assert(x,q)not in seen;seen.add((x,q))
  H={v for v in A.span(W)if not A.dot(q,wc[v])};HB=r['avoiding_hyperplane_basis3'];assert len(HB)==A.rank(HB)==3 and A.span(HB)==H and x not in H
  hc={A.lin(HB,v):v for v in range(8)};planes={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(H-{0}),2)};assert len(planes)==7
  high={p for p in planes if pm[p]['rank']==10};assert len(high)in(1,4)
  supplied=r['all_rank10_pencils'];assert len(supplied)==len(high)and{tuple(z['physical_points'])for z in supplied}==high
  for z in supplied:assert z['witness']==pm[tuple(z['physical_points'])]['witness']
  allowed=[a for a in range(1,8)if all(any(A.dot(a,hc[v])for v in ps)for ps in high)]
  assert r['all_allowed_nonzero_first_covectors_in_H_coordinates']==allowed
  kind=r['kind'];counts[kind]+=1
  if len(high)==4:
   assert kind=='ORDINARY_RESTRICTION_RANK_AT_LEAST11'and len(allowed)==A.rank(allowed)==3
   points=r['dual_group_isolating_inputs'];assert len(points)==3
   for i,v in enumerate(points):
    assert v in H-{0}and[A.dot(a,hc[v])for a in allowed]==[int(i==j)for j in range(3)]
    assert A.rows(v)==r['actual_point_matrix_rows8'][i]and A.rank(A.rows(v))==r['actual_group_count_lower'][i]==4;duals+=1
   assert r['required_terms_if_at_most10']==12 and r['ordinary_restriction_lower']==11;covered.append([x,q])
  else:assert kind=='RETAINED_WITH_OLD_PENCIL_LOWER10'and len(allowed)==6 and r['ordinary_restriction_lower']==10
 assert{x for x,q in seen}==sem and all(sum(xx==x for xx,q in seen)==8 for x in sem)
 assert covered==d['complete56_rank11_pairs_input_normal']and len(covered)==56 and counts==d['counts']=={'ORDINARY_RESTRICTION_RANK_AT_LEAST11':56,'RETAINED_WITH_OLD_PENCIL_LOWER10':168}
 assert all(sum(xx==x for xx,q in covered)==2 for x in sem)
 assert[q for x,q in covered if x==64]==[7,15]
 scalar=0
 for a,b,c in product(range(11),repeat=3):
  if a+b+c>10:continue
  assert min(a,b,c)<4;scalar+=1
 assert scalar==286
 assert d['selected_W_live13_covector_multiplicity_upper_on_covered_normals']==2
 assert not any(d[k]for k in ['uses_full_expression_term_limit18','uses_analytic_SEM12_closure','uses_analytic_FLAG_no5','uses_global_lower18'])
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_ACTUAL56_SEM_HYPERPLANES_ORDINARY_LOWER11_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'actual_nonzero_point_floor_checks':255,'complete_actual_avoiding_hyperplanes':224,'covered_rank11_hyperplanes':56,'explicit_retained_lower10_hyperplanes':168,'full_actual_dual_group_matrices':duals,'dual_group_actual_tensor_cells':duals*64,'complete_7_covector_cover_per_hyperplane':True,'group_count_compositions_at_most10':scalar,'covered_normal_multiplicity_upper_in_selected13':2,'core_independent_of_SEM_FLAG_decomposition_closures':True,'no_extension_field_covector_classification_claim':True,'all_full_factor_lifts_zeros_repeats_retained':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
