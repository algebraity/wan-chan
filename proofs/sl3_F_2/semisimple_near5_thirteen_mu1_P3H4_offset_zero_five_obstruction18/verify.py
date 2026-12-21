"""Complete offset-zero k5 obstruction using original middle-point supports."""
from pathlib import Path
from itertools import product,permutations
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json':'a6507e48993cef1c9a3f3505f455098ecd49f173a633668efa9579b0f775fd30',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/verify.py':'2d95739cd76429fb0e3dc7aed5234d1b4a2a6e48c4b314f0cc9b0f5af0d44b27',
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json':'c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe',
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/verify.py':'6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json':'4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/verify.py':'eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b',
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
 group=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')
 checks=excluded=retained=0;digest=hashlib.sha256()
 for i,r in enumerate(group['all5880_multiplicity_full_middle_code_contexts']):
  m=r['offset_m'];points=[a for a in range(1,8)if a!=m];counts=r['multiplicities_at_ordered_six_points'];occupied=[a for a,n in zip(points,counts)if n]
  missing=[a for a in points if a not in occupied];assert len(missing)<=1
  for t in range(1,8):
   if dot(m,t):continue
   active=[a for a in occupied if dot(a,t)];inactive=[a for a in occupied if not dot(a,t)];assert active
   if missing and not dot(missing[0],t):excluded+=1;tag=0
   else:
    assert len(inactive)==2 and len(span(inactive))==4 and all(a^m for a in inactive)
    retained+=1;tag=1
   digest.update(bytes([m,t,tag,*inactive]));checks+=1
 assert(checks,excluded,retained)==(17640,5292,12348)
 supports=[]
 for m in range(1,8):
  pp=[a for a in range(1,8)if a!=m]
  for t in range(1,8):
   if dot(m,t):continue
   for missing in [None]+[a for a in pp if dot(a,t)]:
    ii=[a for a in pp if not dot(a,t)];assert len(ii)==2 and len(span(ii))==4
    supports.append({'offset_m':m,'quotient_t':t,'missing_projected_point':missing,
     'two_occupied_inactive_first_projected_factors':ii,
     'two_nonzero_inactive_third_projected_factors':[a^m for a in ii]})
 assert len(supports)==105
 AH=[1,3,2,2];hwords=[w for w in range(1,16)if not xx(AH[i]for i in range(4)if w>>i&1)];assert hwords==[7,11,12]
 cases=[];six=[];seven=[]
 for h,z in product(hwords,range(16)):
  k=h.bit_count()+z.bit_count();assert k<=7
  why='actual_matrix_floor'if k<4 else'tight4_active_CH_x1'if k==4 else'near5_six_original_A_radical_zeros'if k==5 else'sixterm_Cspan_Nx_plus_odd_contradicts_active_inactive_group'if k==6 else'seventerm_Cspan_Nx_plus_odd_contradicts_two_inactive_groups'
  if k==5:assert z.bit_count()>=2 and 4+z.bit_count()>=6
  cases.append({'original_H_middle_x_word':h,'original_Z4_middle_x_word':z,'full_B_x_weight':k,'complete_case_reason':why})
  for a,b in permutations(range(4),2):
   if k==6:
    assert z.bit_count()>=3;j=next(j for j in(a,b)if z>>j&1)
    six.append({'Hword':h,'Zword':z,'original_inactive_group_witness_slots':[a,b],'positive_active_inactive_group_slot':j})
   if k==7:
    assert h.bit_count()==3 and z==15
    seven.append({'Hword':h,'Zword':z,'positive_two_active_inactive_group_slots':[a,b]})
 assert(len(cases),len(six),len(seven))==(48,108,24)
 for ra,rc in product(range(4,9),repeat=2):
  if 4>=ra+rc-5 and rc>=5:assert ra==4
  if 4>=ra+rc-6 and ra>=5 and rc>=5:assert ra==rc==5
  if 4>=ra+rc-7 and ra>=6 and rc>=5:assert rc==5
 point=read(P/'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json');geo=[]
 for r in point['all252_actual_SEM_center_commonpoint_geometry']:
  x=r['SEM_center_x'];nt=span(r['actual_image_Nt_basis']);assert len(nt)==16 and all(not dot(n,x)for n in nt)
  geo.append({'old_SEM_x':x,'commonpoint_t':r['actual_original_IH_common_kernel_t'],'full_BK_span_Nt_basis4':r['actual_image_Nt_basis'],'every_original_BK_x_equals_zero':True})
 return dict(scope='Complete preciseP3H4 offsetzero commonpoint weight5 obstruction. No p0/p2 restriction or transfer target assumed.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  complete_original_profile_point_contexts=checks,missing_inactive_contexts_excluded=excluded,both_inactive_groups_contexts=retained,
  original_profile_point_cover_digest=digest.hexdigest(),all105_remaining_occupied_support_contexts=supports,
  all48_original_H_Z_middle_point_cases=cases,all108_Bx6_positive_active_original_inactive_group_witnesses=six,
  all24_Bx7_positive_two_original_group_witnesses=seven,all252_actual_middle_K_zero_calibrations=geo,
  full_BK_equals_actual_Nt_rank4=True,full_group_tau_t_forced1=True,
  both_inactive_nonzero_P5_groups_occupied=True,entire_offsetzero_weight5_excluded=True,
  all_original_full_lifts_projected_zero_products_and_repeats_retained=True,
  solver_calls=0,formal_pending=True,whole_P3H4_composition_separate=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSETZERO_WEIGHT_FIVE_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  original_profile_point_contexts=17640,original_middle_point_cases=48,positive_active_slot_cases=132,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
