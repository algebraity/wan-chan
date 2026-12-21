"""Literal196 SEM action restrictions contain the two-Jordan rank-six pencil."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
ACTION=P/'semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json'
ACTIONPIN='c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
A=mod(ACT,'separate_actual_sem_jordan');G=mod(HERE/'verify.py','generic_binary_jordan')
def inverse(M):
 rows=[a|(1<<(i+4))for i,a in enumerate(M)]
 for i in range(4):
  p=next(j for j in range(i,4)if rows[j]>>i&1);rows[i],rows[p]=rows[p],rows[i]
  for j in range(4):
   if j!=i and rows[j]>>i&1:rows[j]^=rows[i]
 assert [r&15 for r in rows]==[1,2,4,8]
 return[r>>4 for r in rows]
def compute():
 assert sha(ACTION)==ACTIONPIN and sha(HERE/'verify.py')=='7eac5f726557e40ddf4764140103a6c2013f6d17a05bcb9c946b28fef4aa8e8c'
 parent=json.loads(ACTION.read_text());sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert {r['SEM_input']for r in parent['all28_actual_SEM_records']}==sems
 records=[]
 for r in parent['all28_actual_SEM_records']:
  x=r['SEM_input'];W=r['W_basis'];D=r['full_D3_output_basis'];O=r['four_input_basis_in_kerD_complementary_to_W'];ws=A.span(W)
  assert ws==A.radical(x)and len(O)==4 and G.rank(W+O)==8
  actualD=[sum(A.tr(a,b,1<<j)<<j for j in range(8))for a,b in product(W,repeat=2)]
  assert A.span(D)==A.span(actualD)and all(not A.dot(q,v)for q,v in product(D,O))
  es=r['all7_hyperplane_action_obstructions'];assert len(es)==7
  for e in es:
   E=e['hyperplane_basis3'];ss=A.span(E);assert x in ss and G.rank(E)==3 and ss<=ws
   flags=[y for y in sorted(ss-{0})if not any(A.mul(A.mat(y),A.mat(y)))]
   assert flags
   y=flags[0];assert G.rank([x,y])==2
   Mx=[sum(A.tr(x,b,c)<<j for j,c in enumerate(O))for b in O]
   My=[sum(A.tr(y,b,c)<<j for j,c in enumerate(O))for b in O]
   assert G.rank(Mx)==4 and G.rank(My)==2
   inv=inverse(Mx);I=[1,2,4,8]
   assert G.mul(inv,Mx)==G.mul(Mx,inv)==I
   N=G.mul(inv,My);assert G.rank(N)==2 and G.mul(N,N)==[0]*4
   records.append({'SEM_input':x,'alpha_on_W':e['line_alpha_on_W'],'E_basis3':E,'chosen_FLAG_input':y,'O_basis4':O,'Mx_OO_rows4':Mx,'MFLAG_OO_rows4':My,'Mx_inverse_rows4':inv,'relative_nilpotent_rows4':N})
 assert len(records)==196 and len({(r['SEM_input'],r['alpha_on_W'])for r in records})==196
 return {'scope':'All196 actual SEM hyperplane actions contain a binary two-Jordan pencil and have ordinaryrank>=6; no branch/globalrankclaim.','source_sha256':sha(Path(__file__)),'immutable_dependencies':{str(ACT.relative_to(ROOT)):sha(ACT),str(ACTION.relative_to(ROOT)):ACTIONPIN,str((HERE/'verify.py').relative_to(ROOT)):sha(HERE/'verify.py'),str((HERE/'data.json').relative_to(ROOT)):sha(HERE/'data.json')},'all196_literal_actual_pencils':records,'all_full_actual_coefficients_reconstructed':True,'core_uses_SEM12_or_FLAG_decomposition_theorems':False,'physical_tensor_automorphism_assumed':False,'generic_row_transform_is_only_rank_invariance':True,'solver_calls':0,'formal_pending':True}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:(HERE/'actual_data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'actual_data.json').read_text())
 out={'status':'ACTUAL196_SEM_ACTIONS_CONTAIN_TWO_JORDAN_PENCIL_PASS','data_sha256':sha(HERE/'actual_data.json'),'source_sha256':sha(Path(__file__)),'actual_action_restrictions':196,'actual_pencil_coefficients':6272,'formal_pending':True,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'actual_verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
