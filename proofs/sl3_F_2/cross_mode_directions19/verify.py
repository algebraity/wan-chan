from pathlib import Path
import hashlib,json,importlib.util
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=HERE.parent/'cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('packed',p);P=importlib.util.module_from_spec(s);s.loader.exec_module(P)
source=HERE.parent/'cross_mode_directions18/directions.json';data=json.loads(source.read_text());rows=data['witnesses'];assert len(rows)==206
rank6=[]
for x in range(1,256):
 M=[sum((sum(P.T[i][j][k]*((x>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
 if P.rank(M)==6:rank6.append(x)
assert rank6==[r['x'] for r in rows]
for r in rows:
 x,y,z=r['x'],r['y'],r['z'];assert x and y and z and len({x,y,z})==3 and z==x^y
 for v,key in [(x,'rank_x'),(y,'rank_y'),(z,'rank_z')]:
  M=[sum((sum(P.T[i][j][k]*((v>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)];assert P.rank(M)==r[key]>=4
 M=[sum((sum(P.T[i][j][k]*((x>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
 assert all(P.dot(q,y)==P.dot(q,x)==0 for q in M)
paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'));controls=[]
gram=[sum(P.tr(P.mul(a,b))<<j for j,b in enumerate(P.MAT)) for a in P.MAT]
pack=lambda v:sum(int(q)<<i for i,q in enumerate(v))
g=lambda c:sum(P.dot(row,c)<<i for i,row in enumerate(gram))
for p in paths:
 terms=[(pack(t['a']),pack(t['b']),g(pack(t['c']))) for t in json.loads(p.read_text())['terms']];assert len(terms)==19
 assert all(P.T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
 for mode in range(3):
  for x in rank6:
   w=[sum(P.dot(t[m],x) for t in terms) for m in range(3)];assert min(w)>=6
   assert all(w[i]+w[j]>=13 for i in range(3) for j in range(i+1,3))
  controls.append({'path':str(p.relative_to(ROOT)),'mode':mode,'all618_pair_threshold_clauses_checked':True,'actual512_tensor_coefficients_checked':True})
(HERE/'input.json').write_text(json.dumps({'witnesses_source':'../cross_mode_directions18/directions.json','source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'term_limit':19,'directions':206},indent=2)+'\n')
report={'status':'EXACT_206_WITNESSES_AND_GENUINE19_CONTROLS_CHECKED','directions':206,'positive19_modes':len(controls),'controls':controls,'new_global_rank_bound_admitted':False};(HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items() if k!='controls'},indent=2))
