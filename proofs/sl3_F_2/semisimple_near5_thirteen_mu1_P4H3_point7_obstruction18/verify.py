"""Immutable complete composition of precise P4/H3 own-seven negatives."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent
PACKAGES={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18':('1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa','2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5'),
 'semisimple_minimal12_exclusion18':('025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945','77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'),
 'flag_near5_exclusion18':('a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d','7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad'),
 'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18':('066f2263c4c2422a408279aa01a30b4b60028406f679f9771dd62d2e0fdf5192','4dd76b148975c602b78499fdd3ba642d81d5ec75c07c3684142e4f8e3853196a'),
 'semisimple_near5_thirteen_mu1_P4H3_point7_mixed_ranks_obstruction18':('6aef7636b4ff03d6622082943eaf0a0fda46535284ca5f82b1e96b573f6fedb2','f81ef7f579ecce4a1d924ff03b77ffc70a6c239992f3ecde78db1c57fd3919eb'),
 'semisimple_central_hyperplane_ten_center_profiles_F2':('c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026','939797e45e96fd6c56f23082b9bb7a12f6ffadb85ba0db614e1e93e74beb9ccd')}
CERT='3c4efaf1995bcdcf9c0a20d0cfedcf2337adb449fbd8602e75e426908ebed46c'
HELPER='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def compute():
 pins={f'proofs/sl3_F_2/{n}/{f}':h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 cp=P/'semisimple_near5_thirteen_mu1_P4H3_point7_mixed_ranks_obstruction18/certificates.json';pins[str(cp.relative_to(ROOT))]=CERT
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELPER
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('own7_master_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d1=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_double_line_obstruction18/data.json')
 dm=read(P/'semisimple_near5_thirteen_mu1_P4H3_point7_mixed_ranks_obstruction18/data.json');g=dm['geometry']
 rankpairs=[list(v)for v in product(range(1,4),repeat=2)if sum(v)<=3];assert rankpairs==[[1,1],[1,2],[2,1]]
 assert d1['active_rank_pair_1_1_excluded']and len(d1['all5040_ordered_essential_product_cases'])==5040
 ps=d1['all5040_ordered_essential_product_cases'];assert len({(r['offset_m'],r['H_first_alpha'],r['K_first_line'],tuple(r['all3_original_R_first_covectors']))for r in ps})==5040
 assert Counter(r['contradiction']for r in ps)=={'FIRST_POINT':3024,'FIRST_TIGHT':1008,'THIRD_POINT':1008}
 expected={(r['profile_index'],s,l,tuple(p),w)for r in g['all8_retained_profiles']for s,l,p in product(range(2),range(1,8),g['all7_active_upper_planes'])for w in range(1<<len(r['near_physical_local_inputs']))}
 cert=read(cp);keys={(r['profile_index'],r['line_side'],r['active_line'],tuple(r['active_plane']),r['near_orientation_word'])for r in cert}
 assert len(cert)==len(keys)==len(expected)==4704 and keys==expected
 assert Counter(r['leaf']for r in cert)=={'LINEAR':4528,'MINOR':176}
 assert{r['profile_index']for r in g['all14_own7_profiles']}==set(g['FLAG5_excluded_profiles'])|{r['profile_index']for r in g['all8_retained_profiles']}
 assert not set(g['FLAG5_excluded_profiles'])&{r['profile_index']for r in g['all8_retained_profiles']}
 counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
 ctx={(r['SEM_input'],tuple(sorted(span(r['central_E_basis'])))):r['canonical_profile_class']for r in counts['actual196_center_weight_bounds']}
 assert len(ctx)==196 and Counter(ctx.values())=={0:84,1:84,2:28}
 possible={k for k,v in ctx.items()if v==0};assert{(r['SEM_input'],tuple(sorted(span(r['central_E_basis']))))for r in g['all84_actual_transports']}==possible
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)};assert len(sem)==28
 assert{r['SEM_input']for r in g['all84_actual_transports']}==sem
 bycenter=[]
 for x in sorted(sem):
  cc=[list(k[1])for k in sorted(possible)if k[0]==x];assert len(cc)==3
  bycenter.append(dict(SEM_input=x,all3_possible_beta_kernel_spaces=cc,active_rank_pairs=rankpairs))
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vs=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vs[t]for t in role))==A.tr(*vs);cells+=1
 assert cells==3072
 dag={'FLAG_no5':[],'SEM_live13':['FLAG_no5'],'precise_P4H3':[],
  'active_positive_and_sum3':['SEM_live13','precise_P4H3'],'standalone_central_E10':[],
  'central_first_profiles':['standalone_central_E10'],'double_line_negative':['precise_P4H3'],
  'mixed_rank_negative':['precise_P4H3','central_first_profiles','FLAG_no5'],
  'own7_master':['active_positive_and_sum3','double_line_negative','mixed_rank_negative']}
 done=set();stack=set()
 def visit(k):
  assert k not in stack
  if k in done:return
  stack.add(k)
  for j in dag[k]:visit(j)
  stack.remove(k);done.add(k)
 for k in dag:visit(k)
 return dict(scope='Complete analytic exclusion of selected B(x)=7 in precise mu1 point7 P4/H3; no wholeP4H3 or global rank claim.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all3_complete_active_rank_pairs=rankpairs,
  active_rank_pair_negative_partition={'double_line':[[1,1]],'mixed':[[1,2],[2,1]]},
  all28_actual_context_records=bycenter,possible_beta_contexts=84,all6_actual_ordered_roles=list(map(list,roles)),actual_mode_symmetry_cells=cells,
  complete_center7_profiles=14,disjoint_FLAG5_excluded_profiles=g['FLAG5_excluded_profiles'],mixed_retained_profiles=8,
  complete_double_line_cases=5040,complete_mixed_cases=4704,mixed_original_linear_duals=4528,mixed_product_minor_leaves=176,
  new_dependency_DAG=dag,new_DAG_acyclic=True,all_full_original_lifts_zeros_repeats_preserved=True,
  individual_original_B_K_lifts_free=True,formal_pending=True,solver_calls=0,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P4H3_OWN7_COMPLETE_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  active_rank_pairs=3,SEM_inputs=28,beta_contexts=84,mixed_cases=4704,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
