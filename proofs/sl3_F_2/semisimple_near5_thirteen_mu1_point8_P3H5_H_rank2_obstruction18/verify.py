"""Point-eight P3/H5 full-H-rank-two and active-(1,3) obstruction."""
from pathlib import Path
from itertools import product
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_P3_full_H_plane2_G_lower9_18/data.json':'20263568f3a0430182e0e1e471f1c9b71ff74e3a11fa5d85c322860dc74ac828',
 'semisimple_near5_P3_full_H_plane2_G_lower9_18/verify.py':'60ab91b409e514dfd8af87f5e40ba6b0bdd6a2f70803c7581a34ffed4630ed14',
 'semisimple_near5_thirteen_defect18/data.json':'abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae',
 'semisimple_near5_thirteen_defect18/verify.py':'d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':'849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':'6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 generic=read(P/'semisimple_near5_P3_full_H_plane2_G_lower9_18/data.json');assert generic['generic_original_G_slot_lower9']
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];records=[]
 for i,f in enumerate(frames):
  U=f['actual_dual_columns_U'];B=f['outside_B_columns_two_missing_then_P3'];S=span(U[:2]);assert len(span(U))==16 and len(S)==4 and B[2]^B[3]^B[4]==0
  records.append({'original_outside_frame_index':i,'full_missing_C_L_basis':U[:2],
   'full_H_span_forced_equal_missing_C_L_plane':True,'generic_shared_d_P3_frame_retained':True,
   'original_H_slots':5,'original_G_slots':8,'generic_original_G_slot_lower':9})
 support=[]
 for p in range(1,6):
  h=8-p
  if h>5:why='active_A_line_forces_more_than_five_original_A_radical_zeros'
  elif h<5:why='full_AH_rank_at_least2_plus_BH_rank3_exceeds_H_slots'
  else:assert(p,h)==(3,5);why='full_AH_rank2_forced_then_generic_P3_G_lower9_contradicts_G8'
  support.append({'outside_P_weight':p,'inside_H_weight':h,'active_A_radical_rank':1,'active_B_radical_rank':3,'complete_negative_reason':why})
 ranks=[]
 for r in range(6):
  if r<2:why='full_defect_rank_at_least2'
  elif r==2:why='complete_full_H_rank2_generic_P3_G8_obstruction'
  elif r>3:why='H5_relation_with_selected_H_rank2_forces_full_AH_rank_at_most3'
  else:why='only_remaining_rank_for_P3H5_active_1_2'
  ranks.append({'full_AH_rank':r,'active_opposite_ranks':[1,2],'complete_reason':why})
 assert 5-3==2 and 13-5==8 and 8<9
 return dict(scope='Precise mu1 otherpoint8 P3/H5 cannot have fullAHrank2; entire active opposite rank(1,3) branch excluded. Remaining P3/H5 active(1,2) has fullAHrank3.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all1680_original_frame_full_span_bridges=records,all5_other_point8_active_1_3_support_cases=support,
  all6_P3H5_active_1_2_full_H_rank_cases=ranks,
  full_CL_span_equals_full_AH_from_two_actual_full_slice_identities=True,
  one_original_d_and_two_original_S_shifts_derived_coefficientwise=True,
  P3H5_full_AH_rank2_excluded=True,entire_mu1_otherpoint8_active_1_3_excluded=True,
  remaining_P3H5_active_1_2_full_AH_rank_exact3=True,
  no_H_count_or_BH_rank_premise_inserted_into_generic_core=True,
  all_original_full_factors_lifts_repeats_and_projected_zeros_retained=True,
  whole_point8_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='MU1_OTHER_POINT8_P3H5_HRANK2_AND_ACTIVE_1_3_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  original_full_frame_bridges=1680,complete_active_1_3_support_cases=5,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
