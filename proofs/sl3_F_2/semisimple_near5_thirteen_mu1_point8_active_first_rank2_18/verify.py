"""Complete other-point8 active-first-line exclusion in precise mu1 SEM13."""
from pathlib import Path
from itertools import product,permutations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_one_two_full_obstruction18':('8eaa5c5a0d1ddfc2238312462c905e0d755d52318b030fad3ff442f82c7376ca','ac743b173825c8214b70ac23c5b25e442f24e2cc63d629effd1fae437199be67'),
 'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18':('50431341d65633bfbb02980c51b04b4d269a752a34aef8a799332c29957325eb','36b5abba6bb2a83406e46cb9795dc743578b211ab77100f9233eeb4115e1b7f5'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_H_rank2_obstruction18':('bdbf53655e7a928a7379fa9f7f715026e70a013348b42f08e7b0dc106bf41093','2be9fabf117ffbf2e503c953a32c705f3da41859f5c9023c9a88b352e2363431'),
 'semisimple_near5_thirteen_mu1_double_line_obstruction18':('6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358','713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('point8_firstline_graph',gp);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 get=lambda n:read(P/n/'data.json')
 assert get('semisimple_near5_thirteen_mu1_point8_P3H5_one_two_full_obstruction18')['complete_precise_P3H5_active_one_two_point8_excluded']
 assert get('semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18')['complete_precise_P4H4_active_one_two_point8_excluded']
 assert get('semisimple_near5_thirteen_mu1_point8_P3H5_H_rank2_obstruction18')['entire_mu1_otherpoint8_active_1_3_excluded']
 pairs=[(a,b)for a,b in product(range(1,5),repeat=2)if a+b<=4];assert pairs==[(1,1),(1,2),(1,3),(2,1),(2,2),(3,1)]
 support=[]
 for p,b in product(range(6),range(1,4)):
  h=8-p
  if h>5:why='active_first_line_forces_too_many_original_A_H_radical_zeros'
  elif b==1:why='complete_generic_mu1_two_active_line_negative'
  elif h<2+b:why='full_defect_first_rank_at_least2_plus_selected_H_radical_rank_exceeds_H'
  elif b==2:
   assert(p,h)in((3,5),(4,4));why='complete_P3H5_negative'if p==3 else'complete_P4H4_negative'
  else:assert(p,h,b)==(3,5,3);why='reviewed_P3H5_full_H_rank2_countfree_G_lower9_negative'
  support.append({'original_P_weight':p,'original_H_weight':h,'active_first_radical_rank':1,'active_selected_second_radical_rank':b,'complete_negative_reason':why})
 assert len(support)==18
 formpath=P/'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18/data.json';rel=str(formpath.relative_to(ROOT));assert sha(formpath)==graph['allpins'][rel]
 maps=read(formpath)['all28_actual_SEM_transports'];centers=sorted(tr['SEM_input']for tr in maps);assert len(set(centers))==28
 spec=importlib.util.spec_from_file_location('point8_firstline_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A);roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vv[p]for p in role))==A.tr(*vv);cells+=1
 for x in centers:assert len(set(A.radical(x)))==16 and any(A.mul(A.mat(x),A.mat(x)))
 return dict(scope='Precise mu1 sourceA5/selectedB13/otherC8 requires active original A radical rank>=2. Only ordered active(A,B) pairs(2,1),(2,2),(3,1) remain.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all6_positive_defect_admissible_original_active_rank_pairs=list(map(list,pairs)),
  all18_complete_active_first_line_support_rank_negatives=support,all28_actual_SEM_centers=centers,all6_ordered_factor_roles=list(map(list,roles)),actual_factor_symmetry_coefficient_checks=cells,
  direct_mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  complete_active_one_two_otherpoint8_excluded=True,complete_active_first_rank_one_otherpoint8_excluded=True,
  active_original_first_radical_rank_lower=2,remaining_ordered_active_first_selected_second_rank_pairs=[[2,1],[2,2],[3,1]],
  selected_own_B_point_weight_unrestricted=True,all_original_full_factors_lifts_repeated_and_projected_zero_products_retained=True,
  entire_otherpoint8_not_excluded=True,general_SEM13_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='PRECISE_MU1_OTHER_POINT8_ACTIVE_FIRST_RADICAL_RANK_AT_LEAST2_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),support_rank_cases=18,actual_SEM_centers=28,
  dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
