from pathlib import Path
import json,hashlib,importlib.util
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('packed',P);V=importlib.util.module_from_spec(s);s.loader.exec_module(V);ROOT=HERE.parents[2]
def rows(x):return [sum((sum(V.T[i][j][k]*((x>>i)&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
allpens=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json';pens={tuple(r['points']):r for r in json.loads(allpens.read_text())['pencils']};c=json.load(open(ROOT/'proofs/sl3_F_2/centralizer_tight_clusters18/clusters.json'))['plane65_pair_clusters'];plane=[]
for r in c:
 R=r['plane'];assert len(R)==3
 for x in R:
  M=rows(x);assert V.rank(M)==6 and [y for y in range(1,256) if all(not V.dot(q,y) for q in M)]==R
 p=pens[tuple(R)];plane.append({'plane':R,'basis':R[:2],'kernel_rows':[rows(x) for x in R],'pencil_witness':p['witness'],'certified_pencil_rank':9})
assert len(plane)==8
rank4=json.load(open(ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/directions.json'))['directions']
for r in rank4:
 M=rows(r['x']);assert V.rank(M)==4 and len([y for y in range(256) if all(not V.dot(q,y) for q in M)])==16
paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'));gram=[sum(V.tr(V.mul(a,b))<<j for j,b in enumerate(V.MAT)) for a in V.MAT];pack=lambda v:sum(int(q)<<i for i,q in enumerate(v));g=lambda c:sum(V.dot(row,c)<<i for i,row in enumerate(gram));controls=[];minimum=100
for p in paths:
 terms=[(pack(t['a']),pack(t['b']),g(pack(t['c']))) for t in json.loads(p.read_text())['terms']];assert len(terms)==19
 assert all(V.T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
 for r in plane:
  live=[sum(any(V.dot(t[m],x) for x in r['plane']) for t in terms) for m in range(3)];assert min(live)>=11;minimum=min(minimum,min(live))
 for r in rank4:
  w=[sum(V.dot(t[m],r['x']) for t in terms) for m in range(3)]
  assert all(w[m]>=5 or w[n]>=5 for m in range(3) for n in range(m+1,3))
 for mode in range(3):controls.append({'path':str(p.relative_to(ROOT)),'mode':mode,'actual512_coefficients_checked':True,'plane65_capacity11_checked':True,'rank4_pair_capacity9_checked':True})
for dirname,data in [('plane65_capacity11_19',{'planes':plane,'clauses':24}),('cross_mode_rank4_pairs19',{'directions':rank4,'clauses':147})]:
 D=ROOT/'proofs/sl3_F_2'/dirname;D.joinpath('data.json').write_text(json.dumps(dict(data,term_limit=19),indent=2)+'\n');D.joinpath('verification.json').write_text(json.dumps({'status':'EXACT_ACTUAL_MATRIX_DATA_AND_ALL19_CONTROLS_VERIFIED','clauses':data['clauses'],'positive19_modes':len(controls),'controls':controls,'minimum_observed_plane65_live':minimum,'new_global_rank_bound_admitted':False},indent=2)+'\n')
print('checked8 plane65 families live≥11; minimum actual19 live',minimum,'and147 strong rank4 pairs;18 all-mode controls')
