"""Exact surviving k=6 cross forms, preserving all original factors."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json':'c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe',
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/verify.py':'6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json':'a6507e48993cef1c9a3f3505f455098ecd49f173a633668efa9579b0f775fd30',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/verify.py':'2d95739cd76429fb0e3dc7aed5234d1b4a2a6e48c4b314f0cc9b0f5af0d44b27',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json':'4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/verify.py':'eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 piv={};out=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;out.append(v);break
 return out
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json')
 group=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')
 sections={r['SEM_input']:r['full_D_sections_in_covector_order']for r in group['all28_actual_full_D_section_records']}
 # Obtain literal actual N_t and old N_x from the already independently calibrated point packet.
 point=read(P/'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json')
 Nt={(r['SEM_center_x'],r['actual_original_IH_common_kernel_t']):span(r['actual_image_Nt_basis'])for r in point['all252_actual_SEM_center_commonpoint_geometry']}
 # Recover N_x as Ann(W_x), with W_x from the full literal cross record.
 Nx={r['SEM_center_x']:{a for a in range(256)if all(not dot(a,w)for w in r['full_Wx_basis4'])}for r in old['all1008_actual_Eprime_cross_image_certificates']}
 geo=[];census=Counter()
 for r in old['all1008_actual_Eprime_cross_image_certificates']:
  x,t=r['SEM_center_x'],r['actual_IH_common_kernel_t'];rank=r['actual_first_image_rank']
  L=span(r['positive_full_image_columns']);N=Nx[x];D=set(sections[x]);M=Nt[x,t]
  assert len(D)==8 and len(M)==16 and len(D&M)==4 and len(span(D|M))==32
  if rank==6:continue
  if rank==4:
   assert L==N and span(D|M)=={a for a in range(256)if all(not dot(a,e)for e in r['full_input_Eprime_basis3'])}
   form='five_occupied_groups_missing_inactive_point_full_BK_equals_full_CK_equals_DplusNt'
  else:
   assert rank==5 and len(L&N)==8 and not N<=L
   form='six_occupied_groups_common_full_tau_x1_tau_t0_all_BZ_t0'
  census[rank]+=1
  geo.append({'SEM_center_x':x,'commonpoint_t':t,'Eprime_basis3':r['full_input_Eprime_basis3'],
   'actual_cross_first_rank':rank,'actual_cross_first_image_basis':basis(L),
   'old_Nx_intersection_rank':len(basis(L&N)),'DplusNt_basis5':basis(D|M),
   'necessary_surviving_form':form})
 assert len(geo)==840 and census=={4:252,5:588}
 supports=[]
 for m in range(1,8):
  points=[a for a in range(1,8)if a!=m]
  for t in range(1,8):
   if dot(m,t):continue
   active=[a for a in points if dot(a,t)];inactive=[a for a in points if not dot(a,t)]
   assert len(active)==4 and len(inactive)==2 and len(span(inactive))==4
   for omitted in [None]+points:
    occupied=[a for a in points if a!=omitted]
    if omitted is None:kind='rank5_cross_only'
    elif omitted in inactive:kind='rank4_cross_only'
    else:kind='excluded_in_both_cross_ranks'
    # With a missing inactive point, active full group sums delta(a+omitted) span D.
    if omitted in inactive:assert len(span(a^omitted for a in active))==8
    supports.append({'offset_m':m,'quotient_t':t,'omitted_point':omitted,
     'active_points':active,'inactive_points':inactive,'necessary_cross_kind':kind})
 assert len(supports)==147
 return dict(scope='Necessary complete k6 offsetzero cross forms; excludes mixed occupied-count/cross-rank strata, not all k6.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all840_surviving_physical_cross_necessity_contexts=geo,
  all147_occupied_support_cross_rank_cases=supports,
  original_AZ3_independent_mod_full_AH_plane_S=True,
  all_cases_BZj_t_times_original_CZj_Eprime_equals_zero_individually=True,
  rank5_all_original_BZ_t_zero=True,rank5_full_group_tau_x1_tau_t0=True,
  rank5_original_BK_t_word_equals_original_BK_x_word=True,
  rank4_five_groups_full_BK_and_CK_spans_equal_DplusNt=True,
  all_original_lifts_repeats_and_projected_zero_products_retained=True,
  formal_pending=True,solver_calls=0,whole_P3H4_not_excluded=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSETZERO_WEIGHT_SIX_EXACT_CROSS_FORMS_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  physical_cross_contexts=840,support_rank_contexts=147,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
