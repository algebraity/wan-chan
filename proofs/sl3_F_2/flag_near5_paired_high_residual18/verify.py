"""Two zero-slice absorptions and complete static rank-seven residual cover."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA_SHA='4791c18a38876f8f0a0d4638cf629d648765f98fef400a3b7f990d610163db3f'
DP=HERE.parent/'flag_near5_double_ten_residual18/verify.py'
s=importlib.util.spec_from_file_location('frame_geometry',DP);D=importlib.util.module_from_spec(s);s.loader.exec_module(D)
G=D.G
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 out={0}
 for x in xs:out.update({v^x for v in tuple(out)})
 return out
def rankone_points():return sorted({D.outer(a,b,4) for a,b in product(range(1,16),repeat=2)})
def full_candidates(points):return [(0,0)]+list(combinations([0]+points,2))
def preimage_space(S,a,b):return S|{s^a for s in S}|{s^b for s in S}|{s^a^b for s in S}
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA
 d=json.loads((HERE/'data.json').read_text())
 for name,pins in d['dependencies'].items():
  assert pins=={'data_sha256':sha(HERE.parent/name/'data.json'),'source_sha256':sha(HERE.parent/name/'verify.py')}
 base=json.loads((HERE.parent/'flag_near5_double_ten_residual18/data.json').read_text())
 assert sha(D.GP)==d['actual_geometry_source_sha256']
 K6=[1,2]+D.K;assert d['canonical_K6_inputs']==K6 and len(span(K6))==64
 assert span(K6)=={p for p in range(256) if all(not G.dot(c,p) for c in D.C)}
 assert d['paired_middle_weight_cases']==[[11,11],[11,12],[12,11],[12,12]]
 H=D.actual_tensor(D.K);Qs=D.q_bases()[:4]
 assert d['H_tensor64']==H and d['two_frame_Q_basis64']==Qs
 allrecords=d['all84_K6_transports'];assert len(allrecords)==84
 cells=0
 for rec,old in zip(allrecords,base['all_ordered_actual_pair_transports']):
  assert (rec['x'],rec['y'])==(old['x'],old['y'])
  k6=[old['x'],old['y']]+old['K4_inputs'];assert rec['K6_inputs']==k6 and len(span(k6))==64
  assert all(not G.dot(c,v) for c,v in product(old['common_image_covectors'],k6))
  for i,j,k in product(range(6),repeat=3):
   actual=G.tau(*(G.matrix(k6[a]) for a in (i,j,k)))
   wanted=0 if min(i,j,k)<2 else D.cell(H,i-2,j-2,k-2)
   assert actual==wanted;cells+=1
  for p,a,b in product((old['x'],old['y'],old['z']),k6,k6):assert G.tau(G.matrix(p),G.matrix(a),G.matrix(b))==0
 # Ordinary rank>=7: any rank<=6 pair span containing S4 would be one of
 #S4+span(a,b), where a,b are zero or nonzero rank-one matrices. Each complete
 #candidate preimage has an explicit functional excluding its rank-one span.
 points=rankone_points();assert points==d['all225_rankone_matrices'] and len(points)==225
 pointset=set(points);pairs=full_candidates(points);assert len(pairs)==25426
 cases=d['all15_nonzero_residuals'];assert [r['mask'] for r in cases]==list(range(1,16))
 checks=annihilations=0
 for r in cases:
  mask=r['mask'];T=H^D.xor(q for i,q in enumerate(Qs) if mask>>i&1);assert T==r['tensor64']
  mode=r['flattening_mode'];assert mode in (0,1,2)
  rows=D.flatten(T,mode);assert D.det(rows,r['positive_rank4_columns'])==1
  S=span(rows);assert len(S)==16
  separators=r['all25426_separating_functionals'];assert len(separators)==len(pairs)
  for (a,b),w in zip(pairs,separators):
   assert 0<w<65536
   E=preimage_space(S,a,b);ranks=E&pointset
   assert all(not G.dot(w,p) for p in ranks) and any(G.dot(w,row) for row in rows)
   checks+=1;annihilations+=len(ranks)
 assert checks==381390
 control=d['zero_mask_rank5_control'];terms=control['rankone_factors']
 assert len(terms)==5 and D.xor(D.tensor(*t) for t in terms)==H
 # Exact full rank4 five-frame preimages, for the projected live corollary.
 frames=d['all168_five_frames'];expected={p for p in combinations(range(1,16),5) if not D.xor(p) and len(span(p))==16}
 assert len(frames)==len(expected)==168 and {tuple(r['frame_columns']) for r in frames}==expected
 matrixrows=[4,8,1,2];hist=Counter()
 for r in frames:
  p,a=r['frame_columns'],r['particular_nonframe_columns'];assert len(a)==5
  assert [D.xor(p[t] for t in range(5) if a[t]>>i&1) for i in range(4)]==matrixrows
  Q=D.xor(D.tensor(v>>2,w>>2,v>>2) for v,w in zip(a,p));mask=r['Q_mask']
  assert mask in range(4) and Q==D.xor(q for i,q in enumerate(Qs[:2]) if mask>>i&1)
  live=sum(bool(w>>2) for w in p);assert live==r['other_radical_projected_live'];hist[(mask,live)]+=1
  assert (mask==0)==(live in (3,4))
 assert dict(hist)=={(0,3):48,(0,4):72,(1,5):16,(2,5):16,(3,5):16}
 report={'status':'PAIRED_HIGH_TWO_ABSORPTIONS_FORCE_BOTH_FRAME_Q_ZERO_PASS','data_sha256':DATA_SHA,'source_sha256':sha(Path(__file__)),
  'ordered_actual_K6_transports':84,'actual_K6_tensor_cells':cells,'ordinary_rank_upper_from_R8':6,
  'nonzero_residual_cases_rank_at_least7':15,'superspace_candidates_per_case':25426,'explicit_separator_checks':checks,'rankone_annihilation_checks':annihilations,
  'rank5_zero_residual_positive_control':True,'full_five_frame_preimages':168,'both_frame_Q_forced_zero':True,
  'full_paired_branch_excluded':False,'formal_pending':True,'global_rank19_claim':False,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
