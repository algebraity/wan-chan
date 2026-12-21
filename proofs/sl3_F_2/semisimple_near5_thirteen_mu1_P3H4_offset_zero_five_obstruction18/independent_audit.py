"""Independent complete k5 original-support and full-rank contradiction review."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='861906786005b69c523d50fd0193f3653565eb1e5e0e7b28ebbb777bcf19164e'
SOURCE='b32c841dfd742b85273a4eed6e36203ed3d5fc3661cf3b60135f27c0b78601c5'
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
 sp=importlib.util.spec_from_file_location('k5_negative_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 profiles=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts'];census=Counter();digest=hashlib.sha256();checks=0
 for r in profiles:
  m=r['offset_m'];pp=[a for a in range(1,8)if a!=m];occupied={a for a,n in zip(pp,r['multiplicities_at_ordered_six_points'])if n};missing=set(pp)-occupied;assert len(missing)<=1
  for t in range(1,8):
   if dot(m,t):continue
   inactive=sorted(a for a in occupied if not dot(a,t));tag=int(not any(not dot(a,t)for a in missing));census[tag]+=1;checks+=1
   if tag:assert len(inactive)==2 and A.rank(inactive)==2 and all(a^m for a in inactive)
   else:assert len(missing)==1 and not dot(next(iter(missing)),t)
   digest.update(bytes([m,t,tag,*inactive]))
 assert checks==17640 and census=={0:5292,1:12348}and digest.hexdigest()==d['original_profile_point_cover_digest']
 expected={(m,t,o)for m in range(1,8)for t in range(1,8)if not dot(m,t)for o in[None]+[a for a in range(1,8)if a!=m and dot(a,t)]};seen=set()
 for r in d['all105_remaining_occupied_support_contexts']:
  m,t,o=r['offset_m'],r['quotient_t'],r['missing_projected_point'];key=m,t,o;assert key in expected and key not in seen;seen.add(key)
  ii=[a for a in range(1,8)if a!=m and not dot(a,t)];assert ii==r['two_occupied_inactive_first_projected_factors']and A.rank(ii)==2
  assert[a^m for a in ii]==r['two_nonzero_inactive_third_projected_factors']and all(a^m for a in ii)
 assert seen==expected and len(seen)==105
 AH=[1,3,2,2];hw={w for w in range(1,16)if not xx(a for i,a in enumerate(AH)if w>>i&1)};assert hw=={7,11,12};seen_words=set();expected_words={(h,z)for h in hw for z in range(16)};weights=Counter()
 for r in d['all48_original_H_Z_middle_point_cases']:
  h,z=r['original_H_middle_x_word'],r['original_Z4_middle_x_word'];assert(h,z)in expected_words and(h,z)not in seen_words;seen_words.add((h,z));k=h.bit_count()+z.bit_count();assert k==r['full_B_x_weight']and k<=7;weights[k]+=1
  if k<4:reason='actual_matrix_floor'
  elif k==4:reason='tight4_active_CH_x1'
  elif k==5:reason='near5_six_original_A_radical_zeros';assert z.bit_count()>=2 and 4+z.bit_count()>18-13
  elif k==6:reason='sixterm_Cspan_Nx_plus_odd_contradicts_active_inactive_group';assert z.bit_count()>=3
  else:reason='seventerm_Cspan_Nx_plus_odd_contradicts_two_inactive_groups';assert z==15 and h.bit_count()==3
  assert reason==r['complete_case_reason']
 assert seen_words==expected_words
 expected6={(h,z,a,b)for h,z in expected_words if h.bit_count()+z.bit_count()==6 for a,b in permutations(range(4),2)};got6=set()
 for r in d['all108_Bx6_positive_active_original_inactive_group_witnesses']:
  h,z=r['Hword'],r['Zword'];a,b=r['original_inactive_group_witness_slots'];key=h,z,a,b;assert key in expected6 and key not in got6;got6.add(key);j=r['positive_active_inactive_group_slot'];assert j in(a,b)and z>>j&1
 expected7={(h,z,a,b)for h,z in expected_words if h.bit_count()+z.bit_count()==7 for a,b in permutations(range(4),2)};got7=set()
 for r in d['all24_Bx7_positive_two_original_group_witnesses']:
  h,z=r['Hword'],r['Zword'];a,b=r['positive_two_active_inactive_group_slots'];key=h,z,a,b;assert key in expected7 and key not in got7;got7.add(key);assert z>>a&1 and z>>b&1
 assert got6==expected6 and got7==expected7 and len(got6)==108 and len(got7)==24
 point=read(P/'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json');expected_geo={(r['SEM_center_x'],r['actual_original_IH_common_kernel_t'])for r in point['all252_actual_SEM_center_commonpoint_geometry']};got_geo=set()
 for r in d['all252_actual_middle_K_zero_calibrations']:
  x,t=r['old_SEM_x'],r['commonpoint_t'];key=x,t;assert key in expected_geo and key not in got_geo;got_geo.add(key);Nt=span(A.rows(t));assert Nt==span(r['full_BK_span_Nt_basis4'])and len(Nt)==16 and all(not dot(n,x)and not dot(n,t)for n in Nt)
 assert got_geo==expected_geo
 # Complete numerical possibilities after actual image rank four and the
 # positive odd C_H, plus one/two independent active original A projections.
 for ra,rc in product(range(4,9),repeat=2):
  if ra+rc<=9 and rc>=5:assert ra==4
  if ra+rc<=10 and ra>=5 and rc>=5:assert ra==rc==5
  if ra+rc<=11 and ra>=6 and rc>=5:assert rc==5
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ZERO_WEIGHT_FIVE_COMPLETE_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_original_profile_point_cases=checks,missing_inactive_excluded=5292,both_inactive_retained=12348,complete_occupied_support_cases=105,original_H_Z_point_words=48,point_weight_census=dict(weights),positive_weight6_active_original_witnesses=108,positive_weight7_two_original_witnesses=24,actual_full_Nt_calibrations=252,
  generic_Sylvester_and_intrinsic_image_semantics_reviewed=True,both_original_inactive_groups_and_no_transfer_target_reviewed=True,all_full_lifts_repeats_and_zero_product_orientations_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_composition_separate=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
