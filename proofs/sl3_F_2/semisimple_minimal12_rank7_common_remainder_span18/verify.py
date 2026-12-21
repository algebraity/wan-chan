"""Actual rank-seven common-span calibration, full images and ordinary squares."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,hashlib,json,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def basis(vs):
 b=[];ss={0}
 for v in sorted(vs):
  if v not in ss:b.append(v);ss|={u^v for u in tuple(ss)}
 return b
def cov(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def poly(a,b):
 terms=set()
 for i,j in product(range(2),repeat=2):
  if a>>i&1 and b>>j&1:
   e=(int(i==0)+int(j==0),int(i==1)+int(j==1))
   if e in terms:terms.remove(e)
   else:terms.add(e)
 return sum(1<<k for k,e in enumerate([(2,0),(1,1),(0,2)])if e in terms)
def deps():
 names=['semisimple_minimal12_rank7_Ulive18/data.json',
        'semisimple_minimal12_inside_full_rank18/data.json',
        'semisimple_minimal12_outside_active_span18/data.json',
        'semisimple_minimal12_six_remainder_domains18/data.json',
        'semisimple_minimal12_six_remainders_exact5_18/data.json',
        'semisimple_minimal12_six_nine_remainder_domains18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in names}|{str(HELPER.relative_to(ROOT)):HELPER_PIN}
def compute():
 assert sha(HELPER)==HELPER_PIN
 geometry=json.loads((P/'semisimple_minimal12_rank7_Ulive18/data.json').read_text())['all336_actual_rank7_geometry_records']
 domains={r['SEM_input']:r for r in json.loads((P/'semisimple_minimal12_six_nine_remainder_domains18/data.json').read_text())['all28_actual_SEM_records']}
 records=[];pairs_total=partial_images=0
 for r in geometry:
  x,v=r['sem_input'],r['rank7_kernel_input'];W=domains[x]['W_basis'];ws=A.span(W);U=A.span(r['U_basis'])
  assert len(U)==4 and U<=ws and x not in U and v not in ws
  coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  T={q for q in range(16)if all(not A.dot(q,coord[u])for u in U)}
  assert len(T)==4
  zero_x={q for q in T if not A.dot(q,xc)};assert len(zero_x)==2
  theta=next(q for q in zero_x if q)
  D=A.span(domains[x]['fixed_D3_basis']);assert len(D)==8 and all(not A.dot(d,v)for d in D)
  eligible=[q for q in range(1,16)if not A.dot(q,xc)and any(A.dot(q,coord[u])for u in U)]
  assert len(eligible)==6 and theta not in eligible
  by_y={z['kernel_point_y']:z for z in domains[x]['all9_exact_remainder_spans']}
  lines=[];line_point={}
  for alpha in eligible:
   H={A.lin(W,u)for u in range(16)if not A.dot(alpha,u)}
   assert len(H)==8 and x in H
   yy=[u for u in U-{0}if not A.dot(alpha,coord[u])];assert len(yy)==1
   y=yy[0];assert A.rank(A.rows(y))==4
   h=next(u for u in sorted(H)if A.dot(theta,coord[u]));assert h!=0
   hb=[x]+basis(H)
   # Use a three-vector basis with x first, preserving all full output cells.
   hb=[x]+next([a,b]for a,b in product(sorted(H),repeat=2)if A.rank([x,a,b])==3)
   assert A.span(hb)==H
   outs=[cov(a,b)for a,b in product(hb,W)];assert A.span(outs)==D
   nonzero=next((a,b,c)for a,b,c in product(sorted(H),sorted(H),sorted(ws))if A.tr(a,b,c))
   S=A.span(by_y[y]['exact_full_R_span_basis']);Ay=A.span(A.rows(y))
   assert len(S)==32 and S==A.span(basis(D)+basis(Ay))
   assert all(not A.dot(q,x)and not A.dot(q,v)for q in S)
   dd=next(d for d in D if A.dot(d,y));assert dd not in Ay
   line_point[alpha]=y
   lines.append({'active_A_line_W4':alpha,'common_U_kernel_point_y':y,
                 'H_basis_center_first':hb,'theta_one_point_h':h,
                 'all12_full_partial_image_covectors':outs,'nonzero_actual_H_H_W_triple':list(nonzero),
                 'common_full_R_span_basis':basis(S),'full_D_nonzero_at_y':dd})
   partial_images+=1
  allowed=[{'active_A_line_W4':alpha,'active_C_line_W4':gamma,'common_point_y':line_point[alpha]}
           for alpha,gamma in product(eligible,repeat=2)if line_point[alpha]==line_point[gamma]]
  assert len(allowed)==12
  assert {(z['active_A_line_W4'],z['active_C_line_W4'])for z in allowed}=={
         (a,g)for a,g in product(eligible,repeat=2)if a^g in(0,theta)}
  pairs_total+=len(allowed)
  records.append({'SEM_input':x,'rank7_kernel_input':v,'W_basis':W,'outside_common_kernel_U_basis':r['U_basis'],
                  'outside_square_line_theta_W4':theta,'all6_active_A_lines':lines,
                  'all12_compatible_ordered_active_line_pairs':allowed})
 assert len(records)==336 and partial_images==2016 and pairs_total==4032
 # A two-dimensional outer support with evaluation at x equal to(1,0):
 # vanishing in either x slice leaves only the theta/theta coefficient.
 supports=[]
 for f in range(16):
  coeff=[f>>j&1 for j in range(4)]
  valid=not any(coeff[:2])and not(coeff[0]or coeff[2])
  assert valid==(f in(0,8));supports.append({'outer_coefficients4':f,'zero_both_x_slices':valid})
 products=[]
 for theta,a,c in product(range(1,4),range(4),range(4)):
  value=poly(a,c);square=poly(theta,theta)
  if value==0:assert a==0 or c==0
  if value==square:
   assert a==c==theta
   assert all(((a>>i&1)*(c>>j&1))==((theta>>i&1)*(theta>>j&1))for i,j in product(range(2),repeat=2))
  products.append({'theta2':theta,'a2':a,'c2':c,'ordinary_product3':value,
                   'equals_theta_square':value==square})
 assert len(products)==48
 return {'scope':'SEM12own6andselectedfullJrank7forcesallthreefullRrank5spanssameS_y;notrank7exclusion',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),
         'all336_rank7_common_span_records':records,'all16_outer_support_checks':supports,
         'all48_ordinary_zero_or_square_factor_checks':products,
         'all_three_full_R_ranks':[5,5,5],'uses_noFLAG5':False,'uses_global_lower18':False,
         'global_minimum_six_assumed':False,'solver_calls':0,'whole_rank7_branch_excluded':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_RANK7_ALL_THREE_REMAINDERS_COMMON_FULL_RANK5_SPAN_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),
      'actual_rank7_geometries':336,'active_line_full_partial_images':2016,
      'compatible_ordered_active_line_pairs':4032,'outer_support_truth_cases':16,
      'ordinary_square_factor_checks':48,'all_three_full_R_ranks':[5,5,5],
      'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,
      'solver_calls':0,'whole_rank7_branch_excluded':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
