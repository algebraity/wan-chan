"""Actual FLAG pair geometry and genuine C13 fixed-control checks; no solver."""
from pathlib import Path
import importlib.util,json,itertools,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
AP=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('A',AP);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
MP=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json';PP=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json';NP=ROOT/'proofs/sl3_F_2/flag_near5_live_profile18/data.json';CP=ROOT/'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 a=0
 for x in xs:a^=x
 return a
def app(B,x):return xor(b for i,b in enumerate(B) if x>>i&1)
def matrix(x):return [sum((sum(A.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
def main():
 st=time.monotonic();D=json.loads((HERE/'data.json').read_text());assert D['dependencies']=={'actual_helper':sha(AP),'immutable_radicals':sha(MP),'pencils':sha(PP),'near5_profile':sha(NP),'fixed_C13_control':sha(CP)};dirs=json.loads(MP.read_text())['directions'];flags=[r for r in dirs if r['type']=='flag'];pencils={tuple(r['points']):r for r in json.loads(PP.read_text())['pencils']};assert len(D['flag_records'])==21
 for d,r in zip(D['flag_records'],flags):
  assert (d['x'],d['radical_basis'])==(r['x'],r['radical_basis']);x=d['x'];W=A.span(d['radical_basis']);assert W=={y for y in range(256) if all(not A.dot(row,y) for row in matrix(x))};pairs={tuple(sorted((y,y^x))) for y in W-{0,x}};assert len(pairs)==7 and [p['inputs'] for p in d['pairs']]==[list(p) for p in sorted(pairs)]
  regular=[]
  for p in d['pairs']:
   ranks=[A.rank(matrix(y)) for y in p['inputs']];assert ranks==p['ranks'] and p['opposite_inside_lower']==min(ranks)
   if ranks==[6,6]:regular.append(p['inputs'])
  assert len(regular)==1;pp=pencils[tuple(sorted([x]+regular[0]))];assert pp==d['regular_pair_pencil'] and pp['rank']==8
  P=A.span([x,regular[0][0]])
  assert all({w for w in range(256) if all(not A.dot(row,w) for row in matrix(y))}==P for y in regular[0])
 ctrl=D['control'];assert ctrl['raw_source']==json.loads(CP.read_text());W=ctrl['centralizer_basis'];B=ctrl['quotient_covector_basis'];terms=[(a,app(B,b),app(B,c)) for a,b,c in ctrl['raw_source']['terms']]
 for q,w in enumerate(W):
  for j,k in itertools.product(range(8),repeat=2):assert sum((a>>q&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2==sum(A.T[i][j][k]*(w>>i&1) for i in range(8))%2
 inside=[[sum(A.dot(t[mode],y) for t in terms) for y in range(256)] for mode in (1,2)];defects=[]
 for pair in ctrl['pairs']:
  y,z=pair['inputs'];weights=[inside[mode][y] for mode in range(2)];assert all(inside[mode][y]==inside[mode][z] for mode in range(2));assert weights==pair['inside_weights']
  for mode,k in enumerate(weights):
   if k<pair['opposite_inside_lower']:defects.append({'mode':mode+1,'pair':[y,z],'inside_weight':k,'required':pair['opposite_inside_lower']})
 assert defects==ctrl['defects'] and any(d['pair']==[34,35] and d['inside_weight']==5 and d['required']==6 for d in defects)
 print(json.dumps({'status':'FLAG_MINIMAL13_PAIR_GEOMETRY_AND_CONTROL_PASS','actual_FLAGS':21,'literal_pairs':147,'regular_shared_radical_pairs':21,'C13_control_entries':256,'fixed_control_pair_defects':len(defects),'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'formal_pending':True,'genuine_C13_rank13_control_preserved':True,'global_interval':[18,19],'no_solver':True,'seconds':time.monotonic()-st},indent=2))
if __name__=='__main__':main()
