"""Independent ordinary-product and literal full-input minor replay."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='bf88000a70c8610d3fd95d5a276254837321077c46872b078b6849b65950212c';SOURCE='95ee497d722697255fcf7bd85235d7531e955f3af522e840c4e3cb5e3174756b';ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 s=importlib.util.spec_from_file_location('C7_independent_actual',af);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 mon=list(map(tuple,d['ordinary_three_variable_monomial_index_pairs']));assert set(mon)==set(combinations_with_replacement(range(3),2))and len(mon)==6
 def prod(a,b):
  pp=set()
  for i,j in product(range(3),repeat=2):
   if a>>i&1 and b>>j&1:
    ij=tuple(sorted((i,j)))
    if ij in pp:pp.remove(ij)
    else:pp.add(ij)
  return sum(1<<mon.index(ij)for ij in pp)
 rr=d['all294_multiplication_preserves_independent_linears'];assert len(rr)==294 and{(r['beta_bits'],r['lambda_bits'],r['mu_bits'])for r in rr}=={(b,l,m)for b,l,m in product(range(1,8),repeat=3)if l!=m}
 for r in rr:
  q,p=prod(r['beta_bits'],r['lambda_bits']),prod(r['beta_bits'],r['mu_bits']);assert q==r['ordinary_product_beta_lambda_six_coefficients']and p==r['ordinary_product_beta_mu_six_coefficients']
  i,j=r['positive_two_coefficient_minor'];assert 0<=i<j<6 and ((q>>i&1)*(p>>j&1))^((q>>j&1)*(p>>i&1))==1
 nquad=0
 for cs in product(range(1,16),repeat=4):
  if A.rank(cs)!=4:continue
  l,m=cs[1]^cs[3],cs[2]^cs[3];assert l and m and l!=m;nquad+=1
 assert nquad==d['all20160_independent_four_linear_form_quadruples_checked']==20160
 sems={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 rows=d['all28_actual_outside_rank_records'];assert len(rows)==28 and{r['SEM_input']for r in rows}==sems
 hist=Counter();checks=0
 for r in rows:
  x=r['SEM_input'];W=set(A.radical(x));WB=r['W_basis'];D=r['D_basis'];assert A.span(WB)==W and{w for w in W if all(not A.dot(q,w)for q in D)}=={0,x}
  vv=r['all240_outside_restricted_rank_positive_witnesses'];assert len(vv)==240 and{z['outside_input_v']for z in vv}==set(range(256))-W
  for z in vv:
   v=z['outside_input_v'];out=[sum(A.tr(v,w,1<<i)<<i for i in range(8))for w in WB];rank=A.rank(out);assert rank==z['restricted_rank']and rank>=2
   i,j=z['W_basis_indices'];assert 0<=i<j<4 and[out[i],out[j]]==z['full_actual_output_pair']
   a,b=z['positive_output_coordinate_minor'];assert 0<=a<b<8 and ((out[i]>>a&1)*(out[j]>>b&1))^((out[i]>>b&1)*(out[j]>>a&1))==1
   hist[rank]+=1;checks+=1
 assert checks==6720 and{str(k):v for k,v in hist.items()}==d['outside_restricted_rank_census']
 out={'status':'P4H3_C_OUTSIDE_RANK7_INDEPENDENT_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'ordinary_product_independence':294,'independent_quadruples':nquad,'actual_SEM_centers':28,'literal_positive_minors':checks,'outside_rank_census':dict(hist),'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
