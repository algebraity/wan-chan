"""Actual original-factor application of the binary alternating 2x3 pair form."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 'alternating_2x3x3_rankone_extensions_F2':('585abb21b6439ffe52a38c199eec14ca8c68bed9e0c51e6b30deacfb1218189f','df147894e5e78054cb0b611be7507fbfe3ca468cade9cdc4e099b150878123ae')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def lin(bs,z):
 v=0
 for i,b in enumerate(bs):
  if z>>i&1:v^=b
 return v
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('p3h5_pair_graph',gp);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('p3h5_pair_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,c):return sum(A.tr(a,1<<j,c)<<j for j in range(8))
 base=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');gener=read(P/'alternating_2x3x3_rankone_extensions_F2/data.json')
 assert base['full_original_BG_rank7_necessary']and base['original_projected_U_by_W_G_pair_span_exact4']
 domains=[];K=span([32,4,10])
 for ext in gener['complete_four_dimensional_extensions']:
  if ext['rankone_span_dimension']!=4:continue
  S=set(ext['full_space']);f=ext['quotient_functional'];assert {p for p in S if not dot(f,p)}==K
  ds=[]
  for a,c in product(range(4),range(8)):
   p=sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(2)for j in range(3))
   if p in S:ds.append(dict(original_A_U_coordinates=a,original_C_W_coordinates=c,original_pair_product=p,original_full_BG_relation_bit=dot(f,p)))
  assert len(ds)==18 and sum(not r['original_pair_product']for r in ds)==11
  assert len({r['original_pair_product']for r in ds if r['original_pair_product']})==7
  zeros=[g for g in [1,16,27]if all(not dot(g,p)for p in S)];nonzero=[g for g in [1,16,27]if g not in zeros];assert len(zeros)==2 and len(nonzero)==1 and all(dot(nonzero[0]^f,p)==0 for p in S)
  domains.append(dict(extension_extra_representative=ext['representative_extra_matrix'],full_pair_space=ext['full_space'],functional_defining_unique_original_full_BG_kernel=f,all18_original_projected_factor_pairs_including11_zero_products=ds,two_independent_identically_zero_original_self_evaluation_masks=zeros,remaining_self_evaluation_mask_defining_same_unique_full_BG_kernel=nonzero[0],original_first_w_bit_free=True,all_original_full_N_lifts_free=True))
 assert len(domains)==3 and [d['extension_extra_representative']for d in domains]==[2,3,18]
 actual=[];cells=0
 for tr in base['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];x=tr['SEM_center'];assert lin(fw,64)==x
  for cross in base['all7_actual_cross_ordinary_rank4_positive_classifications']:
   u,v=[lin(fw,z)for z in cross['effective_U_mod_x_basis']];wb=[lin(fw,z)for z in [1,4,64,128]]
   W=span(wb);w=next(z for z in sorted(W)if z not in span([x,u,v]));third=[u,v,w];first=[u,v]
   assert len(span([x]+third))==16 and len(span([x]+first))==8
   h=[im(v,w),im(w,u),im(u,v)];assert len(span(h))==8
   for a,c,b in product([x]+first,[x]+third,range(8)):
    expect=0
    if a!=x and c!=x:
     i=first.index(a);j=third.index(c)
     if(i,j)==(1,2):expect=h[0]>>b&1
     elif(i,j)==(0,2):expect=h[1]>>b&1
     elif(i,j)in((0,1),(1,0)):expect=h[2]>>b&1
    assert A.tr(a,1<<b,c)==expect;cells+=1
   actual.append(dict(SEM_center_x=x,original_H_beta_W_coordinates_at_canonical_center=cross['original_H_beta_W_coordinates'],physical_U_mod_x_basis=first,physical_W_mod_x_basis=third,full_actual_middle_embedding_columns=h,literal_effective_pair_image_basis=[32,4,10],self_evaluation_mask_physical_inputs={'1':u,'16':v,'27':u^v},all96_full_middle_coefficients_checked=True))
 assert len(actual)==196 and cells==18816
 return dict(scope='Complete original eight-slot projected opposite-pair form in precise point8 P3H5 active(2,2), conditional on matched full original BG7 necessity; no branch exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all196_actual_physical_coordinate_cases=actual,actual_full_middle_coefficient_checks=cells,all3_complete_original_projected_pair_domains=domains,
  exact_full_original_BG_kernel_word_is_functional_of_original_pair_products=True,original_kernel_nonzero_and_weight_at_least2_from_nonzero_full_B_factors=True,
  all8_original_slots_ordered_retained=True,zero_products_both_orientations_full_lifts_and_repetitions_retained=True,projected_pair_form_complete=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P3H5_TWO_TWO_ORIGINAL_G_PAIR_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_physical_coordinate_cases=196,literal_full_middle_coefficient_checks=18816,complete_pair_domains=3,seconds=time.monotonic()-st,branch_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
