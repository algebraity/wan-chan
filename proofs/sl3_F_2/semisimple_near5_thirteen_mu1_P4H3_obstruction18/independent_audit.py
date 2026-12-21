"""Independent complete precise P4/H3 composition and actual central cover."""
from pathlib import Path
from itertools import product,combinations,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='89d770bd692bec56099258165367c0a6a876bd48f101db34d9149fc1f6e356f7'
SOURCE='6ccf511399f94fdf5f2d6d6d05eb4d991956449a003ae3e1195b5689c10d70de'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compositions(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for tail in compositions(n-a,k-1):yield(a,)+tail

def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('complete_P4H3_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 centers={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]};assert len(centers)==28
 actual_contexts=set()
 for x in centers:
  W={v for v in range(256)if not A.image(x,v)};assert len(W)==16
  Es={frozenset(span([x,u,v]))for u,v in combinations(sorted(W),2)if A.rank([x,u,v])==3};assert len(Es)==7
  actual_contexts|={(x,E)for E in Es}
 assert len(actual_contexts)==196
 profiles=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json');canonical=profiles['canonical_profile_classes3'];pc=read(P/'pencil_capacity18/data.json')
 pencilranks={tuple(z['points']):z['rank']for z in pc['pencils']}
 freshprofiles=[];allcomps=list(compositions(10,7));assert len(allcomps)==8008
 for c in canonical:
  E=c['E_basis'];t0=c['center_coordinate'];assert A.lin(E,t0)==64
  floors=[A.rank(A.rows(A.lin(E,t)))for t in range(1,8)]
  pens=[pencilranks[tuple(sorted(A.lin(E,t)for t in range(1,8)if not dot(q,t)))]for q in range(1,8)]
  assert floors==c['point_rank_floors']and pens==c['pencil_rank_floors_by_normal']
  allowed=[]
  for ns in allcomps:
   if any(n>10-r for n,r in zip(ns,pens)):continue
   weights=[sum(n for q,n in enumerate(ns,1)if dot(q,t))for t in range(1,8)]
   if all(a>=b for a,b in zip(weights,floors)):allowed.append((ns,tuple(weights)))
  stored={(tuple(z['first_counts_q1_to7']),tuple(z['all7_point_weights']))for z in c['all_necessary_ten_term_first_profiles']}
  assert set(allowed)==stored and len(allowed)==c['profile_count']
  upper=max(w[t0-1]for ns,w in allowed);assert upper==c['center_weight_upper'];freshprofiles.append((len(allowed),upper))
 assert freshprofiles==[(281,8),(6,4),(21,6)]
 upstream={(z['SEM_input'],frozenset(span(z['central_E_basis']))):z for z in profiles['actual196_center_weight_bounds']}
 assert set(upstream)==actual_contexts
 records=d['all196_beta_zero_context_weight_covers'];assert len(records)==196
 got=set();reasons=Counter();classcensus=Counter();leafweights={4,6,7,8}
 for z in records:
  x=z['SEM_input'];E=z['beta_kernel_E_basis'];key=x,frozenset(span(E));assert key not in got;got.add(key);old=upstream[key]
  k=z['central_class'];upper=z['center_upper'];assert k==old['canonical_profile_class']and upper==old['center_weight_upper']==freshprofiles[k][1]
  t0=next(t for t in range(1,8)if A.lin(E,t)==x)
  floors=[A.rank(A.rows(A.lin(E,t)))for t in range(1,8)]
  pens=[pencilranks[tuple(sorted(A.lin(E,t)for t in range(1,8)if not dot(q,t)))]for q in range(1,8)]
  c=canonical[k];assert floors==c['point_rank_floors']and pens==c['pencil_rank_floors_by_normal']and t0==c['center_coordinate']
  expected_allowed=[w for w in range(4,upper+1)if w!=5];assert z['weights_after_floor_upper_and_no5']==expected_allowed and set(expected_allowed)<=leafweights
  cases=z['all19_disjoint_point_weight_cases'];assert len(cases)==19 and[z['selected_point_weight']for z in cases]==list(range(19))
  for row in cases:
   w=row['selected_point_weight'];reason=row['disjoint_negative_reason']
   expected='actual rank-four point floor'if w<4 else 'standalone central E3 ten-term center upper bound'if w>upper else 'two positive opposite ranks contradict point-five defect'if w==5 else f'complete independently reviewed own-{w} analytic obstruction'
   assert reason==expected
   reasons[reason]+=1
  classcensus[k]+=1
 assert got==actual_contexts and sum(reasons.values())==3724 and classcensus=={0:84,1:84,2:28}
 # Authenticate the complete scoped leaf reviews; fresh leaf replay is a separate gate.
 peers={
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18':'e409779f640c706bb4f6c4b26a0085a0e67368ab7f636544d04ed12b5abb0eba',
 'semisimple_near5_thirteen_mu1_P4H3_tight4_obstruction18':'ec4ff781ead16cdd59ae9a63d19181fe05d22baaf1217d5d5148bfce6ed2dafc',
 'semisimple_near5_thirteen_mu1_P4H3_point6_obstruction18':'fde68995dd48df8d3b82cbde8556ab215c17322510239873122681ec6255dc33',
 'semisimple_near5_thirteen_mu1_P4H3_point7_obstruction18':'d24a3442d7784e2d6a198f30cb298f60dc515b1b3d24070a848eace60b70dc7a',
 'semisimple_near5_thirteen_mu1_P4H3_point8_obstruction18':'3bd33efa0eb11743f3303036bc07a5b5b1d1df0fe8942056743ae54bdda92b5b'}
 for name,pin in peers.items():
  folder=P/name;assert sha(folder/'independent_audit.py')==pin;rr=read(folder/'independent_audit.json')
  assert 'PASS'in rr['status']and sha(folder/'data.json')in rr.values()and sha(folder/'verify.py')in rr.values()
 roles=list(permutations(range(3)));assert d['all6_ordered_roles']==list(map(list,roles));cells=0
 for vs in product([1<<i for i in range(8)],repeat=3):
  for role in roles:assert A.tau(*(vs[i]for i in role))==A.tau(*vs);cells+=1
 assert cells==3072 and d['all28_actual_SEM_inputs']==sorted(centers)
 graph=d['new_dependency_DAG'];active=set();done=set()
 def visit(k):
  assert k not in active
  if k in done:return
  active.add(k)
  for j in graph[k]:assert j in graph;visit(j)
  active.remove(k);done.add(k)
 for k in graph:visit(k)
 active=set();done=set();edges=pinchecks=0
 def descend(path):
  nonlocal edges,pinchecks
  path=path.resolve();assert path not in active,path
  if path in done:return
  active.add(path);obj=read(path)
  for rel,pin in obj.get('immutable_dependencies',{}).items():
   dest=ROOT/rel;assert sha(dest)==pin;pinchecks+=1
   if dest.name=='data.json':edges+=1;descend(dest)
  active.remove(path);done.add(path)
 descend(H/'data.json')
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_MU1_POINT7_P4H3_ANALYTIC_COMPOSITION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  actual_SEM_centers=28,actual_central_contexts=196,class_context_census=dict(classcensus),fresh_ten_compositions_per_class=8008,
  fresh_necessary_profile_counts=[281,6,21],fresh_center_upper_bounds=[8,4,6],disjoint_point_weight_cases=3724,weight_reason_census=dict(reasons),
  complete_beta_one_and_all4_own_weight_reviews_authenticated=True,actual_mode_symmetry_cells=cells,
  actual_immutable_data_DAG_nodes=len(done),actual_data_edges=edges,transitive_pin_checks=pinchecks,
  full_original_factor_scope_reviewed=True,primary_bytes_preserved=True,no_subject_import=True,
  formal_pending=True,other_P3H4_orientation_not_excluded=True,general_SEM13_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
