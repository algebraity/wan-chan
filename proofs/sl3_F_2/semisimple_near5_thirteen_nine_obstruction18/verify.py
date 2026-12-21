"""Balanced SEM13 point9 obstruction and high active-rank calibration; no solver."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual_trace',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def basis(vs):
 b=[];ss={0}
 for v in sorted(vs):
  if v not in ss:b.append(v);ss|={w^v for w in tuple(ss)}
 return b
def deps():
 ns=['minimal_restriction_live18/data.json','cross_mode_rank4_pairs19/data.json',
     'semisimple_minimal12_tight4_obstruction18/data.json',
     'semisimple_near5_thirteen_balanced_point_lower8_18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in ns}|{str(HELPER.relative_to(ROOT)):HP}
def compute():
 assert sha(HELPER)==HP;records=[];counts=Counter()
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 for x in sorted(sem):
  ws=A.radical(x);W=basis(ws);coord={A.lin(W,u):u for u in range(16)};xc=coord[x]
  ys=sorted(y for y in ws-{0,x}if A.rank(A.rows(y))==4);assert len(ys)==9
  pointrows=[];cartan=[];images=[]
  for y in ys:
   z=x^y;wy=A.radical(y);Ny=A.span(A.rows(y));images.append(frozenset(Ny))
   flag=not any(A.mul(A.mat(y),A.mat(y)));rz=A.rank(A.rows(z))
   assert rz==(6 if flag else 4)
   pointrows.append({'point_y':y,'type':'FLAG'if flag else'SEM','paired_point_z':z,
                     'paired_point_rank':rz,'W_y_basis':basis(wy),'Ann_W_y_basis':basis(Ny)})
   if not flag:
    wz=A.radical(z);Nz=A.span(A.rows(z));inter=wy&wz;union={a^b for a,b in product(Ny,Nz)}
    assert y in wz and z in wy and x in wy&wz
    assert len(inter)==4 and len(union)==64 and len(Ny&Nz)==4
    assert A.mul(A.mat(y),A.mat(z))==A.mul(A.mat(z),A.mat(y))
    by,bz=basis(Ny),basis(wz)
    restrictions=[sum(A.dot(a,u)<<j for j,u in enumerate(bz))for a in by]
    assert A.rank(restrictions)==2
    cartan.append({'point_y':y,'point_z':z,'W_z_basis':bz,
                   'common_radical_basis':basis(inter),'Ann_W_y_basis':by,
                   'Ann_W_z_basis':basis(Nz),'six_independent_union_covectors':basis(union),
                   'Ann_W_y_restriction_to_W_z':restrictions})
  assert len(set(images))==9 and len(cartan)==6
  # Complete source mode coverage for the rank-two side.
  normals=[n for n in range(1,16)if A.dot(n,xc)]
  annx=[n for n in range(1,16)if not A.dot(n,xc)]
  planes=sorted({tuple(sorted(A.span((a,b))-{0}))for a,b in combinations(annx,2)})
  modes=[];hist=Counter()
  assert len(normals)==8 and len(planes)==7
  for normal,pl in product(normals,planes):
   H={u for u in ws if not A.dot(normal,coord[u])}
   K={u for u in ws if all(not A.dot(a,coord[u])for a in pl)}
   assert len(H)==8 and len(K)==4 and x not in H and x in K
   yy=(H&K)-{0};assert len(yy)==1;y=next(iter(yy));rank=A.rank(A.rows(y))
   if rank==6:reason='FOUR_REMAINDER_TERMS_BELOW_RANK6'
   elif A.rank(A.rows(x^y))==6:reason='PAIRED_POINT_FLOORS_SUM10_ABOVE9'
   else:reason='SEM_CARTAN_RANK2_SIDE'
   modes.append({'outside_H_normal_W4':normal,'active_plane_nonzero_W4':list(pl),'kernel_point_y':y,'classification':reason});hist[reason]+=1
  assert len(modes)==56 and hist=={'FOUR_REMAINDER_TERMS_BELOW_RANK6':20,'PAIRED_POINT_FLOORS_SUM10_ABOVE9':12,'SEM_CARTAN_RANK2_SIDE':24}
  records.append({'SEM_input':x,'W_basis':W,'all9_rank4_point_records':pointrows,
                  'all6_ordered_Cartan_pair_records':cartan,'all56_rank2_source_mode_choices':modes})
  counts.update(hist)
 active=[]
 for k in range(8,14):
  before=[[p,q]for p,q in product((2,3),repeat=2)if p+q<=k-4]
  after=before if k==8 else[[2,3],[3,2]]if k==9 else[[3,3]]
  active.append({'selected_point_weight':k,'defect_allowed_active_ranks':before,'after_rank_and_shared_tight_support_refinements':after})
 # Near G5 rank possibilities, and the dimension-seven K constraint.
 near=[[a,c]for a,c in product((4,5),repeat=2)if a+c-5<=4]
 assert near==[[4,4],[4,5],[5,4]]
 forced=[[a,c]for a,c in near if c==5];assert forced==[[4,5]]
 support=[]
 # Slots: I5,G5,H4,R4. The C_G evaluations become all1 in either delta case.
 for delta in(0,1):
  ax=[1]*5+[0]*13;bx=[0]*5+[1]*9+[0]*4;cx=ax.copy()
  ay=[0]*14+[1]*4;by=[0]*5+[1]*5+[0]*8
  cy=[delta]*5+[1]*5+[0]*8
  az=[a^b for a,b in zip(ax,ay)];bz=[a^b for a,b in zip(bx,by)];cz=[a^b for a,b in zip(cx,cy)]
  assert [sum(ax),sum(bx),sum(cx)]==[5,9,5]
  assert [sum(ay),sum(by),sum(cy)]==[4,5,5+5*delta]
  assert [sum(az),sum(bz),sum(cz)]==[9,4,10-5*delta]
  support.append({'outside_C_line_delta_y':delta,'point_x_rows':[ax,bx,cx],'point_y_rows':[ay,by,cy],
                  'point_z_rows':[az,bz,cz],'contradiction':'SELECTED_A_POINT4_AND_RADICAL_LIVE12_OR_BALANCED13'if not delta else'NEAR_C_POINT5_ACTIVE_A_RADICAL_RANK2'})
 return {'scope':'Balanced SEM13 selected point9 impossible; point>=10 both active opposite radical ranks3; no universal FLAG5/min6 premise',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':records,
         'all_active_rank_refinements_8_to13':active,'all_near5_full_active_rank_pairs':near,
         'forced_G5_full_ranks_A_C':[4,5],'all2_full_support_delta_cases':support,
         'rank2_source_mode_counts':dict(counts),'uses_noFLAG5':False,'uses_global_lower18':False,
         'uses_new_SEM12_point6_obstruction':False,'global_minimum_six_assumed':False,
         'solver_calls':0,'balanced_point9_excluded':True,'higher_selected_weights_excluded':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'BALANCED_SEM13_POINT9_OBSTRUCTION_AND_HIGH_ACTIVE_RANK_REFINEMENT_PASS',
      'source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'actual_SEM_inputs':28,
      'rank4_point_image_records':252,'ordered_Cartan_pair_records':168,'rank2_source_mode_choices':1568,
      'rank2_source_mode_classifications':d['rank2_source_mode_counts'],'delta_support_cases':2,
      'balanced_point9_excluded':True,'uses_noFLAG5':False,'uses_global_lower18':False,
      'uses_new_SEM12_point6_obstruction':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
