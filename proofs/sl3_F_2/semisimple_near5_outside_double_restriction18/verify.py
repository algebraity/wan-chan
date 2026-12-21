"""Small row calibrations for the generic six-outside double-restriction lemma."""
from pathlib import Path
from itertools import product
import hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='35be5648e66f3b8a7e049b432c697d1c09cb2931bbeb752eec9964b6fa12ac08'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(bs):return {lin(bs,v) for v in range(1<<len(bs))}
def rank(bs):return len(span(bs)).bit_length()-1
def normal_rows(B,a,c):
 A=[u for u in range(64) if lin(B,u&c)==0]
 C=[v for v in range(64) if lin(B,v&a)==0]
 assert a in A and c in C and len(A)==len(C)==4
 return A,C
def compute():
 support=[]
 for c in range(64):
  if c.bit_count() not in(5,6):continue
  a=31
  if c&31==31:
   perm=list(range(6));kind='CONTAINS_S';canonical=c
  else:
   s=next(i for i in range(5) if not(c>>i&1));perm=[i for i in range(5) if i!=s]+[s,5]
   canonical=sum((c>>old&1)<<new for new,old in enumerate(perm));assert canonical==47;kind='DIFFERENT_OMITTED_SLOTS'
  assert sum((a>>old&1)<<new for new,old in enumerate(perm))==31
  support.append({'A_x':a,'C_x':c,'kind':kind,'new_to_old_term_permutation':perm,'canonical_C_x':canonical})
 assert len(support)==7
 frames=[];pairs=0
 for eps,p in product(range(2),range(16)):
  B=[1,2,4,8,15,p];a=31;c=31|(eps<<5);assert rank(B[:5])==4 and [v for v in range(32) if lin(B[:5],v)==0]==[0,31]
  A,C=normal_rows(B,a,c)
  for u,v in product(A,C):
   assert len({v>>i&1 for i in range(5)})==1
   actual=lin(B,u&v);right=p if (u>>5&1)&((v>>5&1)^(eps*(v&1))) else 0
   assert actual==right;pairs+=1
  assert not(a>>5&1) and ((c>>5&1)^(eps*(c&1)))==0
  frames.append({'epsilon':eps,'sixth_B_covector':p,'B_columns4':B,'allowed_A_rows6':A,'allowed_C_rows6':C})
 circuits=[]
 for p in range(8,16):
  B=[1,2,4,7,8,p];a=31;c=47
  assert rank(B[:4])==3 and rank(B[:5])==rank(B[:4]+[p])==4
  assert [v for v in range(32) if lin(B[:5],v)==0]==[0,15]
  A,C=normal_rows(B,a,c)
  for u,v in product(A,C):
   assert not(u>>5&1) and not(v>>4&1)
   assert len({u>>i&1 for i in range(4)})==len({v>>i&1 for i in range(4)})==1
   assert lin(B,u&v)==0;pairs+=1
  circuits.append({'sixth_B_covector':p,'B_columns4':B,'allowed_A_rows6':A,'allowed_C_rows6':C})
 assert pairs==640
 # A positive calibration of the row identities, not an actual-tensor or
 # full-factor completion witness. First abstract W input is x.
 B=[1,2,4,8,15,1];arows=[31,32,0,0];crows=[31,0,32,0]
 A,C=normal_rows(B,31,31);assert all(u in A for u in arows) and all(v in C for v in crows)
 tensor=[lin(B,u&v) for u in arows for v in crows]
 assert sum(v!=0 for v in tensor)==1 and tensor[6]==1
 lp=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
 assert sha(lp)=='d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'
 rr=next(r for r in json.loads(lp.read_text())['directions'] if r['x']==64)
 assert rr['radical_basis']==[1,4,64,128] and rr['slice_rank']==4 and rr['restriction_rank_lower']==12
 return {'scope':'Necessaryoutside-sixblockrankatmostoneonWxVxW; noSEM12exclusion',
  'selected_live':12,'term_limit':18,'opposite_A_point_weight':5,'forced_C_point_weights':[5,6],
  'seven_C_support_patterns':support,'five_circuit_frames':frames,'four_circuit_frames':circuits,
  'all_symbolic_row_pair_checks':pairs,'positive_row_only_rankone_control':{'B_columns4':B,'A_W_rows6':arows,'C_W_rows6':crows,'tensor4vector_entries':tensor,'actual_tensor_control':False},
  'inherited_SEM_lower_record':rr,'inherited_lower_source_sha256':sha(lp),'all_full_B_extensions_retained':True,
  'new_noFLAG5_or_allFLAGlive14_used':False,'global_min6_used':False,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;d=compute();assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM_NEAR5_OUTSIDE_DOUBLE_RESTRICTION_ROW_CALIBRATION_PASS','data_sha256':DATA,
  'verifier_sha256':sha(Path(__file__)),'support_patterns':7,'five_circuit_frames':32,'four_circuit_frames':8,
  'scalar_row_pair_identities':640,'outside_block_rank_upper':1,'different_omitted_slots_outside_block_zero':True,
  'positive_rankone_row_calibration':True,'actual_full_tensor_witness_claim':False,'new_noFLAG5_or_allFLAGlive14_used':False,
  'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
