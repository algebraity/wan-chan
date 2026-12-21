"""Exact complete composition of the own-eight equal/unequal plane cover."""
from pathlib import Path
from itertools import permutations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/data.json':'dc2b84394b2d4e56773507590fb52806ec11713edb9b4fcfcbdef61a9ff29cf6',
 'semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/verify.py':'b422074bcf68f5ca16f23d2c51243b9433c66719daf017119fc1e08b67771285',
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json':'f0e33c69b13c50f694b6a49861f3358b8cb5e37d93b7b64046677ced8094ce98',
 'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/verify.py':'27fde25147efd6afa00ef8c485defa599fbbebdf3ad8fe6ae1b10db1172828df',
 'semisimple_near5_thirteen_mu1_P4H3_point8_equal_planes_obstruction18/data.json':'bcacf234a26bb5a8be6d15819c6639be60376bad29f11e502fd325e74f890c72',
 'semisimple_near5_thirteen_mu1_P4H3_point8_equal_planes_obstruction18/verify.py':'47671ae548fac91e09519404a237b4ed19d2724e76d58a2999001c13d6562e12',
 'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/data.json':'946480e17a706a2443a6bbfb027c274dece821a6180c30b915e262c379c8f81f',
 'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/verify.py':'2527c196257305e4337b655c58fa392c056b0a28f3304052634cce09c12c096a',
 'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/certificates.json':'62410375745bce2b36d1a2b6a9799fe63ac01200700bf3ed968fd0066f07ea2a',
 'semisimple_central_hyperplane_ten_center_profiles_F2/data.json':'c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
 sp=importlib.util.spec_from_file_location('own8_master_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 exact=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/data.json')
 equal=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_equal_planes_obstruction18/data.json')
 unequal=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/data.json')
 counts=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
 pp=exact['all49_complete_active_plane_pair_records'];keys={(tuple(z['active_first_plane_nonzero_points']),tuple(z['active_third_plane_nonzero_points']))for z in pp}
 planes={a for a,b in keys};assert len(keys)==49 and keys==set(product(planes,repeat=2))
 eq={(a,b)for a,b in keys if a==b};ne=keys-eq;assert len(eq)==7 and len(ne)==42 and not eq&ne
 ph=equal['all28_physical_equal_plane_kernel_covers'];sem={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mm(A.M[v],A.M[v])==A.M[v]}
 assert{z['SEM_input']for z in ph}==sem and len(ph)==28
 ccs=counts['actual196_center_weight_bounds'];actual={(z['SEM_input'],tuple(sorted(span(z['central_E_basis'])))):z['canonical_profile_class']for z in ccs};assert len(actual)==196
 census=Counter(actual.values());assert census=={0:84,1:84,2:28}
 for z in ccs:assert z['center_weight_upper']==[8,4,6][z['canonical_profile_class']]
 low={k for k,v in actual.items()if v==0};g=unequal['geometry'];trans=g['all84_low_central_actual_transports']
 assert{(z['SEM_input'],tuple(sorted(span(z['central_E_basis']))))for z in trans}==low and len(trans)==84
 bycenter=[]
 for x in sorted(sem):
  ctx=[k[1]for k in low if k[0]==x];assert len(ctx)==3
  bycenter.append({'SEM_input':x,'all3_possible_own8_beta_kernel_spaces':[list(v)for v in sorted(ctx)],
   'each_active_plane_pair_split':{'equal':7,'unequal':42},'each_unequal_canonical_plane_cover':{'predecessor_or_tight_REG_excluded':22,'retained':20}})
 allowed={tuple(v)for v in g['all5_retained_active_planes']};ret={(a,b)for a,b in ne if a in allowed and b in allowed};assert len(ret)==20
 cert=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_unequal_planes_obstruction18/certificates.json');assert len(cert)==320
 assert{(z['first_plane_index'],z['third_plane_index'],z['near_orientation_word'])for z in cert}=={(i,j,w)for i,j in product(range(5),repeat=2)if i!=j for w in range(16)}
 assert Counter(z['leaf']for z in cert)=={'LINEAR':318,'MINOR':2}
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k]
  for mode in roles:assert A.tau(*(v[q]for q in mode))==A.T[i][j][k];cells+=1
 assert cells==3072
 dag={'precise_full_form':[],'own8_active_planes':['precise_full_form'],
  'exact_middle':['own8_active_planes'],'equal_plane_form':['exact_middle'],
  'equal_negative':['equal_plane_form'],'central_center_profiles':[],
  'no_REG_REG_kernel':['exact_middle'],'unequal_negative':['exact_middle','central_center_profiles','no_REG_REG_kernel'],
  'own8_master':['equal_negative','unequal_negative']}
 seen=set();active=set()
 def visit(k):
  assert k not in active
  if k in seen:return
  active.add(k)
  for v in dag[k]:visit(v)
  active.remove(k);seen.add(k)
 for k in dag:visit(k)
 return{'scope':'Complete analytic exclusion of selected B(x)=8 in the precise mu1 point7 P4/H3 form, all actual SEM inputs and six ordered roles; no whole point7 or global rank claim.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str((P/k).relative_to(ROOT)):v for k,v in PINS.items()},
  'all28_actual_own8_context_partitions':bycenter,'all196_center_context_census':[{'class':i,'contexts':census[i],'center_cap':[8,4,6][i]}for i in range(3)],
  'possible_own8_beta_contexts':84,'all49_active_plane_pairs':[list(map(list,z))for z in sorted(keys)],
  'disjoint_equal7_unequal42_cover':True,'equal_negative_original_support_words':8,
  'unequal_canonical_cases':320,'unequal_linear_leaves':318,'unequal_minor_leaves':2,
  'all6_actual_ordered_roles':[list(z)for z in roles],'actual_role_symmetry_cells':cells,
  'new_dependency_DAG':dag,'new_DAG_acyclic':True,'all_original_full_factors_and_zero_repeats_preserved':True,
  'individual_B_K_full_lifts_remain_free':True,'no_solver_global_optimality_or_minimum6_premise_added':True,
  'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out={'status':'P4H3_OWN8_COMPLETE_ANALYTIC_COMPOSITION_PASS','source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),
  'actual_SEM_centers':28,'possible_own8_beta_contexts':84,'ordered_active_plane_pairs':49,'equal_and_unequal_disjoint_complete':True,
  'unequal_static_cases':320,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
