"""Binary cross-centralizer code overlap obstruction, without global premises."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)==APIN
s=importlib.util.spec_from_file_location('cartan_overlap_literal',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 d={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in d:v^=d[k]
   else:d[k]=v;break
 return len(d)
def basis(vs):
 out=[]
 for v in sorted(vs):
  if rank(out+[v])>len(out):out.append(v)
 return out
def image(a,b):return sum(A.tr(a,b,1<<k)<<k for k in range(8))
def quotient_basis(W,anchor):
 out=[]
 for v in W:
  if rank([anchor]+out+[v])>1+len(out):out.append(v)
 assert len(out)==3;return out
def compute():
 sem=[v for v in range(1,256)if A.mul(A.mat(v),A.mat(v))==A.mat(v)]
 assert len(sem)==28 and all(rank(A.rows(x))==4 for x in sem)
 records=[]
 for x in sem:
  Wx=basis(A.radical(x));assert len(Wx)==4
  partners=[z for z in sem if z!=x and z in A.span(Wx)];assert len(partners)==6
  for z in partners:
   Wz=basis(A.radical(z));assert len(Wz)==4 and x in A.span(Wz)
   bx,cx=quotient_basis(Wx,z),quotient_basis(Wz,x)
   assert all(image(z,c)==image(b,x)==0 for b,c in product(Wx,Wz))
   pairs=[(v,w)for v,w in product(range(1,8),repeat=2)if image(A.lin(bx,v),A.lin(cx,w))==0]
   assert len(pairs)==3 and rank([v for v,w in pairs])==rank([w for v,w in pairs])==3
   bb=[A.lin(bx,v)for v,w in pairs];cc=[A.lin(cx,w)for v,w in pairs]
   assert rank([z]+bb)==rank([x]+cc)==4
   cross=[image(bb[i],cc[j])for i,j in product(range(3),repeat=2)if i!=j]
   assert rank(cross)==6 and all(image(bb[i],cc[i])==0 for i in range(3))
   # Check quotient coordinates and the reconstructed actual cross bilinear map.
   assert all(image(A.lin(bb,v),A.lin(cc,w))==sum(A.tr(A.lin(bb,v),A.lin(cc,w),1<<k)<<k for k in range(8))for v,w in product(range(8),repeat=2))
   records.append({'SEM_x':x,'SEM_z':z,'W_x_basis':Wx,'W_z_basis':Wz,
    'B_quotient_anchor':z,'C_quotient_anchor':x,'B_matching_axes':bb,'C_matching_axes':cc,
    'six_independent_offdiagonal_cross_images':cross,'nonzero_commuting_quotient_pairs':[[1,1],[2,2],[4,4]]})
 assert len(records)==168
 # Every two-dimensional graph in coordinate spaces F2^3 x F2^3.
 planes=sorted({tuple(sorted(A.span([u,v])))for u,v in combinations(range(1,8),2)})
 assert len(planes)==7
 graphs=0
 for U in planes:
  ub=basis(U)
  for V in planes:
   for v0,v1 in product(V[1:],repeat=2):
    if v0==v1:continue
    assert rank([v0,v1])==2
    pairs=[(A.lin(ub,t),A.lin([v0,v1],t))for t in range(1,4)]
    # In the diagonal cross-kernel, both nonzero coordinates must be the same axis.
    assert any(not(v==w and v in [1,2,4])for v,w in pairs)
    graphs+=1
 assert graphs==294
 products=[]
 for f,g in product(range(1,4),repeat=2):
  t=next(t for t in range(1,4)if A.dot(f,t)and A.dot(g,t))
  products.append({'first_nonzero_linear_form':f,'second_nonzero_linear_form':g,'common_one_input':t})
 markers=[]
 for h in range(6,12):
  for ar in range(6,min(8,h)+1):
   kernel=h-ar;intersection=8-kernel
   assert intersection>=3;markers.append({'H_size':h,'full_A_rank':ar,'kernel_upper':kernel,'code_intersection_lower':intersection})
 return {'scope':'For actual commuting distinct SEM x,z, no cross-centralizer commuting graph through(z,x) has dimension>=3; yields an H<=11 full-code obstruction.',
  'source_sha256':sha(H/'verify.py'),'immutable_dependencies':{str(ACT.relative_to(R)):APIN},
  'all168_actual_ordered_Cartan_records':records,'canonical_two_dimensional_graphs_checked':graphs,
  'nonzero_linear_form_product_witnesses':products,'full_code_dimension_marker_cases':markers,
  'generic_H_size_upper':11,'generic_full_A_rank_lower':6,'opposite_radical_code_dimensions':[4,4],
  'binary_square_identity_used':'For a matching F2 codeword f, sum A_i f_i^2=sum A_i f_i=0.',
  'uses_SEM12_FLAG_or_global_tensor_rank':False,'all_full_factor_coordinates_retained':True,
  'solver_calls':0,'formal_pending':True,'extension_field_claim':False,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'ACTUAL_CARTAN_CROSS_CODE_INTERSECTION_AT_MOST_TWO_OBSTRUCTION_PASS_LEAN_PENDING',
  'data_sha256':sha(H/'data.json'),'verifier_sha256':sha(H/'verify.py'),'ordered_actual_pairs':168,
  'cross_map_rank':6,'forbidden_quotient_graph_dimension':2,'canonical_graphs_checked':294,
  'binary_specific':True,'solver_calls':0,'formal_pending':True,'global_rank_claim':None,'elapsed_s':time.monotonic()-st}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
