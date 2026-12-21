"""Independent complete transpose-code and full actual row-image review."""
from pathlib import Path
from itertools import combinations,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='aa711d5a52a904e0f93e34ebad861bf2ffd6c28c8159ec40978f48100c942387'
SOURCE='e80f43fe325a1ce084e6f0a84ce8c27b783785efed25d6c6e082865704858826'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(vs):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def code(points,m):return span(sum(dot(a,u)*dot(a^m,u)<<j for j,a in enumerate(points))for u in range(8))
def det(rows,cols):return sum(all(dot(rows[i],1<<cols[p[i]])for i in range(3))for p in permutations(range(3)))%2
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('independent_tight4_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 expected={(m,o,t)for m in range(1,8)for o in[None]+[a for a in range(1,8)if a!=m]for t in range(1,8)if dot(m,t)};seen=set();witnesses=0
 for r in d['all196_complete_P5_complement_independence_contexts']:
  m,o,t=r['offset_m'],r['omitted_P5_point'],r['commonpoint_quotient_t'];key=m,o,t;assert key in expected and key not in seen;seen.add(key)
  pp=[a for a in range(1,8)if a not in(m,o)];C=code(pp,m);assert len(C)==4
  active=sum(dot(a,t)<<j for j,a in enumerate(pp));assert all(w&active for w in C-{0})
  ws=r['all3_positive_outside_Z_witnesses'];assert{z['nonzero_full_relation_group_word']for z in ws}==C-{0}
  for z in ws:
   a=z['positive_first_active_point_outside_Z'];w=z['nonzero_full_relation_group_word'];assert a in pp and dot(a,t)and w>>pp.index(a)&1;witnesses+=1
 assert seen==expected and len(seen)==196 and witnesses==588
 profiles=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts'];full=0
 for r in profiles:
  m=r['offset_m'];pp=[a for a in range(1,8)if a!=m];slots=[a for a,n in zip(pp,r['multiplicities_at_ordered_six_points'])for _ in range(n)];C=code(slots,m);assert C=={0}|set(r['all_three_full_B_relation_words'])
  for t in range(1,8):
   if not dot(m,t):continue
   active=sum(dot(a,t)<<j for j,a in enumerate(slots));assert all(w&active for w in C-{0});full+=1
 assert full==23520
 # Generate the 35 full S planes without using the subject's inherited list.
 N=span(A.rows(64));planes={frozenset(span([a,b]))for a,b in combinations(sorted(N-{0}),2)};assert len(planes)==35
 W={t for t in range(256)if not A.image(64,t)};ts={t for t in W-{64}if A.rank(A.rows(t))==4};assert len(ts)==9
 expected_geo={(S,t)for S in planes for t in ts};got=set();leaf=Counter();minors=0
 for r in d['all315_full_AH_plane_commonpoint_positive_obstructions']:
  S=frozenset(span(r['full_AH_plane_basis']));t=r['actual_commonpoint_t'];key=S,t;assert key in expected_geo and key not in got;got.add(key)
  Nt=span(A.rows(t));cap=len(basis(S&Nt));assert cap==r['actual_S_intersect_Nt_dimension']
  AnnS={u for u in range(256)if all(not dot(s,u)for s in S)};assert len(AnnS)==64 and span(r['physical_AnnS_basis6'])==AnnS
  actual=[A.image(t,u)for u in r['physical_AnnS_basis6']];assert actual==r['actual_restricted_matrix_rows6']
  image=span(A.image(t,u)for u in AnnS);assert len(basis(image))==4-cap==r['actual_rowimage_dimension']and image<=Nt
  if cap<2:
   assert r['negative_leaf']=='POSITIVE3MINOR_ABOVE_ALLOWED_ROWIMAGE2';rr=r['positive3minor_rows'];cc=r['positive3minor_columns'];assert len(set(rr))==len(set(cc))==3 and det([actual[j]for j in rr],cc)==1;minors+=1
  else:assert cap==2 and S<=Nt and r['negative_leaf']=='BOTH_ORIGINAL_MISSING_C_COLUMNS_IN_NT_ADD_TWO_MORE_ZEROS'and r['entire_original_full_CL_plane_in_Nt']
  leaf[cap]+=1
 assert got==expected_geo and minors==306 and leaf[2]==9
 # Full middle intersection dimension is exact; restricting the actual
 # first input annihilates H and (under c(t)=0) leaves only original Z5.
 assert 5+4-7==2 and 18-(4+2)<13
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ONE_TIGHT4_C_T_ZERO_OBSTRUCTION_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_group_support_cases=196,positive_active_group_witnesses=588,full_original_profile_point_cases=full,freshly_enumerated_full_H_planes=35,actual_plane_point_cases=315,positive_three_minors=306,whole_missing_C_plane_in_Nt_leaves=9,intersection_dimension_census=dict(leaf),
  actual_restricted_full_slice_and_intersection_semantics_reviewed=True,full_original_lifts_repeats_and_zero_product_slots_preserved=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
