"""Independent finite orientation certificates; no SAT solver or global rank claim.

Builds tau from actual3x3 matrix commutators. Checks two forced-zero slots per
supplied18-factor family, plus all three modes of the actual19-term witness.
"""
from itertools import product
from pathlib import Path
import argparse,hashlib,json
ROOT=Path(__file__).resolve().parents[3]
def matrix(e=None,diag=None):
 out=[[0]*3 for _ in range(3)]
 if e:out[e[0]][e[1]]=1
 if diag:
  for i,x in enumerate(diag):out[i][i]=x
 return out
MATS=[matrix(e=e) for e in [(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]]+[matrix(diag=(1,1,0)),matrix(diag=(0,1,1))]
def mul(A,B):return [[sum(A[i][k]*B[k][j] for k in range(3))%2 for j in range(3)] for i in range(3)]
def trace(A):return sum(A[i][i] for i in range(3))%2
def bracket(A,B):
 AB,BA=mul(A,B),mul(B,A)
 return [[AB[i][j]^BA[i][j] for j in range(3)] for i in range(3)]
TAU=[[[trace(mul(bracket(A,B),C)) for C in MATS] for B in MATS] for A in MATS]
assert all(TAU[i][j][k]==TAU[j][i][k]==TAU[i][k][j] for i,j,k in product(range(8),repeat=3))
def dot(a,b):return (a&b).bit_count()%2
def rank(vs):
 pivots={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in pivots:v^=pivots[j]
   else:pivots[j]=v;break
 return len(pivots)
ROWS={x:[sum((sum(TAU[i][j][k] for i in range(8) if x>>i&1)%2)<<k for k in range(8)) for j in range(8)] for x in range(1,256)}
RANK={x:rank(rows) for x,rows in ROWS.items()}
RAD={x:[v for v in range(1,256) if all(not dot(row,v) for row in rows)] for x,rows in ROWS.items()}
assert all(rank(RAD[x])+RANK[x]==8 for x in ROWS)
def family_data(A):
 assert len(A)==18 and all(0<a<256 for a in A)
 weights={x:sum(dot(a,x) for a in A) for x in ROWS}
 assert all(weights[x]>=RANK[x] for x in ROWS)
 tight=[x for x in ROWS if weights[x]==RANK[x]]
 witnesses=[];domains=[]
 for slot,a in enumerate(A):
  chosen=[];basis=[]
  for x in tight:
   if not dot(a,x):continue
   for y in RAD[x]:
    if rank(basis+[y])>len(basis):
     basis.append(y);chosen.append({'x':x,'radical_vector':y,'slice_rank':RANK[x],'weight':weights[x]})
  assert rank(basis)==len(basis)
  D=[v for v in range(1,256) if all(not dot(v,y) for y in basis)]
  domains.append(D)
  if len(basis)==8:witnesses.append({'slot':slot,'a':a,'radical_basis':basis,'constraints':chosen})
 return {'A':A,'tight_directions':tight,'domain_dimensions':[(len(D)+1).bit_length()-1 for D in domains], 'domains_BC':domains,'zero_slots':[w['slot'] for w in witnesses],'two_zero_slot_certificate':witnesses[:2]}
def pack(v):return sum(x<<i for i,x in enumerate(v))
def gram(v):
 G=[[trace(mul(A,B)) for B in MATS] for A in MATS]
 return sum((sum(G[i][j]*((v>>j)&1) for j in range(8))%2)<<i for i in range(8))
def controls():
 raw=json.loads((ROOT/'data/D19_F2.json').read_text());terms=[(pack(t['a']),pack(t['b']),gram(pack(t['c']))) for t in raw['terms']]
 assert all(sum(((a>>i)&1)*((b>>j)&1)*((c>>k)&1) for a,b,c in terms)%2==TAU[i][j][k] for i,j,k in product(range(8),repeat=3))
 result=[]
 for mode in range(3):
  order=[mode]+[m for m in range(3) if m!=mode];A=[t[mode] for t in terms];weights={x:sum(dot(a,x) for a in A) for x in ROWS};tight=[x for x in ROWS if weights[x]==RANK[x]]
  domain_sizes=[]
  for slot,a in enumerate(A):
   constraints=[y for x in tight if dot(a,x) for y in RAD[x]]
   D=[v for v in range(1,256) if all(not dot(v,y) for y in constraints)]
   assert terms[slot][order[1]] in D and terms[slot][order[2]] in D
   domain_sizes.append(len(D))
  result.append({'mode':mode,'tight_directions':tight,'domain_sizes':domain_sizes,'actual_opposite_factors_retained':True})
 return result

def main():
 p=argparse.ArgumentParser();p.add_argument('--out',default=str(Path(__file__).with_name('certificate.json')));args=p.parse_args();sources=[];reports=[]
 for rel in ['.work/analytic/anneal18_family_checked.json','.work/analytic/families18_batch.json','.work/analytic/families18_batch2.json']:
  path=ROOT/rel
  if not path.exists():continue
  blob=path.read_bytes();source=json.loads(blob);sources.append({'path':rel,'sha256':hashlib.sha256(blob).hexdigest()})
  for family in source.get('families',[source]):
   A=family['lex_ordered_trace_A'];r=family_data(A);r.update(seed=family.get('seed',11),input=rel)
   assert len(r['zero_slots'])>=2
   reports.append(r)
 output={'status':'INDEPENDENT_FINITE_TWO_ZERO_SLOT_CERTIFICATES_CHECKED','not_a_global_rank_bound':True,'trace_tensor_built_from_actual_commutators':True,'source_files':sources,'reports':reports,'known19_positive_controls':controls()}
 Path(args.out).write_text(json.dumps(output,indent=2)+'\n')
 print(json.dumps({'families':len(reports),'forced_zero_slots':{r['seed']:len(r['zero_slots']) for r in reports},'positive19_modes':3,'certificate':args.out},indent=2))
if __name__=='__main__':main()
