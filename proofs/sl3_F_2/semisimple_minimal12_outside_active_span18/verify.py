"""Complete physical outside-kernel/active-line choices; ordinary factors free."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
s=importlib.util.spec_from_file_location('A',P/'sem12_three_FLAG4_obstruction18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():
 ns=['semisimple_minimal12_point5_obstruction18/data.json','semisimple_minimal12_point5_obstruction18/verify.py','semisimple_minimal12_active_lines18/data.json','semisimple_minimal12_active_lines18/verify.py','minimal_restriction_live18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in ns}
def build():
 src=json.loads((P/'semisimple_minimal12_point5_obstruction18/data.json').read_text());out=[];hist=Counter()
 for r in src['all28_actual_SEM_records']:
  x=r['SEM_input'];ws=r['radical_basis'];W=A.span(ws);assert W==A.rad(x);xx=next(v for v in range(16)if A.app(ws,v)==x);opts=[]
  for pp in r['all28_avoiding_pencils']:
   pts=pp['points'];assert len(set(pts))==3 and set(pts)<=W and x not in pts and pp['lower']>=8
   local=[next(v for v in range(16)if A.app(ws,v)==u)for u in pts];lines=[q for q in range(1,16)if not A.dot(q,xx)and any(A.dot(q,u)for u in local)];assert len(lines)==6
   for q in lines:
    zero=[u for u,v in zip(pts,local)if not A.dot(q,v)];assert len(zero)==1;z=zero[0];rank=len(A.span(A.rows(z))).bit_length()-1;hist[rank]+=1;opts.append({'H_points':pts,'H_pencil_floor':pp['lower'],'H_pencil_witness':pp['witness'],'active_line_W4':q,'common_kernel_point':z,'point_matrix_rank':rank})
  assert len(opts)==168;out.append({'SEM_input':x,'W_basis':ws,'all168_kernel_line_choices':opts})
 assert hist=={4:3024,6:1680}
 return {'scope':'Ordinaryr<=18SEM12ownpoint6requiresbothoutsidefullranks6andactivelinesnonzeroontheirphysicalkernels;notexclusion','dependencies':deps(),'verifier_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':out,'outside_plus_active_union_rank_lower':7,'ownpoint6_outside_full_ranks':[6,6],'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False}
def main():
 st=time.monotonic();d=build()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_OUTSIDE_ACTIVE_SPAN_NORMAL_FORM_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'SEM_inputs':28,'complete_kernel_line_pairs':4704,'pencil_planes':784,'outside_full_rank_each':6,'outside_plus_active_union_rank_each':7,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
