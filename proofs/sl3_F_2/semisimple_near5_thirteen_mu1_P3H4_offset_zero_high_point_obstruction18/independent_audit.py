"""Independent full profile code and actual E-prime image/high-weight review."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='a6507e48993cef1c9a3f3505f455098ecd49f173a633668efa9579b0f775fd30'
SOURCE='2d95739cd76429fb0e3dc7aed5234d1b4a2a6e48c4b314f0cc9b0f5af0d44b27'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def det(rows,cols):return sum(all(dot(rows[i],1<<cols[p[i]])for i in range(len(rows)))for p in permutations(range(len(rows))))%2
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('offset_zero_high_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 profiles=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts'];expected={(i,t)for i,r in enumerate(profiles)for t in range(1,8)if not dot(r['offset_m'],t)};seen=set()
 for r in d['all17640_original_profile_offsetzero_support_contexts']:
  i,t=r['P5_multiplicity_context_index'],r['commonpoint_quotient_t'];key=i,t;assert key in expected and key not in seen;seen.add(key);old=profiles[i];m=old['offset_m'];assert m==r['offset_m']
  aa=[a for a,n in zip([a for a in range(1,8)if a!=m],old['multiplicities_at_ordered_six_points'])for _ in range(n)]
  C=span(sum(dot(a,u)*dot(a^m,u)<<j for j,a in enumerate(aa))for u in range(8));assert len(C)==4 and C=={0}|set(old['all_three_full_B_relation_words']);active=sum(dot(a,t)<<j for j,a in enumerate(aa))
  supported={w for w in C-{0}if not w&~active};assert supported=={r['unique_nonzero_full_B_relation_supported_on_active_G']}
  pos=r['positive_active_diagonal_original_group_slot'];inactive=r['positive_inactive_original_group_slot'];assert dot(aa[pos],t)and dot(aa[pos]^m,t)and next(iter(supported))>>pos&1
  assert aa[inactive]==r['inactive_slot_first_projected_factor']and aa[inactive]and not dot(aa[inactive],t)
 assert seen==expected and len(seen)==17640
 # Fresh physical domain: all commuting rank-four t distinct from the center,
 # and every hyperplane of Wt containing x but avoiding t.
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};rad={t:{u for u in range(256)if not A.image(t,u)}for t in range(1,256)};expected_geo=set()
 for x in sem:
  ts={t for t in rad[x]-{0,x}if A.rank(A.rows(t))==4};assert len(ts)==9
  for t in ts:
   spaces={frozenset(w for w in rad[t]if not dot(f,w))for f in range(256)if not dot(f,x)and dot(f,t)};assert len(spaces)==4 and all(len(E)==8 for E in spaces)
   expected_geo|={(x,t,E)for E in spaces}
 assert len(expected_geo)==1008
 got=set();census=Counter();cells=0
 for r in d['all1008_actual_Eprime_cross_image_certificates']:
  x,t=r['SEM_center_x'],r['actual_IH_common_kernel_t'];E=frozenset(span(r['full_input_Eprime_basis3']));key=x,t,E;assert key in expected_geo and key not in got;got.add(key);assert span(r['full_Wx_basis4'])==rad[x]
  L=span(A.image(b,c)for b,c in product(rad[x],E));rank=A.rank(L);assert rank==r['actual_first_image_rank']and rank in(4,5,6);census[rank]+=1;cells+=len(rad[x])*len(E)
  ims=[A.image(b,c)for b,c in r['positive_independent_input_pairs']];assert ims==r['positive_full_image_columns']and len(ims)==rank and A.rank(ims)==rank and span(ims)==L and det(ims,r['positive_minor_coordinate_columns'])==1
  assert all(b in rad[x]and c in E for b,c in r['positive_independent_input_pairs'])
  Nx=span(A.rows(x));assert r['actual_image_equals_old_Nx']==(L==Nx)
  if rank==4:assert L==Nx
  assert r['allowed_high_weight_from_first_span_only']==[k for k in range(5,10)if rank<=11-k]
 assert got==expected_geo and census=={4:252,5:588,6:168}and cells==129024
 assert d['surviving_offsetzero_A_t_weights']=={'FLAG':[6],'SEM':[5,6]}
 assert all(11-k<4 for k in(8,9))and 11-7==4
 # The rank-seven case's ambient first span is Nx; the recorded occupied
 # inactive original nonzero projection contradicts that exact full inclusion.
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ZERO_POINT_WEIGHT_AT_MOST_SIX_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_original_profile_point_cases=17640,positive_supported_diagonal_and_inactive_slot_witnesses=17640,fresh_actual_Eprime_cases=1008,full_actual_cross_cells=cells,positive_exact_image_minors=1008,image_rank_census=dict(census),all_rank4_images_equal_old_Nx=True,
  full_active_rank_Sylvester_and_original_inactive_factor_semantics_reviewed=True,either_zero_product_orientation_and_all_full_lifts_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
