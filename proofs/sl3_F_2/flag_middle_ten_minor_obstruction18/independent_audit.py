"""Independent actual geometry, complete affine cover and Boolean minor replay."""
from pathlib import Path
from itertools import product,combinations
from functools import reduce
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent
ROOT=P.parents[2]
DATA='bb023e39a2ad1757df9a36d31df5ef2d56ccd183f4a399f9dbd3e8b2ae9f3fce'
VERIFIER='91a2945ce51d6f06e8c5b7242ca2ed83e259afef536db245f4301a6800988c36'
GP=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('actual_separate',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
W=[1,2,32,64];Q=[2,4,8,16,32,64,128]
PAIRS=list(combinations(range(7),2))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def app(B,x):return reduce(int.__xor__,(a for i,a in enumerate(B) if x>>i&1),0)
def span(B):
 s={0}
 for b in B:s|={a^b for a in tuple(s)}
 return s
def xor_mask(values,mask):
 out=0
 while mask:
  b=mask&-mask;out^=values[b.bit_length()-1];mask^=b
 return out
def geometry():
 out=[]
 for u in range(1,16):
  y=app(W,u);M=[sum(G.tau(G.matrix(y),G.matrix(1<<i),G.matrix(1<<j))<<j for j in range(8)) for i in range(8)]
  rad={v for v in range(256) if all(not dot(v,r) for r in M)}
  assert len(rad)==1<<(8-G.rank(M));out.append((u,y,G.rank(M),rad))
 return out
def domain_check(first,choice,dom,geo):
 wt={u:sum(dot(q,u) for q in first) for u,y,r,rad in geo}
 tight=[u for u,y,r,rad in geo if wt[u]==r];near=[u for u,y,r,rad in geo if wt[u]==r+1]
 assert dom['near']==near and dom['tight']==tight
 constraints={m:[{1} for _ in first] for m in ('U','V')}
 for u,y,r,rad in geo:
  active=[t for t,q in enumerate(first) if dot(q,u)]
  modes=('U','V') if u in tight else (('U',) if choice>>near.index(u)&1 else ('V',)) if u in near else ()
  for m,t in product(modes,active):constraints[m][t]|=rad
 allowed={}
 for m in ('U','V'):
  assert len(dom[m])==13;allowed[m]=[]
  for t,rec in enumerate(dom[m]):
   expected={c for c in range(0,256,2) if all(not dot(c,w) for w in constraints[m][t])}
   B=rec['basis_covectors8'];assert len(B)==len(set(B)) and G.rank(B)==len(B) and span(B)==expected
   rows=rec['constraint_rows7'];assert all(0<r<128 for r in rows) and G.rank(rows)==len(rows)
   assert {c for c in range(0,256,2) if all(not dot(c>>1,r) for r in rows)}==expected
   allowed[m].append(expected)
 return near,allowed
def capacities(allowed):
 return {m:{'live':sum(any(any(dot(c,u) for u in (2,32,64)) for c in ds) for ds in sets),
  'point':[sum(any(dot(c,app([2,32,64],v)) for c in ds) for ds in sets) for v in range(1,8)]} for m,sets in allowed.items()}
def point_floor(v,ell):
 # Reconstruct the paired full weights, with strict actual rank and no FLAG5.
 y=app([2,32,64],v);r=[]
 for p in (y,y^1):
  rows=[sum(G.tau(G.matrix(p),G.matrix(1<<i),G.matrix(1<<j))<<j for j in range(8)) for i in range(8)]
  rank=G.rank(rows);flag=all(x==0 for row in G.mul(G.matrix(p),G.matrix(p)) for x in row)
  r.append(6 if flag else rank+1)
 b=dot(ell,v)
 return max(r[0]-5*b,r[1]-5*(1-b))
def outer(a,b):return sum((b if a>>i&1 else 0)<<(7*i) for i in range(7))
def generators(first,dom):
 labels=[];gs=[]
 for t,q in enumerate(first):
  slot=[]
  for a,b in product(dom['U'][t]['basis_covectors8'],dom['V'][t]['basis_covectors8']):
   m=outer(a>>1,b>>1);labels.append((t,m));slot.append(m);gs.append(sum(m<<(49*k) for k in range(4) if q>>k&1))
  assert G.rank(slot)==len(slot)
 return labels,gs
COUNTS={'affine_systems':0,'certified_pivot_rows':0,'original_affine_rows':0,'free_coordinate_units':0,'minor_rounds':0,'minor_xors':0,'minor_mask_terms':0,'distinct_minor_polynomials_rebuilt':0,'capacity_line_failures':0,'domain_sets':0,'separator_pairings':0}
def affine_cover(rows,sys,n):
 assert sys['n']==n
 piv=sys['pivots'];ps=[r['pivot'] for r in piv];free=sys['free']
 assert len(ps)==len(set(ps)) and all(1<=p<=n for p in ps)
 assert free==[i for i in range(1,n+1) if i not in ps]
 sub=[1]+[0]*n
 for j,f in enumerate(free):sub[f]=1<<(j+1)
 for rec in piv:
  p=rec['pivot'];row=rec['row'];hint=rec['source_mask']
  assert 0<hint<1<<len(rows) and xor_mask(rows,hint)==row
  assert 0<row<1<<(n+1) and row>>p&1
  assert {q for q in ps if row>>q&1}=={p}
  coeff=row^(1<<p);assert all(b==0 or b in free for b in range(n+1) if coeff>>b&1)
  sub[p]=xor_mask(sub,coeff)
 for row in rows:assert 0<=row<1<<(n+1) and xor_mask(sub,row)==0
 # Every raw free coordinate is its own parameter, establishing injective
 # coverage; the certified pivot rows force this expression in every solution.
 for j,f in enumerate(free):assert sub[f]==1<<(j+1)
 COUNTS['affine_systems']+=1;COUNTS['certified_pivot_rows']+=len(piv);COUNTS['original_affine_rows']+=len(rows);COUNTS['free_coordinate_units']+=len(free)
 return sub
def entry_forms(labels,sub):
 out=[[0]*49 for _ in range(13)]
 for j,(t,m) in enumerate(labels):
  for k in range(49):
   if m>>k&1:out[t][k]^=sub[j+1]
 return out
def affine_monomials(row):
 # Constant monomial is 0; variable i is a one-hot mask. Union implements
 # z_i^2=z_i explicitly and is independent of the primary mixed-term indexing.
 out=[]
 while row:
  b=row&-row;out.append(0 if b==1 else b>>1);row^=b
 return out
def multiply(a,b):
 out=set()
 for x,y in product(affine_monomials(a),affine_monomials(b)):
  m=x|y
  if m in out:out.remove(m)
  else:out.add(m)
 return out
def minor(es,index):
 assert 0<=index<5733
 t,rem=divmod(index,441);ri,ci=divmod(rem,21);i,j=PAIRS[ri];k,l=PAIRS[ci];e=es[t]
 return multiply(e[7*i+k],e[7*j+l])^multiply(e[7*i+l],e[7*j+k])
def minor_proof(labels,gs,T,rec):
 rows=[((T>>i)&1)|sum(((g>>i)&1)<<(j+1) for j,g in enumerate(gs)) for i in range(196)]
 sub=affine_cover(rows,rec['affine_system'],len(gs));es=entry_forms(labels,sub);n=len(rec['affine_system']['free'])
 assert rec['rounds']
 for j,rd in enumerate(rec['rounds']):
  assert rd['free']==n;ls=rd['linear_consequences'];assert ls;cache={}
  for eq in ls:
   assert 0<eq['row']<1<<(n+1) and 0<eq['minor_mask']<1<<5733
   mask=eq['minor_mask'];poly=set()
   while mask:
    b=mask&-mask;i=b.bit_length()-1;mask^=b
    if i not in cache:cache[i]=minor(es,i)
    poly^=cache[i];COUNTS['minor_mask_terms']+=1
   assert poly==set(affine_monomials(eq['row']))
   COUNTS['minor_xors']+=1
  COUNTS['minor_rounds']+=1;COUNTS['distinct_minor_polynomials_rebuilt']+=len(cache)
  if any(eq['row']==1 for eq in ls):
   assert j==len(rec['rounds'])-1 and 'substitution' not in rd
   return
  rows=[eq['row'] for eq in ls];ss=rd['substitution'];sub=affine_cover(rows,ss,n)
  es=[[xor_mask(sub,e) for e in row] for row in es];n=len(ss['free'])
 raise AssertionError('No constant-one minor identity')
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==VERIFIER
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());assert d['verifier_sha256']==VERIFIER
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 cover=json.loads((P.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text())
 assert [c['index'] for c in d['cases']]==[3,27] and len({tuple(c['fixed_first']) for c in d['cases']})==2
 geo=geometry();T=sum(G.tau(G.matrix(W[k]),G.matrix(Q[i]),G.matrix(Q[j]))<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 floor={(v,ell):point_floor(v,ell) for v,ell in product(range(1,8),range(8))}
 summaries=[]
 for case in d['cases']:
  idx=case['index'];first=case['fixed_first'];assert first==cover['survivors'][idx]['fixed_first'] and len(first)==13 and all(1<=q<16 for q in first)
  near=[u for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r+1]
  assert case['near']==near and [r['choice'] for r in case['orientations']]==list(range(1<<len(near)))
  kinds={'CAPACITY':0,'LINEAR_SEPARATOR':0,'MINOR_CONTRADICTION':0}
  for rec in case['orientations']:
   assert 0<=rec['choice']<1<<len(near)
   ns,allowed=domain_check(first,rec['choice'],rec['domain'],geo);assert ns==near;COUNTS['domain_sets']+=26
   kind=rec['kind'];assert kind in kinds;kinds[kind]+=1
   if kind=='CAPACITY':
    cap=capacities(allowed);c=rec['certificate'];assert c['mode'] in cap and c['caps']==cap[c['mode']];a=c['caps']
    if c['kind']=='LIVE_CAPACITY':assert a['live']<11
    else:
     assert c['kind']=='ALL_LINES_FAIL' and [r['line'] for r in c['failures']]==list(range(8))
     for fail in c['failures']:
      assert 1<=fail['input']<=7 and a['point'][fail['input']-1]<floor[fail['input'],fail['line']];COUNTS['capacity_line_failures']+=1
    continue
   labels,gs=generators(first,rec['domain'])
   if kind=='LINEAR_SEPARATOR':
    h=rec['separator196'];assert 0<h<1<<196 and dot(h,T)
    for g in gs:assert not dot(h,g);COUNTS['separator_pairings']+=1
   else:minor_proof(labels,gs,T,rec)
  summaries.append({'representative':idx,'near_inputs':near,'orientations':len(case['orientations']),'kinds':kinds})
 assert summaries[0]['kinds']=={'CAPACITY':0,'LINEAR_SEPARATOR':0,'MINOR_CONTRADICTION':1}
 assert summaries[1]['kinds']=={'CAPACITY':50,'LINEAR_SEPARATOR':4,'MINOR_CONTRADICTION':10}
 cases=[q for o in cover['orbits'] if o['representative'] in (3,27) for q in o['cases']];assert len(cases)==len(set(cases))==12
 report={'status':'INDEPENDENT_ACTUAL_DOMAIN_AFFINE_COVER_AND_BOOLEAN_MINOR_PASS','data_sha256':DATA,'primary_verifier_sha256':VERIFIER,'audit_sha256':sha(Path(__file__)),
  'cases':summaries,'transported_first_lists_from_reviewed_cover':sorted(cases),**COUNTS,
  'actual_target_coefficients':196,'actual_geometry_points':15,'all_domain_factors_including_zero_retained':True,'all_affine_preimages_retained':True,
  'boolean_squares_used_explicitly':True,'primary_verifier_imported':False,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
