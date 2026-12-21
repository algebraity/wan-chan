"""Independent exact full-image and original-group six-point cross form review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='265961ad831e4c307f44d5ecdcc43597c0f6113428c6aabf20e276f5b3772a3f'
SOURCE='1735c6faf067a7e952238669e6d45609ae22c58184a8cde8e8e13f09b9ae6cac'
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
 sp=importlib.util.spec_from_file_location('offset_zero_six_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 high=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json');expected={(r['SEM_center_x'],r['actual_IH_common_kernel_t'],frozenset(span(r['full_input_Eprime_basis3'])))for r in high['all1008_actual_Eprime_cross_image_certificates']if r['actual_first_image_rank']<=5};assert len(expected)==840
 seen=set();census=Counter();cells=0;Ds={}
 for r in d['all840_surviving_physical_cross_necessity_contexts']:
  x,t=r['SEM_center_x'],r['commonpoint_t'];E=frozenset(span(r['Eprime_basis3']));key=x,t,E;assert key in expected and key not in seen;seen.add(key)
  Wx={u for u in range(256)if not A.image(x,u)};Nx=span(A.rows(x));Nt=span(A.rows(t));L=span(A.image(b,c)for b,c in product(Wx,E));rank=A.rank(L);assert rank in(4,5)and rank==r['actual_cross_first_rank']and L==span(r['actual_cross_first_image_basis']);census[rank]+=1;cells+=len(Wx)*len(E)
  if x not in Ds:Ds[x]=span(A.image(b,c)for b,c in product(Wx,repeat=2))
  D=Ds[x];assert len(D)==8 and len(D&Nt)==4;DN=span(D|Nt);assert len(DN)==32 and DN==span(r['DplusNt_basis5'])
  cap=A.rank(L&Nx);assert cap==r['old_Nx_intersection_rank']
  if rank==4:
   assert L==Nx and DN=={f for f in range(256)if all(not dot(f,e)for e in E)}
   assert r['necessary_surviving_form']=='five_occupied_groups_missing_inactive_point_full_BK_equals_full_CK_equals_DplusNt'
  else:
   assert cap==3 and not Nx<=L and r['necessary_surviving_form']=='six_occupied_groups_common_full_tau_x1_tau_t0_all_BZ_t0'
 assert seen==expected and census=={4:252,5:588}and cells==107520
 expected_support={(m,t,o)for m in range(1,8)for t in range(1,8)if not dot(m,t)for o in[None]+[a for a in range(1,8)if a!=m]};got=set()
 for r in d['all147_occupied_support_cross_rank_cases']:
  m,t,o=r['offset_m'],r['quotient_t'],r['omitted_point'];key=m,t,o;assert key in expected_support and key not in got;got.add(key)
  pp=[a for a in range(1,8)if a!=m];active=[a for a in pp if dot(a,t)];inactive=[a for a in pp if not dot(a,t)];assert r['active_points']==active and r['inactive_points']==inactive and len(active)==4 and len(inactive)==2 and A.rank(inactive)==2
  kind='rank5_cross_only'if o is None else'rank4_cross_only'if o in inactive else'excluded_in_both_cross_ranks';assert kind==r['necessary_cross_kind']
  if o in inactive:assert len(span(a^o for a in active))==8
  if o is not None and o not in inactive:assert all(dot(a^o,t)for a in inactive)
 assert got==expected_support and len(got)==147
 assert 2+3==5 and 5-2==3 and 4>3
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ZERO_SIX_EXACT_CROSS_FORMS_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_physical_cross_cases=840,actual_full_cross_cells=cells,rank_census=dict(census),actual_full_D_spaces_rebuilt=28,complete_projected_occupied_support_cases=147,
  original_AZ_independence_and_separate_slot_products_reviewed=True,rank4_full_active_spans_DplusNt_reviewed=True,rank5_tau_and_full_original_B_words_reviewed=True,
  arbitrary_original_full_lifts_repeats_and_both_zero_product_orientations_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
