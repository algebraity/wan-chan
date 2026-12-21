"""Independent literal full paired-slice separating witnesses."""
from pathlib import Path
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='9c92be5a8792b737fd51bbee2b7b8bb5dde59322eca19be5aa5b917d51449a92'
SOURCE='4fb85c149a1372be854b47eaad16c53f9d6de1af49f1dec543b16dfb86a0a956'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('rank5_negative_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/data.json');expected=Counter((r['SEM_center_x'],r['commonpoint_t'],tuple(sorted(span(r['actual_cross_first_image_basis']))))for r in old['all840_surviving_physical_cross_necessity_contexts']if r['actual_cross_first_rank']==5);got=Counter();census=Counter();coeffs=0
 for r in d['all588_positive_actual_paired_slice_nonmembership_witnesses']:
  x,t=r['old_SEM_x'],r['original_IH_kernel_t'];L=span(r['full_H_plus_Z_first_span_L_basis5']);key=x,t,tuple(sorted(L));got[key]+=1;assert got[key]<=expected[key]and len(L)==32
  y=r['paired_point_y'];assert y==x^t;rows=A.rows(y);Ny=span(rows);rank=A.rank(rows);cap=A.rank(Ny&L);assert rank==r['actual_My_rank']and cap==r['actual_image_intersection_L_rank'];census[rank,cap]+=1
  w,f=r['positive_literal_My_input_w'],r['positive_physical_test_f_annihilating_L'];gamma=A.image(y,w);assert gamma==r['positive_actual_image_covector_gamma']and gamma not in L and dot(gamma,f)and all(not dot(l,f)for l in L)
  assert A.tau(y,w,f)==r['positive_tau_y_w_f']==1;coeffs+=1
 assert got==expected and sum(got.values())==588 and census=={(4,3):336,(6,5):252}
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ZERO_SIX_RANK5_COMPLETE_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_inherited_actual_contexts=588,literal_positive_actual_tau_separators=coeffs,actual_paired_image_census={str(k):v for k,v in census.items()},
  original_point_word_linearity_and_full_first_span_containment_reviewed=True,all_full_lifts_repeats_and_zero_product_orientations_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
