"""Complete physical kernel-point cover for balanced SEM13 own-eight; no solver."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual_packed',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={w^v for w in tuple(ss)}
 return bs
def deps():
 ns=['minimal_restriction_live18/data.json',
     'semisimple_near5_thirteen_balanced_point_lower8_18/data.json',
     'flag_near5_tight_four_obstruction18/data.json',
     'semisimple_minimal12_tight4_obstruction18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in ns}|{str(HELPER.relative_to(ROOT)):HP}
def compute():
 assert sha(HELPER)==HP
 # Reconstruct the actual W bases directly; the balanced data is a theorem dependency.
 assert sha(P/'semisimple_near5_thirteen_balanced_point_lower8_18/data.json')=='83b4b2327076092f39cf0f16cbf28ab612992a683dd88616b9fec66c06f07a6e'
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=[];totals=Counter()
 for x in sorted(sem):
  ws=A.radical(x);W=basis(ws);coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  hyper=[n for n in range(1,16)if A.dot(n,xc)]
  annx={n for n in range(16)if not A.dot(n,xc)}
  planes=sorted({tuple(sorted(A.span((a,b))-{0}))for a,b in combinations(sorted(annx-{0}),2)})
  assert len(hyper)==8 and len(planes)==7
  modes=[]
  for n,pl in product(hyper,planes):
   H={w for w in ws if not A.dot(n,coord[w])}
   K={w for w in ws if all(not A.dot(a,coord[w])for a in pl)}
   assert len(H)==8 and len(K)==4 and x not in H and x in K
   common=(H&K)-{0};assert len(common)==1;y=next(iter(common))
   rank=A.rank(A.rows(y));assert rank in(4,6)
   modes.append({'outside_H_normal_W4':n,'outside_H_basis':basis(H),
                 'active_plane_nonzero_W4':list(pl),'active_common_kernel_basis':basis(K),
                 'kernel_point_y':y,'point_rank':rank})
  assert len(modes)==56 and Counter(r['kernel_point_y']for r in modes)=={y:4 for y in ws-{0,x}}
  kept=[i for i,r in enumerate(modes)if r['point_rank']==4]
  assert len(kept)==36
  forbidden=[[i,j]for i,j in product(kept,repeat=2)if modes[i]['kernel_point_y']==modes[j]['kernel_point_y']]
  allowed=[[i,j]for i,j in product(kept,repeat=2)if modes[i]['kernel_point_y']!=modes[j]['kernel_point_y']]
  complementary=[[i,j]for i,j in allowed if modes[i]['kernel_point_y']^modes[j]['kernel_point_y']==x]
  assert len(forbidden)==144 and len(allowed)==1152 and len(complementary)==96
  assert all(A.mul(A.mat(modes[i]['kernel_point_y']),A.mat(modes[j]['kernel_point_y']))==A.mul(A.mat(modes[j]['kernel_point_y']),A.mat(modes[i]['kernel_point_y']))for i,j in complementary)
  records.append({'SEM_input':x,'W_basis':W,'all56_single_source_mode_choices':modes,
                  'all36_rank4_mode_indices':kept,'all144_equal_point_pairs_excluded':forbidden,
                  'all1152_distinct_point_pairs_retained':allowed,
                  'all96_complementary_point_pairs_retained':complementary})
  totals.update({'single_modes':56,'regular_point_mode_rejections':20,'rank4_modes':36,'equal_point_pairs':144,'distinct_point_pairs':1152,'complementary_pairs_retained':96})
 assert len(records)==28
 # Complete support arithmetic on the five R slots when the two points coincide.
 ac=[]
 for a,c in product(range(32),repeat=2):
  if a.bit_count()<4 or c.bit_count()<4:continue
  if a.bit_count()==4 and a&c:continue
  if c.bit_count()==4 and a&c:continue
  ac.append([a,c])
 assert ac==[[31,31]]
 kk=[m for m in range(256)if m.bit_count()>=4 and 8-m.bit_count()>=4]
 assert len(kk)==70 and all(m.bit_count()==4 for m in kk)
 return {'scope':'Balanced SEM13 own8 requires distinct actual rank4 outside/active kernel points; complementary points explicitly allowed',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':records,
         'five_slot_outer_supports_after_tight4':ac,'all70_selected_eight_slot_y_supports_at_equal_points':kk,
         'totals':dict(totals),'uses_noFLAG5':False,'uses_global_lower18':False,
         'uses_SEM12_frontier':False,'global_minimum_six_assumed':False,'solver_calls':0,
         'whole_balanced_SEM13_point8_branch_excluded':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BALANCED_SEM13_POINT8_DISTINCT_ACTUAL_KERNEL_POINTS_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,**d['totals'],'five_slot_outer_support_cases':1,'equal_point_selected_K_supports':70,'uses_noFLAG5':False,'uses_global_lower18':False,'uses_SEM12_frontier':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
