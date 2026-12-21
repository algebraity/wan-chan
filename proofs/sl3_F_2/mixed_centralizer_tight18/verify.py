from pathlib import Path
import json,hashlib,importlib.util
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=HERE.parent/'cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('packed',p);V=importlib.util.module_from_spec(s);s.loader.exec_module(V)
M={x:[sum((sum(V.T[i][j][k]*((x>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)] for x in range(1,256)};rank={x:V.rank(rows) for x,rows in M.items()};rad={x:[y for y in range(1,256) if all(not V.dot(row,y) for row in rows)] for x,rows in M.items()}
planes={frozenset(rad[y]) for y in range(1,256) if rank[y]==6};records=[];pairs=set()
for R in sorted(planes,key=lambda r:sorted(r)):
 if sorted(rank[x] for x in R)!=[4,6,6]:continue
 x=next(x for x in R if rank[x]==4);ys=sorted(R-{x});assert len(R)==3 and ys[0]^ys[1]==x and R.issubset(rad[x])
 assert all(frozenset(rad[y])==R for y in ys)
 records.append({'plane':sorted(R),'rank4_point':x,'rank6_points':ys,'rank4_radical':rad[x],'rank6_radicals':[rad[y] for y in ys]})
 for y in ys:
  for m in range(3):
   for n in range(3):
    if m!=n:pairs.add(((m,x),(n,y)))
assert len(records)==49 and len(pairs)==588
paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'));gram=[sum(V.tr(V.mul(a,b))<<j for j,b in enumerate(V.MAT)) for a in V.MAT];pack=lambda v:sum(int(q)<<i for i,q in enumerate(v));g=lambda c:sum(V.dot(row,c)<<i for i,row in enumerate(gram));controls=[]
for p in paths:
 terms=[(pack(t['a']),pack(t['b']),g(pack(t['c']))) for t in json.loads(p.read_text())['terms']];assert len(terms)==19
 assert all(V.T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
 for (m,x),(n,y) in pairs:assert sum(V.dot(t[m],x) for t in terms)>=5 or sum(V.dot(t[n],y) for t in terms)>=7
 for mode in range(3):controls.append({'path':str(p.relative_to(ROOT)),'mode':mode,'actual512_coefficients_checked':True,'all588_mixed_threshold_clauses_checked':True,'larger_term_count_control_only':19})
(HERE/'data.json').write_text(json.dumps({'status':'49_ACTUAL_MIXED_CENTRALIZERS_EXACTLY_CHECKED','term_limit':18,'planes':records,'forbidden_mixed_tight_pairs':sorted(pairs)},indent=2)+'\n')
out={'status':'EXACT_MIXED_RADICAL_GEOMETRY_AND_CONTROLS_VERIFIED','planes':49,'new_mixed_threshold_clauses':588,'known19_all_mode_controls':len(controls),'controls':controls,'new_global_rank_bound_admitted':False};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='controls'},indent=2))
