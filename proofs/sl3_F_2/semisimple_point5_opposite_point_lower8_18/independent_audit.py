"""Independent actual SEM matrices, roles and exact point-five orientation review."""
from pathlib import Path
from itertools import product,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DP='2869df82a531974b7c5625bd776cd23972af4ea0145565675c23f9c47b163687'
VP='8b01530d84b14c0057b0bcfe80603564e7bd83128f0f9e6b8e102d714bc75081'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for w in vs:
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;break
 return len(piv)
def det(rows,cc):return sum(all((rows[i]>>cc[p[i]])&1 for i in range(4))for p in permutations(range(4)))&1
def main():
 st=time.monotonic();assert sha(H/'data.json')==DP and sha(H/'verify.py')==VP;d=read(H/'data.json')
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h,rel
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP;sp=importlib.util.spec_from_file_location('SEM5_opposite_peer_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 expected={x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)};assert len(expected)==28;seen=set()
 for r in d['all28_actual_SEM_point_matrix_calibrations']:
  x=r['actual_SEM_input_x'];assert x in expected and x not in seen;seen.add(x);rows=A.rows(x);assert rows==r['full_point_matrix_rows8']
  N=span(rows);W={v for v in range(256)if all(not dot(q,v)for q in rows)}
  assert rank(rows)==4 and span(r['actual_Nx_basis4'])==N and span(r['actual_radical_Wx_basis4'])==W and x in W
  assert det([rows[i]for i in r['positive4minor_rows']],r['positive4minor_columns'])
  assert all(not dot(n,w)for n,w in product(N,W))
 assert seen==expected
 ranks=d['all4_complete_five_column_active_span_rank_pairs'];assert {(r['full_active_B_span_rank'],r['full_active_C_span_rank'])for r in ranks}==set(product((4,5),repeat=2))
 for r in ranks:
  rb,rc=r['full_active_B_span_rank'],r['full_active_C_span_rank'];good=rb+rc<=9
  assert r['compatible_with_rank4_five_term_slice']==good
  wanted=([ 'B']if rb==4 else[])+(['C']if rc==4 else[])
  assert r['complete_zero_radical_orientations']==(wanted if good else[])
  if good:assert min(rb,rc)==4
 cases=d['all76_exact_selected_mode_mu_other_point_cases'];assert {(r['selected_radical_zero_family'],r['outside_point_mu'],r['other_point_weight'])for r in cases}==set(product(('B','C'),range(2),range(19)))
 for r in cases:
  assert r['source_family']=='A'and r['other_family']==('C'if r['selected_radical_zero_family']=='B'else'B')
  if r['other_point_weight']<8:assert r['complete_case_reason'].startswith('complete_')
 low=d['all16_both_opposite_point_below8_profiles_excluded'];assert {(r['B_point_weight'],r['C_point_weight'])for r in low}==set(product(range(4,8),repeat=2))
 cells=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k]
  for role in permutations(range(3)):assert A.tr(*(v[q]for q in role))==A.tr(*v);cells+=1
 assert cells==3072 and d['source_point5_implies_max_opposite_point_at_least8']
 out=dict(status='INDEPENDENT_ACTUAL_SEM_POINT5_OPPOSITE_POINT_LOWER8_PASS',subject_data_sha256=DP,subject_verifier_sha256=VP,
  audit_sha256=sha(H/'independent_audit.py'),actual_SEM_points=28,positive_actual_4minors=28,
  active_rank_pairs=4,exact_orientation_mu_point_cases=76,low_opposite_profiles=16,actual_symmetry_coefficients=cells,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
