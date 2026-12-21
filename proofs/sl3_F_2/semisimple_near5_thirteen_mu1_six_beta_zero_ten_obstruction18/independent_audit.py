"""Independent actual pencil graph, bounded count cover and literal witnesses."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96';SOURCE='8643bf996e7c890da2cee555fb6b89dc2043dacc7da0f917188c9b0d5c37c2be'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
AP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(AP)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
sp=importlib.util.spec_from_file_location('independent_beta0ten_actual',AP);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
W=[1,4,64,128];ODD=[4,5,6,7,12,13,14,15];EVEN=[1,2,3,8,9,10,11]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 assert d['canonical_SEM_input']==64 and d['canonical_radical_basis']==W and A.span(W)==A.radical(64)
 assert ODD==d['odd_covector_order']==[q for q in range(1,16)if A.dot(q,4)]and EVEN==d['even_beta_choices']==[q for q in range(1,16)if not A.dot(q,4)]
 points=d['all15_actual_point_rank_records'];assert len(points)==15
 for v,r in enumerate(points,1):
  y=A.lin(W,v);assert r=={'W_input':v,'physical_input':y,'actual_matrix_rows8':A.rows(y),'actual_rank':A.rank(A.rows(y))}
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 expect={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)};records=d['all35_actual_pencil_rank_records'];assert len(records)==35;seen=set();high={}
 for r in records:
  cp=tuple(sorted(r['W_coordinate_points']));ps=tuple(r['physical_points']);assert cp in expect and cp not in seen;seen.add(cp)
  assert ps==tuple(sorted(A.lin(W,v)for v in cp))and r['ordinary_rank_lower']==pm[ps]['rank']and r['pencil_witness']==pm[ps]['witness']
  if pm[ps]['rank']==10:
   zeros=[q for q in range(1,16)if all(not A.dot(q,v)for v in cp)];odd=tuple(q for q in zeros if q in ODD);even=[q for q in zeros if q in EVEN]
   assert len(odd)==2 and len(even)==1;high[ps]=(odd,even[0])
 assert seen==expect and len(high)==7
 edges={a for a,b in high.values()};outer={tuple(sorted((7,q)))for q in[4,13,14]}|{tuple(sorted((15,q)))for q in[5,6,12]}
 assert edges==outer|{(7,15)}and set().union(*map(set,edges))==set(ODD)
 graph=d['all7_rank10_odd_edge_certificates'];assert len(graph)==7 and{tuple(r['physical_rank10_pencil'])for r in graph}==set(high)
 for r in graph:
  ps=tuple(r['physical_rank10_pencil']);assert tuple(r['odd_covector_edge'])==high[ps][0]and r['even_annihilator']==high[ps][1]and r['pencil_witness']==pm[ps]['witness']
 assert d['two_star_centers']==[7,15]and d['two_star_leaf_sets']==[[4,13,14],[5,6,12]]
 patterns={ns for ns in product(range(3),repeat=8)if sum(ns)==10 and all(ns[ODD.index(a)]+ns[ODD.index(b)]<=2 for a,b in outer)}
 stored=d['complete23_odd_multiplicity_patterns'];assert len(stored)==23 and{tuple(v)for v in stored}==patterns
 assert sum(ns[3]+ns[7]==0 for ns in patterns)==21 and sum(ns[3]+ns[7]==1 for ns in patterns)==2
 cases=d['all161_local_count_contradictions'];assert len(cases)==161;seen=set();counts=Counter()
 for r in cases:
  beta=r['even_covector_beta'];ns=tuple(r['odd_multiplicities']);assert beta in EVEN and ns in patterns and(beta,ns)not in seen;seen.add((beta,ns))
  first=[beta,beta]+[q for q,n in zip(ODD,ns)for _ in range(n)];assert len(first)==12 and sum(A.dot(q,4)for q in first)==10
  weights=[sum(A.dot(q,v)for q in first)for v in range(1,16)];assert weights==r['all15_point_weights'];kind=r['kind'];counts[kind]+=1
  if kind=='POINT_RANK_NEGATIVE':
   v=r['W_input'];assert weights[v-1]==r['supplied_terms']<r['required_actual_rank']==A.rank(A.rows(A.lin(W,v)))
  else:
   assert kind=='PENCIL_RANK_NEGATIVE';ps=tuple(r['physical_points']);assert ps in pm and r['required_ordinary_rank']==pm[ps]['rank']and r['pencil_witness']==pm[ps]['witness']
   co={A.lin(W,v):v for v in range(16)};live=sum(any(A.dot(q,co[y])for y in ps)for q in first);assert live==r['supplied_terms']<r['required_ordinary_rank']
 assert seen==set(product(EVEN,patterns))and counts==d['counts']=={'POINT_RANK_NEGATIVE':123,'PENCIL_RANK_NEGATIVE':38}
 scalar=d['all9_bounded_center_count_cases'];assert len(scalar)==9 and{(r['center_count_7'],r['center_count_15'])for r in scalar}==set(product(range(3),repeat=2))
 for r in scalar:
  a,b=r['center_count_7'],r['center_count_15'];maximum=12-2*(a+b)
  assert maximum==r['odd_total_upper_from_six_outer_edges']and r['compatible_with_odd_total10']==(maximum>=10)
  if maximum>=10:assert a+b<=1
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 tr=d['all28_actual_SEM_transports'];assert len(tr)==28 and{r['SEM_input']for r in tr}==sem
 for r in tr:
  im,inv=r['full_input_forward_images8'],r['full_input_inverse_images8'];assert len(im)==len(inv)==A.rank(im)==A.rank(inv)==8
  assert A.lin(im,64)==r['SEM_input']and all(A.lin(inv,A.lin(im,v))==v for v in range(256))
  assert r['radical_basis']==[A.lin(im,w)for w in W]and A.span(r['radical_basis'])==A.radical(r['SEM_input'])
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert d['full_H_group_compression_is_local_only']and d['local_rank_at_most_two_H_sum_may_be_padded_with_zero_product']
 assert not any(d[k]for k in['uses_analytic_FLAG_no5','uses_analytic_SEM12_closure_after_own10_assumption','uses_global_optimality'])
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_BETA_ZERO_SELECTED10_LOCAL_COUNT_OBSTRUCTION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'actual_full_point_matrices':15,'actual_full_point_coefficients':960,'complete_actual_pencils':35,'rank10_graph_edges':7,'bounded_eight_count_candidates':6561,'complete_odd_patterns':23,'complete_beta_pattern_cases':161,'case_counts':dict(counts),'actual_SEM_maps':28,'actual_transport_tensor_cells':14336,'local_rank2_matrix_merge_allows_padding_and_arbitrary_full_factors':True,'no_global_expression_rewrite_assumed':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'whole_SEM13_or_global_rank_claim':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
