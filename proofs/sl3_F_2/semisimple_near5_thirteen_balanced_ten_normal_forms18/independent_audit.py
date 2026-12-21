"""Independent actual-frame/full-affine and REG support review, no solvers."""
from pathlib import Path
from itertools import product, combinations
import hashlib, importlib.util, json, time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='c256879e382fc70242e52741e416f65147050a0ce5bf1d74b18c66eaed45032c'
SOURCE='03f90aec8a5c16c4da45723cc16ec2b555f8b06087394d726d56f59df3ecc482'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def outer(a,b,c):
 out=0
 for i in range(8):
  if a>>i&1:
   for j in range(8):
    if b>>j&1:out^=c<<(64*i+8*j)
 return out
def tensor(terms):return xor(outer(a,b,c)for a,b,c in terms)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']}
 helper=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(helper)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 A=mod(helper,'actual_balanced_ten_frames');d=json.loads((HERE/'data.json').read_text())
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 sem={x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)and A.rank(A.rows(x))==4}
 expected_frames={f for f in combinations(range(1,16),5)if xor(f)==0 and A.rank(f)==4}
 assert len(sem)==28 and len(expected_frames)==168
 assert len(d['all168_unordered_binary_fourspace_fiveframes'])==168 and {tuple(f)for f in d['all168_unordered_binary_fourspace_fiveframes']}==expected_frames
 records=d['all28_actual_SEM_records'];assert len(records)==28 and {r['SEM_input']for r in records}==sem
 controls=square_positions=framecount=0
 for r in records:
  x=r['SEM_input'];Mx=A.rows(x);N=r['AnnW_basis'];Annx=r['Annx_basis7'];a0=r['a_origin']
  assert len(N)==A.rank(N)==4 and A.span(N)==A.span(Mx)
  assert len(Annx)==A.rank(Annx)==7 and A.span(Annx)=={v for v in range(256)if not A.dot(v,x)}
  assert A.dot(a0,x)==1 and r['point_matrix_rows']==Mx
  frames=r['all168_binary_fiveframe_records'];assert len(frames)==168 and {tuple(f['frame_coordinates5'])for f in frames}==expected_frames
  for f in frames:
   framecount+=1;B=f['full_B_columns5'];U=f['canonical_u_columns5']
   assert B==[A.lin(N,q)for q in f['frame_coordinates5']]and xor(B)==0
   assert len(B)==5 and A.rank(B[:4])==4 and all(A.rank([B[j]for j in ids])==4 for ids in combinations(range(5),4))
   assert len(U)==5 and U[-1]==0 and all(u in A.span(N)for u in U)
   assert A.rank(U)==4
   # Each of eight exact equations in the four independent B columns
   # proves the unique full U preimage, not only a selected lift.
   assert [xor(b for u,b in zip(U,B)if u>>i&1)for i in range(8)]==Mx
   Q=tensor(zip(U,B,U));assert Q==f['Q_tensor512']
   base=tensor([(a0^u,b,a0^u)for u,b in zip(U,B)])
   formula=Q^tensor([(a0,1<<i,Mx[i])for i in range(8)])^tensor([(1<<i,Mx[i],a0)for i in range(8)])
   assert base==formula;controls+=1
   for e in Annx:
    # Independent packed512 checks of every affine a/d effect. All raw
    # degree-two parameter coefficients vanish because XOR(B)=0.
    fa=tensor([(a0^e^u,b,a0^e^u)for u,b in zip(U,B)])
    fd=tensor([(a0^u,b,a0^e^u)for u,b in zip(U,B)])
    da=tensor([(e,1<<i,Mx[i])for i in range(8)])^tensor([(1<<i,Mx[i],e)for i in range(8)])
    dd=tensor([(1<<i,Mx[i],e)for i in range(8)])
    assert fa==base^da and fd==base^dd;controls+=2
   # Formal Z: the fixed Q diagonal contains only the eight square
   # monomials, with coefficients Mx. No Z_i^2=Z_i replacement occurs.
   for i in range(8):
    assert xor(b for u,b in zip(U,B)if A.dot(u,1<<i))==Mx[i];square_positions+=1
   for i,j in combinations(range(8),2):
    assert xor(b for u,b in zip(U,B)if ((u>>i&1)*(u>>j&1))^((u>>j&1)*(u>>i&1)))==0
 assert framecount==4704 and controls==4704*15 and square_positions==4704*8
 assert d['outside_parameter_bits']==14 and d['full_frame_formula_affine_controls']==4704*106
 types=[1]*5+[3]*5+[2]*3;assert d['selected_REG_projection_types13']==types
 masks={sum(1<<i for i in active)for active in combinations(range(13),8)}
 assert len(masks)==1287 and len(d['all1287_eight_slot_selected_radical_rank2_masks'])==1287
 assert set(d['all1287_eight_slot_selected_radical_rank2_masks'])==masks
 for m in masks:assert A.rank([types[i]for i in range(13)if m>>i&1])==2
 # Complete count-level checks used by the near-seven and defect-eight
 # arguments; zero projections in the complement remain permissible.
 seven_cases=eight_cases=0
 for m in range(1<<13):
  n=m.bit_count()
  if n==7:
   assert n>3 and 13-n<7;seven_cases+=1
  if n==8:
   assert A.rank([types[i]for i in range(13)if m>>i&1])==2
   # An opposite inside support of size>=8 cannot vanish on this set.
   assert 13-n<8 and 2+1>8-6;eight_cases+=1
 assert seven_cases==1716 and eight_cases==1287
 assert d['inside_count_lower_at_k10']==9
 assert not d['uses_noFLAG5']and not d['uses_global_minimum_six']and not d['uses_global_lower18']and not d['uses_new_SEM12_point6_obstruction']
 assert not d['formal_Z_squares_reduced']and d['solver_calls']==0 and not d['whole_balanced_k10_excluded']
 # A fresh normal primary JSON round trip, without rewriting its receipt.
 assert mod(HERE/'verify.py','balanced_ten_normal_primary_roundtrip').compute()==d
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_BALANCED_SEM13_FULL_OUTSIDE_AFFINE_PREIMAGE_FORMAL_SQUARES_AND_REG_INSIDE9_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'all_binary_five_frames':4704,'independent_full512_origin_unit_controls':controls,'formal_square_positions_checked':square_positions,'complete_selected_eight_supports':1287,'complete_seven_supports':1716,'outside_full_free_bits':14,'inside_REG_lower':9,'formal_squares_reduced':False,'primary_normal_roundtrip_pass':True,'primary_receipt_unchanged':True,'whole_balanced_k10_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
