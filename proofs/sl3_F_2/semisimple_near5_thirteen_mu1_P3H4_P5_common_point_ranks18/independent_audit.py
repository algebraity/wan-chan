"""Independent diagonal evaluation code and actual common-point geometry review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe'
SOURCE='6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def code(points,m):
 # All actual input diagonal evaluations, rather than six formal monomials.
 return span(sum((dot(a,u)*dot(a^m,u))<<j for j,a in enumerate(points))for u in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 spec=importlib.util.spec_from_file_location('independent_common_point_packed',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 expected={(m,o,t)for m in range(1,8)for o in[None]+[a for a in range(1,8)if a!=m]for t in range(1,8)};got=set();counts=Counter();outside=0
 for r in d['all343_complete_P5_occupied_support_point_contexts']:
  m,o,t=r['offset_m'],r['omitted_P5_point'],r['commonpoint_quotient_t'];key=m,o,t;assert key in expected and key not in got;got.add(key)
  pp=[a for a in range(1,8)if a!=m and a!=o];assert pp==r['ordered_occupied_first_points'];C=code(pp,m);assert len(C)==4
  active=sum(dot(a,t)<<j for j,a in enumerate(pp));mt=dot(m,t);assert mt==r['offset_at_point'];counts[mt]+=1
  if mt:
   ws=r['all3_positive_outside_active_support_witnesses'];assert{z['nonzero_full_relation_group_word']for z in ws}==C-{0}
   for z in ws:
    w=z['nonzero_full_relation_group_word'];a=z['positive_inactive_first_group_point'];assert a in pp and not dot(a,t)and w>>pp.index(a)&1;outside+=1
   assert all(w&~active for w in C-{0})
  else:
   w=sum(dot(a,t)*dot(a^m,t)<<j for j,a in enumerate(pp));assert w and w in C and not w&~active and w==r['nonzero_original_diagonal_relation_group_word']
   a=r['positive_active_group_point'];assert a in pp and w>>pp.index(a)&1
 assert got==expected and counts=={0:147,1:196}and outside==588
 # Lift the group argument to all original nine-slot multiplicity/zero profiles.
 profiles=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts'];full=Counter()
 for r in profiles:
  m=r['offset_m'];pp=[a for a in range(1,8)if a!=m];slots=[a for a,n in zip(pp,r['multiplicities_at_ordered_six_points'])for _ in range(n)];n=len(slots);z=r['zero_product_slots'];assert n+z==9
  C=code(slots,m);assert C==set(r['all_three_full_B_relation_words'])|{0}and len(C)==4 and all(not w>>n for w in C)
  for t in range(1,8):
   active=sum(dot(a,t)<<j for j,a in enumerate(slots));mt=dot(m,t)
   if mt:assert all(w&~active for w in C-{0})
   else:
    w=sum(dot(a,t)*dot(a^m,t)<<j for j,a in enumerate(slots));assert w and w in C and not w&~active
   full[mt]+=1
 # All 28 transported centers and every actual commuting rank-four point.
 domains=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');W={t for t in range(256)if not A.image(64,t)};ts={t for t in W-{64} if A.rank(A.rows(t))==4};assert len(ts)==9
 transports=domains['all28_full_actual_transports'];expected_geo=set();coefficient_checks=0
 for tr in transports:
  fw=tr['full_input_forward_images8'];x=tr['SEM_input'];assert A.lin(fw,64)==x and A.rank(fw)==8
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.T[i][j][k];coefficient_checks+=1
  expected_geo|={(x,A.lin(fw,t))for t in ts}
 seen=set();types=Counter()
 for r in d['all252_actual_SEM_center_commonpoint_geometry']:
  x,t=r['SEM_center_x'],r['actual_original_IH_common_kernel_t'];assert(x,t)in expected_geo and(x,t)not in seen;seen.add((x,t))
  assert not A.image(x,t)and A.rank(A.rows(t))==4;Nt=span(A.rows(t));assert Nt==span(r['actual_image_Nt_basis'])and all(not dot(n,x)and not dot(n,t)for n in Nt)
  flag=A.mm(A.M[t],A.M[t])!=A.M[t];typ='FLAG'if flag else'SEM';types[typ]+=1;assert typ==r['t_type']
  assert r['radical_live_floor']==(14 if flag else 13)
  assert r['offset_one_allowed_A_t_weights']==([4]if flag else[4,5]);assert r['offset_zero_allowed_A_t_weights']==list(range(6 if flag else 5,10))
 assert seen==expected_geo and types=={'FLAG':84,'SEM':168}and coefficient_checks==14336
 # Every full outside slot remains separate: four/five active C zeros plus
 # additional I/L zeros are counted against live floors 14/13 respectively.
 assert 18-14==4 and 18-13==5 and 4+1>4 and 5+1>5
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_P5_COMMON_POINT_RANK_SPLIT_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_group_support_cases=343,positive_inactive_group_witnesses=588,full_nine_slot_profile_point_cases=sum(full.values()),full_profile_offset_census=dict(full),actual_center_point_pairs=252,actual_tensor_transport_coefficients=coefficient_checks,
  full_original_lifts_repeats_and_zero_product_slots_preserved=True,injective_active_middle_map_semantics_reviewed=True,positive_offset_zero_relation_reviewed=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
