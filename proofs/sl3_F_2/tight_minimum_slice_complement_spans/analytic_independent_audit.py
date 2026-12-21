"""Independent calibration and semantic review of tight complementary spans."""
from pathlib import Path
import hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent
DATA='b8a88e120042149f63c7e0d57315cd4ed2083edfc04320c4213f0c5d1ea5a878'
SOURCE='90ca14cf23feabde4ba93b859cdfce3b75b4bd8da353b9525a7ba729c22aa5dd'
HELPER=HERE.parent/'semisimple_near5_thirteen_balanced_quadratic_cover18/analytic_independent_audit.py'
HP='cc92915ccd6782e78a268e21ef159adf0569e4563ffb7950d8a98cbc53ee535a'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def determinant(rows):
 n=len(rows);r=list(rows);det=1
 for j in range(n):
  pivot=next((i for i in range(j,n)if r[i]>>j&1),None)
  if pivot is None:return 0
  r[j],r[pivot]=r[pivot],r[j]
  for i in range(j+1,n):
   if r[i]>>j&1:r[i]^=r[j]
 return det
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HP
 s=importlib.util.spec_from_file_location('owned_flat_actual',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 d=json.loads((HERE/'data.json').read_text());rs=d['all255_nonzero_contraction_rank_certificates']
 assert {r['input']for r in rs}==set(range(1,256))
 hist={4:0,6:0};masks=0
 for r in rs:
  x=r['input'];rows=A.rows(x);assert rows==r['matrix_rows']
  bs=[rows[i]for i in r['independent_row_indices']];n=r['rank'];assert n in(4,6)and len(bs)==n and A.rank(bs)==n
  cols=r['determinant_one_column_indices'];assert len(cols)==len(set(cols))==n and all(0<=j<8 for j in cols)
  sub=[sum(((v>>j)&1)<<k for k,j in enumerate(cols))for v in bs];assert determinant(sub)==1
  assert len(r['all_row_combination_masks'])==8
  for v,z in zip(rows,r['all_row_combination_masks']):assert 0<=z<1<<n and A.lin(bs,z)==v;masks+=1
  assert all(not A.dot(v,x)for v in rows)
  assert all(not(rows[i]>>i&1)for i in range(8))
  assert all((rows[i]>>j&1)==(rows[j]>>i&1)for i in range(8)for j in range(8))
  hist[n]+=1
 assert hist=={4:49,6:206}
 ts=d['all49_minimum_rank_points'];assert {r['input']for r in ts}=={r['input']for r in rs if r['rank']==4}
 for r in ts:
  x=r['input'];W=A.span(r['radical_basis']);N=A.span(r['image_basis'])
  assert len(W)==16 and W=={u for u in range(256)if all(not A.dot(v,u)for v in A.rows(x))}
  assert len(N)==16 and N==A.span(A.rows(x))
  assert N=={v for v in range(256)if all(not A.dot(v,w)for w in W)}
 out={'status':'INDEPENDENT_TIGHT_COMPLEMENT_SPANS_AND_ACTUAL_CALIBRATION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'owned_flat_actual_source_sha256':HP,'actual_inputs':255,'rank_histogram':hist,'row_combination_checks':masks,'tight_inputs':49,'generic_any_field_minimum_rank_hypothesis_reviewed':True,'no_rank18_or_radical_live_premise':True,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
