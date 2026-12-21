"""Agent4 final composition audit; no master/preparation verifier imports.

Fresh multiset enumeration uses repeated-label combinations, actual flat3x3
coefficients and recursively pinned mathematical-data graph inspection.
The already checked subcover leaves are not redundantly replayed here.
"""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement,permutations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='f4b062035d33873de39d23321c068391a7b71394554743bc798e90dd3cba59d8'
SOURCE='58c64bd0a520511870260ddea18403e25b1d96c59b7f62f83df0e85df52b1fa9'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
COVERS=[('semisimple_near5_thirteen_balanced_ten_tight_subcover18','excluded_profiles60',60),
 ('semisimple_near5_thirteen_balanced_ten_near_subcover18','excluded_profiles24',24),
 ('semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18','excluded_profiles78',78),
 ('semisimple_near5_thirteen_balanced_ten_full_output_subcover18','excluded_profiles30',30),
 ('semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18','excluded_profiles63',63),
 ('semisimple_near5_thirteen_balanced_ten_profile22_SEM_six18','excluded_profiles6',6),
 ('semisimple_near5_thirteen_balanced_ten_odd_subcover18','excluded_profiles30',30),
 ('semisimple_near5_thirteen_balanced_ten_hard_domains_subcover18','excluded_profiles18',18)]
REDUCTIONS=['semisimple_near5_thirteen_balanced_point_lower8_18',
 'semisimple_near5_thirteen_balanced_point8_obstruction18','semisimple_near5_thirteen_nine_obstruction18',
 'semisimple_near5_thirteen_balanced_point_upper10_18','semisimple_near5_thirteen_balanced_ten_normal_forms18',
 'semisimple_minimal12_exclusion18','flag_near5_exclusion18']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
ap=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(ap)==ACT
sp=importlib.util.spec_from_file_location('agent4_balanced_master_actual',ap)
A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
def acyclic(edges):
 nodes={v for e in edges for v in e};done=set()
 while nodes-done:
  new={v for v in nodes-done if all(a in done for a,b in edges if b==v)}
  assert new,'cyclic mathematical dependency graph';done|=new
 return len(nodes)
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=read(HERE/'data.json');assert d['source_sha256']==SOURCE
 deps=d['immutable_dependencies'];assert len(deps)==88
 for rel,pin in deps.items():assert sha(ROOT/rel)==pin,rel
 expected={};rootpaths=[]
 def bind(path,pin=None):
  rel=str(path.relative_to(ROOT));h=sha(path)
  if pin is not None:assert h==pin
  if rel in expected:assert expected[rel]==h
  expected[rel]=h
 for name in REDUCTIONS+[r[0]for r in COVERS]:
  packet=read(P/name/'data.json')
  bind(P/name/'data.json');bind(P/name/'verify.py')
  for key in ('dependencies','immutable_dependencies','immutable_dependency_sha256'):
   for rel,pin in packet.get(key,{}).items():bind(ROOT/rel,pin)
  cp=P/name/'certificates.json'
  if cp.exists():
   bind(cp)
   if 'certificates_sha256'in packet:assert sha(cp)==packet['certificates_sha256']
  rp=ROOT/'results/sl3_F_2'/name/'parent_audit.json';root=read(rp)
  assert 'PASS'in root['status']and root.get('global_rank_claim')is None
  assert root.get('production_admitted',False)is False
  bind(rp);rootpaths.append(str(rp.relative_to(ROOT)))
  for f,pin in root.get('pins',{}).items():
   fp=P/name/f
   if fp.exists():assert sha(fp)==pin
 assert d['reviewed_root_replays']==rootpaths and len(rootpaths)==15
 query=P/'semisimple_near5_thirteen_ten_completion_query18'
 for name in ('input.json','prepare.py','query.py','verify.py'):bind(query/name)
 prep=ROOT/'results/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18/parent_preparation_audit.json'
 prepdata=read(prep);assert 'PASS'in prepdata['status']and prepdata['full_case_cover_refuted']is False
 bind(prep);assert expected==deps
 D=read(query/'input.json');W=[1,4,64,128]
 assert D['W_basis']==W and D['regular_pair']==[133,197]
 assert A.span(W)==A.radical(64)and A.rank(A.rows(64))==4
 point=[A.rank(A.rows(A.lin(W,v)))for v in range(1,16)]
 flag=[v for v in range(1,16)if not any(A.mul(A.mat(A.lin(W,v)),A.mat(A.lin(W,v))))]
 assert point==D['point_floors15']and flag==D['FLAG_locals']==[1,2,7]
 catalogue=read(P/'pencil_capacity18/data.json');pmap={tuple(r['points']):r for r in catalogue['pencils']}
 actualplanes={tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)}
 pencils=D['all35_actual_pencil_records'];assert len(pencils)==35
 assert {tuple(r['local_points'])for r in pencils}==actualplanes
 for r in pencils:
  phys=tuple(sorted(A.lin(W,v)for v in r['local_points']));old=pmap[phys]
  assert r['physical_points']==list(phys)and r['lower']==old['rank']and r['witness']==old['witness']
  assert r['zero_covectors']==[q for q in range(1,16)if all(not A.dot(q,v)for v in r['local_points'])]
 groups=[[q for q in range(1,16)if(A.dot(q,4),A.dot(q,11))==pair]for pair in ((1,0),(1,1),(0,1))]
 assert all(len(g)==4 for g in groups)
 a=list(combinations_with_replacement(range(4),5));b=list(combinations_with_replacement(range(4),3))
 assert len(a)==56 and len(b)==20
 stages=Counter(total=0,point_failures=0,pencil_failures=0,FLAG5_failures=0);retained=[]
 for ca,cb,cc in product(a,a,b):
  ns=[0]*15
  for g,ms in zip(groups,(ca,cb,cc)):
   for label in ms:ns[g[label]-1]+=1
  assert sum(ns)==13
  weights=[sum(n*A.dot(q,v)for q,n in enumerate(ns,1))for v in range(1,16)]
  assert [weights[v-1]for v in (4,11,15)]==[10,8,8]
  stages['total']+=1
  if any(w<rho for w,rho in zip(weights,point)):stages['point_failures']+=1;continue
  if any(13-sum(ns[q-1]for q in r['zero_covectors'])<r['lower']for r in pencils):stages['pencil_failures']+=1;continue
  if any(weights[v-1]==5 for v in flag):stages['FLAG5_failures']+=1;continue
  retained.append(ns)
 retained.sort();assert len(retained)==len({tuple(ns)for ns in retained})==309
 profiles=[[q for q,n in enumerate(ns,1)for _ in range(n)]for ns in retained]
 assert retained==D['selected_profile_counts309']and profiles==D['selected_profiles309']
 assert dict(stages)==D['complete_profile_count_stages']==d['complete_profile_count_stages']
 assert dict(stages)=={'total':62720,'point_failures':58837,'pencil_failures':3184,'FLAG5_failures':390}
 covered=set();assert len(d['disjoint_profile_subcovers'])==8
 for (name,key,n),branch in zip(COVERS,d['disjoint_profile_subcovers']):
  members=read(P/name/'data.json')[key]
  assert branch=={'package':name,'profiles':members,'profile_count':n,'outside_frames':168,'all_full_factor_lifts_retained':True}
  assert len(members)==len(set(members))==n and not covered&set(members)
  covered|=set(members)
 assert covered==set(range(309))
 normal=D['canonical_outside_normal_form'];ann={c for c in range(256)if all(not A.dot(c,w)for w in W)}
 frame_expected={frozenset(bs)for bs in combinations(sorted(ann-{0}),5)if A.lin(bs,31)==0 and A.rank(bs)==4}
 frames=normal['all168_binary_fiveframe_records'];seen=set()
 for f in frames:
  bs=f['full_B_columns5'];us=f['canonical_u_columns5'];seen.add(frozenset(bs))
  assert len(bs)==len(set(bs))==5 and A.lin(bs,31)==0 and A.rank(bs)==4 and set(bs)<=ann
  assert len(us)==5 and all(u in ann for u in us)
  assert [A.lin(bs,sum(((u>>i)&1)<<j for j,u in enumerate(us)))for i in range(8)]==A.rows(64)
 assert len(frames)==len(seen)==len(frame_expected)==168 and seen==frame_expected
 tau=sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3));assert tau==D['actual_tau512']
 for perm in permutations(range(3)):
  for i,j,k in product(range(8),repeat=3):
   vals=(1<<i,1<<j,1<<k);assert A.tr(*vals)==A.tr(*(vals[t]for t in perm))
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 norms=D['all28_actual_SEM_normalizations'];assert len(norms)==28 and {r['point']for r in norms}==sem
 for r in norms:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert {A.lin(im,v)for v in A.span(W)}==A.radical(r['point'])
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert d['selected_point_reduction']=={'lower':8,'upper':10,'excluded':[8,9],'remaining':10}
 edges={tuple(e)for e in d['semantic_dependency_DAG']};assert len(edges)==len(d['semantic_dependency_DAG']);acyclic(edges)
 for i in (6,7):
  assert ('FLAG_full_live14_capacity_bounds',f'full_coordinate_subcover{i}')in edges
  assert ('balanced_regular_inside9_bounds',f'full_coordinate_subcover{i}')in edges
 # Inspect actual mathematical-data pins recursively, independently of the
 # deliberately coarser semantic presentation graph.
 seen=set();math_edges=set();todo=REDUCTIONS+[r[0]for r in COVERS]
 while todo:
  name=todo.pop()
  if name in seen:continue
  seen.add(name);packet=read(P/name/'data.json')
  for key in ('dependencies','immutable_dependencies','immutable_dependency_sha256'):
   for rel in packet.get(key,{}):
    parts=Path(rel).parts
    if len(parts)>=4 and parts[:2]==('proofs','sl3_F_2')and parts[3]=='data.json'and parts[2]!=name:
     math_edges.add((name,parts[2]));todo.append(parts[2])
 assert HERE.name not in seen and len(seen)==51 and len(math_edges)==123;acyclic(math_edges)
 assert d['full_profile_frame_cases']==D['parameter_cases']==309*168==51912
 assert d['full_free_factor_coordinates']==D['independent_factor_bits']==13*(7+7+4)+14==248
 assert [d[k]for k in ('actual_SEM_inputs','selected_modes','mode_permutations_checked','balanced_selected_instances')]==[28,3,6,84]
 assert d['SEM12_closure_depends_on_balanced_SEM13']is False and d['nonbalanced_SEM13_cases_excluded']is False
 assert d['global_minimum_six_claim']is False and d['solver_result_used_as_premise']is False
 assert d['extension_field_claim']is False and d['global_rank_claim']is None and d['formal_pending']is True
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_COMPLETE_BALANCED_SEM13_COMPOSITION_PASS_LEAN_PENDING','data_sha256':DATA,
      'primary_source_sha256':SOURCE,'independent_source_sha256':sha(HERE/'independent_audit.py'),
      'actual_helper_sha256':ACT,'immutable_dependency_pins_checked':len(deps),'completed_root_records_checked':15,
      'fresh_profile_count_stages':dict(stages),'disjoint_subcover_sizes':[z[2]for z in COVERS],
      'exact_profile_union':309,'complete_outside_frames':168,'full_profile_frame_cases':51912,
      'retained_full_factor_coordinates':248,'all_actual_SEM_transports':28,'SEM_transport_cells':14336,
      'actual_mode_permutations':6,'mode_tensor_cells':3072,'balanced_selected_instances':84,
      'recursive_mathematical_data_nodes':51,'recursive_mathematical_data_edges':123,'recursive_dependency_graph_acyclic':True,
      'FLAG14_and_REGinside9_dependencies_explicit':True,'master_is_not_its_own_ancestor':True,
      'no_master_or_prepare_verifier_import':True,'complete_linked_leaf_replays_reused_as_reviewed_premises':True,
      'all_full_lifts_zeros_repeats_retained':True,'nonbalanced_cases_excluded':False,
      'frozen_primary_files_and_receipt_unchanged':True,'solver_result_used_as_premise':False,
      'extension_field_claim':False,'formal_pending':True,'global_certified_interval':[18,19],
      'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
