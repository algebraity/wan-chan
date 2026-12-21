"""Sparse certificates for code20 with at most one non-tight low input."""
from pathlib import Path
import importlib.util,hashlib,json,itertools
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

def contradiction(rows,rhs):
 B={}
 for i,(v,b) in enumerate(zip(rows,rhs)):
  ids=1<<i
  while v:
   k=v.bit_length()-1
   if k not in B:B[k]=(v,b,ids);break
   w,c,jj=B[k];v^=w;b^=c;ids^=jj
  if not v and b:
   js=[j for j in range(len(rows)) if ids>>j&1]
   assert xor(rows[j] for j in js)==0 and xor(rhs[j] for j in js)==1
   return {'source_row_indices':js,'coefficient_mask':0,'rhs':1}
 raise AssertionError('No inconsistency certificate')

def main():
 code=json.loads(C.CODE.read_text())['canonical_codes'][1];Q=code['factor_columns'];p=xor(Q);assert p==120
 Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];assert len(Y)==20
 wb=C.basis([y for y in range(256) if not C.dot(p,y)]);allslots={}
 for u in (1,4):
  slots=[]
  for t,q in enumerate(Q):
   active=[y for y in Y if y!=u and C.dot(q,y)];assert active
   H=C.span(active);D=[b for b in range(256) if all(not C.dot(b,y) for y in H)];assert p in D
   rr=[];seen={0,p}
   for v in D:
    if v not in seen:rr.append(v);seen=C.span([p]+rr)
   assert seen==set(D)
   slots.append({'slot':t,'q':q,'retained_active6_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'quotient_representatives':rr})
  allslots[u]=slots
 oldp=ROOT/'proofs/sl3_F_2/code20_tight_domain_obstruction18/data.json';old=json.loads(oldp.read_text())
 assert all(s['domain_elements']==d['domain_elements'] for s,d in zip(allslots[4],old['slot_domains']))
 slots=allslots[1];exc=[s['slot'] for s in slots if len(s['domain_elements'])>4];assert exc==list(range(6))
 assert [len(s['domain_elements']) for s in slots[:6]]==[8,8,32,8,8,32]
 assert xor(Q[t] for t in (0,1,3,4))==0 and len(C.basis(C.span(Q[:6])))==5
 isolators=[]
 for target in [(1<<2),(1<<5),(1<<0)|(1<<4),(1<<1)|(1<<4),(1<<3)|(1<<4)]:
  h=next(h for h in range(256) if sum(C.dot(Q[t],h)<<t for t in exc)==target)
  isolators.append({'first_input':h,'exceptional_evaluation_mask':target})
 def wedge(v,w):return sum((C.dot(v,a)*C.dot(w,b)^C.dot(w,a)*C.dot(v,b))<<(7*i+j) for i,a in enumerate(wb) for j,b in enumerate(wb))
 polar0=wedge(1,138);polar1=wedge(1,134);assert polar0 and polar1 and polar0!=polar1
 assert C.span([p,1,138])==set(slots[0]['domain_elements']) and C.span([p,1,134])==set(slots[1]['domain_elements'])
 variables=[{'slot':t,'quotient_index':j,'representative':v} for t,s in enumerate(slots) for j,v in enumerate(s['quotient_representatives'])]
 cols=[sum((Q[v['slot']]>>i&1)*C.dot(v['representative'],w)<<(7*i+j) for i in range(8) for j,w in enumerate(wb)) for v in variables]
 K=null(cols);assert len(K)==2 and len(variables)==28
 rows=[sum((g>>i&1)<<j for j,g in enumerate(cols)) for i in range(56)]
 dc=C.rowcert(rows,[0]*56);assert len(dc)==26
 # The checked RREF equations plus the two independent kernel vectors give exact completeness.
 masks=[r['coefficient_mask'] for r in dc];pivots=[m.bit_length()-1 for m in masks];free=[i for i in range(len(variables)) if i not in pivots]
 assert len(set(pivots))==26 and len(free)==2
 for r,pivot in zip(dc,pivots):assert r['coefficient_mask']>>pivot&1 and all(not(r['coefficient_mask']>>j&1) for j in pivots if j!=pivot)
 assert len({sum((k>>i&1)<<j for j,i in enumerate(free)) for k in [0,K[0],K[1],K[0]^K[1]]})==4
 patterns=[]
 for mask in [0,K[0],K[1],K[0]^K[1]]:
  assert xor(cols[j] for j in range(len(cols)) if mask>>j&1)==0
  V=[xor(v['representative'] for j,v in enumerate(variables) if v['slot']==t and mask>>j&1) for t in range(18)]
  patterns.append({'coefficient_mask':mask,'quotient_representatives':V,'nonzero_slot_mask':sum((v!=0)<<t for t,v in enumerate(V))})
 assert patterns[1]['nonzero_slot_mask']==27 and all(v==int(t in (0,1,3,4)) for t,v in enumerate(patterns[1]['quotient_representatives']))
 assert patterns[2]['nonzero_slot_mask']==patterns[3]['nonzero_slot_mask']==(1<<18)-1
 epscases=[]
 for pat in patterns[2:]:
  V=pat['quotient_representatives'];S0=xor(C.outer(q,v,v^p) for q,v in zip(Q,V));G=[C.outer(q,p,v)^C.outer(q,v,p) for q,v in zip(Q,V)]
  rhs,labels=C.necessary(S0);gc=[C.necessary(g)[0] for g in G];erows=[sum(gc[t][j]<<t for t in range(18)) for j in range(len(rhs))]
  rec={'quotient_representatives':V,'epsilon_constraint_labels':labels,'epsilon_source_rows':erows,'epsilon_source_rhs':rhs}
  if pat is patterns[3]:
   rec.update(status='INCONSISTENT',contradiction_certificate=contradiction(erows,rhs))
  else:
   ec=C.rowcert(erows,rhs);assert len(ec)==17 and [r['coefficient_mask'] for r in ec]==[(1<<i)|1 for i in range(1,18)]
   assignments=[];tensors=[]
   for first in (0,1):
    eps=first
    for i,r in enumerate(ec,1):eps|=(r['rhs']^first)<<i
    T=S0^xor(g for j,g in enumerate(G) if eps>>j&1);assert not any(C.necessary(T)[0]);assignments.append(eps);tensors.append(T)
   assert tensors[0]==tensors[1];T=tensors[0];x=31
   mrows=[sum((sum((T>>(64*i+8*j+k)&1)*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
   rb=C.basis(C.span(mrows));assert len(rb)==2 and all(row in C.span(rb) for row in mrows)
   rec.update(status='RANK_TWO',epsilon_row_certificates=ec,epsilon_assignments=assignments,unique_tensor_rows=[sum((T>>(64*i+8*j+k)&1)<<(8*j+k) for j in range(8) for k in range(8)) for i in range(8)],rank2_input=x,rank2_rows=mrows,rank2_row_basis=rb)
  epscases.append(rec)
 out={'scope':'Code20 requires at least two physical rank-four weight-six inputs','code_columns':Q,'parity_covector':p,'weight6_inputs':Y,'source_code_sha256':sha(C.CODE),'codepoint_cover_sha256':sha(ROOT/'proofs/sl3_F_2/triangle_free_code_point_cover18/data.json'),'unchanged_u4_slots':allslots[4],'inherited_intrinsic_data_sha256':sha(oldp),'u1_slots':slots,'enlarged_q_isolators':isolators,'parity_kernel_basis':wb,'polar_wedge_0':polar0,'polar_wedge_1':polar1,'diagonal_variables':variables,'diagonal_source_rows':rows,'diagonal_row_certificates':dc,'diagonal_free_indices':free,'diagonal_kernel_vectors':K,'diagonal_patterns':patterns,'epsilon_cases':epscases,'global_rank_bound_unchanged':[18,19]}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 report={'status':'BOTH_CODE20_ONE_EXCEPTION_CASES_EXCLUDED','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'u1_diagonal_variables':28,'u1_diagonal_certificates':26,'u1_patterns':4,'polar_wedges_distinct':True,'u4_all_domains_unchanged':True,'epsilon_consistent_case_rank':2,'epsilon_inconsistent_case_certificate_rows':len(epscases[1]['contradiction_certificate']['source_row_indices']),'formal_pending':True,'no_solver_calls':True,'global_rank19_claim':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
