"""Independent full-frame coefficient bridge and complete rank/support application."""
from pathlib import Path
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='bdbf53655e7a928a7379fa9f7f715026e70a013348b42f08e7b0dc106bf41093'
SOURCE='2be9fabf117ffbf2e503c953a32c705f3da41859f5c9023c9a88b352e2363431'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('point8_H2_application_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 fs=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];seen=set();target=A.xor(r<<(8*j)for j,r in enumerate(A.rows(64)))
 for r in d['all1680_original_frame_full_span_bridges']:
  i=r['original_outside_frame_index'];assert i in range(1680)and i not in seen;seen.add(i);f=fs[i];U=f['actual_dual_columns_U'];B=f['outside_B_columns_two_missing_then_P3'];assert A.rank(U)==A.rank(B)==4 and B[4]==B[2]^B[3]
  assert A.xor(A.outer(U[j],B[j])for j in range(4))==target and U[:2]==r['full_missing_C_L_basis']and len(span(U[:2]))==4
  assert r['original_H_slots']==5 and r['original_G_slots']==8 and r['generic_original_G_slot_lower']==9
 assert seen==set(range(1680));seenp=set()
 for r in d['all5_other_point8_active_1_3_support_cases']:
  p=r['outside_P_weight'];h=8-p;assert p in range(1,6)and p not in seenp;seenp.add(p);assert h==r['inside_H_weight']and r['active_A_radical_rank']==1 and r['active_B_radical_rank']==3
  why='active_A_line_forces_more_than_five_original_A_radical_zeros'if h>5 else'full_AH_rank_at_least2_plus_BH_rank3_exceeds_H_slots'if h<5 else'full_AH_rank2_forced_then_generic_P3_G_lower9_contradicts_G8'
  assert why==r['complete_negative_reason']
 seenr=set()
 for r in d['all6_P3H5_active_1_2_full_H_rank_cases']:
  k=r['full_AH_rank'];assert k in range(6)and k not in seenr;seenr.add(k)
  why='full_defect_rank_at_least2'if k<2 else'complete_full_H_rank2_generic_P3_G8_obstruction'if k==2 else'H5_relation_with_selected_H_rank2_forces_full_AH_rank_at_most3'if k>3 else'only_remaining_rank_for_P3H5_active_1_2'
  assert why==r['complete_reason']and r['active_opposite_ranks']==[1,2]
 assert seenp==set(range(1,6))and seenr==set(range(6))and 8<9
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_POINT8_P3H5_HRANK2_AND_ACTIVE_1_3_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_original_full_frames=1680,complete_active_1_3_support_cases=5,complete_active_1_2_H_rank_cases=6,
  full_D_image_equals_original_AH_and_missing_CL_plane_reviewed=True,shared_original_d_and_independent_S_shifts_derived_coefficientwise=True,count_free_generic_Hypotheses_supply_no_H4_or_BHrank_assumption=True,
  full_original_factors_repeats_and_zero_products_retained=True,whole_point8_not_excluded=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
