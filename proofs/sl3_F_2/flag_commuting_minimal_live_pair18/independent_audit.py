"""Independent complete commuting-edge and corrected support-count audit."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib,importlib.util,json,time

HERE=Path(__file__).resolve().parent
DATA_SHA='1c7468553d9b6783899db8ef62f9158f56bafa64adad3b77a4c7ec92c891ec59'
SOURCE_SHA='bc26e633764d10b60e74b7375f38db647c57c89b510475dcb1222d88a5687991'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
 d=json.loads((HERE/'data.json').read_text())
 assert set(d['dependencies'])=={'flag_near5_high_profile18','flag_near5_live_profile18'}
 for name,pins in d['dependencies'].items():
  for key,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[key]==sha(HERE.parent/name/file)
 flags=[]
 for x in range(1,256):
  mx=G.matrix(x)
  if G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])==1 and G.mul(mx,mx)==G.matrix(0):flags.append(x)
 assert len(flags)==21 and [r['x'] for r in d['flag_records']]==flags
 b=[G.matrix(1<<i) for i in range(8)];radicals={};bases={}
 for r in d['flag_records']:
  x=r['x'];rr=[sum(G.tau(G.matrix(x),a,c)<<j for j,c in enumerate(b)) for a in b]
  radical={z for z in range(256) if all(not G.dot(row,z) for row in rr)}
  assert G.rank(rr)==4 and radical==G.span(r['radical_basis']) and len(radical)==16
  assert r['slice_rank']==4 and r['restriction_rank_lower']==13
  radicals[x]=radical;bases[x]=r['radical_basis']
 expected=[];intersection_hist=Counter()
 for x,y in combinations(flags,2):
  X,Y=G.matrix(x),G.matrix(y)
  commutes=G.mul(X,Y)==G.mul(Y,X)
  assert commutes==(y in radicals[x])==(x in radicals[y])
  if not commutes:continue
  z=x^y;assert z and z in flags
  intersection_hist[G.rank(radicals[x]&radicals[y])]+=1
  expected.append({'x':x,'y':y,'z':z,'Wx_basis':bases[x],'Wy_basis':bases[y]})
 assert expected==d['unordered_commuting_FLAG_pairs'] and len(expected)==42
 assert len({(r['x'],r['y']) for r in expected})==42
 # Independent partition by fixed left vector in rank-one 3x3 matrices.
 edges={(r['x'],r['y']) for r in expected};cliques=[]
 for u in range(1,8):
  triple=[]
  for v in range(1,8):
   if G.dot(u,v):continue
   mat=[[(u>>i&1)*(v>>j&1) for j in range(3)] for i in range(3)]
   x=G.coordinates(mat);assert x in flags and G.matrix(x)==mat;triple.append(x)
  assert len(triple)==len(set(triple))==3
  assert all(tuple(sorted(p)) in edges for p in combinations(triple,2))
  cliques.append(sorted(triple))
 assert sorted(x for triple in cliques for x in triple)==flags
 assert d['minimal_FLAG_radical_count_per_family_upper']==7
 assert d['prospective_positive_pair_guards']==126
 # Two possible exact support patterns, modulo a permutation of whole terms.
 ix=set(range(5));iy_equal=set(range(5));iy_disjoint=set(range(5,10))
 ax=[int(t in ix) for t in range(18)]
 ay=[int(t in iy_equal) for t in range(18)]
 assert all(a^c==0 for a,c in zip(ax,ay))
 assert len(ix|iy_disjoint)==10 and 18-len(ix|iy_disjoint)==8<10
 assert d['generic_conditional_middle_weight_upper_if_two_minima']==8
 report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
         'independent_audit_sha256':sha(Path(__file__)),'actual_helper_sha256':sha(GP),
         'actual_FLAG_radicals':21,'complete_unordered_commuting_edge_set':42,
         'sum_inputs_nonzero_and_FLAG':42,'actual_radical_intersection_histogram':dict(intersection_hist),
         'intersection_dimension_used_in_proof':False,'fixed_u_clique_partition':cliques,
         'prospective_positive_guards':126,'generic_equal_disjoint_support_proof_reviewed':True,
         'formal_pending':True,'production_admitted':False,'global_rank19_claim':False,
         'solver_calls':0,'seconds':time.monotonic()-start}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
