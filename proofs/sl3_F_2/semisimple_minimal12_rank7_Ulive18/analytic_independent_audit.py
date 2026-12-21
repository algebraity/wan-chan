"""Agent2 independent actual geometry/count replay; no primary imports."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;P=HERE.parent
s=importlib.util.spec_from_file_location('own_packed',P/'semisimple_near5_thirteen_fullspan18/analytic_independent_audit.py');C=importlib.util.module_from_spec(s);s.loader.exec_module(C)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(HERE/'data.json')=='b3a89ee2088cc5652370fe6153e2b4be753a78e037eb500c18bf48982486dfca';assert sha(HERE/'verify.py')=='157ba47366e197ec0c71263091d1d0d36a88f7af113fe8ea6f3f62cba2c3e5ce';d=json.loads((HERE/'data.json').read_text());mt=[C.app(C.BASIS,x)for x in range(256)];T=[[[C.trace(C.mul(C.mul(a,b)^C.mul(b,a),c))for c in C.BASIS]for b in C.BASIS]for a in C.BASIS]
 rs={x:[sum((sum(T[i][j][k]for i in range(8)if x>>i&1)%2)<<k for k in range(8))for j in range(8)]for x in range(1,256)};rad={x:{v for v in range(256)if all(not C.dot(v,r)for r in rows)}for x,rows in rs.items()};rk={x:len(C.span(rows)).bit_length()-1 for x,rows in rs.items()};sem=[x for x in range(1,256)if C.mul(mt[x],mt[x])==mt[x]]
 pp={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']};want={(x,v)for x in sem for v in range(1,256)if v not in rad[x]and rk[v]==4 and len(rad[x]&rad[v])==4};assert len(want)==336
 got=set();checks=0
 for r in d['all336_actual_rank7_geometry_records']:
  x,v=r['sem_input'],r['rank7_kernel_input'];got.add((x,v));u=rad[x]&rad[v];p=C.span([x,v]);assert C.span(r['W_basis'])==rad[x]and C.span(r['U_basis'])==u and sorted(u-{0})==r['U_points'];assert p==set(r['joint_radical_of_U']);joint=set(range(256))
  for a in u-{0}:joint&=rad[a]
  assert joint==p and len(u&p)==1 and pp[tuple(r['U_points'])]['rank']==r['U_rank_floor']==8 and pp[tuple(r['U_points'])]['witness']==r['U_pencil_witness']
  wb=r['W_basis'];ub=r['U_basis'];xx=next(z for z in range(16)if C.app(wb,z)==x);lines=[]
  for q in range(1,16):
   if C.dot(q,xx):continue
   vv=sum(C.dot(q,next(z for z in range(16)if C.app(wb,z)==a))<<i for i,a in enumerate(ub));lines.append({'W_covector4':q,'U_covector2':vv,'allowed_nonzero_on_U':vv!=0})
  assert lines==r['all_seven_active_line_values']and len(lines)==7 and sum(z['allowed_nonzero_on_U']for z in lines)==6
  for a,b,z in product(r['U_basis'],[x,v],range(8)):
   assert sum((sum(T[i][j][z]for i in range(8)if a>>i&1)%2)for j in range(8)if b>>j&1)%2==0;checks+=1
 assert got==want
 markers={(p,q)for p,q in product(range(64),repeat=2)if p.bit_count()>=3 and q.bit_count()>=3 and not C.dot(p,q)};assert len(markers)==906 and {(r['P6'],r['Q6'])for r in d['all906_weight6_marker_pairs']}==markers
 counts=d['all104_live_count_cases'];assert {(r['selected_point_weight'],r['opposite_J_U_live'])for r in counts}==set(product(range(5,13),range(13)))
 for r in counts:
  k,l=r['selected_point_weight'],r['opposite_J_U_live']
  if l<8:assert r['status']=='BELOW_PENCIL_FLOOR'
  elif l==8:assert r['status']=='MINIMAL_PAIR_INDEPENDENCE_CONTRADICTION'and 12-k<8
  else:assert l>=9
 for r in d['active_block_support_lower_bounds']:assert r['required_active_U_nonzero_slots']==r['opposite_U_live_lower']-r['outside_active_block_slots']==r['selected_point_weight']-3
 out={'status':'AGENT2_RANK7_ULIVE_INDEPENDENT_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'audit_source_sha256':sha(Path(__file__)),'complete_actual_geometry':336,'cross_coefficients':checks,'line_values':2352,'marker_pairs':906,'count_cases':104,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
