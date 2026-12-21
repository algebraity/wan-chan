"""Exact sparse certificates for the two one-exception code19 cases."""
from pathlib import Path
import hashlib,importlib.util,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('C',ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/verify.py');C=importlib.util.module_from_spec(s);s.loader.exec_module(C)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vals):
 out=0
 for v in vals:out^=v
 return out

def null(cols):
 B={};K=[]
 for i,g in enumerate(cols):
  v=g;m=1<<i
  while v:
   k=v.bit_length()-1
   if k not in B:B[k]=(v,m);break
   a,n=B[k];v^=a;m^=n
  if not v:K.append(m)
 return K

def main():
 source=json.loads(C.CODE.read_text());code=source['canonical_codes'][0];Q=code['factor_columns'];p=xor(Q);assert p==62
 Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];assert len(Y)==19
 wb=C.basis([y for y in range(256) if not C.dot(p,y)]);cases=[]
 for u in (1,6):
  slots=[];exc=[];variables=[]
  for t,q in enumerate(Q):
   active=[y for y in Y if y!=u and C.dot(q,y)];assert active
   H=C.span(active);D=[b for b in range(256) if all(not C.dot(b,y) for y in H)];assert p in D and len(D) in (4,8)
   basis=[];seen={0,p}
   for b in D:
    if b not in seen:
     basis.append(b);seen=C.span([p]+basis)
   assert seen==set(D) and len(basis)==(len(D).bit_length()-2)
   if len(D)==8:exc.append(t)
   slots.append({'slot':t,'q':q,'retained_active6_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'quotient_representatives':basis})
   variables.extend({'slot':t,'quotient_index':j,'representative':b} for j,b in enumerate(basis))
  assert exc==([0,1,2,3,4,5] if u==1 else [8,9,10,11])
  assert len(C.basis(C.span([Q[t] for t in exc])))==len(exc)
  inverse=[]
  for i in range(len(exc)):
   # Explicit full-input isolator dot(q_exc_j,h_i)=delta_ij.
   h=next(h for h in range(256) if all(C.dot(Q[t],h)==int(i==j) for j,t in enumerate(exc)))
   inverse.append(h)
  cols=[sum((Q[v['slot']]>>i&1)*C.dot(v['representative'],w)<<(7*i+j) for i in range(8) for j,w in enumerate(wb)) for v in variables]
  kernels=null(cols);assert len(kernels)==1;K=kernels[0];free=(K&-K).bit_length()-1
  rows=[sum((col>>i&1)<<j for j,col in enumerate(cols)) for i in range(56)]
  cert=C.rowcert(rows,[0]*56);assert len(cert)==len(variables)-1
  got={r['coefficient_mask'] for r in cert};wanted={(1<<j)^(((K>>j)&1)<<free) for j in range(len(variables)) if j!=free}
  assert got==wanted
  assert xor(cols[j] for j in range(len(cols)) if K>>j&1)==0
  V=[]
  for t in range(18):
   v=xor(q['representative'] for j,q in enumerate(variables) if q['slot']==t and K>>j&1)
   assert v not in (0,p) and v in slots[t]['domain_elements'];V.append(v)
  S0=xor(C.outer(q,v,v^p) for q,v in zip(Q,V));G=[C.outer(q,p,v)^C.outer(q,v,p) for q,v in zip(Q,V)]
  rhs,labels=C.necessary(S0);gc=[C.necessary(g)[0] for g in G];erows=[sum(gc[t][j]<<t for t in range(18)) for j in range(len(rhs))]
  ec=C.rowcert(erows,rhs);assert len(ec)==17 and [r['coefficient_mask'] for r in ec]==[(1<<i)|1 for i in range(1,18)]
  eps=[];tensors=[]
  for first in (0,1):
   e=first
   for i,r in enumerate(ec,1):e|=(r['rhs']^first)<<i
   T=S0^xor(g for j,g in enumerate(G) if e>>j&1)
   assert not any(C.necessary(T)[0]);eps.append(e);tensors.append(T)
  assert tensors[0]==tensors[1];T=tensors[0];x=31
  mrows=[sum((sum((T>>(64*i+8*j+k)&1)*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
  rb=C.basis(C.span(mrows));assert len(rb)==2 and all(row in C.span(rb) for row in mrows)
  cases.append({'exceptional_input':u,'slot_domains':slots,'enlarged_slots':exc,'exceptional_q_isolators':inverse,'parity_kernel_basis':wb,'diagonal_variables':variables,'diagonal_matrix_columns':cols,'diagonal_source_rows':rows,'diagonal_kernel_vector':K,'diagonal_free_index':free,'diagonal_row_certificates':cert,'forced_quotient_representatives':V,'epsilon_constraint_labels':labels,'epsilon_source_rows':erows,'epsilon_source_rhs':rhs,'epsilon_row_certificates':ec,'epsilon_assignments':eps,'unique_tensor_rows':[sum((T>>(64*i+8*j+k)&1)<<(8*j+k) for j in range(8) for k in range(8)) for i in range(8)],'rank2_input':x,'rank2_rows':mrows,'rank2_row_basis':rb})
 out={'scope':'Code19 has at least two physical rank-four weight-six inputs','code_columns':Q,'parity_covector':p,'weight6_inputs':Y,'source_code_sha256':sha(C.CODE),'codepoint_cover_sha256':sha(ROOT/'proofs/sl3_F_2/triangle_free_code_point_cover18/data.json'),'cases':cases,'global_rank_bound_unchanged':[18,19]}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 report={'status':'BOTH_CODE19_ONE_EXCEPTION_CASES_EXACTLY_EXCLUDED','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'cases':[{'u':c['exceptional_input'],'diagonal_variables':len(c['diagonal_variables']),'diagonal_certificates':len(c['diagonal_row_certificates']),'epsilon_certificates':len(c['epsilon_row_certificates']),'rank2_rows':c['rank2_rows'],'rank2_basis':c['rank2_row_basis']} for c in cases],'formal_pending':True,'global_rank19_claim':False,'no_solver_calls':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
