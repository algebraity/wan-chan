"""Independent matrix arithmetic for the short pencil proof and actual actions."""
from pathlib import Path
from itertools import product,combinations_with_replacement
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
GEN='7eac5f726557e40ddf4764140103a6c2013f6d17a05bcb9c946b28fef4aa8e8c'
DATA='b5e89938cc7a1e64e499ab09d2f4c3f0531fb733abcf44cc12a3ad88b46c730f'
ACT='f764e51c35b61111643a1188e736a2eb572abd29e6c131acac1f2c1cf187a10e'
AD='1682e0841cd7f39743e8b83036c9b06527f90021c30c4b584fd1dc7824562491'
HELPER=HERE.parent/'semisimple_near5_thirteen_balanced_quadratic_cover18/analytic_independent_audit.py'
HP='cc92915ccd6782e78a268e21ef159adf0569e4563ffb7950d8a98cbc53ee535a'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def span(bs):
 s={0}
 for b in bs:s|={b^z for z in tuple(s)}
 return s
def rank(bs):return len(span(bs)).bit_length()-1
def apply(rs,v):return sum(dot(r,v)<<i for i,r in enumerate(rs))
def lin(bs,v):
 out=0
 for i,b in enumerate(bs):
  if v>>i&1:out^=b
 return out
def mul(a,b):return[sum(sum(((a[i]>>k)&1)*((b[k]>>j)&1)for k in range(4))%2<<j for j in range(4))for i in range(4)]
def xor(a,b):return[x^y for x,y in zip(a,b)]
def outer(u,p):return[p if u>>i&1 else 0 for i in range(4)]
def main():
 st=time.monotonic();assert sha(HERE/'verify.py')==GEN and sha(HERE/'data.json')==DATA
 assert sha(HERE/'actual_sem_action.py')==ACT and sha(HERE/'actual_data.json')==AD and sha(HELPER)==HP
 d=json.loads((HERE/'data.json').read_text());ad=json.loads((HERE/'actual_data.json').read_text())
 for p,h in ad['immutable_dependencies'].items():assert sha(ROOT/p)==h
 ns={tuple(rs)for rs in product(range(16),repeat=4)if rank(rs)==2 and mul(rs,rs)==[0]*4}
 assert len(ns)==210 and{tuple(r['nilpotent_rows4'])for r in d['all210_rank2_square_zero_binary_matrices']}==ns
 N0=[2,0,8,0];I=[1,2,4,8]
 for r in d['all210_rank2_square_zero_binary_matrices']:
  N=r['nilpotent_rows4'];G=r['conjugating_basis_columns4'];assert rank(G)==4
  for v in range(16):assert apply(N,lin(G,v))==lin(G,apply(N0,v))
  assert rank(xor(I,N))==4
 fs=list(combinations_with_replacement(range(1,4),5));assert[list(f)for f in fs]==d['all21_length5_first_multisets']
 ok=[f for f in fs if all(sum(dot(q,v)for q in f)>=r for v,r in[(1,4),(2,2),(3,4)])]
 assert ok==[(1,1,1,2,3)]
 count=0
 for u,p,v,q in product(range(1,16),repeat=4):
  if not dot(p,u)or rank([u,v])!=2 or rank([p,q])!=2:continue
  N=xor(outer(u,p),outer(v,q));assert rank(N)==2 and mul(N,N)!=[0]*4
  count+=1
 assert count==d['independent_rank_one_coefficient_primitive_cases']==23520
 terms=d['canonical_six_term_control']
 for v,M in[(1,I),(2,N0),(3,xor(I,N0))]:
  out=[0]*4
  for t in terms:
   if dot(t['first'],v):out=xor(out,outer(t['left'],t['right']))
  assert out==M
 spec=importlib.util.spec_from_file_location('owned_flat_matrix_actual',HELPER);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 mats={v:A.rows(v)for v in range(256)}
 def tau(a,b,c):return A.dot(A.lin(mats[a],b),c)
 parent=json.loads((ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json').read_text())
 expected={(r['SEM_input'],e['line_alpha_on_W'])for r in parent['all28_actual_SEM_records']for e in r['all7_hyperplane_action_obstructions']}
 actual=ad['all196_literal_actual_pencils'];assert len(actual)==196 and{(r['SEM_input'],r['alpha_on_W'])for r in actual}==expected
 cells=0
 for r in actual:
  x=r['SEM_input'];f=r['chosen_FLAG_input'];E=r['E_basis3'];O=r['O_basis4']
  assert rank(E)==3 and{x,f}<=span(E)and rank([x,f])==2
  assert A.mm(A.mat(f),A.mat(f))==[[0]*3 for _ in range(3)]and A.rank(mats[f])==4
  M0=[sum(tau(x,b,c)<<j for j,c in enumerate(O))for b in O]
  M1=[sum(tau(f,b,c)<<j for j,c in enumerate(O))for b in O];cells+=32
  assert M0==r['Mx_OO_rows4']and M1==r['MFLAG_OO_rows4']and rank(M0)==4
  inv=r['Mx_inverse_rows4'];assert mul(M0,inv)==mul(inv,M0)==I
  N=mul(inv,M1);assert N==r['relative_nilpotent_rows4']and tuple(N)in ns
 out={'status':'INDEPENDENT_SHORT_TWO_JORDAN_RANK6_AND_ACTUAL196_ACTIONS_PASS',
      'generic_data_sha256':sha(HERE/'data.json'),'generic_source_sha256':GEN,'actual_data_sha256':AD,'actual_source_sha256':ACT,
      'audit_source_sha256':sha(Path(__file__)),'complete_square_zero_rank2_matrices':210,
      'conjugating_vector_checks':3360,'rank_one_primitives':23520,'actual_action_cases':196,
      'actual_pencil_coefficients':cells,'generic_hand_lower_bound_reviewed':True,'binary_first_code_scope_explicit':True,
      'six_term_upper_control':True,'primary_receipts_unchanged':True,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
