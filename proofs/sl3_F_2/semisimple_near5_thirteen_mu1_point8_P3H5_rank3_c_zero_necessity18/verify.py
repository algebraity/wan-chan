"""Full original shared-d and complete physical-kernel proof of c(t)=0."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json':'a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3',
 'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/verify.py':'936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def lin(vs,z):
 v=0
 for i,a in enumerate(vs):
  if z>>i&1:v^=a
 return v
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';spec=importlib.util.spec_from_file_location('P3H5_czero_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 image=lambda a,b:sum(A.tr(a,b,1<<i)<<i for i in range(8))
 x=64;W=set(A.radical(x));N=span(A.rows(x));D=span(image(a,b)for a,b in product(basis(W),repeat=2))
 assert W==span([1,4,64,128])and len(N)==16 and len(D)==8
 S3s=sorted({tuple(sorted(span(vs)))for vs in combinations(sorted(N-{0}),3)if len(span(vs))==8});assert len(S3s)==15
 canon=[];count=Counter();allraw=[]
 for t in sorted(W-{0,x}):
  Nt=span(A.rows(t))
  if len(Nt)!=16:continue
  wt=set(A.radical(t));R={v for v in wt if all(not dot(d,v)for d in D)}
  assert len(R)==8 and R&W=={0,x}
  kernels=sorted({tuple(sorted(span(vs)))for vs in combinations(sorted(R-{0}),2)if len(span(vs))==4 and x not in span(vs)})
  assert len(kernels)==4
  flag=not any(A.mul(A.mat(t),A.mat(t)));tag='FLAG'if flag else'SEM'
  for K in kernels:
   assert set(K)&W=={0};mk=span(image(x,v)for v in K);assert len(mk)==4 and mk<=N
   raw=[];extensions=[]
   for S in S3s:
    raw.append({'full_S3_basis':basis(S),'contains_actual_MxK':mk<=set(S)});count['raw']+=1
    if not mk<=set(S):continue
    ann={v for v in range(256)if all(not dot(s,v)for s in S)};assert len(ann)==32
    v,a,b=next((v,a,b)for v,a,b in product(basis(K),basis(ann),basis(ann))if A.tr(v,a,b))
    assert v in K and all(not dot(s,z)for s,z in product(S,(a,b)))and A.tr(v,a,b)==1
    rec={'SEM_center_x':x,'rank4_common_first_t':t,'t_type':tag,'physical_R3_basis':basis(R),
      'physical_K2_basis':basis(K),'actual_MxK_plane_basis':basis(mk),'full_S3_basis':basis(S),'physical_AnnS3_basis5':basis(ann),
      'positive_middle_v':v,'positive_first_a':a,'positive_third_b':b,'literal_positive_tensor_coefficient':1}
    extensions.append(rec);canon.append(rec);count[tag]+=1
   assert len(raw)==15 and len(extensions)==3
   allraw.append({'rank4_t':t,'physical_K2_basis':basis(K),'all15_full_S3_candidates':raw})
 assert len(canon)==108 and len(allraw)==36 and count=={'raw':540,'FLAG':36,'SEM':72}
 kernel=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json');maps=kernel['all28_actual_SEM_transports']
 actual=[];cells=0
 for tr in maps:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];xx=tr['SEM_input'];assert lin(fw,64)==xx
  assert all(lin(bw,lin(fw,1<<i))==1<<i for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  cov=lambda s:sum(dot(s,bw[i])<<i for i in range(8))
  for r in canon:
   t=lin(fw,r['rank4_common_first_t']);K=span(lin(fw,z)for z in r['physical_K2_basis']);S=span(cov(z)for z in r['full_S3_basis'])
   v,a,b=[lin(fw,r[k])for k in('positive_middle_v','positive_first_a','positive_third_b')]
   assert v in K and all(not dot(s,z)for s,z in product(S,(a,b)))and A.tr(v,a,b)==1
   assert len(span(A.rows(t)))==16 and all(image(xx,z)in S for z in K)
   actual.append({'SEM_center_x':xx,'rank4_common_first_t':t,'t_type':r['t_type'],'physical_K2_basis':basis(K),'full_S3_basis':basis(S),
    'positive_middle_v':v,'positive_first_a':a,'positive_third_b':b,'literal_positive_tensor_coefficient':1})
 assert len(actual)==3024 and cells==14336
 assert len({(r['SEM_center_x'],r['rank4_common_first_t'],tuple(r['physical_K2_basis']),tuple(r['full_S3_basis']))for r in actual})==3024
 scalar=[]
 for a,d,k in product(range(2),repeat=3):
  lhs=((a^d)&a)^((a^k^d)&(a^k));rhs=k&(k^d);assert lhs==rhs;scalar.append([a,d,k,lhs,rhs])
 nz=[]
 for f,g in product(range(1,32),repeat=2):
  z=next(z for z in range(32)if dot(f,z)and dot(g,z));nz.append([f,g,z])
 assert len(nz)==961
 return dict(scope='Necessary c(t)=0 for the full original point8 P3H5 active(1,2), AHrank3 form, at every actual rank4 common first point. No offset or pointweight assumption.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all36_physical_kernel_covers_with15_S3_each=allraw,all108_canonical_positive_quotient_witnesses=canon,
  all3024_actual_center_positive_quotient_witnesses=actual,canonical_census=dict(count),actual_transport_coefficient_checks=cells,
  all8_original_two_product_diagonal_scalar_identities=scalar,all961_nonzero_five_variable_linear_form_product_witnesses=nz,
  same_original_d_retained_for_every_common_middle_kernel_input=True,
  c_t_one_forces_MxK_contained_full_S3_and_actual_double_quotient_zero=True,
  complete_physical_kernel_cover_does_not_assume_filtered_middle_span_classification=True,
  original_full_c_at_unique_IH_kernel_t_is_zero=True,valid_for_both_FLAG_and_SEM_commonpoint=True,
  all_original_full_lifts_zero_products_and_repeats_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H5_RANK3_FULL_C_AT_COMMON_FIRST_POINT_ZERO_NECESSITY_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  canonical_positive_contexts=108,actual_positive_contexts=3024,raw_canonical_contexts=540,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
