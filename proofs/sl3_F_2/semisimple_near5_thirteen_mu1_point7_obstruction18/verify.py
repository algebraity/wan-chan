"""Complete other-point-seven mu1 analytic composition; not own-B-point-seven."""
from pathlib import Path
from itertools import product
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),
 'semisimple_near5_thirteen_nonzero_relation_refinements18':('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 'semisimple_near5_thirteen_mu1_double_line_obstruction18':('6595a02c0cb2576e1db6d056afceffe0ca2919c7b60fd9cfcf90975bcbff8358','713b1f5902c190a45a24e46d9b9a61e2667063ccc16cc595eb3a5ee3b01ca65c'),
 'semisimple_near5_thirteen_point7_one_two_reduction18':('71e39db4334428755a3be06900a40c2bbb25c19a639258851fa57c73a6a7a65a','90b2b84da51d13ff1ecae2120ccde384886d9b0e1116bfe578c0b63bacbca5fa'),
 'semisimple_near5_thirteen_mu1_H3_beta_one_obstruction18':('300b6141f4b0bedb8bc1588a8b4d7e682a2c02eb031ac0ae9cf031debb1f57a3','525087b0a7aac5eb281e99fcf1e69747a08eae8debef38e82b17f22e5ecba960'),
 'semisimple_central_hyperplane_lower9_F2':('a24702175a55b2cb9d0ff33d81acef6830671ad60855dd94281606b16cf2c025','d4f6125f498d7044a604df1b7a232032ac5d1b1ed8eb9c079af5042df4424908'),
 'semisimple_near5_thirteen_mu1_P4H3_obstruction18':('89d770bd692bec56099258165367c0a6a876bd48f101db34d9149fc1f6e356f7','6ccf511399f94fdf5f2d6d6d05eb4d991956449a003ae3e1195b5689c10d70de'),
 'semisimple_near5_thirteen_mu1_P3H4_obstruction18':('585ae4031fe4d7a6ab60d3b089ead0553e71b48ef7388aecdb17356f8742162a','e7eb62b464abc3b7dc67eed95e54815fcfe1317d6d18f861b72fd67e32eec143')}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 dag={};allpins=dict(pins);active=set();done=set()
 def visit(rel):
  assert rel not in active,rel
  if rel in done:return
  active.add(rel);deps=read(ROOT/rel).get('immutable_dependencies',{});children=[]
  for p,h in deps.items():
   assert sha(ROOT/p)==h,p
   if p in allpins:assert allpins[p]==h,p
   allpins[p]=h
   if p.endswith('/data.json'):children.append(p);visit(p)
  dag[rel]=sorted(children);active.remove(rel);done.add(rel)
 for n in PACKAGES:visit(str((P/n/'data.json').relative_to(ROOT)))
 p3=read(P/'semisimple_near5_thirteen_mu1_P3H4_obstruction18/data.json');assert p3['complete_precise_P3H4_excluded']
 p4=read(P/'semisimple_near5_thirteen_mu1_P4H3_obstruction18/data.json');assert len(p4['all196_beta_zero_context_weight_covers'])==196
 rows=[]
 for p,a,b in product(range(1,6),range(5),range(5)):
  h=7-p
  if p==1:why='unit_outside_relation_would_make_an_original_full_B_factor_zero'
  elif h<3:why='full_defect_at_least2_forces_inside_support_at_least3'
  elif a==0 or b==0:why='mu1_both_active_opposite_radical_ranks_positive'
  elif a+b>3:why='seven_term_rank4_matrix_defect_at_most3'
  elif(a,b)==(1,1):why='complete_two_active_line_obstruction'
  elif(a,b)==(1,2):why='complete_P3H4_negative'if(p,h)==(3,4)else'complete_one_two_support_reduction_requires_P3H4'
  else:
   assert(a,b)==(2,1)
   why='complete_common_line_beta_split_then_P4H3_negative'
  rows.append({'outside_P_weight':p,'inside_H_weight':h,'active_A_radical_rank':a,'active_B_radical_rank':b,'disjoint_negative_reason':why})
 assert len(rows)==125
 common=[]
 for p,beta in product(range(1,6),range(2)):
  h=7-p
  if p==1:why='unit_original_outside_relation'
  elif h<3:why='inside_defect_support_floor3'
  elif beta:why='complete_generic_common_H_beta_one_obstruction'
  elif h>=5:why='central_Eprime_lower9_forces_H_at_most4'
  elif h==4:
   assert p==3 and (5-p)+4==6
   why='central_nine_term_center_tight4_gives_six_C_radical_zeros'
  else:
   assert(p,h)==(4,3);why='complete_precise_P4H3_negative'
  common.append({'outside_P_weight':p,'inside_H_weight':h,'common_H_beta_x':beta,'complete_negative_reason':why})
 assert len(common)==10
 centers=sorted({r['SEM_center_x']for r in p3['all252_actual_commonpoint_complete_weight_covers']});assert len(centers)==28
 return dict(scope='Complete precise SEM13 mu1 OTHER-C-point7 exclusion with sourceApoint5 and selectedBradicalLive13. Selected ownBpoint is unrestricted and separately covered inside the orientation masters.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all125_original_support_active_rank_cases=rows,all10_common_H_line_support_beta_cases=common,
  all28_original_SEM_centers=centers,all6_ordered_factor_roles=p3['all6_ordered_factor_roles'],
  actual_immutable_data_dependency_DAG=dag,actual_dependency_data_nodes=len(dag),actual_dependency_edges=sum(map(len,dag.values())),
  all_transitive_immutable_file_pins=allpins,actual_dependency_DAG_acyclic=True,
  complete_other_C_point7_mu1_excluded=True,selected_own_B_point_not_fixed=True,
  all_original_full_factors_projected_zeros_repeats_and_lifts_retained=True,
  other_mu1_points_at_least8_and_zero_mu_high_support_remain_separate=True,
  general_SEM13_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_PRECISE_SEM13_MU1_OTHER_POINT7_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_support_rank_cases=125,complete_common_line_cases=10,actual_dependency_data_nodes=d['actual_dependency_data_nodes'],actual_dependency_edges=d['actual_dependency_edges'],
  transitive_file_pins=len(d['all_transitive_immutable_file_pins']),seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
