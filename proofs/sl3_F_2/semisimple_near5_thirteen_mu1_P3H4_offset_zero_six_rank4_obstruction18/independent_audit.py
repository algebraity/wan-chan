"""Independent full middle-zero, complete point-word and Sylvester review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='77ca433c92ee85b243e00c73dcc81fc0056d6e7285566666579889db78278906'
SOURCE='4c6785f6d1b4334aa472f83b446c36268be36e98edbc46639168f47ce314a3e6'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def xx(vs):
 s=0
 for v in vs:s^=v
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('rank4_negative_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/data.json');expected=Counter((r['SEM_center_x'],r['commonpoint_t'],tuple(sorted(span(r['DplusNt_basis5']))))for r in old['all840_surviving_physical_cross_necessity_contexts']if r['actual_cross_first_rank']==4);seen=Counter()
 for r in d['all252_actual_rank4_cross_middle_zero_calibrations']:
  x,t=r['SEM_center_x'],r['commonpoint_t'];U=span(r['full_BK_CK_common_span_basis5']);key=x,t,tuple(sorted(U));seen[key]+=1;assert seen[key]<=expected[key]and len(U)==32
  Wx={w for w in range(256)if not A.image(x,w)};D=span(A.image(a,b)for a,b in product(Wx,repeat=2));assert U==span(D|span(A.rows(t)))and all(not dot(u,x)for u in U)and r['every_original_BK_x_equals_zero']
 assert seen==expected and sum(seen.values())==252
 AH=[1,3,2,2];hw={w for w in range(1,16)if not xx(a for i,a in enumerate(AH)if w>>i&1)};assert hw=={7,11,12};expected_cases={(h,z)for h in hw for z in range(8)};got=set();weights=Counter()
 for r in d['all24_original_H_Z_middle_point_support_cases']:
  h,z=r['original_H_middle_x_word'],r['original_Z_middle_x_word'];assert(h,z)in expected_cases and(h,z)not in got;got.add((h,z));k=h.bit_count()+z.bit_count();assert k==r['full_original_B_x_weight']and k<=6;weights[k]+=1
  if k<4:reason='matrix_floor'
  elif k==4:reason='tight_active_H_third_factor_x1'
  elif k==5:reason='near5_six_original_first_radical_zeros';assert z.bit_count()>=2 and 4+z.bit_count()>18-13
  else:reason='six_term_Sylvester_forces_all_CZ_in_Nx';assert h.bit_count()==3 and z==7 and len(span(a for i,a in enumerate(AH)if h>>i&1))==4
  assert reason==r['complete_case_reason']
 assert got==expected_cases
 expected_support={(m,t,o)for m in range(1,8)for t in range(1,8)if not dot(m,t)for o in range(1,8)if o!=m and not dot(o,t)};got_support=set()
 for r in d['all42_positive_occupied_inactive_Z_third_projection_witnesses']:
  m,t,o=r['offset_m'],r['quotient_t'],r['missing_inactive_point'];key=m,t,o;assert key in expected_support and key not in got_support;got_support.add(key)
  aa=[a for a in range(1,8)if a not in(m,o)and not dot(a,t)];assert len(aa)==1;assert aa[0]==r['positive_occupied_inactive_Z_first_projected_factor'];c=aa[0]^m;assert c==r['positive_nonzero_original_Z_third_projected_factor']and c
 assert got_support==expected_support and len(got_support)==42
 near=[(ra,rc)for ra in range(4,6)for rc in range(4,6)if ra+rc<=9 and rc>=5];assert near==[(4,5)]
 assert all(rc<=5 for rc in range(4,7)if 5+rc<=10)
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ZERO_SIX_RANK4_COMPLETE_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  actual_full_middle_span_calibrations=252,complete_original_H_Z_point_word_cases=24,point_weight_census=dict(weights),positive_original_inactive_third_projection_witnesses=42,
  near5_distinct_original_first_zero_count_reviewed=True,six_term_full_C_span_and_evaluation_kernel_semantics_reviewed=True,all_full_lifts_repeats_and_zero_product_orientations_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
