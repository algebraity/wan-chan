"""Balanced SEM13 own-eight: two point images cannot fit in five remainder slots."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import json,hashlib,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
BS=[2,4,8,32,64,128,17,272]
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def compute():
 parent=P/'semisimple_near5_thirteen_eight_distinct_points18/data.json';assert sha(parent)=='a8afb69f6062a6a3d9acbd2b7412b29feec8a36fca1f2f4c32cffa835cb2ca63';pd=json.loads(parent.read_text())
 contractions=[]
 bc=[[sum(tr(mul(mul(a,b)^mul(b,a),c))<<k for k,c in enumerate(BS))for b in BS]for a in BS]
 for x in range(256):
  rs=[]
  for j in range(8):
   q=0
   for i in range(8):
    if x>>i&1:q^=bc[i][j]
   rs.append(q)
  contractions.append(rs)
 ranks=[len(span(rs)).bit_length()-1 for rs in contractions];radicals={x:{v for v in range(256)if all(not dot(q,v)for q in contractions[x])}for x in range(1,256)}
 sem={x for x in range(1,256)if ranks[x]==4 and mul(lin(BS,x),lin(BS,x))==lin(BS,x)};assert len(sem)==28
 records=[];hist=Counter()
 for x in sorted(sem):
  W=radicals[x];ys=sorted(y for y in W-{0,x}if ranks[y]==4);assert len(ys)==9
  pr=next(r for r in pd['all28_actual_SEM_records']if r['SEM_input']==x);assert set(ys)=={r['kernel_point_y']for r in pr['all56_single_source_mode_choices']if r['point_rank']==4}
  pairs=[]
  for y,z in combinations(ys,2):
   rows=contractions[y]+contractions[z];selected=[];ss={0}
   for i,v in enumerate(rows):
    if v not in ss:selected.append(i);ss|={w^v for w in tuple(ss)}
    if len(selected)==6:break
   assert len(selected)==6 and len(span([rows[i]for i in selected]))==64
   dim=len(radicals[y]&radicals[z]).bit_length()-1;assert dim in(1,2);hist[dim]+=1
   pairs.append({'point_y':y,'point_z':z,'radical_intersection_dimension':dim,'six_independent_image_row_indices':selected,'six_actual_image_covectors':[rows[i]for i in selected]})
  assert len(pairs)==36
  records.append({'SEM_input':x,'nine_eligible_actual_rank4_points':ys,'all36_distinct_point_image_witnesses':pairs})
 assert len(records)==28 and hist=={1:420,2:588}
 deps={str(parent.relative_to(ROOT)):sha(parent),str((P/'semisimple_near5_thirteen_balanced_point_lower8_18/data.json').relative_to(ROOT)):sha(P/'semisimple_near5_thirteen_balanced_point_lower8_18/data.json')}
 return {'scope':'balanced SEM13 selected point8 impossible: distinct source point images require at least six full selected R covectors but R has five slots','source_sha256':sha(HERE/'verify.py'),'dependencies':deps,'all28_actual_SEM_records':records,'unordered_point_pair_count':1008,'radical_intersection_dimension_histogram':{str(k):v for k,v in sorted(hist.items())},'new_point_image_witnesses_positive_only':True,'uses_noFLAG5':False,'uses_global_minimum_six':False,'uses_global_lower18':False,'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BALANCED_SEM13_POINT8_IMAGE_SPAN_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'unordered_point_pairs':1008,'independent_full_covector_witnesses':6048,'radical_intersection_dimension_histogram':d['radical_intersection_dimension_histogram'],'uses_noFLAG5':False,'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
