"""Full actual eta covectors and raw two-variable factorization fibres."""
from pathlib import Path
from itertools import product
import json,hashlib,time,sys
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
def tau(a,b,c):
 a,b,c=(lin(BS,u)for u in(a,b,c));return tr(mul(mul(a,b)^mul(b,a),c))
def poly(a,b):return (a&b&1)|((((a&1)*(b>>1))^((b&1)*(a>>1)))<<1)|(((a>>1)*(b>>1))<<2)
def build():
 names=['semisimple_minimal12_six_remainder_ranks18/data.json','semisimple_minimal12_six_remainder_ranks18/verify.py','semisimple_minimal12_active_lines18/data.json']
 deps={str((P/n).relative_to(ROOT)):sha(P/n)for n in names};src=json.loads((P/'semisimple_minimal12_six_remainder_ranks18/data.json').read_text());rs=[]
 for r in src['all28_actual_SEM_records']:
  x=r['SEM_input'];wb=r['W_basis'];W=span(wb);lines=[]
  for z in r['all7_active_line_kernels']:
   alpha=z['active_line_W4'];H=span(z['H_basis']);h1,h2=next((a,b)for a,b in product(sorted(H),repeat=2)if len(span([x,a,b]))==8)
   hb=[x,h1,h2];eta=sum(tau(h1,h2,1<<i)<<i for i in range(8));assert eta and all(dot(eta,h)==0 for h in H)
   assert sum(dot(eta,w)<<i for i,w in enumerate(wb))==alpha
   cells=[tau(a,b,1<<i)for a,b in product(hb,repeat=2)for i in range(8)]
   expected=[(int((j,k)in[(1,2),(2,1)]))*dot(eta,1<<i)for j,k in product(range(3),repeat=2)for i in range(8)]
   assert cells==expected
   lines.append({'active_line_W4':alpha,'H_basis_center_first':hb,'actual_full_eta8':eta,'restricted_target72':cells})
  assert len(lines)==7;rs.append({'SEM_input':x,'W_basis':wb,'all7_full_eta_records':lines})
 fibres=[]
 for f in range(8):
  pairs=[list(p)for p in product(range(4),repeat=2)if poly(*p)==f]
  if f==0:assert len(pairs)==7 and all(not a or not b for a,b in pairs)
  elif f in(1,4,5):assert len(pairs)==1 and pairs[0][0]==pairs[0][1]
  elif f==7:assert not pairs
  else:assert f in(2,3,6)and len(pairs)==2 and pairs[0]==list(reversed(pairs[1]))and all(a and b and a!=b for a,b in pairs)
  fibres.append({'raw_quadratic3':f,'all_ordered_factor_pairs2':pairs})
 return {'scope':'Conditionalrank5fullRremainderforcesnonsquaretwoorientationgroupswithfullcolumnsumeta;rankle4open','dependencies':deps,'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':rs,'all8_formal_quadratic_fibres':fibres,'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0}
def main():
 st=time.monotonic();d=build()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT6_RANK5_REMAINDER_FULL_ORIENTATION_FORM_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'actual_full_eta_covectors':196,'full_actual_restricted_cells':14112,'ordered_formal_products':16,'nonzero_nonsquare_fibres':3,'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
