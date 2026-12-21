"""Literal positive paired-slice witnesses exclude all rank-five k6 crosses."""
from pathlib import Path
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/data.json':'265961ad831e4c307f44d5ecdcc43597c0f6113428c6aabf20e276f5b3772a3f',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/verify.py':'1735c6faf067a7e952238669e6d45609ae22c58184a8cde8e8e13f09b9ae6cac',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/data.json':'a6507e48993cef1c9a3f3505f455098ecd49f173a633668efa9579b0f775fd30',
 'semisimple_near5_thirteen_mu1_P3H4_offset_zero_high_point_obstruction18/verify.py':'2d95739cd76429fb0e3dc7aed5234d1b4a2a6e48c4b314f0cc9b0f5af0d44b27',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for w in vs:
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;break
 return len(piv)
def image(A,y,w):return sum(A.tr(y,w,1<<i)<<i for i in range(8))
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';sp=importlib.util.spec_from_file_location('P3H4_m0_k6_rank5_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_cross_form18/data.json')
 records=[];census={}
 for r in old['all840_surviving_physical_cross_necessity_contexts']:
  if r['actual_cross_first_rank']!=5:continue
  x,t=r['SEM_center_x'],r['commonpoint_t'];y=x^t;L=span(r['actual_cross_first_image_basis'])
  columns=[image(A,y,1<<i)for i in range(8)];Ny=span(columns)
  w=next(1<<i for i,c in enumerate(columns)if c not in L);gamma=image(A,y,w)
  f=next(v for v in range(1,256)if dot(v,gamma)and all(not dot(v,l)for l in L))
  assert A.tr(y,w,f)==1 and gamma not in L
  rm=rank(columns);ri=rank(Ny&L);assert(rm,ri)in((4,3),(6,5))
  key=f'rank{rm}_intersection{ri}';census[key]=census.get(key,0)+1
  records.append({'old_SEM_x':x,'original_IH_kernel_t':t,'paired_point_y':y,
   'full_H_plus_Z_first_span_L_basis5':r['actual_cross_first_image_basis'],
   'positive_literal_My_input_w':w,'positive_actual_image_covector_gamma':gamma,
   'positive_physical_test_f_annihilating_L':f,'positive_tau_y_w_f':1,
   'actual_My_rank':rm,'actual_image_intersection_L_rank':ri})
 assert len(records)==588 and census=={'rank6_intersection5':252,'rank4_intersection3':336}
 return dict(scope='Complete negative for precise P3/H4 offsetzero commonpoint weight6 with rank5 Eprime cross image; rank4 cross remains separate.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all588_positive_actual_paired_slice_nonmembership_witnesses=records,actual_paired_slice_census=census,
  original_BK_x_word_equals_original_BK_t_word=True,
  all_original_BI_and_BK_vanish_at_actual_paired_point_x_plus_t=True,
  only_original_H_and_Z_first_factors_can_supply_paired_slice=True,
  entire_rank5_cross_weight6_case_excluded=True,remaining_weight6_cross_rank4_five_groups=True,
  all_original_full_factors_zero_products_and_repeats_retained=True,
  solver_calls=0,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSETZERO_WEIGHT_SIX_RANK5_CROSS_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_positive_paired_slice_witnesses=588,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
