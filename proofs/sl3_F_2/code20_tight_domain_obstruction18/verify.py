"""All196 diagonal domain cases and exact alternating switch certificates."""
from pathlib import Path
import hashlib,importlib.util,itertools,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/verify.py'
s=importlib.util.spec_from_file_location('Core',p);C=importlib.util.module_from_spec(s);s.loader.exec_module(C)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def solve(cols,target):
 B={}
 for i,x in enumerate(cols):
  m=1<<i
  while x:
   k=x.bit_length()-1
   if k not in B:B[k]=(x,m);break
   b,n=B[k];x^=b;m^=n
  assert x
 m=0
 while target:
  k=target.bit_length()-1
  if k not in B:return None
  b,n=B[k];target^=b;m^=n
 return m

def main():
 code=json.loads(C.CODE.read_text())['canonical_codes'][1];Q=code['factor_columns'];p=0
 for q in Q:p^=q
 assert p==120
 low=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];assert len(low)==20
 wb=C.basis([y for y in range(256) if not C.dot(p,y)]);V={};domains=[];exceptions=[]
 for t,q in enumerate(Q):
  Y=[y for y in low if C.dot(q,y)];H=C.span(Y);D=[b for b in range(256) if all(not C.dot(b,x) for x in H)]
  assert p in D
  if len(D)==4:V[t]=next(b for b in D if b not in (0,p));assert len(H)==64
  else:assert len(D)==16 and len(H)==16;exceptions.append(t)
  domains.append({'slot':t,'q':q,'active6_inputs':Y,'support_span_basis':C.basis(H),'domain_elements':D})
 assert exceptions==[2,5] and domains[2]['domain_elements']==domains[5]['domain_elements']==sorted(C.span([12,20,96,160]))
 regular=sorted(V)
 def pair(t,v):return sum((Q[t]>>i&1)*C.dot(v,w)<<(7*i+j) for i in range(8) for j,w in enumerate(wb))
 cols=[pair(t,V[t]) for t in regular]
 rows=[sum((g>>i&1)<<t for t,g in enumerate(cols)) for i in range(56)]
 # Explicit annihilators of the regular column span, found and replayed as row dependencies.
 B={};ann=[]
 for i,x in enumerate(rows):
  combo=1<<i
  while x:
   k=x.bit_length()-1
   if k not in B:B[k]=(x,combo);break
   b,m=B[k];x^=b;combo^=m
  if x==0:ann.append(combo)
 assert len(B)==16 and len(ann)==40
 assert all(all(C.dot(h,g)==0 for g in cols) for h in ann)
 choices=[v for v in domains[2]['domain_elements'] if v not in (0,p) and v<(v^p)];assert choices==[12,20,24,160,172,180,184]
 cases=[];nonzero=[];zero=0;bad=0
 for a,b,d2,d5 in itertools.product(choices,choices,range(2),range(2)):
  target=(pair(2,a) if d2 else 0)^(pair(5,b) if d5 else 0);mask=solve(cols,target)
  case={'v2':a,'v5':b,'delta2':d2,'delta5':d5,'target_matrix_bits':target}
  if mask is None:
   h=next(h for h in ann if C.dot(h,target));assert C.dot(h,target)==1 and all(not C.dot(h,g) for g in cols)
   case.update(status='INCONSISTENT',separating_functional=h);bad+=1
  else:
   replay=0
   for j,g in enumerate(cols):
    if mask>>j&1:replay^=g
   assert replay==target
   delta=sum((mask>>j&1)<<t for j,t in enumerate(regular))|(d2<<2)|(d5<<5)
   case.update(status='ALL_ZERO' if not delta else 'NONZERO',regular_coefficient_mask=mask,delta_mask=delta)
   if not delta:zero+=1
   else:nonzero.append(case)
  cases.append(case)
 assert len(cases)==196 and bad==146 and zero==49 and len(nonzero)==1
 rec=nonzero[0];assert rec['v2']==rec['v5']==172 and rec['delta_mask']==(1<<18)-1
 V[2]=V[5]=172
 S0=0;G=[]
 for t,q in enumerate(Q):
  v=V[t];S0^=C.outer(q,v,v^p);G.append(C.outer(q,p,v)^C.outer(q,v,p))
 rhs,labels=C.necessary(S0);gb=[C.necessary(x)[0] for x in G]
 erows=[sum(gb[t][j]<<t for t in range(18)) for j in range(len(rhs))]
 ec=C.rowcert(erows,rhs);assert len(ec)==17
 assert [r['coefficient_mask'] for r in ec]==[(1<<i)|1 for i in range(1,18)]
 assignments=[];tensor=None
 for first in (0,1):
  eps=first
  for i,r in enumerate(ec,1):eps|=(r['rhs']^first)<<i
  T=S0
  for t,g in enumerate(G):
   if eps>>t&1:T^=g
  assert not any(C.necessary(T)[0])
  if tensor is None:tensor=T
  else:assert tensor==T
  assignments.append(eps)
 assert sorted(assignments)==[82262,179881]
 x=31;matrix=[sum((sum((tensor>>(64*i+8*j+k)&1)*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
 rb=C.basis(C.span(matrix));assert len(rb)==2
 out={'scope':'Intrinsic obstruction to code20 in the selected highrank4 branch','code_columns':Q,'code_generator_rows':code['generator_rows'],'code_source_sha256':sha(C.CODE),'core_source_sha256':sha(p if isinstance(p,Path) else ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/verify.py'),'parity_covector':120,'weight6_inputs':low,'parity_kernel_basis':wb,'slot_domains':domains,'exceptional_slots':exceptions,'exceptional_pair_plane_representatives':choices,'regular_slot_order':regular,'regular_diagonal_matrix_columns':cols,'diagonal_cases':cases,'epsilon_constraint_labels':labels,'epsilon_source_rows':erows,'epsilon_source_rhs':rhs,'epsilon_rref_certificates':ec,'epsilon_assignments':sorted(assignments),'unique_alternating_tensor_rows':[sum((tensor>>(64*i+8*j+k)&1)<<(8*j+k) for j in range(8) for k in range(8)) for i in range(8)],'rank2_contraction_input':31,'rank2_contraction_rows':matrix,'rank2_contraction_row_basis':rb,'new_necessary_constraint':'Each actual18factor family has a physical rank4 input of weight<=6','global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 rep={'status':'CODE20_INTRINSIC_TIGHT_DOMAIN_OBSTRUCTION_VERIFIED','regular_domains2':16,'exceptional_domains4':2,'diagonal_cases':196,'allzero_cases':zero,'inconsistent_cases':bad,'nonzero_cases':1,'epsilon_candidates':sorted(assignments),'rank2_witness':{'input':31,'rows':matrix,'basis':rb},'source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'lean_pending':True,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(rep,indent=2)+'\n');print(json.dumps(rep,indent=2))
if __name__=='__main__':main()
