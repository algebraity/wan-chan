"""Full ordinary tensor query with a completely classified first-family code.

The canonical code order is preserved; generic whole-term lex clauses are
omitted. Any caller-supplied proved packets must be appended before the fresh
GL8 circuit is allocated, to avoid auxiliary-variable collisions.
"""
from pathlib import Path
import hashlib,importlib.util,itertools,json,random,sys
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'code/sat'));sys.path.insert(0,str(ROOT/'code/verification'))
import check_centralizer as cc
from sl3 import TAU,GRAM,TENSOR,resum,pack,rank2
DATA=ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
CODES=json.loads(DATA.read_text())['canonical_codes']
RANK4=json.loads((ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/directions.json').read_text())['directions']
def dot(x,y):return (x&y).bit_count()%2
def rows_from_cols(cols):return [sum((v>>j&1)<<t for t,v in enumerate(cols)) for j in range(8)]
def apply(I,x):
 out=0
 for i,b in enumerate(I):
  if x>>i&1:out^=b
 return out

def cnf_sha(e):
 h=hashlib.sha256(f'p cnf {e.n} {len(e.clauses)}\n'.encode())
 for c in e.clauses:h.update((' '.join(map(str,c))+' 0\n').encode())
 return h.hexdigest()

def build(code_index=0,target=None,branch=True,packets=None):
 target=TAU if target is None else target
 cols=CODES[code_index]['factor_columns'];assert len(cols)==18 and len(set(cols))==18
 old_terms=cc.TERMS;old_lex=cc.CNF.lex_le
 try:
  cc.TERMS=18;cc.CNF.lex_le=lambda self,x,y:None
  e=cc.encode(target)
 finally:
  cc.TERMS=old_terms;cc.CNF.lex_le=old_lex
 base_n=e.n;base_clauses=len(e.clauses)
 packets=[] if packets is None else packets
 for p in packets:
  assert p['variables']>=432 and all(all(v and abs(v)<=p['variables'] for v in row) for row in p['clauses'])
  # Stable raw bits are shared; packet auxiliaries live above the old generic max.
  assert all(all(abs(v)<=432 or abs(v)>225133 for v in row) for row in p['clauses'])
  e.n=max(e.n,p['variables']);e.clauses.extend(p['clauses'])
 g=[[e.var() for i in range(8)] for j in range(8)]
 raw=lambda t,m,i:24*t+8*m+i+1
 for t,col in enumerate(cols):
  for i in range(8):
   lits=[g[j][i] for j in range(8) if col>>j&1]
   p=cc.evaluation(e,[g[j][i] for j in range(8)],col)
   a=raw(t,0,i);e.clauses.extend([[-a,p],[a,-p]])
 forbidden_inputs=[]
 if branch:
  G=CODES[code_index]['generator_rows']
  lows=[]
  for x in range(1,256):
   if apply(G,x).bit_count()==6:lows.append(x)
  for rec in RANK4:
   x=rec['x'];mx=[cc.evaluation(e,g[j],x) for j in range(8)]
   for low in lows:e.clauses.append([-v if low>>j&1 else v for j,v in enumerate(mx)])
   forbidden_inputs.append({'physical_input':x,'mapped_code_weight6_inputs':lows})
 meta={'scope':'Selected first-family full-support minimum6 code branch with every physical rank4 weight at least7; not unrestricted rank18',
       'code_index':code_index,'A6':CODES[code_index]['weight_histogram']['6'],'target_actual_tau':target is TAU,
       'canonical_first_columns':cols,'canonical_first_code_rows':CODES[code_index]['generator_rows'],
       'whole_term_lex_omitted':True,'stable_raw_factor_bits':432,'raw_gl8_ids':g,'base_variables_without_lex':base_n,
       'base_clauses_without_lex':base_clauses,'packets_before_gl8':len(packets),'branch_rank4_weight7':branch,
       'variables':e.n,'clauses':len(e.clauses),'forbidden_code_inputs':forbidden_inputs,
       'code_equivalence_source_sha256':hashlib.sha256(DATA.read_bytes()).hexdigest(),'cnf_sha256':cnf_sha(e)}
 return e,g,meta

def decode(model,g):
 M=[[int(bool(model[v])) for v in row] for row in g]
 terms=[]
 for t in range(18):
  terms.append([sum(int(bool(model[24*t+8*m+i+1]))<<i for i in range(8)) for m in range(3)])
 return M,terms

def verify(terms,M,code_index,target=TAU,branch=True):
 cols=CODES[code_index]['factor_columns'];mr=[pack(row) for row in M]
 assert rank2(mr)==8
 assert all(a==sum(dot(col,sum(M[j][i]<<j for j in range(8)))<<i for i in range(8)) for col,(a,b,c) in zip(cols,terms))
 assert all(target[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
 if branch:assert all(sum(dot(a,r['x']) for a,b,c in terms)>=7 for r in RANK4)
 if target is TAU:
  bracket=[]
  for a,b,c in terms:
   av=[a>>i&1 for i in range(8)];bv=[b>>i&1 for i in range(8)];cv=[sum(GRAM[i][j]*(c>>j&1) for j in range(8))%2 for i in range(8)]
   bracket.append((av,bv,cv))
  assert resum(bracket)==TENSOR
 return True

def positive_control(code_index=0):
 cols=CODES[code_index]['factor_columns'];rng=random.Random(202610140+code_index)
 while True:
  b=[rng.randrange(1,256) for t in range(18)]
  pair=[sum((a>>i&1)*(z>>j&1)<<(8*i+j) for i in range(8) for j in range(8)) for a,z in zip(cols,b)]
  square=[sum((z>>i&1)*(z>>j&1)<<(8*i+j) for i in range(8) for j in range(8)) for z in b]
  if rank2(b)==8 and rank2(pair)==rank2(square)==18:break
 terms=[[a,z,z] for a,z in zip(cols,b)]
 T=[[[sum((a>>i&1)*(z>>j&1)*(z>>k&1) for a,z,z2 in terms)%2 for k in range(8)] for j in range(8)] for i in range(8)]
 assert all(cc.contract(T,0,x)==[list(row) for row in zip(*cc.contract(T,0,x))] for x in range(1,256))
 e,g,meta=build(code_index,T,False)
 raw={24*t+8*m+i+1:bool(v>>i&1) for t,term in enumerate(terms) for m,v in enumerate(term) for i in range(8)}
 raw.update({g[j][i]:i==j for j in range(8) for i in range(8)})
 e.clauses.extend([[v if bit else -v] for v,bit in sorted(raw.items())])
 verify(terms,[[int(i==j) for i in range(8)] for j in range(8)],code_index,T,False)
 meta.update(scope='Synthetic full512 coefficient/code-coupling control; rank4 branch guards and actual admitted packets omitted',
             control_terms=terms,control_target=T,control_raw_assignments={str(v):int(b) for v,b in raw.items()},
             raw_control_units=len(raw),variables=e.n,clauses=len(e.clauses),cnf_sha256=cnf_sha(e))
 return e,g,meta,raw
