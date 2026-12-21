"""Agent2 independent exact-five audit, direct 3x3 trace arithmetic."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import json,hashlib,time
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=P.parents[1]
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in tuple(s)}
 return s
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def main():
 st=time.monotonic();pd='4b63a3009855d8836cdd4efa423e7b43cd9d118633a400f7d6fb135c70568b14';ps='1cc26d0a2a28a7cc3b3201edd8306ba356fe648e1a5686a87f6d6ee41a9e0c52';assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps;d=json.loads((HERE/'data.json').read_text())
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 tt=[[[tr(mul(mul(a,b)^mul(b,a),c))for c in BS]for b in BS]for a in BS]
 def tau(a,b,c):return sum(tt[i][j][k]for i,j,k in product(range(8),repeat=3)if a>>i&1 and b>>j&1 and c>>k&1)%2
 rows={x:[sum((sum(tt[i][j][k]for i in range(8)if x>>i&1)%2)<<k for k in range(8))for j in range(8)]for x in range(1,256)};rk={x:len(span(z)).bit_length()-1 for x,z in rows.items()};assert Counter(rk.values())=={4:49,6:206}
 sem={x for x in range(1,256)if mul(lin(BS,x),lin(BS,x))==lin(BS,x)};assert len(sem)==28
 rs=d['all28_actual_SEM_records'];assert {r['SEM_input']for r in rs}==sem;hist=Counter();checks=0
 for r in rs:
  x=r['SEM_input'];wb=r['W_basis'];W=span(wb);assert W=={v for v in range(256)if all(not dot(v,z)for z in rows[x])};co={lin(wb,v):v for v in range(16)}
  D=span([sum(tau(a,b,1<<i)<<i for i in range(8))for a,b in product(wb,repeat=2)]);assert D==span(r['full_D3_basis'])and len(D)==8;assert {y for y in W if all(not dot(d,y)for d in D)}=={0,x}
  planes={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(W-{0}),2)if x not in(a,b,a^b)};expected={(h,a)for h in planes for a in range(1,16)if not dot(a,co[x])and any(dot(a,co[y])for y in h)}
  qq=r['all168_kernel_image_checks'];assert len(qq)==168 and {(tuple(z['outside_kernel_H_points']),z['active_line_W4'])for z in qq}==expected
  for z in qq:
   H=z['outside_kernel_H_points'];a=z['active_line_W4'];y=z['common_kernel_point'];assert [v for v in H if not dot(a,co[v])]==[y]and y not in(0,x)
   witness=z['full_D_nonzero_witness'];assert witness in D and dot(witness,y);assert z['D_evaluation3']==sum(dot(v,y)<<i for i,v in enumerate(r['full_D3_basis']))
   assert z['actual_matrix_image_rows']==rows[y]and z['actual_point_matrix_rank']==rk[y];S=span(rows[y]);assert all(not dot(v,y)for v in S)and witness not in S
   aug=len(span(rows[y]+[witness])).bit_length()-1;assert aug==rk[y]+1==z['augmented_image_rank'];assert z['compatible_with_remainder_rank_upper5']==(aug==5);hist[aug]+=1;checks+=1
 assert checks==4704 and hist=={5:3024,7:1680};assert d['opposite_full_remainder_ranks']==[5,5]
 out={'status':'AGENT2_INDEPENDENT_EXACT_FULL_REMAINDER_FIVE_PASS','primary_data_sha256':pd,'primary_source_sha256':ps,'audit_source_sha256':sha(Path(__file__)),'actual_point_matrices':255,'complete_H_line_cases':checks,'augmented_image_rank_histogram':dict(hist),'full_remainder_ranks':[5,5],'solver_calls':0,'whole_point6_excluded':False,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
