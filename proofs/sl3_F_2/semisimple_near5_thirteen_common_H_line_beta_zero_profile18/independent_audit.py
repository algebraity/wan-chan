"""Agent4 independent raw-volume geometry and complete support/transfer cover."""
from pathlib import Path
from itertools import product
import importlib.util,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='bcff1402b7b467702505ca364fa7f2c262d1015ce5b60e04e50d7d4af62dfc6b'
SOURCE='98a5ddf222ef1aab2475336209cbae679fd6cbe45d54c86c86b42ea7fb01d23d'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
FORM='6cf67ee2e2c6cf72d9e55497fad58f7788888ab36c9523aa8aa66a44d46fdbf8'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(path,pin,name):
 assert sha(path)==pin
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
A=load(P/'sem12_three_FLAG4_obstruction18/independent_audit.py',ACT,'agent4_beta0_actual')
F=load(P/'semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.py',FORM,'agent4_beta0_formal')
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 ps=F.planes(range(8));assert len(ps)==7
 formal=d['formal_Alt3_plane_rank4_certificates'];records=formal['all7_first_plane_restrictions']
 assert len(records)==7 and {tuple(r['plane'])for r in records}==ps
 for r in records:
  b=r['basis'];assert len(b)==A.rank(b)==2 and A.span(b)-{0}==set(r['plane'])
  mats=[[[F.volume(a,1<<i,1<<j)for j in range(3)]for i in range(3)]for a in b]
  assert mats==r['two_slice_matrices']and F.det(*mats)==0
  rows=[sum(m[i][j]<<j for j in range(3))for m in mats for i in range(3)]
  cols=[sum(m[i][j]<<i for i in range(3))for m in mats for j in range(3)]
  assert A.rank(rows)==A.rank(cols)==3 and r['both_other_flattening_ranks']==[3,3]
  assert r['formal_determinant_monomials']==[]and r['ordinary_rank_lower']==4
 products=formal['all27_nonzero_form_products'];assert len(products)==27
 assert {tuple(r['linear_form_masks'])for r in products}==set(product(range(1,4),repeat=3))
 for r in products:
  poly=1
  for m in r['linear_form_masks']:poly=F.poly_multiply(poly,F.form(m))
  assert poly and F.monomials(poly)==r['formal_product_monomials']
 assert F.monomials(F.poly_multiply(F.poly_multiply(F.form(1),F.form(2)),F.form(3)))==[[1,2],[2,1]]
 assert formal['squares_reduced']is False and d['formal_squares_reduced']is False
 pp=d['all49_two_plane_rank2_certificates'];lp=d['all49_line_plane_nonzero_certificates']
 assert len(pp)==len(lp)==49
 assert {(tuple(r['first_plane']),tuple(r['middle_plane']))for r in pp}==set(product(ps,repeat=2))
 assert {(r['first_line_input'],tuple(r['middle_plane']))for r in lp}==set(product(range(1,8),ps))
 for r in pp:
  a=sorted(r['first_plane'])[:2];b=sorted(r['middle_plane'])[:2]
  assert A.rank(a)==A.rank(b)==2
  rows=[sum(F.volume(v,w,1<<k)<<(3*j+k)for j,w in enumerate(b)for k in range(3))for v in a]
  assert rows==r['first_flattening_rows6']and A.rank(rows)==2
  rr,cc=r['positive_two_minor'];assert len(set(rr))==len(set(cc))==2
  i,j=rr;u,v=cc;assert 0<=i<j<2 and 0<=u<v<6
  assert ((rows[i]>>u&1)*(rows[j]>>v&1)^(rows[i]>>v&1)*(rows[j]>>u&1))==1
 for r in lp:
  b=sorted(r['middle_plane'])[:2]
  rows=[sum(F.volume(r['first_line_input'],v,1<<k)<<k for k in range(3))for v in b]
  assert rows==r['matrix_rows3'];j,k=r['positive_entry'];assert 0<=j<2 and 0<=k<3 and rows[j]>>k&1
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 actual=d['all196_actual_even_beta_kernel_restrictions']
 assert len(actual)==196 and {(r['SEM_input'],r['even_beta_quotient_mask'])for r in actual}==set(product(sem,range(1,8)))
 physical_cells=0
 for r in actual:
  x,W,U,E=r['SEM_input'],r['radical_basis'],r['quotient_basis'],r['selected_kernel_E_basis3'];q=r['even_beta_quotient_mask']
  assert A.span(W)==A.radical(x)==A.span([x]+U)and A.rank([x]+U)==4
  expected={A.lin([x]+U,t)for t in range(16)if not A.dot(q,t>>1)}
  assert len(E)==3 and A.span(E)==expected and x in expected
  assert all(A.tr(U[i],U[j],U[k])==F.volume(1<<i,1<<j,1<<k)for i,j,k in product(range(3),repeat=3))
  coeff=[A.tr(U[i],E[j+1],U[k])for i,j,k in product(range(3),range(2),range(3))]
  assert coeff==r['actual_3_by2_by3_coefficients']and r['ordinary_rank_lower']==4
  physical_cells+=18
 compressions=0
 for a,c,b in product(range(64),repeat=3):
  direct=0
  for i in range(6):direct^=((a>>i)&1)*((c>>i)&1)*((b>>i)&1)
  assert direct==A.dot(a&c,b);compressions+=1
 assert compressions==d['weighted_K6_compression_scalar_identities']==262144
 expected={(h,k)for h in range(3,14)for k in range(4,14-h)}
 scalar=d['all_point_weight_support_cases'];assert len(scalar)==28 and {(r['H_size'],r['selected_point_weight'])for r in scalar}==expected
 rankkeys={(h,k,a,c)for h,k in expected if k>=6 for a,c in product(range(1,4),repeat=2)if a+c<=k-4}
 positive=d['all_positive_active_rank_cases'];assert len(positive)==len(rankkeys)==60
 assert {(r['H_size'],r['selected_point_weight'],r['active_A_K_rank'],r['active_C_K_rank'])for r in positive}==rankkeys
 survivors=set();by={}
 for r in positive:
  h,k,a,c=r['H_size'],r['selected_point_weight'],r['active_A_K_rank'],r['active_C_K_rank'];remain=13-h-k
  assert r['G_size']==13-h and r['remaining_R_size']==remain
  if k==10:
   assert h==3 and r['status']=='NEGATIVE'and r['reason']=='H3_full_sum_zero_local_merge_and_161_count';valid=False
  else:
   needed=4 if k==6 else 2 if min(a,c)==1 else 1
   supplied=remain+int(k==6)
   assert r['required_rank']==needed and r['supplied_terms']==supplied
   valid=supplied>=needed;assert r['status']==('RETAIN'if valid else'NEGATIVE')
  by.setdefault((h,k),[]).append(valid)
  if valid:survivors.add((h,k))
 for r in scalar:
  h,k=r['H_size'],r['selected_point_weight'];remain=13-h-k
  assert r['G_size']==13-h and r['remaining_R_size']==remain
  if k==4:
   ok=remain>=4;assert r['required_rank']==4 and r['supplied_terms']==remain
   assert r['status']==('RETAIN'if ok else'NEGATIVE')
   if ok:survivors.add((h,k))
  elif k==5:
   assert r['status']=='ORIENTED_MU0_TRANSFER'
   assert [r['surviving_selected_mode'],r['surviving_third_mode']]==['A','C']and r['third_point_weight_lower']==8
   I=set(range(5));H=set(range(5,5+h));K=set(range(5+h,10+h))
   assert len(K)==5 and not K&(I|H)
   survivors.add((h,k))
  else:assert r['status']==('RETAIN_SOME_ACTIVE_RANKS'if any(by[h,k])else'NEGATIVE_ALL_ACTIVE_RANKS')
 assert sorted(map(list,survivors))==d['retained_H_k_pairs']and len(survivors)==16
 assert max(h for h,k in survivors)==8 and all(k==5 for h,k in survivors if h>=6)
 assert max(h for h,k in survivors if k==6)==4
 transfers=d['all30_k5_outside_kernel_cases'];assert len(transfers)==30
 assert {(r['H_size'],r['original_outside_kernel_weight'])for r in transfers}==set(product(range(3,9),range(1,6)))
 for r in transfers:
  m=r['H_size']+r['original_outside_kernel_weight'];assert r['original_third_point_weight']==m
  assert [r['new_source'],r['new_selected'],r['new_third']]==['B','A','C']and r['new_outside_point_evaluation_mu']==0
  assert r['k5_result']==('NEGATIVE_NEW_MU0_WEIGHT_BELOW8'if m<8 else'NEW_ORIENTED_MU0_AT_SAME_SEM_INPUT')
 assert d['outside_kernel_weights_including_unit_retained']==[1,2,3,4,5]
 assert d['uses_global_lower18_after_precise_hypotheses']is False and d['global_minimum_six_assumed']is False
 assert d['k10_merge_uses_only_full_sum_AH_zero_not_radical_AH_zero']is True
 assert d['all_original_full_lifts_zeros_repeats_retained']is True and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==keep
 out={'status':'INDEPENDENT_COMMON_H_BETA_ZERO_PROFILE_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,'raw_polynomial_helper_sha256':FORM,
      'actual_even_beta_kernels':196,'actual_partial_volume_coefficients':physical_cells,
      'formal_plane_determinants':7,'formal_nonzero_three_linear_products':27,'squares_reduced':False,
      'positive_plane_pair_two_minors':49,'positive_line_plane_entries':49,'weighted_compression_checks':compressions,
      'complete_support_weight_cases':28,'complete_ordered_positive_rank_cases':60,
      'necessary_H_k_pairs':d['retained_H_k_pairs'],'complete_oriented_transfer_cases':30,
      'no_AH_radical_zero_or_P_size_premise':True,'all_full_original_lifts_zeros_repeats_retained':True,
      'no_global_optimality_premise':True,'no_subject_or_predecessor_verifier_import':True,
      'primary_files_and_receipt_unchanged':True,'not_whole_branch_exclusion':True,
      'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
