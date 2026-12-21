"""A tight SEM four-frame cannot complement a translated FLAG four-circuit."""
from pathlib import Path
from itertools import product,combinations,permutations
import hashlib,importlib.util,json,argparse,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def bas(A,vs):
 out=[]
 for v in sorted(vs):
  if A.rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,c,n=8):return[c if a>>i&1 else 0 for i in range(n)]
def add(*matrices):return[xor(vs)for vs in zip(*matrices)]
def det(rows,cols):
 n=len(rows);out=0
 for pi in permutations(range(n)):
  z=1
  for i,j in enumerate(pi):z&=rows[i]>>cols[j]&1
  out^=z
 return out
def positive(rows,n):
 return next([list(ii),list(jj)]for ii in combinations(range(len(rows)),n)for jj in combinations(range(len(rows)),n)if det([rows[i]for i in ii],jj))
def compute():
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('tight_complement_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 canonical=[[0,1,1],[1,0,1],[1,1,0]];canrows=[6,5,3];assert A.rank(canrows)==2 and det(canrows,range(3))==0
 controls=[]
 for cols in product(range(1,8),repeat=4):
  if xor(cols)or A.rank(cols)!=3:continue
  G=add(*(outer(c,c,3)for c in cols));assert G==[xor(1<<j for j in range(3)if sum((c>>i&1)*(c>>j&1)for c in cols)%2)for i in range(3)]
  ij=positive(G,2);assert det([G[i]for i in ij[0]],ij[1])==1 and det(G,range(3))==0
  for h in range(8):assert add(*(outer(c^h,c,3)for c in cols))==G
  controls.append({'four_active_full_columns':list(cols),'rank2_Gram_rows':G,'positive_two_minor':ij})
 assert len(controls)==168
 rows=[]
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 flags={y for y in range(1,256)if A.rank(A.rows(y))==4 and not any(A.mul(A.mat(y),A.mat(y)))}
 for x in sorted(sems):
  W=A.radical(x);D=A.span(bas(A,{sum(A.tr(u,v,1<<j)<<j for j in range(8))for u,v in product(W,repeat=2)}));N=A.span(A.rows(x));assert len(D)==8 and D&N=={0}
  for y in sorted(flags&W):
   L=bas(A,D&A.span(A.rows(y)));assert len(L)==2
   actual={sum(A.tr(y,w,1<<j)<<j for j in range(8))for w in W};assert actual==A.span(L)
   R=add(outer(L[0],L[1]),outer(L[1],L[0]));K=add(A.rows(y),R);M=add(A.rows(x),K)
   kb=bas(A,K);assert len(kb)==2;ka=[sum((A.lin(kb,z)==K[i])*z for z in range(4))for i in range(8)]
   assert all(0<=z<4 and A.lin(kb,z)==K[i]for i,z in enumerate(ka))
   two=[]
   for j in range(2):two.append([sum((ka[i]>>j&1)<<i for i in range(8)),kb[j]])
   assert add(*(outer(a,c)for a,c in two))==K
   assert all(v in N for vs in two for v in vs)
   rminor=positive(R,2);kminor=positive(K,2);mminor=positive(M,4)
   assert det([M[i]for i in mminor[0]],mminor[1])==1
   rows.append({'SEM_x':x,'FLAG_y':y,'actual_Mx_rows':A.rows(x),'actual_My_rows':A.rows(y),'full_L_basis':L,
    'unique_alternating_R_rows':R,'R_positive_two_minor':rminor,'forced_K_rows':K,'K_explicit_two_products':two,'K_positive_two_minor':kminor,
    'actual_Mx_plus_K_rows':M,'positive_four_minor':mminor})
 assert len(rows)==84 and{(r['SEM_x'],r['FLAG_y'])for r in rows}=={(x,y)for x in sems for y in flags&A.radical(x)}
 return {'scope':'Standalone binary matrix obstruction: a tight4 actual SEM Mx frame cannot have a selected subframe whose complement with a rank2 translated four-circuit equals My at a commuting FLAG y. Explicit full-factor hypotheses in README; no universal P4H3/18-term claim.',
 'source_sha256':sha(H/'verify.py'),'actual_helper_sha256':ACT,'all84_actual_SEM_FLAG_matrix_obstructions':rows,
 'canonical_four_circuit_Gram_rows':canrows,'all168_ordered_rank3_four_circuits':controls,
 'all_active_full_translation_controls':1344,'all84_positive_four_minor_contradictions':84,
 'uses_no_SEM12_FLAG_live_no5_or_global_rank_premise':True,'all_full_factors_retained_under_stated_matrix_hypotheses':True,
 'field':'F2','solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out={'status':'SEM_FLAG_TIGHT_FRAME_COMPLEMENT_OBSTRUCTION_PASS','source_sha256':sha(H/'verify.py'),'data_sha256':sha(H/'data.json'),'actual_pairs':84,'positive_four_minors':84,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
