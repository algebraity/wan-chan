"""Agent2 independent direct-matrix and support-set audit; no primary import."""
from pathlib import Path
from itertools import product
import importlib.util,hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
PARENT=HERE.parent/'semisimple_minimal12_rank7_common_remainder_span18/analytic_independent_audit.py'
sp=importlib.util.spec_from_file_location('independent_matrix',PARENT);M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();pd='73ea09b99f8aab8f0d50c450b40ca55400cde84a2d3b3dda026e01500dc9cf5a';ps='5115e5464579c6996525437b63a9dd51b50db9ce896addfb602f8259d333e637'
 assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps
 d=json.loads((HERE/'data.json').read_text())
 corrected=dict(d);corrected['source_sha256']='883a4b41fd0ebd449750530f5082b821d5c8735db53ae96ed67b67414d1dbd9f'
 assert hashlib.sha256((json.dumps(corrected,indent=2)+'\n').encode()).hexdigest()=='b74da62e203fbac5c594c1063843c9f3726546c536b9e9322283df68447ea839'
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 mat=[M.lin(M.BS,u)for u in range(256)]
 def contraction(y):
  return [sum(M.tr(M.mul(M.mul(mat[y],b)^M.mul(b,mat[y]),c))<<j for j,c in enumerate(M.BS))for b in M.BS]
 parent=json.loads((HERE.parent/'semisimple_minimal12_rank7_common_remainder_span18/data.json').read_text())
 expected={}
 for g in parent['all336_rank7_common_span_records']:
  for r in g['all6_active_A_lines']:
   expected[g['SEM_input'],g['rank7_kernel_input'],r['common_U_kernel_point_y']]=r['common_full_R_span_basis']
 actual=d['all1008_actual_point_records'];assert len(actual)==len(expected)==1008
 assert {(r['SEM_input'],r['selected_rank7_kernel_input'],r['common_point_y'])for r in actual}==set(expected)
 kinds={}
 for r in actual:
  x,v,y=r['SEM_input'],r['selected_rank7_kernel_input'],r['common_point_y'];S=M.span(expected[x,v,y]);im=M.span(contraction(y))
  assert r['common_full_R_span_basis']==expected[x,v,y]
  assert len(im)==16 and len(S)==32 and im=={c for c in S if not M.dot(c,y)}
  assert all(not M.dot(c,x)and not M.dot(c,v)for c in S)
  kind='FLAG'if not M.mul(mat[y],mat[y])else'SEM';kinds[kind]=kinds.get(kind,0)+1
  assert kind==r['point_type']and r['point_rank']==4 and r['other_paired_point_rank']==(len(M.span(contraction(x^y))).bit_length()-1)
 assert kinds=={'FLAG':336,'SEM':672}
 # Use literal sets of slots, independently of the primary mask filtering.
 slots=set(range(6));outers=[s for s in range(64)if s.bit_count()in(5,6)]
 assert {(a,c)for a,c in d['all49_outer_support_pairs_after_tight4']}==set(product(outers,repeat=2))
 candidates=set()
 for a,c in product(outers,repeat=2):
  A={j for j in slots if a>>j&1};C={j for j in slots if c>>j&1}
  for b in range(1,64):
   B={j for j in slots if b>>j&1}
   if len(A)==5 and A&B:continue
   if len(C)==5 and C&B:continue
   if len(B&C)==1 or len(A&B)==1 or len(A&B&C)%2:continue
   candidates.add((a,b,c))
 stored={(r['a6'],r['b6'],r['c6'])for r in d['all37_nonunit_kernel_support_candidates']};assert len(candidates)==37 and stored==candidates
 near={v for v in candidates if v[0]!=63 or v[2]!=63};assert len(near)==6
 for a,b,c in near:assert b.bit_count()==1 and a==c==63^b
 assert {(r['a6'],r['b6'],r['c6'])for r in d['all6_near5_patterns_excluded_by_actual_point4_theorems']}==near
 for r in d['all6_near5_patterns_excluded_by_actual_point4_theorems']:assert r['selected_K_y_count']==3 and r['selected_y_weight']==r['selected_x_plus_y_weight']==4
 dup={(a,b,c)for a,b,c in candidates-near if b.bit_count()==2};assert len(dup)==15
 assert {(r['a6'],r['b6'],r['c6'])for r in d['all15_weight2_patterns_excluded_by_minimal_pair_independence']}==dup
 final=candidates-near-dup;assert len(final)==16 and all(a==c==63 and b.bit_count()in(4,6)for a,b,c in final)
 assert {(r['a6'],r['b6'],r['c6'])for r in d['all16_final_remainder_support_patterns']}==final
 supports={(b,k,b.bit_count()+k.bit_count(),b.bit_count()+6-k.bit_count())for _,b,_ in final for k in range(64)if b.bit_count()+k.bit_count()>=6 and b.bit_count()+6-k.bit_count()>=4}
 assert len(supports)==919
 assert {(r['b_R_y6'],r['b_K_y6'],r['selected_y_weight'],r['selected_x_plus_y_weight'])for r in d['all919_necessary_selected_K_R_y_supports']}==supports
 out={'status':'AGENT2_INDEPENDENT_RANK7_POINT_PROFILE_PASS','primary_data_sha256':pd,'primary_source_sha256':ps,'audit_source_sha256':sha(Path(__file__)),'actual_point_records':1008,'complete_support_patterns':37,'near5_patterns':6,'duplicate_pair_patterns':15,'final_patterns':16,'selected_support_assignments':919,'rank7_excluded':False,'rank8_covered':False,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
