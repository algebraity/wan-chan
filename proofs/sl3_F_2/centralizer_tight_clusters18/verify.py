from pathlib import Path
import json,hashlib,importlib.util,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=HERE.parent/'cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('packed',p);V=importlib.util.module_from_spec(s);s.loader.exec_module(V)
sys.path.insert(0,str(ROOT/'code/search/packets'));from verify_floor_chain import IndependentGeometry
G=IndependentGeometry();groups={};ranks={}
for x in range(1,256):
 M=[sum((sum(V.T[i][j][k]*((x>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)];ranks[x]=V.rank(M)
 if ranks[x]!=6:continue
 R=frozenset(y for y in range(1,256) if all(not V.dot(row,y) for row in M));assert len(R)==3 and x in R;groups.setdefault(R,[]).append(x)
assert sum(len(xs) for xs in groups.values())==206
clusters=[];pairs=set();old=set();plane65=[]
for R,xs in sorted(groups.items(),key=lambda r:sorted(r[0])):
 oi=G.orbit_of[R];lower=G.rank[oi];assert lower>=8
 for x in xs:
  for m in range(3):
   for n in range(m+1,3):old.add(((m,x),(n,x)))
 positions=[(m,x) for m in range(3) for x in xs]
 for i,a in enumerate(positions):
  for b in positions[i+1:]:
   if a[0]!=b[0] or lower>=10 or (oi==65 and len(xs)==3):pairs.add(tuple(sorted((a,b))))
 row={'plane':sorted(R),'rank6_directions':xs,'pencil_orbit':oi,'certified_pencil_rank':lower,'all_point_ranks':[ranks[y] for y in sorted(R)]};clusters.append(row)
 if oi==65:assert len(xs)==3 and lower==9;plane65.append(row)
assert len(plane65)==8 and old.issubset(pairs)
paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'));controls=[]
gram=[sum(V.tr(V.mul(a,b))<<j for j,b in enumerate(V.MAT)) for a in V.MAT];pack=lambda v:sum(int(q)<<i for i,q in enumerate(v));g=lambda c:sum(V.dot(row,c)<<i for i,row in enumerate(gram))
for p in paths:
 terms=[(pack(t['a']),pack(t['b']),g(pack(t['c']))) for t in json.loads(p.read_text())['terms']];assert len(terms)==19
 assert all(V.T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
 for (m,x),(n,y) in pairs:assert sum(V.dot(t[m],x) for t in terms)>=7 or sum(V.dot(t[n],y) for t in terms)>=7
 for row in plane65:
  R=row['plane'];live=[sum(any(V.dot(t[m],x) for x in R) for t in terms) for m in range(3)];assert min(live)>=10
  for m in range(3):
   for n in range(m+1,3):assert live[m]+live[n]>=21
 for mode in range(3):controls.append({'path':str(p.relative_to(ROOT)),'mode':mode,'actual512_coefficients_checked':True,'all_tight_pair_clauses_checked':True,'all24_plane65_pair_clauses_checked':True})
(HERE/'clusters.json').write_text(json.dumps({'status':'ALL_ACTUAL_COMMON_RADICAL_CLUSTERS_CHECKED','term_limit':19,'rank6_directions':206,'clusters':clusters,'forbidden_tight_position_pairs':sorted(pairs),'new_position_pairs':sorted(pairs-old),'plane65_pair_clusters':plane65},indent=2)+'\n')
out={'status':'EXACT_COMMON_RADICAL_DATA_AND_GENUINE19_CONTROLS_VERIFIED','clusters':len(clusters),'rank6_directions':206,'all_tight_pair_clauses':len(pairs),'old_pointwise_clauses':len(old),'new_cross_direction_clauses':len(pairs-old),'new_plane65_pair_clauses':24,'positive19_modes':len(controls),'controls':controls,'new_global_rank_bound_admitted':False};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='controls'},indent=2))
if __name__=='__main__':pass
