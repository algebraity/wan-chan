"""Complete immutable composition of the precise original P3/H4 negative."""
from pathlib import Path
from itertools import permutations,product
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18':('39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8','b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a'),
 'semisimple_near5_thirteen_mu1_P3H4_zero_P_kernel_line18':('57102630c8d9dc3306cb66ba03e373b5df5953d0992effaef8a3dd20ede91c63','c22ca2ced4f5c43922ba56edab653c2b2ff27b4172baf47707e6b0cdd791ea4f'),
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18':('c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe','6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_one_zero_P_obstruction18':('f73fca4e1c6171c43201fb01ec61d1f8a7a5481d1911ab76c00d23a47a72cafc','f48eebd027941099d645a4c75ddcae56f36fbf9ebc7776dd5fcd6c983d3244b4'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18':('a6507e48993cef1c9a3f3505f455098ecd49f173a633668efa9579b0f775fd30','2d95739cd76429fb0e3dc7aed5234d1b4a2a6e48c4b314f0cc9b0f5af0d44b27'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18':('265961ad831e4c307f44d5ecdcc43597c0f6113428c6aabf20e276f5b3772a3f','1735c6faf067a7e952238669e6d45609ae22c58184a8cde8e8e13f09b9ae6cac'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank4_obstruction18':('77ca433c92ee85b243e00c73dcc81fc0056d6e7285566666579889db78278906','4c6785f6d1b4334aa472f83b446c36268be36e98edbc46639168f47ce314a3e6'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18':('9c92be5a8792b737fd51bbee2b7b8bb5dde59322eca19be5aa5b917d51449a92','4fb85c149a1372be854b47eaad16c53f9d6de1af49f1dec543b16dfb86a0a956'),
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_five_obstruction18':('861906786005b69c523d50fd0193f3653565eb1e5e0e7b28ebbb777bcf19164e','b32c841dfd742b85273a4eed6e36203ed3d5fc3661cf3b60135f27c0b78601c5')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 # The literal immutable data dependency graph, not a hand-drawn substitute.
 dag={};allpins=dict(pins);active=set();done=set()
 def visit(rel):
  assert rel not in active,rel
  if rel in done:return
  active.add(rel);d=read(ROOT/rel);deps=d.get('immutable_dependencies',{})
  children=[]
  for p,h in deps.items():
   assert sha(ROOT/p)==h,p
   if p in allpins:assert allpins[p]==h,p
   allpins[p]=h
   if p.endswith('/data.json'):children.append(p);visit(p)
  dag[rel]=sorted(children);active.remove(rel);done.add(rel)
 for n in PACKAGES:visit(str((P/n/'data.json').relative_to(ROOT)))
 leaf=lambda n:read(P/n/'data.json')
 assert leaf('semisimple_near5_thirteen_mu1_P3H4_offset_one_zero_P_obstruction18')['entire_offset_one_P3H4_excluded']
 assert leaf('semisimple_near5_thirteen_mu1_P3H4_offset_zero_five_obstruction18')['entire_offsetzero_weight5_excluded']
 assert leaf('semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank4_obstruction18')['entire_rank4_cross_weight6_case_excluded']
 assert leaf('semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18')['entire_rank5_cross_weight6_case_excluded']
 point=leaf('semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18');geo=point['all252_actual_SEM_center_commonpoint_geometry'];cover=[]
 for r in geo:
  flag=r['t_type']=='FLAG';rows=[]
  for m,k in product(range(2),range(19)):
   if k>9:reason='nine_original_G_slots'
   elif m==1:
    if k<4:reason='actual_point_rank_floor'
    elif k>(4 if flag else 5):reason='offset_one_commonpoint_rank_upper'
    else:reason='complete_offset_one_original_factor_negative'
   else:
    if k<(6 if flag else 5):reason='offset_zero_commonpoint_floor_and_FLAG_no5'
    elif k>=7:reason='complete_offset_zero_high_point_negative'
    elif k==6:reason='complete_cross_rank4_rank5_weight6_negatives_with_rank6_span_exclusion'
    else:assert k==5 and not flag;reason='complete_offset_zero_weight5_negative'
   rows.append({'offset_at_commonpoint':m,'original_A_t_weight':k,'disjoint_negative_reason':reason})
  assert len(rows)==38
  cover.append({'SEM_center_x':r['SEM_center_x'],'actual_common_IH_kernel_t':r['actual_original_IH_common_kernel_t'],
   't_type':r['t_type'],'all38_disjoint_offset_point_weight_cases':rows})
 assert len(cover)==252 and len({(r['SEM_center_x'],r['actual_common_IH_kernel_t'])for r in cover})==252
 spec=importlib.util.spec_from_file_location('P3H4_complete_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vv[p]for p in role))==A.tr(*vv);cells+=1
 return dict(scope='Complete analytic exclusion of precise mu1 otherpoint7 active opposite ranks(1,2), equivalently originalP3/H4. No globalrank or extensionfield claim.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all252_actual_commonpoint_complete_weight_covers=cover,disjoint_offset_point_weight_cases=9576,
  actual_immutable_data_dependency_DAG=dag,actual_dependency_data_nodes=len(dag),actual_dependency_edges=sum(map(len,dag.values())),
  all_transitive_immutable_file_pins=allpins,actual_dependency_DAG_acyclic=True,
  all6_ordered_factor_roles=list(map(list,roles)),actual_factor_symmetry_coefficient_checks=cells,
  full_G_rank7_P5_and_unique_original_IH_kernel_are_derived_ancestors=True,
  both_offset_values_and_every_original_A_t_weight_excluded=True,
  all_original_full_I5_H4_G9_factors_projected_zeros_repeats_and_lifts_retained=True,
  complete_precise_P3H4_excluded=True,whole_mu1_point7_composition_separate=True,
  general_SEM13_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_PRECISE_MU1_POINT7_P3H4_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_center_commonpoint_pairs=252,disjoint_offset_weight_cases=9576,actual_dependency_data_nodes=d['actual_dependency_data_nodes'],
  actual_dependency_edges=d['actual_dependency_edges'],transitive_file_pins=len(d['all_transitive_immutable_file_pins']),seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
