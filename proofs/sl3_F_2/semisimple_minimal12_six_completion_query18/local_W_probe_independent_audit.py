"""Independent physical256-cell witness and exact probe semantics; no solver."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
OUT=ROOT/'results/sl3_F_2/semisimple_minimal12_six_completion_query18/local_W_rep0_0_5_20261015'
PROBE=ROOT/'code/sl3_F_2/probe_sem12_six_W_restriction_ram.py'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
A=mod('physical3x3',HELPER);Q=mod('query_under_review',HERE/'query.py')
def main():
 st=time.monotonic();assert sha(HELPER)==HP
 assert sha(PROBE)=='695da73c2ac61eced1e6f0a996214d0a8c246a2e7e63161a7d4dc8142e3385c5'
 d=json.loads((OUT/'local_witness.json').read_text());s=json.loads((OUT/'status.json').read_text())
 assert s['probe_sha256']==sha(PROBE)and s['status']=='SAT_LOCAL_W256_ONLY_NO_FULL_TENSOR_CLAIM'
 assert s['full_tensor_equations_asserted']is False and s['actual_W_equations']==256
 assert s['parameters']=={'rep':0,'source_A_line':1,'y_A':4,'source_C_line':2,'y_C':1}
 assert s['solver_exit']==10 and s['global_rank_claim']is None and d['global_rank_claim']is None
 for name,pin in s['root_review_pins'].items():assert sha(HERE/name)==pin
 ts=d['terms'];assert len(ts)==12 and all(len(t)==3 and all(isinstance(v,int)and 0<=v<256 for v in t)for t in ts)
 W=[1,4,64,128];x=64
 direct=0
 for i,w,k in product(range(8),W,range(8)):
  actual=sum(A.dot(a,1<<i)*A.dot(b,w)*A.dot(c,1<<k)for a,b,c in ts)%2
  assert actual==A.tr(1<<i,w,1<<k);direct+=1
 first=[sum(A.dot(b,w)<<i for i,w in enumerate(W))for a,b,c in ts]
 expected=json.loads((HERE/'input.json').read_text())['representatives40'][0]['first_W12']
 assert first==expected and all(not A.dot(a,x)and not A.dot(c,x)for a,b,c in ts)
 K=[i for i,(a,b,c)in enumerate(ts)if A.dot(b,x)];assert len(K)==6
 az=[sum(A.dot(ts[t][0],w)<<i for i,w in enumerate(W))for t in K]
 cz=[sum(A.dot(ts[t][2],w)<<i for i,w in enumerate(W))for t in K]
 assert az==cz==[0]*6 and all(a and c for a,b,c in ts)
 full_misses=[(i,j,k)for i,j,k in product(range(8),repeat=3)
              if sum(A.dot(a,1<<i)*A.dot(b,1<<j)*A.dot(c,1<<k)for a,b,c in ts)%2!=A.tr(1<<i,1<<j,1<<k)]
 assert full_misses and any(i==6 for i,j,k in full_misses)
 # Rebuild a complete CNF model from the saved twelve factors, choosing zero outside factors.
 q=Q.encode_case(**s['parameters']);assert q.factor_layout==d['original_factor_layout']
 free=0;at=0
 for t,L in zip(ts+[[0,0,0]]*6,q.factor_layout):
  for v,f in zip(t,L):
   pre={A.lin(f['basis'],mask):mask for mask in range(1<<len(f['basis']))}
   assert len(pre)==1<<len(f['basis'])and(v^f['offset8'])in pre
   free|=pre[v^f['offset8']]<<at;at+=len(f['basis'])
 assert at==276
 model={1:True,**{v:bool(free>>i&1)for i,v in enumerate(q.coefficient_variables)}}
 for kind,v,a,b in q.gates:
  av=model[abs(a)]==(a>0);bv=model[abs(b)]==(b>0);model[v]=av^bv if kind=='XOR'else av and bv
 assert set(model)==set(range(1,q.nvars+1))
 val=lambda l:model[abs(l)]==(l>0)
 indices=[64*i+8*j+k for i,j,k in product(range(8),(0,2,6,7),range(8))]
 clauses=q.clauses[:q.equation_clause_start]+[(q.output_literals[i]if q.target>>i&1 else-q.output_literals[i],)for i in indices]
 assert len(indices)==len(set(indices))==256 and all(any(val(l)for l in c)for c in clauses)
 body=f'p cnf {q.nvars} {len(clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n'for c in clauses)
 assert hashlib.sha256(body.encode()).hexdigest()==s['cnf_sha256']and q.nvars==s['variables']and len(clauses)==s['clauses']
 assert not all(any(val(l)for l in c)for c in q.clauses)
 out={'status':'AGENT4_LOCAL_W256_WITNESS_AND_PROBE_SEMANTICS_PASS','audit_source_sha256':sha(Path(__file__)),'probe_sha256':sha(PROBE),'witness_sha256':sha(OUT/'local_witness.json'),'root_status_sha256':sha(OUT/'status.json'),'actual_helper_sha256':HP,'full_physical_W_cells_checked':direct,'terms':12,'selected_K_indices':K,'K_A_W_projections':az,'K_C_W_projections':cz,'all_full_opposite_J_factors_nonzero':True,'reconstructed_local_CNF_variables':q.nvars,'reconstructed_local_CNF_clauses':len(clauses),'reconstructed_local_CNF_sha256':s['cnf_sha256'],'reconstructed_actual_local_CNF_model_pass':True,'saved12_term_full512_mismatches':len(full_misses),'root_full512_mismatch_count_scope':'all18 query factors; outside assignments are not included in the saved12term witness','necessary_nonzero_active_lines_satisfied':False,'full_tensor_witness':False,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (HERE/'local_W_probe_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
