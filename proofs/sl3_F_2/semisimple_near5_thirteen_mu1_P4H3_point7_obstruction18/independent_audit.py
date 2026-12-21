"""Independent complete rank-case, physical-context and immutable DAG audit."""
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import hashlib,importlib.util,json,time,re
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='3e5098a780c78f07ce94b4325c2ddf02e8775c55f0153143117f36c9f96333bd'
SOURCE='a25f4ce8c2c68ce76879743200beda5284d3c6d8b626d0c649221062b864d70b'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('own7_master_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 # A zero active radical rank leaves at most eleven live original terms;
 # the reviewed all-SEM lower thirteen rules it out. Sylvester then gives
 # p+q<=3. Enumerate exactly these positive integer pairs.
 pairs={(p,q)for p,q in product(range(1,5),repeat=2)if p+q<=3};assert pairs=={(1,1),(1,2),(2,1)}
 assert{tuple(z)for z in d['all3_complete_active_rank_pairs']}==pairs
 part=d['active_rank_pair_negative_partition'];eq={tuple(z)for z in part['double_line']};mixed={tuple(z)for z in part['mixed']}
 assert eq=={(1,1)}and mixed=={(1,2),(2,1)}and not eq&mixed and eq|mixed==pairs
 dd=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18/data.json')
 assert dd['active_rank_pair_1_1_excluded']and len(dd['all5040_ordered_essential_product_cases'])==5040
 assert Counter(z['contradiction']for z in dd['all5040_ordered_essential_product_cases'])=={'FIRST_POINT':3024,'FIRST_TIGHT':1008,'THIRD_POINT':1008}
 md=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_mixed_ranks_obstruction18/data.json');g=md['geometry']
 cert=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_mixed_ranks_obstruction18/certificates.json')
 expected={(z['profile_index'],s,l,tuple(p),w)for z in g['all8_retained_profiles']for s,l,p in product(range(2),range(1,8),g['all7_active_upper_planes'])for w in range(1<<len(z['near_physical_local_inputs']))}
 got={(z['profile_index'],z['line_side'],z['active_line'],tuple(z['active_plane']),z['near_orientation_word'])for z in cert}
 assert len(cert)==len(got)==4704 and got==expected and Counter(z['leaf']for z in cert)=={'LINEAR':4528,'MINOR':176}
 allprofiles={z['profile_index']for z in g['all14_own7_profiles']};kept={z['profile_index']for z in g['all8_retained_profiles']};bad=set(g['FLAG5_excluded_profiles'])
 assert len(allprofiles)==14 and len(kept)==8 and len(bad)==6 and not kept&bad and kept|bad==allprofiles
 counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json');contexts={}
 for z in counts['actual196_center_weight_bounds']:
  key=z['SEM_input'],tuple(sorted(span(z['central_E_basis'])));assert key not in contexts;contexts[key]=z['canonical_profile_class']
  assert z['center_weight_upper']==[8,4,6][z['canonical_profile_class']]
 assert len(contexts)==196 and Counter(contexts.values())=={0:84,1:84,2:28}
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]};assert len(sem)==28
 physical=set()
 for x in sem:
  W={v for v in range(256)if not A.image(x,v)}
  for a,b in combinations(W-{0,x},2):
   E=span([x,a,b])
   if len(E)==8:physical.add((x,tuple(sorted(E))))
 assert physical==set(contexts)
 low={k for k,v in contexts.items()if v==0};trans={(z['SEM_input'],tuple(sorted(span(z['central_E_basis']))))for z in g['all84_actual_transports']}
 assert trans==low and len(trans)==84
 by=d['all28_actual_context_records'];assert len(by)==28 and{z['SEM_input']for z in by}==sem
 for z in by:
  x=z['SEM_input'];assert{tuple(v)for v in z['all3_possible_beta_kernel_spaces']}=={E for a,E in low if a==x}
  assert{tuple(v)for v in z['active_rank_pairs']}==pairs
 roles=set(permutations(range(3)));assert{tuple(r)for r in d['all6_actual_ordered_roles']}==roles;cells=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tau(*(v[r]for r in role))==A.T[i][j][k];cells+=1
 assert cells==3072
 # Follow immutable file pins in mathematical data only; source files and
 # certificate arrays are terminal leaves. Timings/README are never added.
 graph={};checked={};edges=0
 def walkdict(obj):
  if isinstance(obj,dict):
   for k,v in obj.items():
    if isinstance(v,str)and re.fullmatch('[0-9a-f]{64}',v)and isinstance(k,str)and k.startswith(('proofs/','code/','lean/')):
     q=ROOT/k
     if q.is_file():yield k,v
    elif isinstance(v,(dict,list)):yield from walkdict(v)
  elif isinstance(obj,list):
   for v in obj:
    if isinstance(v,(dict,list)):yield from walkdict(v)
 def loadnode(rel,pin):
  nonlocal edges
  assert sha(ROOT/rel)==pin
  if rel in checked:assert checked[rel]==pin;return
  checked[rel]=pin;children=list(walkdict(read(ROOT/rel)))if rel.endswith('/data.json')else[]
  graph[rel]=[a for a,b in children];edges+=len(children)
  for a,b in children:loadnode(a,b)
 rootrel=str((H/'data.json').relative_to(ROOT));loadnode(rootrel,DATA)
 done=set();active=set()
 def visit(v):
  assert v not in active,('dependency cycle',v)
  if v in done:return
  active.add(v)
  for w in graph[v]:visit(w)
  active.remove(v);done.add(v)
 visit(rootrel)
 newdir='semisimple_near5_thirteen_mu1_P4H3_point7'
 for rel in['proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json','proofs/sl3_F_2/flag_near5_exclusion18/data.json']:
  reached=set()
  def reach(v):
   if v in reached:return
   reached.add(v)
   for w in graph.get(v,[]):reach(w)
  reach(rel);assert all(newdir not in v for v in reached)
 assert before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_P4H3_OWN7_COMPLETE_COMPOSITION_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,
  'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,'complete_positive_active_rank_pairs':3,
  'physical_SEM_centers':28,'all_central_contexts':196,'possible_beta_contexts':84,'complete_mixed_cases':4704,
  'all6_role_symmetry_cells':cells,'recursive_immutable_files':len(checked),'recursive_immutable_edges':edges,
  'recursive_math_DAG_acyclic':True,'prior_FLAG_SEM12_ancestors_do_not_use_new_own7':True,
  'primary_bytes_preserved':True,'no_subject_import':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
