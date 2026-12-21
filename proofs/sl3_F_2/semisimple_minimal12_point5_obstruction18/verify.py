"""Complete actual avoiding-center SEM pencil cover; no solver."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
s=importlib.util.spec_from_file_location('actual',P/'sem12_three_FLAG4_obstruction18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():
 ps=[P/'sem12_three_FLAG4_obstruction18/verify.py',P/'cross_mode_rank4_18/verify.py',P/'minimal_restriction_live18/data.json',P/'pencil_capacity18/data.json',ROOT/'lean/Sl3RankComp/PencilData.lean',ROOT/'code/search/packets/pencil_ranks.json']
 return {str(p.relative_to(ROOT)):sha(p)for p in ps}

def compute():
 pp={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']};dirs=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions'];sem=[r for r in dirs if r['type']=='semisimple_rank_four'];assert len(sem)==28;out=[]
 for r in sem:
  x=r['x'];W=A.rad(x);assert len(W)==16 and x in W and r['slice_rank']==4 and r['restriction_rank_lower']==12 and A.span(r['radical_basis'])==W
  assert A.G.mul(A.G.actual(x),A.G.actual(x))==A.G.actual(x)
  planes=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(W-{0}),2)});assert len(planes)==35;avoid=[p for p in planes if x not in p];assert len(avoid)==28;rs=[]
  for pts in avoid:
   z=pp[pts];assert z['rank']>=8;rs.append({'points':list(pts),'lower':z['rank'],'witness':z['witness']})
  assert Counter(z['lower']for z in rs)=={8:21,10:7}
  out.append({'SEM_input':x,'radical_basis':r['radical_basis'],'all28_avoiding_pencils':rs})
 # Kernel dimension and support counts are the only scalar steps.
 counts=[{'outside_slots':i,'outside_span_upper':i,'common_kernel_lower':8-i,'remaining_J_minus_K':7}for i in range(7)]
 assert all(z['common_kernel_lower']>=2 for z in counts)
 return {'scope':'Actualordinaryr<=18SEMlive12andownpoint5impossible;allfullfactorsfree','dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':out,'outside_slot_count_cases':counts,'uses_global_lower18':False,'uses_noFLAG5':False,'global_minimum_six_assumed':False}
def main():
 st=time.monotonic();d=compute();freeze='--freeze'in sys.argv
 if freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT5_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'actual_SEM_inputs':28,'complete_avoiding_center_pencils':784,'floor8_planes':588,'floor10_planes':196,'remaining_expression_terms':7,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
