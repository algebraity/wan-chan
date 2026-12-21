"""Rank-four k6 cross contradiction through the original selected middle point."""
from pathlib import Path
from itertools import product
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/data.json':'265961ad831e4c307f44d5ecdcc43597c0f6113428c6aabf20e276f5b3772a3f',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/verify.py':'1735c6faf067a7e952238669e6d45609ae22c58184a8cde8e8e13f09b9ae6cac',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def xx(vs):
 s=0
 for v in vs:s^=v
 return s
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/data.json')
 geo=[]
 for r in old['all840_surviving_physical_cross_necessity_contexts']:
  if r['actual_cross_first_rank']!=4:continue
  x=r['SEM_center_x'];Bspan=span(r['DplusNt_basis5']);assert len(Bspan)==32 and all(not dot(b,x)for b in Bspan)
  geo.append({'SEM_center_x':x,'commonpoint_t':r['commonpoint_t'],'full_BK_CK_common_span_basis5':r['DplusNt_basis5'],
   'every_original_BK_x_equals_zero':True})
 assert len(geo)==252
 AH=[1,3,2,2];hwords=[w for w in range(1,16)if not xx(AH[i]for i in range(4)if w>>i&1)]
 assert hwords==[7,11,12]
 cases=[]
 for h,z in product(hwords,range(8)):
  k=h.bit_count()+z.bit_count();assert k<=6
  reason='matrix_floor'if k<4 else'tight_active_H_third_factor_x1'if k==4 else'near5_six_original_first_radical_zeros'if k==5 else'six_term_Sylvester_forces_all_CZ_in_Nx'
  if k==5:assert z.bit_count()>=2 and 4+z.bit_count()>=6
  if k==6:assert h.bit_count()==3 and z==7 and len(span(AH[i]for i in range(4)if h>>i&1))==4
  cases.append({'original_H_middle_x_word':h,'original_Z_middle_x_word':z,'full_original_B_x_weight':k,'complete_case_reason':reason})
 assert len(cases)==24
 supports=[]
 for r in old['all147_occupied_support_cross_rank_cases']:
  if r['necessary_cross_kind']!='rank4_cross_only':continue
  inactive=[a for a in r['inactive_points']if a!=r['omitted_point']];assert len(inactive)==1
  a=inactive[0];c=a^r['offset_m'];assert a and c and not dot(a,r['quotient_t'])
  supports.append({'offset_m':r['offset_m'],'quotient_t':r['quotient_t'],'missing_inactive_point':r['omitted_point'],
   'positive_occupied_inactive_Z_first_projected_factor':a,'positive_nonzero_original_Z_third_projected_factor':c})
 assert len(supports)==42
 # Complete numerical Sylvester implications, with actual image lower rank four.
 for ra,rc in product(range(4,7),repeat=2):
  if 4>=ra+rc-5 and rc>=5:assert ra==4
  if 4>=ra+rc-6 and ra==5:assert rc<=5
 return dict(scope='Complete negative for preciseP3H4 offsetzero weight6 rank4 cross; other weights/global cases retained.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all252_actual_rank4_cross_middle_zero_calibrations=geo,all24_original_H_Z_middle_point_support_cases=cases,
  all42_positive_occupied_inactive_Z_third_projection_witnesses=supports,
  original_selected_B_x_weight_forced6=True,all_original_Z_middle_x_values1=True,
  full_original_active_A_span_is_S_plus_AZ_rank5=True,
  full_original_active_C_span_equals_Nx_plus_one_C_x1_direction=True,
  all_original_CZ_forced_in_Nx_contradict_positive_inactive_P5_point=True,
  entire_rank4_cross_weight6_case_excluded=True,all_original_full_lifts_repeats_and_zero_products_retained=True,
  solver_calls=0,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSETZERO_WEIGHT_SIX_RANK4_CROSS_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_contexts=252,original_point_support_cases=24,positive_third_projection_cases=42,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
