"""Agent4 standalone lower10 audit: literal products, no rank9/core imports."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement,permutations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='fc724659c96ad65feff45c65567da2a751647f733ac9f966afc3deda6047ee47'
SOURCE='c4de390d969db55ee95023a43e1aeff514bf935d5a74b90fdd6fee9de413651d'
TRANSPORTS='cfba27141f4fede7ea8d2001a5eaea7eb90408d735a182778870129b7d5ee3ad'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_central10_actual',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
E=[4,64,128]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 assert sha(HERE/'transports.json')==TRANSPORTS;receipt=sha(HERE/'verification.json')
 d=json.loads((HERE/'data.json').read_text());tr=json.loads((HERE/'transports.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 assert not any('/semisimple_minimal12_exclusion18/'in rel or '/semisimple_central_hyperplane_lower9_F2/'in rel for rel in d['immutable_dependencies'])
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 actual=[A.rank(A.rows(A.lin(E,v)))for v in range(1,8)]
 floors=[pm[tuple(sorted(A.lin(E,v)for v in range(1,8)if not A.dot(q,v)))]['rank']for q in range(1,8)]
 cp=d['canonical_five_case_proof'];assert cp['canonical_E_basis']==E
 assert actual==cp['actual_point_ranks']==[4,4,6,4,4,4,4]
 assert floors==cp['actual_pencil_ranks_by_normal']==[6,8,8,8,6,8,8]
 # Different cover implementation: all5005 length-nine multisets on seven
 # nonzero forms. Repeated forms and padded zero products remain included.
 expected={}
 for first in combinations_with_replacement(range(1,8),9):
  ns=tuple(first.count(q)for q in range(1,8))
  if any(n>9-r for n,r in zip(ns,floors)):continue
  w=[sum(A.dot(q,v)for q in first)for v in range(1,8)]
  if any(a<b for a,b in zip(w,actual)):continue
  tight=[v for v in range(1,8)if w[v-1]==actual[v-1]]
  expected[ns]=(list(first),w,tight)
 profiles=cp['all_five_nine_term_first_lists'];assert len(expected)==len(profiles)==5
 assert {tuple(r['first_multiplicities_q1_to7'])for r in profiles}==set(expected)
 stats=Counter();membership=0;coefficient_checks=0
 for r in profiles:
  first,weights,tight=expected[tuple(r['first_multiplicities_q1_to7'])]
  assert [r['whole_term_sorted_first_list'],r['point_weights'],r['tight_inputs']]==[first,weights,tight]
  ds=r['full_opposite_domain_bases'];assert len(ds)==9
  for q,bs in zip(first,ds):
   vals=set(range(256))
   for v in tight:
    if A.dot(q,v):vals&=A.span(A.rows(A.lin(E,v)))
   supplied=A.span(bs);assert len(bs)==A.rank(bs)and supplied==vals
   assert all((c in supplied)==(c in vals)for c in range(256));membership+=256
  proof=r['proof']
  if proof['kind']=='ONE_ORDINARY_MINOR_EQUALS_ONE':
   t=proof['slot_with_first_covector4'];assert first.count(4)==1 and first[t]==4
   assert proof['full_physical_minor_rows_and_columns']==[0,2]
   assert proof['forced_physical_matrix_pattern']==[['free',1],[1,0]]
   ex=[(130,0,2,1),(144,2,0,1),(146,2,2,0)]
   assert proof['three_literal_original_equations']==[{'physical_equation':cell,'opposite_indices':[i,k],'forced_value':value}for cell,i,k,value in ex]
   for cell,i,k,value in ex:
    assert cell==2*64+8*i+k and A.tr(E[2],1<<i,1<<k)==value
    # Check equality of the original equation and the distinguished slot's
    # physical entry on every rectangle generator, without reproducing the
    # primary auxiliary-variable offsets or affine representation.
    nonzero=False
    for j,(q,aa)in enumerate(zip(first,ds)):
     for a,c in product(aa,repeat=2):
      original=A.dot(q,4)*((a>>i)&1)*((c>>k)&1)
      distinguished=int(j==t)*((a>>i)&1)*((c>>k)&1)
      assert original==distinguished;nonzero|=bool(distinguished);coefficient_checks+=1
    assert nonzero
   # det[[s,1],[1,0]]=1 for both binary s, without square reduction.
   assert all(s*0^(1*1)==1 for s in (0,1))
   assert proof['boolean_square_reduction_used']is False
   stats['ordinary_minor_leaves']+=1
  else:
   assert proof['kind']=='COMPLETE_REGULAR_SEVEN_TWO_ZERO_SIDES'
   assert weights[2]==7 and actual[2]==6 and proof['local_input']==3 and proof['physical_input']==68
   rad=A.radical(68);assert len(rad)==4 and A.span(proof['radical_basis'])==rad
   ann={c for c in range(256)if all(not A.dot(c,v)for v in rad)}
   assert len(ann)==64 and proof['actual_matrix_rank']==6 and proof['active_terms']==7
   children=proof['children'];assert len(children)==2 and {z['zero_radical_side']for z in children}=={0,1}
   for child in children:
    side=child['zero_radical_side'];chosen=child['opposite_full_domains'];assert len(chosen)==9
    for q,old,new in zip(first,ds,chosen):
     wanted=A.span(old)&ann if A.dot(q,3)else A.span(old)
     assert len(new)==A.rank(new)and A.span(new)==wanted
    cell=144 if side==0 else 130;i,k=(2,0)if side==0 else(0,2)
    assert child['literal_impossible_original_equation']==cell and A.tr(128,1<<i,1<<k)==1
    for q,old,new in zip(first,ds,chosen):
     aa,cc=(new,old)if side==0 else(old,new)
     for a,c in product(aa,cc):
      assert A.dot(q,4)*((a>>i)&1)*((c>>k)&1)==0;coefficient_checks+=1
    stats['literal_linear_leaves']+=1
   stats['complete_near_two_side_splits']+=1
 assert stats==Counter(ordinary_minor_leaves=3,literal_linear_leaves=4,complete_near_two_side_splits=2)
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected=set();low=set();high=set()
 for x in sem:
  rad=A.radical(x)
  spaces={frozenset(A.span([x,a,b]))for a,b in combinations(rad-{0,x},2)if A.rank([x,a,b])==3}
  assert len(spaces)==7
  for space in spaces:
   expected.add((x,space))
   planes={tuple(sorted((a,b,a^b)))for a,b in combinations(space-{0},2)}
   assert len(planes)==7
   if any(pm[pp]['rank']>=10 for pp in planes):high.add((x,space))
   else:assert sorted(pm[pp]['rank']for pp in planes)==[6,6,8,8,8,8,8];low.add((x,space))
 records=d['all196_actual_central_E_records'];assert len(records)==196
 assert {(r['SEM_input'],frozenset(r['central_E_points']))for r in records}==expected
 for r in records:
  key=r['SEM_input'],frozenset(r['central_E_points']);proof=r['obstruction']
  if key in high:
   assert proof['kind']=='INHERITED_PENCIL10';p=tuple(proof['pencil_points']);assert set(p)<=key[1]
   assert proof['pencil_witness']==pm[p]['witness']and proof['ordinary_rank_lower']==pm[p]['rank']>=10
  else:assert key in low and proof=={'kind':'ACTUAL_TRANSPORT_OF_CANONICAL_NINE_OBSTRUCTION'}
 assert len(low)==84 and len(high)==112 and len(expected)==196
 moved=set();maps=tr['literal84_transport_records'];assert len(maps)==84 and tr['canonical_E_basis']==E
 for r in maps:
  im,inv=r['full_input_forward_images8'],r['full_input_inverse_images8'];assert len(im)==len(inv)==A.rank(im)==A.rank(inv)==8
  assert all(A.lin(im,A.lin(inv,v))==A.lin(inv,A.lin(im,v))==v for v in range(256))
  assert A.lin(im,64)==r['SEM_input']and [A.lin(im,v)for v in E]==r['transported_canonical_E_basis']
  key=r['SEM_input'],frozenset(A.span(r['transported_canonical_E_basis']));assert key in low and key not in moved;moved.add(key)
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert moved==low
 for perm in permutations(range(3)):
  for v in product([1<<i for i in range(8)],repeat=3):assert A.tr(*v)==A.tr(*(v[t]for t in perm))
 assert d['complete_canonical_case_nodes']==9 and d['linear_leaves']==4 and d['ordinary_single_minor_leaves']==3
 assert d['uses_SEM12_FLAG_live_floor_or_global_r18']is False and d['solver_result_used_as_premise']is False
 assert d['boolean_square_reduction_used']is False and d['extension_field_claim']is False
 assert d['three_modes_local_instances']==588 and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'transports.json')==TRANSPORTS
 assert sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_STANDALONE_CENTRAL_SEM_LOWER10_PASS','data_sha256':DATA,
      'primary_source_sha256':SOURCE,'transports_sha256':TRANSPORTS,'independent_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':ACT,'fresh_first_multisets_enumerated':5005,'complete_first_count_cases':5,
      'full_opposite_domain_membership_checks':membership,'literal_rectangle_generator_checks':coefficient_checks,
      'canonical_leaf_counts':dict(stats),'actual_central_space_SET':196,'inherited_pencil10_spaces':112,
      'new_actual_full8_transport_maps':84,'transport_tensor_cells':43008,'all256_inverse_inputs_per_map':True,
      'actual_mode_permutations':6,'three_mode_local_instances':588,'lower9_theorem_or_verifier_used':False,
      'SEM12_FLAG_global_r18_premise_used':False,'solver_result_used_as_premise':False,
      'no_Gaussian_preimage_or_Boolean_square_reduction_needed':True,'full_factors_zeros_repeats_retained':True,
      'primary_artifacts_and_receipt_unchanged':True,'formal_pending':True,'extension_field_claim':False,
      'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
