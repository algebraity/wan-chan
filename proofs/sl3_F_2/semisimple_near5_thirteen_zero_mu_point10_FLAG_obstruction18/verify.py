"""A partition of a one-kernel column map contradicts actual image overlap."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('actual_FLAG10_overlap',ACT)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def coeff(bs,v):
 return next(t for t in range(1<<len(bs))if xor(b for i,b in enumerate(bs)if t>>i&1)==v)
def matrix(a,bb,cc):return [sum(A.tr(a,b,c)<<j for j,c in enumerate(cc))for b in bb]
def columns(rows):return [sum((rows[i]>>j&1)<<i for i in range(4))for j in range(4)]
def compute():
 deps={str(ACT.relative_to(ROOT)):APIN}
 for name in ['semisimple_near5_thirteen_zero_mu_point10_domains18','semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18']:
  for f in ['data.json','verify.py']:
   q=P/name/f;deps[str(q.relative_to(ROOT))]=sha(q)
 assert deps['proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_domains18/data.json']=='774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57'
 assert deps['proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18/data.json']=='c6ea7b475c2b4f200446d1c47ae79cbd9666c755544c6e80b95bc96f39ab0d89'
 old=json.loads((P/'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json').read_text())
 records=[];census=Counter()
 for sr in old['all28_actual_SEM_records']:
  x=sr['SEM_input'];W=sr['W_basis'];O=sr['middle_input_basis4_complement_W']
  assert A.mul(A.mat(x),A.mat(x))==A.mat(x) and rank(A.rows(x))==4
  assert A.span(W)==A.radical(x) and rank(W+O)==8
  planes=[]
  for er in sr['all7_active_kernel_planes']:
   if er['plane_type']!='FLAG_REG':continue
   fs=[v for v in er['points']if v!=x and not any(A.mul(A.mat(v),A.mat(v)))];assert len(fs)==1
   f=fs[0];z=x^f;assert rank(A.rows(f))==4 and rank(A.rows(z))==6
   assert f in A.span(W) and A.radical(z)==A.span([x,f])
   cases=[]
   for cr in er['all31_full_CG_superspaces']:
    if cr['excluded_by_original_five_support']:continue
    S=cr['full_CG_three_space_basis'];L=cr['third_input_basis4_complement_x_in_kerS']
    assert rank(S)==3 and all(not A.dot(c,v)for c,v in product(S,[x,f]))
    assert rank([x]+L)==5 and all(not A.dot(c,v)for c,v in product(S,L))
    assert f in A.span([x]+L)
    mf,mz=matrix(f,O,L),matrix(z,O,L)
    original=cr['matrix_rows4_at_x_u_xplusu'];u=er['chosen_u']
    assert [mf,mz]==([original[1],original[2]]if f==u else[original[2],original[1]])
    cf,cz=columns(mf),columns(mz);inter=A.span(cf)&A.span(cz)
    assert len(inter)==2
    v=min(inter-{0});af,az=coeff(cf,v),coeff(cz,v)
    assert v and xor(c for i,c in enumerate(cf)if af>>i&1)==xor(c for i,c in enumerate(cz)if az>>i&1)==v
    census[(rank(cf),rank(cz),rank(cf+cz))]+=1
    cases.append({'full_CG_three_space_basis':S,'third_input_basis4':L,'matrix_rows4_at_FLAG_REG':[mf,mz],
     'common_nonzero_column_image_vector':v,'FLAG_column_combination':af,'REG_column_combination':az})
   assert len(cases)==15
   planes.append({'FLAG_input':f,'REG_input':z,'actual_full_CG_domains15':cases})
  assert len(planes)==3
  records.append({'SEM_input':x,'W_basis':W,'middle_input_basis4':O,'FLAG_kernel_planes3':planes})
 # Universal calibration of all five-column maps up to a common image isomorphism.
 # The mathematical proof below uses only ker B=span(P), never this choice.
 markers=[]
 for p in range(1,32):
  pivot=(p&-p).bit_length()-1;other=[j for j in range(5)if j!=pivot]
  bs=[0]*5
  for j,i in enumerate(other):bs[i]=1<<j
  bs[pivot]=xor(bs[i]for i in other if p>>i&1)
  assert rank(bs)==4 and [t for t in range(32)if xor(b for i,b in enumerate(bs)if t>>i&1)==0]==[0,p]
  for mask in range(32):
   uniform=(mask&p)in(0,p)
   left=A.span([b for i,b in enumerate(bs)if mask>>i&1]);right=A.span([b for i,b in enumerate(bs)if not(mask>>i&1)])
   assert (left&right=={0})==uniform
   if uniform:markers.append({'kernel':p,'support':mask,'disjoint_image_dimensions':[rank([b for i,b in enumerate(bs)if mask>>i&1]),rank([b for i,b in enumerate(bs)if not(mask>>i&1)])]})
 assert len(records)==28 and sum(census.values())==1260 and len(markers)==422
 return {'scope':'Precise zero-mu SEM13 opposite point10: every FLAG/REG active A kernel plane is impossible; SEM/SEM cases remain open.',
  'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'all28_actual_SEM_records':records,
  'universal_kernel_partition_marker_cases422':markers,'all_kernel_marker_assignments_checked':992,
  'image_rank_census':[{'FLAG_rank':a,'REG_rank':b,'joint_rank':c,'cases':n}for(a,b,c),n in sorted(census.items())],
  'actual_FLAG_kernel_planes':84,'newly_excluded_full_domains':1260,'canonical_newly_excluded_domains':45,
  'canonical_retained_SEM_domains':93,'all_SEM_retained_domains':2604,
  'uses_outside_c_FLAG_bit_one_and_uniform_A_marker':True,'uses_only_original_full_B_kernel_and_actual_slices':True,
  'zero_products_repeats_and_unit_kernels_retained':True,'global_optimality_used':False,'global_minimum_six_used':False,
  'ordinary_field':'F2','solver_calls':0,'formal_pending':True,'whole_zero_mu_h10_excluded':False,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'ZERO_MU_POINT10_ALL_FLAG_KERNEL_PLANES_EXCLUDED_PASS_LEAN_PENDING','data_sha256':sha(HERE/'data.json'),
  'verifier_sha256':sha(HERE/'verify.py'),'actual_SEM_inputs':28,'actual_FLAG_kernel_planes':84,
  'explicit_nonzero_image_intersection_witnesses':1260,'all_kernel_marker_assignments':992,
  'canonical_full_domains_removed':45,'canonical_full_domains_remaining':93,'whole_zero_mu_h10_excluded':False,
  'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
