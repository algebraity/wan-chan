"""Full-factor offset-zero common-point high-weight exclusion; no solver."""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import argparse, hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json':'c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe',
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/verify.py':'6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json':'4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/verify.py':'eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def dot(a,b): return (a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs: s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 piv={}; out=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   k=w.bit_length()-1
   if k in piv: w^=piv[k]
   else: piv[k]=w; out.append(v); break
 return out
def determinant(rows,cols):
 return sum(all((rows[i]>>cols[p[i]])&1 for i in range(len(rows))) for p in permutations(range(len(rows))))&1
def image(A,b,c): return sum(A.tr(1<<i,b,c)<<i for i in range(8))

def compute():
 for p,h in PINS.items(): assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
 spec=importlib.util.spec_from_file_location('P3H4_offset0_high_actual',hp)
 A=importlib.util.module_from_spec(spec); spec.loader.exec_module(A)
 groups=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json')['all5880_multiplicity_full_middle_code_contexts']
 support=[]
 for i,r in enumerate(groups):
  m=r['offset_m']; points=[a for a in range(1,8)if a!=m]
  aa=[a for a,n in zip(points,r['multiplicities_at_ordered_six_points'])for _ in range(n)]
  code=r['all_three_full_B_relation_words']
  for t in range(1,8):
   if dot(m,t): continue
   active=sum(dot(a,t)<<j for j,a in enumerate(aa))
   supported=[w for w in code if w&~active==0]
   assert len(supported)==1
   inactive=next(j for j,a in enumerate(aa)if not dot(a,t))
   positive=next(j for j in range(len(aa))if supported[0]>>j&1)
   assert dot(aa[positive],t) and dot(aa[positive]^m,t)
   support.append({'P5_multiplicity_context_index':i,'offset_m':m,'commonpoint_quotient_t':t,
    'unique_nonzero_full_B_relation_supported_on_active_G':supported[0],
    'positive_active_diagonal_original_group_slot':positive,
    'positive_inactive_original_group_slot':inactive,
    'inactive_slot_first_projected_factor':aa[inactive]})
 assert len(support)==17640
 W=span([1,4,64,128]); canonical_t=[t for t in sorted(W-{0,64})if len(basis(A.rows(t)))==4]
 assert len(canonical_t)==9
 local=[]
 for t in canonical_t:
  Wt=A.radical(t)
  Es=sorted({tuple(sorted(span(z)))for z in combinations(sorted(Wt-{0}),3)
    if len(span(z))==8 and 64 in span(z)and t not in span(z)})
  assert len(Es)==4
  local.extend((t,basis(E))for E in Es)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json')
 geometry=[]; census=Counter()
 for tr in old['all28_full_actual_transports']:
  fw=tr['full_input_forward_images8'];x=tr['SEM_input'];Wx=A.radical(x)
  Nx=span(A.rows(x));wb=basis(Wx)
  for tc,Ec in local:
   t=A.lin(fw,tc);eb=[A.lin(fw,e)for e in Ec];E=span(eb);Wt=A.radical(t)
   assert len(E)==8 and E<=Wt and x in E and t not in E
   pairs=list(product(wb,eb));ims=[image(A,b,c)for b,c in pairs]
   L=span(ims);lb=basis(L);r=len(lb);assert r>=4
   indep_pairs=[];indep_ims=[]
   for pair,im in zip(pairs,ims):
    if len(basis(indep_ims+[im]))>len(indep_ims):indep_pairs.append(list(pair));indep_ims.append(im)
   cols=next(list(c)for c in combinations(range(8),r)if determinant(indep_ims,c))
   if r==4: assert L==Nx
   census[r]+=1
   geometry.append({'SEM_center_x':x,'actual_IH_common_kernel_t':t,
    't_type':'SEM'if A.mul(A.mat(t),A.mat(t))==A.mat(t)else'FLAG',
    'full_input_Eprime_basis3':eb,'full_Wx_basis4':wb,
    'actual_first_image_rank':r,'positive_independent_input_pairs':indep_pairs,
    'positive_full_image_columns':indep_ims,'positive_minor_coordinate_columns':cols,
    'actual_image_equals_old_Nx':L==Nx,
    'allowed_high_weight_from_first_span_only':[k for k in range(5,10)if r<=11-k]})
 assert len(geometry)==1008 and census=={4:252,5:588,6:168}
 bounds=[]
 for k in range(5,10):
  bounds.append({'A_t_weight':k,'full_active_B_rank':k-1,'full_active_C_rank':5,
   'surviving_cross_original_first_span_upper':11-k,
   'conclusion':'excluded_positive_image_rank'if k>=8 else
    'excluded_rank4_image_Nx_forces_inactive_projected_first_zero'if k==7 else'remains_scoped'})
 return dict(scope='Precise P3/H4 offset-zero common point has A(t)<=6; no whole P3/H4 exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all17640_original_profile_offsetzero_support_contexts=support,
  all1008_actual_Eprime_cross_image_certificates=geometry,
  actual_cross_rank_census={str(k):v for k,v in sorted(census.items())},
  all5_original_weight_rank_bounds=bounds,
  exact_full_active_B_rank_is_A_t_minus1=True,exact_full_active_C_rank5=True,
  full_active_C_restrictions_on_Wt_lie_on_one_line_with_delta_x0_delta_t1=True,
  surviving_offsetzero_A_t_weights={'FLAG':[6],'SEM':[5,6]},
  projected_zero_products_both_orientations_and_arbitrary_full_N_lifts_retained=True,
  formal_pending=True,solver_calls=0,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])

def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSET_ZERO_COMMON_POINT_WEIGHT_AT_MOST_SIX_PASS',source_sha256=sha(H/'verify.py'),
  data_sha256=sha(H/'data.json'),original_profile_contexts=17640,actual_cross_image_contexts=1008,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
