"""Separate actual-algebra and original-support replay; no subject imports."""
from pathlib import Path
from itertools import product, permutations
import hashlib, importlib.util, json, time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='bcacf234a26bb5a8be6d15819c6639be60376bad29f11e502fd325e74f890c72'
SOURCE='47671ae548fac91e09519404a237b4ed19d2724e76d58a2999001c13d6562e12'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def dot(a,b):return (a&b).bit_count()&1
def mat(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def det(rs,cs):
 return sum(all((rs[i]>>cs[p[i]])&1 for i in range(len(rs)))for p in permutations(range(len(rs))))&1
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('equal_negative_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 parent=read(P/'semisimple_near5_thirteen_mu1_P4H3_point8_equal_plane_middle_form18/data.json')
 r1={mat(a,c):(a,c)for a,c in product(range(1,8),repeat=2)};expected={}
 for pp in parent['all7_equal_active_plane_extension_covers']:
  pts=pp['equal_active_plane_points'];u=next(v for v in range(1,8)if all(not dot(v,p)for p in pts))
  for ei,e in enumerate(pp['all7_rank7_extensions']):
   if not e['rankone_generated']:continue
   for z in e['all4_outside_alpha_contexts']:
    kap=z['unique_nonzero_third_kappa'];assert dot(u,z['alpha'])==dot(u,kap)==1
    for mi,m in enumerate(z['all18_rank7_supplied_outer_lists']):
     if not m['full_dv_nonzero_compatible']:continue
     rr=[r1[v]for v in m['original_R_outer_products']]
     assert all(dot(u,a)==dot(u,c)==1 for a,c in rr)
     assert (m['lambda_mask'],m['mu_mask'])in((0,kap),(kap,kap))
     expected[tuple(pts),ei,z['alpha'],mi]=(u,m['lambda_mask']==0)
 got={}
 for z in d['all1344_retained_original_R_kernel_evaluations']:
  key=tuple(z['equal_plane_points']),z['extension_index'],z['alpha'],z['context_model_index'];assert key not in got
  got[key]=z['kernel_quotient_input'],z['lambda_zero']
  assert z['original_R_A_kernel_values']==z['original_R_C_kernel_values']==[1,1]
 assert got==expected and len(got)==1344
 words=d['all8_complete_original_point_support_words'];assert len(words)==8
 assert {(z['lambda_zero'],z['c_y'],z['C_H0_y'])for z in words}==set(product((False,True),range(2),range(2)))
 for z in words:
  cy=z['c_y'];h0y=z['C_H0_y'];lamzero=z['lambda_zero']
  # At both y and y+x the quotient kappa evaluates one. Both H point-x
  # values are one, so the c-zero lift has H1/H2 values 0/1 or 1/0.
  h1y=cy if lamzero else cy^1;h2y=h1y^1
  vadd=cy;h0=h0y^vadd;h1=h1y^vadd;h2=h2y^vadd
  actual=[0]*5+[h0,h1,h2]+[0]*8+[1,1]
  assert z['all18_original_C_point_values']==actual and sum(actual)==3+h0==z['total_C_weight']
  assert h1+h2==1 and z['c_v']==0 and z['original_R_A_point_values']==[1,1]
  assert z['selected_input_v']==('x+y'if vadd else'y')
 mins=d['all255_actual_nonzero_slice_positive4minors'];assert len(mins)==255 and{z['nonzero_input']for z in mins}==set(range(1,256))
 for z in mins:
  v=z['nonzero_input'];rs=A.rows(v);ii=z['positive4minor_rows'];jj=z['positive4minor_columns']
  assert len(set(ii))==len(set(jj))==4 and det([rs[i]for i in ii],jj)==1
  assert all(not dot(r,v)for r in rs)
  assert all((rs[i]>>j&1)==(rs[j]>>i&1)for i,j in product(range(8),repeat=2))
 sem={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mm(A.M[v],A.M[v])==A.M[v]}
 phys=d['all28_physical_equal_plane_kernel_covers'];assert len(phys)==28 and{z['SEM_input']for z in phys}==sem
 pairs=0
 for z in phys:
  x=z['SEM_input'];Q=z['common_quotient_basis'];W={v for v in range(256)if not A.image(x,v)}
  assert span([x]+Q)==W and len(W)==16
  pp=z['all7_nonzero_kernel_pairs'];assert len(pp)==7 and{w['kernel_quotient_input']for w in pp}==set(range(1,8))
  for w in pp:
   y=A.lin(Q,w['kernel_quotient_input']);assert w['physical_y']==y and w['physical_x_plus_y']==(x^y)
   assert {y,x^y}<W and 0 not in{y,x^y}and y!=x^y;pairs+=1
 assert pairs==196 and before=={n:sha(H/n)for n in before}
 out={'status':'INDEPENDENT_OWN8_EQUAL_PLANES_NEGATIVE_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,
 'audit_source_sha256':sha(H/'independent_audit.py'),'packed_actual_helper_sha256':HELP,
 'complete_retained_R_lists':len(got),'all_original_C_support_words':len(words),'actual_positive4minors':len(mins),
 'physical_centers':len(phys),'physical_kernel_pairs':pairs,'full_lifts_preserved':True,'primary_bytes_preserved':True,
 'no_subject_or_subject_actual_helper_import':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
