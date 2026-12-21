"""Full image plus nonvanishing covector gives exact SEM12 remainder rank five."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,hashlib,json,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def cov(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={u^v for u in tuple(ss)}
 return bs
def deps():
 names=['semisimple_minimal12_outside_active_span18/data.json',
        'semisimple_minimal12_outside_active_span18/verify.py',
        'semisimple_minimal12_six_remainder_ranks18/data.json',
        'semisimple_minimal12_six_remainder_ranks18/verify.py',
        'semisimple_minimal12_six_remainder_domains18/data.json',
        'semisimple_minimal12_six_remainder_domains18/verify.py',
        'minimal_restriction_live18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in names}|{str(HELPER.relative_to(ROOT)):HELPER_PIN}
def compute():
 assert sha(HELPER)==HELPER_PIN
 ranks={x:A.rank(A.rows(x))for x in range(1,256)};assert Counter(ranks.values())=={4:49,6:206}
 src=json.loads((P/'semisimple_minimal12_outside_active_span18/data.json').read_text())
 records=[];hist=Counter()
 for r in src['all28_actual_SEM_records']:
  x,W=r['SEM_input'],r['W_basis'];ws=A.span(W)
  assert len(W)==A.rank(W)==4 and ws==A.radical(x) and A.mul(A.mat(x),A.mat(x))==A.mat(x)
  coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  D=A.span([cov(a,b)for a,b in product(W,repeat=2)]);db=basis(D)
  assert len(D)==8 and len(db)==3
  assert {y for y in ws if all(not A.dot(d,y)for d in db)}=={0,x}
  hp={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(ws-{0}),2)if x not in(a,b,a^b)}
  expected={(h,alpha)for h in hp for alpha in range(1,16)
            if not A.dot(alpha,xc)and any(A.dot(alpha,coord[y])for y in h)}
  assert len(expected)==168
  incoming=r['all168_kernel_line_choices'];keys=[(tuple(z['H_points']),z['active_line_W4'])for z in incoming]
  assert len(keys)==len(set(keys))==168 and set(keys)==expected
  out=[]
  for z in incoming:
   H=z['H_points'];alpha=z['active_line_W4']
   ys=[y for y in H if not A.dot(alpha,coord[y])];assert len(ys)==1
   y=ys[0];assert y==z['common_kernel_point'] and y not in(0,x)
   ev=sum(A.dot(d,y)<<i for i,d in enumerate(db));assert ev
   witness=next(d for d in db if A.dot(d,y))
   image=A.span(A.rows(y));rank=ranks[y]
   assert all(not A.dot(c,y)for c in image)and witness not in image
   assert A.rank(A.rows(y)+[witness])==rank+1
   assert rank==z['point_matrix_rank']and rank in(4,6)
   hist[rank+1]+=1
   out.append({'outside_kernel_H_points':H,'active_line_W4':alpha,'common_kernel_point':y,
               'actual_point_matrix_rank':rank,'D_evaluation3':ev,'full_D_nonzero_witness':witness,
               'actual_matrix_image_rows':A.rows(y),'augmented_image_rank':rank+1,
               'compatible_with_remainder_rank_upper5':rank==4})
  records.append({'SEM_input':x,'W_basis':W,'full_D3_basis':db,'all168_kernel_image_checks':out})
 assert len(records)==28 and hist=={5:3024,7:1680}
 return {'scope':'EveryactualSEM12selectedpoint6hasbothfullR6ranksEXACT5;commonphysicalkernelpointsrank4;notpoint6exclusion',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),
         'all28_actual_SEM_records':records,'augmented_image_rank_histogram':{str(k):v for k,v in sorted(hist.items())},
         'opposite_full_remainder_ranks':[5,5],'old_cross_mode_regular_tight_theorem_used':False,
         'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,
         'solver_calls':0,'whole_point6_branch_excluded':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT6_BOTH_FULL_REMAINDERS_EXACT_RANK5_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),
      'actual_nonzero_point_ranks':255,'actual_SEM_inputs':28,'complete_H_line_image_checks':4704,
      'rank4_common_kernel_cases':3024,'rank6_common_kernel_cases_rejected':1680,
      'opposite_full_remainder_ranks':[5,5],'old_crossmode_tight_theorem_used':False,
      'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,
      'solver_calls':0,'whole_point6_branch_excluded':False,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
