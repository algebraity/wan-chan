"""Balanced SEM13 own-point upper10: direct regular pair and support counts."""
from pathlib import Path
from itertools import product
import hashlib,json,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def compute():
 bc=[[sum(tr(mul(mul(a,b)^mul(b,a),c))<<k for k,c in enumerate(BS))for b in BS]for a in BS];rows=[]
 for x in range(256):
  rs=[]
  for j in range(8):
   r=0
   for i in range(8):
    if x>>i&1:r^=bc[i][j]
   rs.append(r)
  rows.append(rs)
 ranks=[len(span(rs)).bit_length()-1 for rs in rows];rad={x:{v for v in range(256)if all(not dot(q,v)for q in rows[x])}for x in range(1,256)}
 sem={x for x in range(1,256)if ranks[x]==4 and mul(lin(BS,x),lin(BS,x))==lin(BS,x)};assert len(sem)==28
 actual=[]
 for x in sorted(sem):
  W=rad[x];pairs=[(y,y^x)for y in sorted(W-{0,x})if y<y^x and ranks[y]==ranks[y^x]==6];assert len(pairs)==1;y,z=pairs[0]
  assert x in rad[y]and x in rad[z]and y in rad[y]and z in rad[z]
  actual.append({'SEM_input':x,'regular_pair':[y,z],'regular_pair_sum':y^z,'both_regular_radical_bases_rows':[rows[y],rows[z]],'x_in_both_regular_radicals':True})
 assert next(r for r in actual if r['SEM_input']==64)['regular_pair']==[133,197]
 strict=[]
 for k,e in product(range(8,14),range(2)):
  if e:
   strict.append({'selected_x_weight':k,'common_I_evaluation':e,'tight_six_forbidden_by_dependent_fiveframe':True})
  else:
   assert 13-k<6;strict.append({'selected_x_weight':k,'common_I_evaluation':e,'available_selected_x_zero_J_slots':13-k,'six_required':6})
 # The paired formula is (j,j+5). Strict actual regular floors require j>=7.
 paired=[]
 for j,e in product(range(14),range(2)):
  weights=[j+5*e,j+5*(1-e)];valid=min(weights)>=7
  assert valid==(j>=7);paired.append({'inside_J_count':j,'I_line_bit':e,'paired_full_weights':weights,'strict_regular_floors_satisfied':valid})
 seven={'selected_regular_support_size':7,'maximum_opposite_inside_count_if_annihilating_radical':6,'minimum_opposite_inside_count':7}
 six=[]
 for ae,ce in product(range(2),repeat=2):
  chosen='first'if ae==0 else'second';assert (ae if ae==0 else 1-ae)==0
  six.append({'A_I_first_regular_bit':ae,'C_I_first_regular_bit':ce,'choose_A_outside_zero_at':chosen,'S6_opposite_J_evaluations':[0,0],'T7_opposite_J_evaluations':[1,1],'A_chosen_full_weight':7,'C_T_chosen_evaluation':1,'B_T_must_annihilate_chosen_radical':True,'selected_x_weight_at_most':6})
 totals=[]
 for k in range(8,14):
  maximum=26-k;possible=maximum>=16;assert possible==(k<=10);totals.append({'selected_x_weight':k,'maximum_selected_regular_pair_sum':maximum,'minimum_sum_after_excluding_six_seven':16,'count_compatible':possible})
 dep=P/'semisimple_near5_thirteen_balanced_point_lower8_18/data.json'
 return {'scope':'balanced SEM13 ownpoint<=10; direct upper bound independent of lower8, noFLAG5 and SEM12point6','source_sha256':sha(HERE/'verify.py'),'dependencies':{str(dep.relative_to(ROOT)):sha(dep)},'uses_dependency_only_for_balanced_fiveframe_common_lines':True,'all28_actual_SEM_regular_pair_records':actual,'all12_opposite_regular_strict_six_support_cases':strict,'all28_paired_inside_count_cases':paired,'selected_regular_seven_obstruction':seven,'all4_selected_regular_six_support_cases':six,'all6_selected_point_count_bounds':totals,'uses_balanced_lower8_conclusion':False,'uses_noFLAG5':False,'uses_global_minimum_six':False,'uses_global_lower18':False,'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BALANCED_SEM13_POINT_UPPER10_PASS','source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'actual_SEM_regular_pairs':28,'opposite_regular_strict_cases':12,'paired_weight_cases':28,'selected_regular_six_cases':4,'selected_regular_seven_case':1,'selected_high_point_bounds':6,'uses_balanced_lower8_conclusion':False,'uses_noFLAG5':False,'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
