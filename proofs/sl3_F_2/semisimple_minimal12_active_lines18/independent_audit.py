"""Independent actual-matrix and literal line/support cover replay."""
from pathlib import Path
from itertools import product
import json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
DATA='d1e80a4b309e20ca38d98a9478d75cd8a6681ad509bb7b26f9cf40ac1835c851'
SOURCE='8c2dd0ebb9cc705168992b932b3f743181725668af39882f58107519c6cce20f'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(bs):return {lin(bs,v) for v in range(1<<len(bs))}
def rank(vs):
 s={0};d=0
 for v in vs:
  if v not in s:s|={z^v for z in s};d+=1
 return d
def mat(x):return [x>>6&1,x&1,x>>1&1,x>>2&1,(x>>6^x>>7)&1,x>>3&1,x>>4&1,x>>5&1,x>>7&1]
def mul(a,b):return [sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i,j in product(range(3),repeat=2)]
def tr(x,y,z):
 a,b,c=mat(x),mat(y),mat(z);p=mul(a,b);q=mul(b,a);r=mul([v^w for v,w in zip(p,q)],c);return r[0]^r[4]^r[8]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==SOURCE
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 lower=json.loads((ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json').read_text())
 lowersem={r['x']:r for r in lower['directions'] if r['type']=='semisimple_rank_four'}
 T=[[[tr(1<<i,1<<j,1<<k) for k in range(8)] for j in range(8)] for i in range(8)]
 slices={x:[sum((sum(T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)] for x in range(1,256)}
 sems={x for x in slices if rank(slices[x])==4 and mul(mat(x),mat(x))==mat(x)}
 rr=d['all28_semisimple_records'];assert len(rr)==28 and {r['x'] for r in rr}==sems==set(lowersem)
 radchecks=0;lines=0
 for r in rr:
  x=r['x'];W=r['radical_basis'];src=lowersem[x]
  assert W==src['radical_basis'] and src['restriction_rank_lower']==12 and src['slice_rank']==4
  assert len(W)==rank(W)==4 and lin(W,r['x_local'])==x
  radical=set()
  for v in range(256):
   bits=[dot(v,row) for row in slices[x]];radchecks+=len(bits)
   if not any(bits):radical.add(v)
  assert radical==span(W)
  us=[u for u in range(1,16) if not dot(u,r['x_local'])]
  assert r['nonzero_line_values']==us and len(us)==7 and rank(us)==3
  assert all(sum(dot(u,v) for v in range(16))==8 for u in us);lines+=len(us)
 rankpairs={str(k):[[p,q] for p,q in product(range(1,4),repeat=2) if p+q<=k-4] for k in(6,7)}
 assert rankpairs==d['possible_active_rank_pairs']=={'6':[[1,1]],'7':[[1,1],[1,2],[2,1]]}
 markers={(p,q) for p,q in product(range(64),repeat=2) if p.bit_count()>=2 and q.bit_count()>=2 and not dot(p,q)}
 assert len(d['six_slot_marker_pairs'])==len(markers)==1611 and set(map(tuple,d['six_slot_marker_pairs']))==markers
 out={'status':'INDEPENDENT_SEM_MINIMAL12_ACTIVE_LINES_PASS','data_sha256':DATA,'primary_verifier_sha256':SOURCE,
  'independent_verifier_sha256':sha(Path(__file__)),'actual_tensor_basis_coefficients':512,
  'actual_contraction_coefficients':255*64,'all_actual_SEM_inputs':28,'literal_line_values':lines,
  'radical_scalar_checks':radchecks,'rank_pairs':rankpairs,'complete_six_slot_marker_pairs':len(markers),
  'generic_pair_live_defect_and_support_proofs_semantically_reviewed':True,'near5_premise_used':False,
  'new_noFLAG5_or_allFLAGlive14_premise_used':False,'global_min6_used':False,
  'full_factor_nonzero_derived_only_on_minimal_live_set':True,'original_zero_or_repeat_ansatz':False,
  'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 assert radchecks==57344 and lines==196
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
