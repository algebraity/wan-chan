"""Independent original-frame and actual I/H common-kernel form review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='efe683899a0caa422b9dba43063a25c092bda79cb54e3bd19a31001db71e2949'
SOURCE='8f431c26e9a4f4eeb49163ac0f1a992d9ea98fa0d4e2fb99d1de135ea02866f5'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rk(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 s=importlib.util.spec_from_file_location('P3H4_IH_form_independent_packed',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 W={z for z in range(256)if not A.image(64,z)};N=span(A.rows(64))
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');spaces=old['canonical_all306_rank4_to7_G_full_span_domains'];frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
 expected={(tuple(r['full_AH_image_plane_basis']),i)for r in old['all35_full_AH_plane_records']for i in r['all_retained_exact_G_full_span_indices']if spaces[i]['selected_full_rank']==7}
 assert len(expected)==228
 oldbyS={frozenset(r['exact_full_AH_plane']):r for r in old['all35_full_AH_plane_records']}
 pc={tuple(r['points']):r['rank']for r in read(P/'pencil_capacity18/data.json')['pencils']}
 got=set();keep=Counter();reject=Counter();positive=0;allcases=0;Tflags=Counter()
 for r in d['all228_full_AH_plane_and_G_kernel_records']:
  key=tuple(r['full_AH_plane_basis']),r['fullspan_index'];assert key in expected and key not in got;got.add(key)
  S=frozenset(span(r['full_AH_plane_basis']));v=r['unique_full_G_kernel_v'];F=spaces[key[1]];assert F['all_nonzero_common_kernel_inputs']==[v]
  Nv=span(A.rows(v));Wv={z for z in range(256)if not A.image(v,z)};Q=span(S|Nv);T=W&Wv;rv=rk(Nv);p=r['outside_P_weight']
  assert span(r['actual_NV_basis'])==Nv and span(r['actual_S_intersect_NV_basis'])==S&Nv and span(r['actual_S_plus_NV_basis'])==Q
  assert(rv,p,rk(S&Nv))in((6,2,2),(4,2,1),(4,0,2))
  sr=oldbyS[S];frows=r['all48_original_frame_cases'];assert len(frows)==48 and{z['original_frame_index']for z in frows}==set(sr['all48_original_outside_frame_indices'])
  for z in frows:
   f=frames[z['original_frame_index']];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];ev=[dot(b,v)for b in B];L=sum(ev[:2]);assert sum(ev[2:])==p and z['L_evaluation_word']==ev[:2]
   reason=None
   if rv==6 or not p:
    if L!=2:reason='INSUFFICIENT_ORIGINAL_FIRST_SPAN_DIMENSION'
   elif not L:reason='FIRST_SPAN_AT_MOST4_CANNOT_CONTAIN_NV_PLUS_S_RANK5'
   elif L==1:
    active=ev[:2].index(1)
    if U[active]not in Nv:reason='INJECTIVE_FIVE_COLUMN_FACTORING_FORCES_ACTIVE_CL_IN_NV'
   assert z['excluded_reason']==reason
   if reason:
    reject[reason]+=1
    if reason=='FIRST_SPAN_AT_MOST4_CANNOT_CONTAIN_NV_PLUS_S_RANK5':
     a,w=z['literal_positive_evaluation_witness'];assert a in S and w in Wv and dot(a,w);positive+=1
    elif reason=='INJECTIVE_FIVE_COLUMN_FACTORING_FORCES_ACTIVE_CL_IN_NV':
     i,a,w=z['literal_positive_evaluation_witness'];assert ev[i]and i<2 and a==U[i]and w in Wv and dot(a,w);positive+=1
   else:keep[rv,p,L]+=1
   allcases+=1
  ext=r['further_original_factor_necessities']
  if rv==6:
   assert S<=Nv and rk(T)==1 and rk(Nv&N)==3 and len(Q)==64
   assert span(ext['actual_T_radical_intersection_basis'])==T
   t=next(iter(T-{0}));assert rk(A.rows(t))==4;Tflags[t]+=1
  elif not p:assert S<=Nv and rk(T)==2 and len(Q)==16
  else:
   assert rk(T)==2 and rk(Q)==5 and rk(Q&N)==3 and rk(Nv&N)==2
   assert span(ext['actual_T_radical_intersection_basis'])==T
   assert all(not dot(a,t)for a in Q for t in T)
   assert pc[tuple(sorted(T-{0}))]==8
 assert got==expected and allcases==10944 and sum(keep.values())==3936 and sum(reject.values())==7008
 assert keep=={(6,2,2):864,(4,0,2):192,(4,2,1):1152,(4,2,2):1728}
 rows=d['all4_compressed_matrix_sylvester_rank_cases'];assert len(rows)==4
 for r in rows:
  rv,p,L,n=r['actual_matrix_rank'],r['outside_active_P'],r['active_missing_L'],r['compressed_total_slots'];assert n==p+L+2
  loA,loC=r['necessary_active_span_rank_lower_pair'];permitted=[(a,c)for a,c in product(range(loA,n+1),range(loC,n+1))if a+c-n<=rv]
  assert permitted==[tuple(r['only_sylvester_allowed_rank_pair'])]
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_ORIGINAL_IH_UNIQUE_G_KERNEL_FORM_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  full_plane_kernel_pairs=228,original_frame_kernel_cases=allcases,retained_original_cases=3936,rejected_original_cases=7008,
  retained_case_census=[dict(actual_v_rank=k[0],P_weight=k[1],L_weight=k[2],cases=v)for k,v in sorted(keep.items())],
  positive_full_covector_nonmembership_evaluations=positive,compressed_H_rank_cases=4,regular_common_radical_points=dict(Tflags),
  all_rank4_nonzeroP_T_pencils_have_bound8=True,full_original_factor_semantics_reviewed=True,
  H_aggregate_coefficients_not_confused_with_individual_CH=True,primary_bytes_preserved=True,no_subject_import=True,
  formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
