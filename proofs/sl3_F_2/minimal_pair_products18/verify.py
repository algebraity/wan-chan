"""Exact layout/XOR controls for the written minimality theorem; no solver."""
from pathlib import Path
import itertools,json,importlib.util,time,hashlib
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
AP=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('A',AP);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rb(xs):
 B={}
 for x in xs:
  while x:
   h=x.bit_length()-1
   if h not in B:B[h]=x;break
   x^=B[h]
 return B

def main():
 st=time.monotonic();D=json.loads((HERE/'data.json').read_text());pairs=list(itertools.combinations(range(18),2));modepairs=list(itertools.combinations(range(3),2));assert D['term_pairs']==[list(p) for p in pairs] and D['mode_pairs']==[list(p) for p in modepairs]
 gates=[];clauses=[]
 for j,(a,b) in enumerate(pairs):
  for m in range(3):
   for i in range(8):gates.append([24*a+8*m+i+1,24*b+8*m+i+1,24*j+8*m+i])
  for m,n in modepairs:clauses.append([24*j+8*k+i for k in (m,n) for i in range(8)])
 assert D['xor_gate_raw_ids_and_tail_offsets']==gates and D['positive_clause_tail_offsets']==clauses and len(gates)==3672 and len(clauses)==459 and len({g[2] for g in gates})==3672
 # Standard signed clauses for d iff a XOR b.
 for a,b,d in itertools.product((0,1),repeat=3):assert all([a or b or not d,not a or not b or not d,a or not b or d,not a or b or d])==(d==(a^b))
 gram=[sum(A.tr(A.mul(a,b))<<j for j,b in enumerate(A.MAT)) for a in A.MAT];controls=[]
 for rec in D['controls']:
  p=ROOT/rec['path'];assert sha(p)==rec['sha256'];J=json.loads(p.read_text());pack=lambda v:sum(int(x)<<i for i,x in enumerate(v));g=lambda c:sum(A.dot(row,c)<<i for i,row in enumerate(gram));terms=[(pack(t['a']),pack(t['b']),g(pack(t['c']))) for t in J['terms']]
  assert len(terms)==rec['term_count'];assert all(A.T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i,j,k in itertools.product(range(8),repeat=3));ranks=[]
  for m,n in modepairs:
   P=[sum((t[m]>>i&1)*(t[n]>>j&1)<<(8*i+j) for i,j in itertools.product(range(8),repeat=2)) for t in terms];rank=len(rb(P));ranks.append(rank);assert all((terms[s][m],terms[s][n])!=(terms[t][m],terms[t][n]) for s,t in itertools.combinations(range(len(terms)),2))
  controls.append({'path':rec['path'],'term_count':len(terms),'pair_product_ranks':ranks,'all_pair_inequalities':True,'actual512_coefficients':True})
 assert D['dependency_sha256']=={'actual_helper':sha(AP),'admitted_minimal18_link':sha(ROOT/'lean/sl3_F_2/minimal_factors18/Main.lean')};report={'status':'MINIMAL_PAIR_DISTINCTION_LAYOUT_AND_CONTROLS_PASS','term_pairs':153,'mode_pairs':3,'pair_inequalities':459,'new_shared_XOR_variables':3672,'XOR_clauses':14688,'positive_pair_clauses':459,'total_tail_clauses':15147,'controls':controls,'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'formal_pending':True,'production_admitted':False,'global_interval':[18,19],'seconds':time.monotonic()-st};print(json.dumps(report,indent=2))
if __name__=='__main__':main()
