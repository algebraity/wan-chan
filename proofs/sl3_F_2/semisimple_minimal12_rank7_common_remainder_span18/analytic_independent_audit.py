"""Agent2 independent full-output rank7 common-span audit; no primary import."""
from pathlib import Path
from itertools import product
import hashlib,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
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
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def poly(a,b):
 out=set()
 for i,j in product(range(2),repeat=2):
  if a>>i&1 and b>>j&1:
   term=(i==0)+(j==0),(i==1)+(j==1)
   if term in out:out.remove(term)
   else:out.add(term)
 return sum((e in out)<<i for i,e in enumerate([(2,0),(1,1),(0,2)]))
def main():
 st=time.monotonic();pd='243fc889578984cf62568831fb6bf9118f10efd981c8c3bf7452d60d6d61e77e';ps='0526acb15ca53c447b7a7a6cc653b6269d05a5d5b247607f00bcd01253b1151c';assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps;d=json.loads((HERE/'data.json').read_text())
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 bc=[[sum(tr(mul(mul(a,b)^mul(b,a),c))<<i for i,c in enumerate(BS))for b in BS]for a in BS]
 def cov(a,b):
  z=0
  for i,j in product(range(8),repeat=2):
   if a>>i&1 and b>>j&1:z^=bc[i][j]
  return z
 parent=json.loads((HERE.parent/'semisimple_minimal12_rank7_Ulive18/data.json').read_text())['all336_actual_rank7_geometry_records'];expected={(r['sem_input'],r['rank7_kernel_input'])for r in parent};rs=d['all336_rank7_common_span_records'];assert len(rs)==336 and {(r['SEM_input'],r['rank7_kernel_input'])for r in rs}==expected;images=pairs=0
 for r in rs:
  x,v=r['SEM_input'],r['rank7_kernel_input'];wb=r['W_basis'];W=span(wb);U=span(r['outside_common_kernel_U_basis']);assert len(U)==4 and U<=W and x not in U and v not in W;co={lin(wb,u):u for u in range(16)};theta=r['outside_square_line_theta_W4'];assert theta and not dot(theta,co[x])and all(not dot(theta,co[u])for u in U)
  elig={a for a in range(1,16)if not dot(a,co[x])and any(dot(a,co[u])for u in U)};lines=r['all6_active_A_lines'];assert len(lines)==6 and {z['active_A_line_W4']for z in lines}==elig;D=span([cov(a,b)for a,b in product(wb,repeat=2)]);assert len(D)==8;yp={}
  for z in lines:
   a=z['active_A_line_W4'];y=z['common_U_kernel_point_y'];assert [u for u in U-{0}if not dot(a,co[u])]==[y];H={lin(wb,u)for u in range(16)if not dot(a,u)};hb=z['H_basis_center_first'];assert hb[0]==x and span(hb)==H
   h=z['theta_one_point_h'];assert h in H and dot(theta,co[h]);cs=[cov(a,b)for a,b in product(hb,wb)];assert cs==z['all12_full_partial_image_covectors']and span(cs)==D
   aa,bb,cc=z['nonzero_actual_H_H_W_triple'];assert aa in H and bb in H and cc in W and dot(cov(aa,bb),cc)
   image=span([cov(y,1<<i)for i in range(8)]);S=span(z['common_full_R_span_basis']);assert len(image)==16 and len(S)==32 and S==span(list(D)+list(image));assert all(not dot(q,x)and not dot(q,v)for q in S)
   witness=z['full_D_nonzero_at_y'];assert witness in D and dot(witness,y)and witness not in image;yp[a]=y;images+=1
  zz=r['all12_compatible_ordered_active_line_pairs'];actual={(z['active_A_line_W4'],z['active_C_line_W4'])for z in zz};assert len(zz)==12 and actual=={(a,c)for a,c in product(elig,repeat=2)if yp[a]==yp[c]}=={(a,c)for a,c in product(elig,repeat=2)if a^c in(0,theta)};assert all(z['common_point_y']==yp[z['active_A_line_W4']]for z in zz);pairs+=len(zz)
 assert images==2016 and pairs==4032
 for z in d['all16_outer_support_checks']:
  f=z['outer_coefficients4'];coeff=[f>>j&1 for j in range(4)];assert z['zero_both_x_slices']==(not(coeff[0]or coeff[1]or coeff[2]))
 prods=d['all48_ordinary_zero_or_square_factor_checks'];assert {(z['theta2'],z['a2'],z['c2'])for z in prods}==set(product(range(1,4),range(4),range(4)))
 for z in prods:
  t,a,c=z['theta2'],z['a2'],z['c2'];v=poly(a,c);assert v==z['ordinary_product3']and z['equals_theta_square']==(v==poly(t,t))
  if not v:assert not a or not c
  if v==poly(t,t):assert a==c==t
 out={'status':'AGENT2_INDEPENDENT_RANK7_COMMON_FULL_SPAN_PASS','primary_data_sha256':pd,'primary_source_sha256':ps,'audit_source_sha256':sha(Path(__file__)),'actual_geometries':336,'full_partial_images':images,'coupled_line_pairs':pairs,'ordinary_square_products':48,'all_three_full_R_ranks':[5,5,5],'solver_calls':0,'rank7_excluded':False,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
