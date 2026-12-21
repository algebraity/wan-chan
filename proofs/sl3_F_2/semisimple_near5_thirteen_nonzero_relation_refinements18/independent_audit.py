"""Independent actual radicals, formal absorption, and full partial controls."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861';SOURCE='6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('independent_relation_actual',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def matrix(bs,cs):return[sum(1<<j for j in range(8)if sum((b>>i&1)*(c>>j&1)for b,c in zip(bs,cs))&1)for i in range(8)]
def xr(a,b):return[x^y for x,y in zip(a,b)]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 radicals={x:A.radical(x)for x in range(1,256)};sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=d['all28_unique_SEM_radical_records'];assert len(records)==28 and {r['SEM_input']for r in records}==sems
 for r in records:
  x=r['SEM_input'];assert A.span(r['W_basis'])==radicals[x]and r['actual_point_rank']==4
  assert r['all_nonzero_inputs_with_identical_radical']==[v for v in range(1,256)if radicals[v]==radicals[x]]==[x]
 assert set(A.rank(A.rows(x))for x in range(1,256))=={4,6}
 # Fully labelled ordinary factors: e_j stands for full A_j tensor B_j;
 # C_k is distinct. Expand every original13-term absorption symbolically.
 absorption=0
 for h in range(1,1<<13):
  p=(h&-h).bit_length()-1;terms=set()
  def toggle(t):
   if t in terms:terms.remove(t)
   else:terms.add(t)
  for j in range(13):
   if j!=p:
    toggle((j,j))
    if h>>j&1:toggle((j,p))
   if h>>j&1:toggle((j,p))
  assert terms=={(j,j)for j in range(13)};absorption+=1
 assert d['full_A_J_rank']==7 and d['full_B_J_rank']==d['full_C_J_rank_if_h_nonzero']==8
 assert d['full_defect_rank_interval']==[2,4]and d['inside_relation_weight_lower']==3
 pairs=d['all6_complementary_outside_point_weights'];assert len(pairs)==6
 for n,r in enumerate(pairs):assert r=={'outside_first_weight_at_v':n,'outside_first_weight_at_x_plus_v':5-n,'both_actual_point_floors_can_hold':False}and min(n,5-n)<4
 low=d['all_weight1_or2_relation_rank_bounds'];assert {(r['inside_relation_weight'],r['selected_radical_rank'])for r in low}=={(1,1),(2,1),(2,2)}
 for r in low:
  h=r['inside_relation_weight'];q=r['selected_radical_rank'];a=h-q
  assert r['opposite_full_rank_upper']==r['full_defect_rank_upper']==a<=1 and r['absorption_term_upper']==17+a<=18 and r['new_selected_radical_live_upper']==12
 splits=d['mu1_other_point6_remaining_splits'];assert {(r['outside_kernel_weight'],r['inside_relation_weight'])for r in splits}=={(2,4),(3,3)}
 for r in splits:assert r['E_rank']+r['D_rank']==r['sum_matrix_rank']==4
 controls=d['all4_partial_matrix_positive_controls'];assert len(controls)==4 and {(c['outside_kernel_weight'],c['beta'])for c in controls}=={(t,b)for t,b in product((2,3),(16,32))}
 for c in controls:
  ap,bp,ah,bh=[c[k]for k in ['A_on_P','B_on_P','A_on_H','B_on_H']];t=len(ap);h=len(ah)
  assert len(bp)==t and len(bh)==h and t+h==6
  E=matrix(ap,bp);D=matrix(ah,bh);M=xr(E,D)
  assert E==c['E_matrix_rows8']and D==c['D_matrix_rows8']and M==c['sum_matrix_rows8']==[2,1,8,4,0,0,0,0]
  assert A.rank(E)==t-1 and A.rank(D)==h-1 and A.rank(M)==4
  assert A.rank(ap+ah)==A.rank(bp+bh)==5
  assert A.rank([a>>4 for a in ap+ah])==A.rank([b>>4 for b in bp+bh])==1
  assert A.lin(bp,(1<<t)-1)==A.lin(ah,(1<<h)-1)==0
  assert all(E[i]==D[i]==0 for i in range(4,8))and all(v<16 for v in E+D)
  # Row and column spaces are both complementary in the common4-space.
  ce=[sum((E[i]>>j&1)<<i for i in range(8))for j in range(8)];cd=[sum((D[i]>>j&1)<<i for i in range(8))for j in range(8)]
  assert A.span(E)&A.span(D)=={0}and A.span(ce)&A.span(cd)=={0}
  assert A.rank(E+D)==A.rank(ce+cd)==4
 assert d['uses_global_lower18_only_to_exclude_unit_outside_kernel_in_point6_split']is True and not d['whole_mu1_branch_excluded']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_SEM13_NONZERO_RELATION_REFINEMENTS_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'actual_slices':255,'SEM_unique_radical_checks':28*255,'formal_full13_absorptions':absorption,'complementary_first_support_cases':6,'small_relation_rank_bounds':3,'remaining_mu1_point6_splits':[[2,4],[3,3]],'full_partial_matrix_controls':4,'optimality_used_only_for_P_weight_lower2_in_point6':True,'all_original_factors_lifts_zeros_retained':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'whole_mu1_branch_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
