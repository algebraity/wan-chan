"""Full original-factor double-W and common-G-kernel domains for P3/H4."""
from pathlib import Path
from itertools import product,combinations
from functools import reduce
from operator import xor
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];X=64
PINS={
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json':'39a9936c0f60e4fb1ddcc35f55a418925639d75add7e78c9940f30891c5b4dd8',
 'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/verify.py':'b5e254097d9e78604437b44103f068f4fd5efe0b7de59da14d57340ad5df9e5a',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c',
 'alternating_three_rank5_F2/data.json':'526ed0e0ba32ac83ddbf85d06f07528383604de687cd30cc223265286c562c52',
 'alternating_three_rank5_F2/verify.py':'9018ec367a5b44683010e8c35774a513d4fca2d296035ca57d32d8dbc9a26a70',
 'pencil_capacity18/data.json':'478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 out={0}
 for v in vs:out|={w^v for w in tuple(out)}
 return out
def basis(vs):
 piv={};out=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   k=w.bit_length()-1
   if k not in piv:piv[k]=w;out.append(v);break
   w^=piv[k]
 return out
def rank(vs):return len(basis(vs))
def det(rows,cols):
 zz=[sum(((rows[r]>>c)&1)<<j for j,c in enumerate(cols))for r in range(len(rows))]
 return rank(zz)==len(cols)
def positive_minor(rows,n):
 for rr in combinations(range(len(rows)),n):
  for cc in combinations(range(len(rows)),n):
   if det([rows[i]for i in rr],cc):return [list(rr),list(cc)]
 raise AssertionError('no required positive minor')
def polyprod(a,b):
 out=set()
 for i in a:
  for j in b:
   z=tuple(sorted((i,j)))
   if z in out:out.remove(z)
   else:out.add(z)
 return out
def padd(*ps):
 out=set()
 for p in ps:out^=p
 return out
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 sp=importlib.util.spec_from_file_location('P3H4_kernel_actual',P/'sem12_three_FLAG4_obstruction18/independent_audit.py');A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 form=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json');frames=form['all1680_outside_B_frames'];assert len(frames)==1680
 W=span([1,4,64,128]);N=span(A.rows(X));D=span([1,4,128]);assert len(W)==16 and len(N)==16 and len(D)==8
 # Formal scalar diagonal and ordinary two-input alternating wedge, with
 # repeated formal variables retained. Neither uses Boolean reduction.
 formal=[];Z=[{2},{3},set()]
 for pp in combinations(range(3),2):
  z1,z2=[Z[i]for i in pp];k=z1^z2;c={0};d={1}
  diag=padd(*(polyprod(c^Z[i]^d,c^Z[i])for i in pp))
  assert diag==padd(polyprod(k,k),polyprod(d,k))
  # independent first/third scalar variables: cL,cR,u2L,u2R,u3L,u3R
  zL=[{2},{4},set()];zR=[{3},{5},set()];kL=zL[pp[0]]^zL[pp[1]];kR=zR[pp[0]]^zR[pp[1]]
  lhs=padd(*(polyprod({0}^zL[i]^kL,{1}^zR[i])for i in pp))
  rhs=padd(polyprod(kL,{1}^zR[pp[0]]),polyprod({0}^zL[pp[0]],kR))
  assert lhs==rhs
  formal.append({'active_P_indices':list(pp),'formal_diagonal_coefficients':[list(z)for z in sorted(diag)],'after_forced_d_equals_k_full_quotient_is_single_wedge':True})
 # 35 possible full H image planes, each appearing in exactly48 original
 # frames. The source frame is retained, with no physical mode normalization.
 plane_frames={}
 for fi,f in enumerate(frames):
  B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];S=tuple(sorted(span(U[:2])));assert set(S)<=N and len(S)==4
  assert B[2]^B[3]^B[4]==0 and rank(B)==rank(U)==4
  plane_frames.setdefault(S,[]).append(fi)
 assert len(plane_frames)==35 and {len(z)for z in plane_frames.values()}=={48}
 vv=sorted(v for v in range(1,256)if all(not dot(v,d)for d in D)and v not in W);assert len(vv)==30
 dom=next(z for z in read(P/'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json')['all28_actual_semisimple_domain_records']if z['SEM_input']==X)
 spaces=[z for z in dom['all307_exact_full_span_strata']if z['selected_full_rank']<=7];assert len(spaces)==306
 assert Counter(z['selected_full_rank']for z in spaces)=={4:16,5:120,6:140,7:30}
 records=[];global_census=Counter();kernel_census=Counter();negativew=0
 for S,fids in sorted(plane_frames.items()):
  f=frames[fids[0]];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];sb=basis(S);K=basis(v for v in range(256)if all(not dot(v,s)for s in sb));assert len(K)==6
  checks=[];allowed=set()
  for v in vv:
   word=[dot(v,b)for b in B[2:]];p=sum(word);assert p in(0,2)
   # Whether the outside circuit is inactive is determined by S and v;
   # check this on all48 unnormalized full frames in this exact plane.
   assert all((not any(dot(v,b)for b in frames[j]['outside_B_columns_two_missing_then_P3'][2:]))==(p==0)for j in fids)
   rows=[sum(A.tr(v,k,l)<<j for j,l in enumerate(K))for k in K];r=rank(rows);bound=2 if p else 0;ok=r<=bound
   witness=None
   if ok:allowed.add(v)
   else:
    witness=positive_minor(rows,3 if p else 1);assert det([rows[i]for i in witness[0]],witness[1]);negativew+=1
   kernel_census[(A.rank(A.rows(v)),p,r,ok)]+=1
   checks.append({'common_G_kernel_v':v,'outside_P_evaluation_word':word,'full_actual_contraction_rank':A.rank(A.rows(v)),
    'AnnS_restricted_actual_matrix_rows6':rows,'restricted_rank':r,'required_rank_upper':bound,'passes_necessary_test':ok,'positive_failing_minor':witness})
  kept=[];fail=[]
  for si,z in enumerate(spaces):
   ZZ=z['all_nonzero_common_kernel_inputs'];assert ZZ and all(v in vv for v in ZZ)
   bad=sorted(set(ZZ)-allowed)
   if bad:fail.append({'full_span_index':si,'literal_bad_common_kernel':bad[0]})
   else:kept.append(si);global_census[z['selected_full_rank']]+=1
  assert len(kept)+len(fail)==306
  records.append({'full_AH_image_plane_basis':sb,'exact_full_AH_plane':list(S),'all48_original_outside_frame_indices':fids,
   'physical_AnnS_basis6':K,'all30_common_kernel_tests':checks,'all_allowed_common_kernel_points':sorted(allowed),
   'all_retained_exact_G_full_span_indices':kept,'all_rejected_exact_G_full_spans_with_kernel_witness':fail})
 assert global_census=={6:88,7:228}
 assert sum(bool(r['all_allowed_common_kernel_points'])for r in records)==31
 assert kernel_census=={(6,2,4,False):432,(4,2,4,False):192,(4,2,2,True):144,(4,0,2,False):72,(6,2,2,True):72,(6,0,4,False):72,(6,0,2,False):54,(4,0,0,True):12}
 # Complete actual kernel-of-H plane pencil cover; every selected H plane
 # has annihilator avoiding x, and every such plane is retained here.
 pc={tuple(r['points']):r['rank']for r in read(P/'pencil_capacity18/data.json')['pencils']};maps=[];geometry=[]
 for tr in form['all28_actual_SEM_transports']:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];x=tr['SEM_input'];assert A.lin(fw,X)==x
  assert all(A.lin(bw,A.lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k)
  wa=span(A.lin(fw,w)for w in W)
  fullimage=span(sum(A.tr(a,c,1<<i)<<i for i in range(8))for a,c in product(sorted(wa),repeat=2));assert len(fullimage)==8
  eplanes=sorted({tuple(sorted((u,v,u^v)))for u,v in combinations(sorted(wa-{0}),2)if x not in(u,v,u^v)})
  assert len(eplanes)==28 and Counter(pc[e]for e in eplanes)=={8:21,10:7}
  geometry.append({'SEM_input':x,'W_basis':basis(wa),'actual_double_W_middle_output_D_basis':basis(fullimage),
   'all28_H_plane_annihilator_pencils':[{'points':list(e),'certified_pencil_lower':pc[e],'impossible_with_G9':pc[e]>9}for e in eplanes]})
  maps.append(tr)
 return dict(scope='Necessary full original-factor P3/H4 common-G-kernel domains: all IH vanish double-W; full selected G rank in6,7; 31 possible full AH planes; complete exact fullspan and H-pencil cover. No wholeP3H4 exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  canonical_x=X,canonical_W_basis=[1,4,64,128],canonical_N_basis=basis(N),canonical_D_basis=basis(D),
  formal_three_P_pair_diagonal_and_wedge_identities=formal,full_I5_H4_double_W_contribution_identically_zero=True,
  original_G9_alone_supplies_full_output_Alt3=True,full_G_span_contains_D3=True,selected_G_restriction_to_W_has_rank4=True,
  pair_rank_lower5_from_ordinary_volume_rank5=True,sylvester_full_G_rank_upper7=True,
  canonical_all306_rank4_to7_G_full_span_domains=spaces,all35_full_AH_plane_records=records,
  exact_retained_rank_census_across_planes=dict(sorted(global_census.items())),all35_planes_single_kernel_cases=1050,
  actual_single_kernel_negative_positive_minors=negativew,remaining_full_AH_planes=31,
  complete_actual28_geometry=geometry,all28_full_actual_transports=maps,
  all_full_original_I5_H4_G9_factors_zero_products_repeats_and_lifts_retained=True,
  uses_no_global_optimality_or_minimum_six_after_precise_form=True,formal_pending=True,solver_calls=0,
  full_G_rank6_not_excluded_here=True,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute();d=json.loads(json.dumps(d))
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_FULL_G_COMMON_KERNEL_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  full_AH_planes=35,retained_AH_planes=31,retained_fullspan_rank6=88,retained_fullspan_rank7=228,
  actual_single_kernel_tests=1050,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
