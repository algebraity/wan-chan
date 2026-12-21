"""Exact actual point-rank calibration for the generic tight-complement span lemma."""
from pathlib import Path
from itertools import combinations,permutations
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual3x3',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={w^v for w in tuple(ss)}
 return bs
def det1(rows,cols):
 out=0
 for p in permutations(cols):
  prod=1
  for r,c in zip(rows,p):prod&=r>>c&1
  out^=prod
 return out
def compute():
 assert sha(HELPER)==HP;records=[];tight=[]
 for x in range(1,256):
  rows=A.rows(x);bs=[];inds=[];ss={0}
  for i,v in enumerate(rows):
   if v not in ss:bs.append(v);inds.append(i);ss|={z^v for z in tuple(ss)}
  rank=len(bs);assert rank in(4,6)
  cols=next(list(cs)for cs in combinations(range(8),rank)if det1(bs,cs))
  pre={A.lin(bs,k):k for k in range(1<<rank)};assert len(pre)==1<<rank
  masks=[pre[r]for r in rows]
  assert all(A.lin(bs,k)==r for k,r in zip(masks,rows))
  assert all(not A.dot(r,x)for r in rows)
  assert all((rows[i]>>j&1)==(rows[j]>>i&1)for i in range(8)for j in range(8))
  assert all(not(rows[i]>>i&1)for i in range(8))
  rec={'input':x,'matrix_rows':rows,'rank':rank,'independent_row_indices':inds,
       'determinant_one_column_indices':cols,'all_row_combination_masks':masks}
  records.append(rec)
  if rank==4:
   W=basis(A.radical(x));assert len(W)==4
   assert A.span(bs)=={a for a in range(256)if all(not A.dot(a,w)for w in W)}
   tight.append({'input':x,'radical_basis':W,'image_basis':bs})
 assert len(records)==255 and len(tight)==49
 return {'scope':'ActualF2 minimum contraction rank4 calibrates generic tight-slice complementary spans; no tensor rank bound',
         'source_sha256':sha(HERE/'verify.py'),'actual_helper_sha256':HP,
         'all255_nonzero_contraction_rank_certificates':records,'all49_minimum_rank_points':tight,
         'minimum_nonzero_contraction_rank':4,'generic_field_hypothesis_is_explicit':True,
         'actual_extension_field_classification_claim':False,'solver_calls':0,'global_rank_claim':None}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ACTUAL_MINIMUM_SLICE_RANK_AND_TIGHT_COMPLEMENT_CALIBRATION_PASS','source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'nonzero_input_rank_certificates':255,'tight_rank4_points':49,'properly_explicit_generic_field_premises':True,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
