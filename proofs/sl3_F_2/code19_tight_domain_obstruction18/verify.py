"""Exact intrinsic slot domains, row certificates and rank2 contraction."""
from pathlib import Path
import hashlib,itertools,json,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
CODE=ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(x,y):return (x&y).bit_count()%2
def span(B):
 S={0}
 for b in B:S|={x^b for x in list(S)}
 return S

def basis(S):
 B=[];U={0}
 for x in sorted(S):
  if x not in U:B.append(x);U=span(B)
 assert U==set(S);return B

def outer(q,b,c):return sum((q>>i&1)*(b>>j&1)*(c>>k&1)<<(64*i+8*j+k) for i in range(8) for j in range(8) for k in range(8))
def necessary(T):
 bits=[];labels=[]
 for i,j,k in itertools.product(range(8),repeat=3):
  bits.append((T>>(64*i+8*j+k)&1)^(T>>(64*j+8*i+k)&1));labels.append(['swap01',i,j,k])
  bits.append((T>>(64*i+8*j+k)&1)^(T>>(64*i+8*k+j)&1));labels.append(['swap12',i,j,k])
 for i,k in itertools.product(range(8),repeat=2):bits.append(T>>(64*i+8*i+k)&1);labels.append(['diagonal01',i,k])
 return bits,labels

def rowcert(rows,rhs):
 # Every output is explicitly replayed as a combination of source rows.
 B={}
 for i,(x,b) in enumerate(zip(rows,rhs)):
  combo=1<<i
  while x:
   k=x.bit_length()-1
   if k not in B:B[k]=[x,b,combo];break
   a,c,m=B[k];x^=a;b^=c;combo^=m
  if x==0:assert b==0
 for k in sorted(B):
  a,c,m=B[k]
  for j in B:
   if j!=k and B[j][0]>>k&1:B[j]=[B[j][0]^a,B[j][1]^c,B[j][2]^m]
 out=[]
 for k in sorted(B):
  x,b,m=B[k];ids=[i for i in range(len(rows)) if m>>i&1];z=0;v=0
  for i in ids:z^=rows[i];v^=rhs[i]
  assert (z,v)==(x,b)
  out.append({'coefficient_mask':x,'rhs':b,'source_row_indices':ids})
 return out

def main():
 c=json.loads(CODE.read_text())['canonical_codes'][0];Q=c['factor_columns'];p=0
 for q in Q:p^=q
 assert p==62
 low=[y for y in range(1,256) if sum(dot(q,y) for q in Q)==6];assert len(low)==19
 W=span(basis([x for x in range(256) if not dot(p,x)]));wb=basis(W);domains=[];V=[]
 for t,q in enumerate(Q):
  active=[y for y in low if dot(q,y)];H=span(active);assert len(H)==64
  D=[b for b in range(256) if all(not dot(b,x) for x in H)];assert len(D)==4 and p in D
  v=next(b for b in D if b not in (0,p));assert span([p,v])==set(D);V.append(v)
  domains.append({'slot':t,'q':q,'active6_inputs':active,'support_span_basis':basis(H),'domain_elements':D,'second_domain_generator':v})
 # Diagonal system, rows indexed8*i+j for eight first-mode and seven W basis bits.
 delta_rows=[sum(dot(Q[t],1<<i)*dot(V[t],w)<<t for t in range(18)) for i in range(8) for w in wb]
 dc=rowcert(delta_rows,[0]*56);assert len(dc)==17
 assert [r['coefficient_mask'] for r in dc]==[(1<<i)|1 for i in range(1,18)]
 assert all(not r['rhs'] for r in dc)
 assert all(row.bit_count()%2==0 for row in delta_rows)
 S0=0;G=[]
 for q,v in zip(Q,V):S0^=outer(q,v,v^p);G.append(outer(q,p,v)^outer(q,v,p))
 rhs,labels=necessary(S0);gb=[necessary(t)[0] for t in G]
 erows=[sum(gb[t][j]<<t for t in range(18)) for j in range(len(rhs))]
 ec=rowcert(erows,rhs);assert len(ec)==17
 assert [r['coefficient_mask'] for r in ec]==[(1<<i)|1 for i in range(1,18)]
 assignments=[];tensor=None
 for first in (0,1):
  eps=first
  for i,r in enumerate(ec,1):eps|=(r['rhs']^first)<<i
  T=S0
  for t,g in enumerate(G):
   if eps>>t&1:T^=g
  assert not any(necessary(T)[0])
  if tensor is None:tensor=T
  else:assert tensor==T
  assignments.append(eps)
 assert sorted(assignments)==[49365,212778]
 x=31
 rows=[sum((sum((tensor>>(64*i+8*j+k)&1)*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
 rb=basis(span(rows));assert len(rb)==2
 out={'scope':'Intrinsic obstruction to code19 when all its weight6 contractions have rank6 and all nonzero contractions have rank>=4','code_columns':Q,'code_generator_rows':c['generator_rows'],'code_source_sha256':sha(CODE),'parity_covector':p,'weight6_inputs':low,'parity_kernel_basis':wb,'slot_domains':domains,'delta_source_rows':delta_rows,'delta_rref_certificates':dc,'epsilon_constraint_labels':labels,'epsilon_source_rows':erows,'epsilon_source_rhs':rhs,'epsilon_rref_certificates':ec,'epsilon_assignments':sorted(assignments),'same_tensor_all512':True,'unique_alternating_tensor_rows':[sum((tensor>>(64*i+8*j+k)&1)<<(8*j+k) for j in range(8) for k in range(8)) for i in range(8)],'rank2_contraction_input':x,'rank2_contraction_rows':rows,'rank2_contraction_row_basis':rb,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 rep={'status':'CODE19_INTRINSIC_TIGHT_DOMAIN_OBSTRUCTION_VERIFIED','slot_support_rank6':18,'delta_rank':17,'epsilon_constraint_rank':17,'epsilon_candidates':sorted(assignments),'rank2_witness_input':31,'rank2_witness_rows':rows,'rank2_witness_basis':rb,'source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'no_solver_calls':True,'lean_pending':True,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(rep,indent=2)+'\n');print(json.dumps(rep,indent=2))
if __name__=='__main__':main()
