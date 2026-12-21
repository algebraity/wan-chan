"""Full spans, no rank-one defects, and two calibrated mu-one point-six splits."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACTUAL=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
APIN='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
s=importlib.util.spec_from_file_location('owned_actual_nonzero_refinements',ACTUAL);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mat(bs,cs):return [A.lin(cs,sum(((b>>i)&1)<<j for j,b in enumerate(bs)))for i in range(8)]
def compute():
 assert sha(ACTUAL)==APIN
 dirs=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions'];sems=[r for r in dirs if r['type']=='semisimple_rank_four'];assert len(sems)==28
 matrices={v:A.rows(v)for v in range(1,256)};ranks={v:A.rank(rs)for v,rs in matrices.items()};assert set(ranks.values())=={4,6}
 radicals={v:tuple(z for z in range(256)if all(not A.dot(q,z)for q in rs))for v,rs in matrices.items()}
 records=[]
 for r in sems:
  x=r['x'];W=A.span(r['radical_basis']);assert tuple(sorted(W))==radicals[x]
  equal=[v for v in range(1,256)if radicals[v]==radicals[x]];assert equal==[x]
  records.append({'SEM_input':x,'W_basis':r['radical_basis'],
                  'all_nonzero_inputs_with_identical_radical':equal,
                  'actual_point_rank':ranks[x]})
 pairs=[]
 for w in range(6):
  assert not(w>=4 and 5-w>=4)
  pairs.append({'outside_first_weight_at_v':w,'outside_first_weight_at_x_plus_v':5-w,'both_actual_point_floors_can_hold':False})
 low=[]
 for h in (1,2):
  for q in range(1,h+1):
   amax=h-q;assert amax<=1
   low.append({'inside_relation_weight':h,'selected_radical_rank':q,'opposite_full_rank_upper':amax,'full_defect_rank_upper':amax,'absorption_term_upper':17+amax,'new_selected_radical_live_upper':12})
 point6=[]
 for t in range(2,6):
  h=6-t
  if h<3:continue
  assert(t,h)in((2,4),(3,3))
  point6.append({'outside_kernel_weight':t,'inside_relation_weight':h,'E_rank':t-1,'D_rank':h-1,'sum_matrix_rank':4,'both_blocks_in_AnnW_tensor_AnnW':True,'row_and_column_images_complementary':True})
 assert len(point6)==2
 # These are only positive rank-four MATRIX slice controls.  They do not
 # purport to extend to any actual full eighteen-term tensor algorithm.
 controls=[];M=[2,1,8,4,0,0,0,0]
 for t in (2,3):
  for beta in (16,32):
   if t==2:
    AP=[16,17];BP=[2,2];AH=[2,4,8,14];BH=[beta^1,beta^8,beta^4,beta]
   else:
    AP=[17,18,16];BP=[2,1,3];AH=[4,8,12];BH=[beta^8,beta^4,beta]
   E=mat(AP,BP);D=mat(AH,BH)
   assert [e^d for e,d in zip(E,D)]==M and A.rank(M)==4
   assert A.rank(E)==t-1 and A.rank(D)==5-t
   assert A.rank(AP+AH)==A.rank(BP+BH)==5
   assert A.rank([v>>4 for v in AP+AH])==A.rank([v>>4 for v in BP+BH])==1
   assert A.lin(BP,(1<<t)-1)==0 and A.lin(AH,(1<<len(AH))-1)==0
   assert all(v<16 for v in AH+BP)and all(v&16 for v in AP)
   assert all(E[i]==D[i]==0 for i in range(4,8))
   controls.append({'outside_kernel_weight':t,'inside_relation_weight':6-t,'beta':beta,
                    'A_on_P':AP,'B_on_P':BP,'A_on_H':AH,'B_on_H':BH,
                    'E_matrix_rows8':E,'D_matrix_rows8':D,'sum_matrix_rows8':M,
                    'full_active_ranks':[5,5],'active_radical_ranks':[1,1],
                    'scope':'partial ordinary rank-four six-term matrix control only, not a full tensor control'})
 deps={str(ACTUAL.relative_to(ROOT)):APIN}
 for n in ['semisimple_near5_thirteen_defect18','semisimple_near5_thirteen_fullspan18','semisimple_minimal12_exclusion18']:
  for fn in ('data.json','verify.py'):
   p=P/n/fn;deps[str(p.relative_to(ROOT))]=sha(p)
 p=P/'minimal_restriction_live18/data.json';deps[str(p.relative_to(ROOT))]=sha(p)
 return {'scope':'SEM13 nonzero restricted-pair relation forces full defect rank>=2, support>=3 and fullJspans7/8/8; mu1 opposite6 has two possible matrix rank splits, not excluded.',
         'field':'F2','source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,
         'all28_unique_SEM_radical_records':records,'all6_complementary_outside_point_weights':pairs,
         'all_weight1_or2_relation_rank_bounds':low,'mu1_other_point6_remaining_splits':point6,
         'all4_partial_matrix_positive_controls':controls,
         'full_A_J_rank':7,'full_B_J_rank':8,'full_C_J_rank_if_h_nonzero':8,
         'full_defect_rank_interval':[2,4],'inside_relation_weight_lower':3,
         'uses_analytic_SEM12_closure_for_defect_rank_lower':True,
         'uses_global_lower18_only_to_exclude_unit_outside_kernel_in_point6_split':True,
         'outside_full_factor_lifts_free':True,'whole_mu1_branch_excluded':False,
         'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,
         'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM13_NONZERO_RELATION_FULL_SPANS_DEFECT_LOWER2_AND_MU1_POINT6_SPLITS_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
      'actual_SEM_unique_radicals':28,'full_J_spans':[7,8,8],
      'full_defect_rank_lower':2,'inside_relation_weight_lower':3,
      'mu1_point6_remaining_splits':[[2,4],[3,3]],'partial_matrix_positive_controls':4,
      'whole_mu1_branch_excluded':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
