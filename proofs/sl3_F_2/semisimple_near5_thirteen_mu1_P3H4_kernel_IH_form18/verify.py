"""Original full I/H necessities at the unique P3/H4 common G kernel."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json':'beeebe201e837a0bdd0ca8d8832888926d62d0991e77826b751aed85a242793f',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/verify.py':'fe897e8137894bc96833c7ca01bec497e900959ff54eaffec73c73e422fbe10c',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 out={0}
 for v in vs:out|={v^w for w in tuple(out)}
 return out
def basis(vs):
 pp={};out=[]
 for v in sorted(set(vs)):
  z=v
  while z:
   k=z.bit_length()-1
   if k not in pp:pp[k]=z;out.append(v);break
   z^=pp[k]
 return out
def rank(vs):return len(basis(vs))
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('P3H4_IH_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');form=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json');frames=form['all1680_outside_B_frames'];W=span([1,4,64,128]);N=span(A.rows(64))
 spaces=old['canonical_all306_rank4_to7_G_full_span_domains'];records=[];census=Counter();kept=0;neg=0
 for sr in old['all35_full_AH_plane_records']:
  S=set(sr['exact_full_AH_plane']);sb=sr['full_AH_image_plane_basis']
  for si in sr['all_retained_exact_G_full_span_indices']:
   F=spaces[si]
   if F['selected_full_rank']!=7:continue
   assert len(F['all_nonzero_common_kernel_inputs'])==1;v=F['all_nonzero_common_kernel_inputs'][0];rv=A.rank(A.rows(v));Nv=span(A.rows(v));Wv=A.radical(v)
   inter=rank(S&Nv);union=S|Nv;Q=span(union);T=W&Wv
   frows=[];pat=None
   for fi in sr['all48_original_outside_frame_indices']:
    f=frames[fi];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];ev=[dot(v,b)for b in B];p=sum(ev[2:]);l=sum(ev[:2]);assert p in(0,2)
    tag=(rv,p,inter);assert tag in((6,2,2),(4,2,1),(4,0,2));assert pat in(None,tag);pat=tag
    why=None;witness=None
    if rv==6 or p==0:
     if l!=2:why='INSUFFICIENT_ORIGINAL_FIRST_SPAN_DIMENSION'
    elif l==0:
     why='FIRST_SPAN_AT_MOST4_CANNOT_CONTAIN_NV_PLUS_S_RANK5';s=next(s for s in sorted(S)if s not in Nv);w=next(w for w in sorted(Wv)if dot(s,w));witness=[s,w]
    elif l==1:
     act=next(i for i in range(2)if ev[i]);u=U[act]
     if u not in Nv:
      why='INJECTIVE_FIVE_COLUMN_FACTORING_FORCES_ACTIVE_CL_IN_NV';w=next(w for w in sorted(Wv)if dot(u,w));witness=[act,u,w]
    if why:
     neg+=1;frows.append({'original_frame_index':fi,'L_evaluation_word':ev[:2],'excluded_reason':why,'literal_positive_evaluation_witness':witness})
    else:
     kept+=1;census[(rv,p,l)]+=1;frows.append({'original_frame_index':fi,'L_evaluation_word':ev[:2],'excluded_reason':None,'literal_positive_evaluation_witness':None})
   if rv==6:
    assert rank(Nv&N)==3 and rank(T)==1 and len(Q)==64 and S<=Nv
    t=next(iter(T-{0}));assert A.rank(A.rows(t))==4
    extra={'actual_T_radical_intersection_basis':[t],'all_original_AI_H_vanish_at_T':True,
     'active_original_AI_and_CI_contained_in_NV':True,'all_original_outside_first_span_equals_Ann_T_rank7':True}
   elif pat[1]==0:
    assert rank(T)==2 and S<=Nv and len(Q)==16
    extra={'active_original_first_span_equals_NV_rank4':True,'both_original_missing_AI_L_in_NV':True}
   else:
    assert rank(T)==2 and rank(Nv&N)==2 and rank(Q&N)==3 and len(Q)==32
    extra={'actual_T_radical_intersection_basis':basis(T),'full_Q_equals_S_plus_NV_rank5':True,
     'one_L_active_gives_injective5_column_first_span_Q_and_third_span_NV':True,
     'two_L_active_gives_both6_column_compressed_spans_Q_rank5':True,
     'two_L_active_forces_all_original_AI_H_vanish_on_actual_T2':True,'all_active_original_AI_and_CI_in_Q':True,'original_d_in_N_intersect_Q_rank3':True}
   records.append({'full_AH_plane_basis':sb,'fullspan_index':si,'unique_full_G_kernel_v':v,'actual_v_rank':rv,'outside_P_weight':pat[1],
    'actual_NV_basis':basis(Nv),'actual_S_intersect_NV_basis':basis(S&Nv),'actual_S_plus_NV_basis':basis(Q),
    'all48_original_frame_cases':frows,'further_original_factor_necessities':extra})
 assert len(records)==228 and kept==3936 and neg==7008
 assert census=={(6,2,2):864,(4,0,2):192,(4,2,1):1152,(4,2,2):1728}
 # The rank/slot inequalities behind all four deductions, including every
 # possible zero aggregated H coefficient, are explicit nonnegative covers.
 syl=[]
 for rv,p,L in [(6,2,2),(4,0,2),(4,2,1),(4,2,2)]:
  n=p+L+2
  if rv==6:lowerA=6;lowerC=6;expected=[(6,6)]
  elif p==0:lowerA=4;lowerC=4;expected=[(4,4)]
  elif L==1:lowerA=5;lowerC=4;expected=[(5,4)]
  else:lowerA=5;lowerC=5;expected=[(5,5)]
  pairs=[(a,c)for a,c in product(range(lowerA,n+1),range(lowerC,n+1))if a+c-n<=rv];assert pairs==expected
  syl.append({'actual_matrix_rank':rv,'outside_active_P':p,'active_missing_L':L,'compressed_H_slots':2,'compressed_total_slots':n,
   'necessary_active_span_rank_lower_pair':[lowerA,lowerC],'only_sylvester_allowed_rank_pair':list(pairs[0])})
 return dict(scope='Necessary original I/H factors at unique fullG kernel in precise P3/H4; no whole branch exclusion. Complete10944 original frame/kernel pairs reduce to3936; all full lifts preserved.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all228_full_AH_plane_and_G_kernel_records=records,complete_original_frame_kernel_pairs=10944,excluded_original_frame_kernel_pairs=7008,
  retained_original_frame_kernel_pairs=3936,retained_case_census=[{'actual_v_rank':k[0],'outside_P_weight':k[1],'active_missing_L':k[2],'original_cases':v}for k,v in sorted(census.items())],
  all4_compressed_matrix_sylvester_rank_cases=syl,
  every_nonzero_P_kernel_case_forces_one_original_d_in_N=True,
  actual_28_full_coordinate_transports_inherited_from_pinned_domain_theorem=True,
  compressed_H_coefficients_are_full_arbitrary_covectors_not_individual_CH_identifications=True,
  all_original_full_factors_lifts_zeros_repeats_retained=True,solver_calls=0,formal_pending=True,whole_P3H4_not_excluded=True,
  global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=json.loads(json.dumps(compute()))
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_ORIGINAL_IH_UNIQUE_G_KERNEL_FORM_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  full_plane_kernel_pairs=228,all_original_frame_kernel_pairs=10944,excluded_original_pairs=7008,retained_original_pairs=3936,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
