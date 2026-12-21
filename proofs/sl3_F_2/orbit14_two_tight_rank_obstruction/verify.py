"""Replay complete shared-frame/projection coverage and exhaustive rank checks."""
import hashlib,importlib.util,itertools,json,struct,subprocess,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def packed(rows,n=8):return sum(r<<(n*i) for i,r in enumerate(rows))
def rows(w,n=8):return [w>>(n*i)&((1<<n)-1) for i in range(n)]
def main():
 J=json.loads((HERE/'data.json').read_text())
 parent=ROOT/'proofs/sl3_F_2/regular_extension14_bare_query/input.json'
 assert sha(parent)==J['bare_input_sha256'];K=json.loads(parent.read_text())
 p=ROOT/K['intended_canonical_encoder_path']
 if not p.exists():p=ROOT/K['encoder_path']
 assert sha(p)==K['encoder_sha256']
 assert sha(ROOT/'code/verification/sl3.py')==J['source_tensor_sha256']
 s=importlib.util.spec_from_file_location('H',p);H=importlib.util.module_from_spec(s);s.loader.exec_module(H);Q=H.Q
 rank=Q.rank2
 projections=[w for w in range(65536) if rank(rows(w,4))==2 and rank([r^(1<<i) for i,r in enumerate(rows(w,4))])==2]
 assert projections==J['projection_matrices_packed4'] and len(projections)==560
 def outer(b,c):return [c if b>>i&1 else 0 for i in range(8)]
 def xor(A,B):return [a^b for a,b in zip(A,B)]
 def mv(M,x):return sum(Q.dot(r,x)<<i for i,r in enumerate(M))
 def factors(M,F):
  B=F['left_columns'];C=F['right_columns'];assert rank(B)==rank(C)==4
  total=[0]*8
  for b,c in zip(B,C):total=xor(total,outer(b,c))
  assert total==M
  blocks=[packed(outer(b,c)) for b in B for c in C]
  out=[]
  for w in projections:
   value=0
   for i,v in enumerate(blocks):
    if w>>i&1:value^=v
   assert rank(rows(value))==rank(xor(M,rows(value)))==2
   out.append(value)
  assert len(set(out))==560;return out
 datasets=[];ordered_frames=0;residual_fact_checks=0
 for case in J['cases']:
  p,q=case['tight_inputs'];r=case['near_input']
  A,B,C=[H.contraction(x) for x in (p,q,r)]
  assert [A,B,C]==case['actual_matrices'] and rank(A)==rank(B)==rank(C)==6
  Kp=H.radical(p);Kq=H.radical(q)
  L=[v for v in range(256) if all(not Q.dot(v,k) for k in Kp+Kq)]
  assert len(L)==16
  preP={mv(A,x):x for x in range(256)};preQ={mv(B,x):x for x in range(256)}
  shared=set();frames=0
  for b1,b2 in itertools.permutations(L[1:],2):
   c1s=[c for c in L if Q.dot(c,preP[b1])==Q.dot(c,preQ[b1])==1 and Q.dot(c,preP[b2])==Q.dot(c,preQ[b2])==0]
   c2s=[c for c in L if Q.dot(c,preP[b1])==Q.dot(c,preQ[b1])==0 and Q.dot(c,preP[b2])==Q.dot(c,preQ[b2])==1]
   for c1,c2 in itertools.product(c1s,c2s):
    N=xor(outer(b1,c1),outer(b2,c2));shared.add(packed(N));frames+=1
  assert frames==192 and len(shared)==32
  assert shared=={packed(row['shared_rows']) for row in case['shared_records']}
  ordered_frames+=frames;records=[]
  for row in case['shared_records']:
   N=row['shared_rows'];P=xor(A,N);Qm=xor(B,N)
   assert rank(N)==2 and rank(P)==rank(Qm)==4
   assert P==row['left_residual_rows'] and Qm==row['right_residual_rows']
   left=factors(P,row['left_factorization']);right=factors(Qm,row['right_factorization'])
   records.append((packed(N),left,right));residual_fact_checks+=2
  datasets.append((case['case'],packed(C),records))
 scratch=ROOT/'.work/analytic/orbit14_two_tight_rank_obstruction';scratch.mkdir(exist_ok=True)
 binary=scratch/'inputs.bin'
 assert sys.byteorder=='little'
 with binary.open('wb') as f:
  f.write(struct.pack('<I',len(datasets)))
  for ci,target,recs in datasets:
   f.write(struct.pack('<IIQ',ci,len(recs),target))
   for shared,left,right in recs:
    f.write(struct.pack('<QII',shared,len(left),len(right)))
    f.write(struct.pack('<'+str(len(left))+'Q',*left));f.write(struct.pack('<'+str(len(right))+'Q',*right))
 exe=scratch/'audit'
 subprocess.run(['g++','-O3','-std=c++17',str(HERE/'audit.cpp'),'-o',str(exe)],check=True)
 result=json.loads(subprocess.run([str(exe),str(binary)],check=True,capture_output=True,text=True).stdout)
 for expected,actual in zip(J['cases'],result):
  assert actual['case']==expected['case']
  assert actual['rank_histogram']==expected['rank_histogram']
  assert actual['minimum_residual_rank']==expected['minimum_residual_rank']==4
  assert sum(actual['rank_histogram'])==J['checked_pairs_per_case']==32*560*560
  assert actual['rank_histogram'][:4]==[0]*4
 report={'status':'COMPLETE_FINITE_MATRIX_OBSTRUCTION_VERIFIED','data_sha256':sha(HERE/'data.json'),
         'ordered_shared_frames_rebuilt':ordered_frames,'shared_matrices_per_case':32,
         'residual_factorizations_checked':residual_fact_checks,'projection_matrices':560,
         'pairs_checked_per_case':32*560*560,'total_exact_rank_tests':2*32*560*560,
         'minimum_rank':4,'results':result,
         'scope':'Finite exact audit; generic rank-factor/actual decomposition semantic Lean coverage pending; no global rank bound'}
 print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
