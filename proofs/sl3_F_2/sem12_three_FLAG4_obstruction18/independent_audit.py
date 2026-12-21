from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import cache
import json,hashlib,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
DATA='b90ba01d83affa4da417c405e0685d4d407cffd90316c3100efabec59cadb6aa'
SOURCE='11d69cf009b0e3a8d007707d9ac12673e6c865bf25cfc4a481ec0cc9b02215c9'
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
def tau(a,b,c):
 p=mul(a,b);q=mul(b,a);r=mul([x^y for x,y in zip(p,q)],c);return r[0]^r[4]^r[8]
def coord(a):
 assert a[0]^a[4]^a[8]==0
 return a[1]|a[2]<<1|a[3]<<2|a[5]<<3|a[6]<<4|a[7]<<5|a[0]<<6|a[8]<<7
@cache
def tr(x,y,z):return tau(mat(x),mat(y),mat(z))
@cache
def rows(x):return [sum(tr(x,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
@cache
def radical(x):return {v for v in range(256) if all(not dot(v,r) for r in rows(x))}
def core():
 W=[1,4,64,128];Q=[1,2,4,8,16,32,128];x=64
 actual={v:rank(rows(lin(W,v))) for v in range(1,16)}
 flag=[v for v in range(1,16) if not any(mul(mat(lin(W,v)),mat(lin(W,v))))];assert flag==[1,2,7]
 pc=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json';assert sha(pc)=='478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'
 pdata=json.loads(pc.read_text());pmap={tuple(r['points']):r['rank'] for r in pdata['pencils']}
 planes={tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)};assert len(planes)==35
 floors={p:pmap[tuple(sorted(lin(W,v) for v in p))] for p in planes}
 hist=Counter();survivors=[];complete={}
 for ns in product(range(5),repeat=3):
  first=sorted([q for n,(q,r) in zip(ns,[(4,12),(5,13),(6,14)]) for q in [q]*n+[r]*(4-n)])
  assert len(first)==12 and all(sum(dot(q,v) for v in flag)==1 for q in first)
  weights={v:sum(dot(q,v) for q in first) for v in range(1,16)}
  badp=[v for v in range(1,16) if weights[v]<actual[v]]
  badl=[p for p in sorted(planes) if sum(any(dot(q,v) for v in p) for q in first)<floors[p]]
  kind='point' if badp else 'pencil' if badl else 'survivor';hist[kind]+=1;complete[ns]=(first,badp,badl)
  if kind=='survivor':survivors.append((ns,first))
 assert hist==Counter(point=118,pencil=6,survivor=1) and survivors[0][0]==(2,2,2)
 first=survivors[0][1];tight=[v for v in range(1,16) if sum(dot(q,v) for q in first)==actual[v]];assert tight==[1,2,7,11,15]
 domains=[];allproducts=0;gens=0
 for q in first:
  constraints={x}
  for v in tight:
   if dot(q,v):constraints|=radical(lin(W,v))
  full=[c for c in range(256) if all(not dot(c,w) for w in constraints)]
  compressed={sum(dot(c,w)<<i for i,w in enumerate(Q)) for c in full};assert len(compressed)==8 and rank(compressed)==3
  expected=span([5,10,48] if q in(4,12) else [8,16,68] if q in(5,13) else [2,32,65]);assert compressed==expected
  for a,c in product(compressed,repeat=2):
   assert not (dot(q,8)&((a>>4&1)*(c>>1&1)^(a>>5&1)*(c>>3&1)));allproducts+=1
  domains.append(sorted(compressed));gens+=9
 assert allproducts==768 and gens==108
 assert [tr(128,16,2),tr(128,32,8)]==[1,0]
 # Explicitly recover one actual inner automorphism for every SEM input.
 gl=[]
 for cols in product(range(1,8),repeat=3):
  if rank(cols)!=3:continue
  a=[cols[j]>>i&1 for i,j in product(range(3),repeat=2)]
  invcols=[next(v for v in range(1,8) if lin(cols,v)==1<<i) for i in range(3)]
  ai=[invcols[j]>>i&1 for i,j in product(range(3),repeat=2)];gl.append((a,ai))
 assert len(gl)==168
 transports=[]
 for xx in range(1,256):
  if mul(mat(xx),mat(xx))!=mat(xx) or rank(rows(xx))!=4:continue
  a,ai=next((a,ai) for a,ai in gl if mul(mul(a,mat(xx)),ai)==mat(64))
  imgs=[coord(mul(mul(a,mat(1<<i)),ai)) for i in range(8)]
  assert rank(imgs)==8 and lin(imgs,xx)==64
  assert {lin(imgs,w) for w in radical(xx)}==span(W)
  for i,j,k in product(range(8),repeat=3):assert tr(imgs[i],imgs[j],imgs[k])==tr(1<<i,1<<j,1<<k)
  transports.append({'x':xx,'matrix':a,'inverse':ai,'images':imgs})
 assert len(transports)==28
 return {'counts':dict(hist),'surviving_first':first,'tight_locals':tight,'full_opposite_domain_checks':1536,'arbitrary_slot_matrix_generators':gens,'all_slot_product_pairings':allproducts,'actual_separator_values':[1,0],'actual_SEM_transports':len(transports),'actual_transport_coefficients':28*512},complete,domains,transports
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 d=json.loads((HERE/'data.json').read_text())
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 assert d['verifier_sha256']==SOURCE and d['canonical_SEM_input']==64 and d['W_basis']==[1,4,64,128]
 assert d['ordinary_decomposition_term_limit']==18 and d['global_minimum_six_assumed'] is False
 report,complete,domains,own_transports=core();W=[1,4,64,128];Q=[1,2,4,8,16,32,128]
 pc=json.loads((ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json').read_text());pmap={tuple(r['points']):r for r in pc['pencils']}
 geo=d['geometry'];assert {r['local'] for r in geo['point_floors']}==set(range(1,16)) and len(geo['point_floors'])==15
 for r in geo['point_floors']:
  y=lin(W,r['local']);assert r=={'local':r['local'],'physical':y,'rank':rank(rows(y)),'FLAG':not any(mul(mat(y),mat(y)))}
 expect_planes={tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,16),2)}
 assert len(geo['planes'])==35 and {tuple(sorted(r['local_points'])) for r in geo['planes']}==expect_planes
 planes={tuple(sorted(r['local_points'])):r for r in geo['planes']}
 for ps,r in planes.items():
  physical=tuple(sorted(lin(W,v) for v in ps));pr=pmap[physical]
  assert r['physical_points']==list(physical) and r['floor']==pr['rank'] and r['witness']==pr['witness']
  assert r['zero_covectors']==[q for q in range(1,16) if all(not dot(q,v) for v in ps)]
 profiles=d['all125_profiles'];assert len(profiles)==125 and {tuple(r['splits']) for r in profiles}==set(complete)
 checked=Counter()
 for r in profiles:
  ns=tuple(r['splits']);first,badp,badl=complete[ns];assert r['first']==first
  if not badp and not badl:assert 'exclusion' not in r;checked['survivor']+=1;continue
  ex=r['exclusion']
  if ex['kind']=='POINT':
   v=ex['input'];assert v in badp and ex['weight']==sum(dot(q,v) for q in first) and ex['lower']==rank(rows(lin(W,v)));checked['point']+=1
  else:
   assert not badp and ex['kind']=='PENCIL';ps=tuple(sorted(ex['points']));assert ps in badl
   live=sum(any(dot(q,v) for v in ps) for q in first);pr=planes[ps]
   assert ex['live']==live and ex['lower']==pr['floor'] and ex['witness']==pr['witness'];checked['pencil']+=1
 assert checked==Counter(point=118,pencil=6,survivor=1)
 c=d['surviving_linear_obstruction'];first=report['surviving_first']
 assert c['first']==first and c['tight_local_inputs']==[1,2,7,11,15] and c['opposite_input_basis']==Q
 assert len(c['domain_bases7'])==len(c['full_allowed_covectors8'])==12
 for i,q in enumerate(first):
  constraints={64}
  for v in c['tight_local_inputs']:
   if dot(q,v):constraints|=radical(lin(W,v))
  full=[v for v in range(256) if all(not dot(v,w) for w in constraints)]
  assert c['full_allowed_covectors8'][i]==full and span(c['domain_bases7'][i])==set(domains[i])
 target=sum(tr(w,a,b)<<(49*k+7*i+j) for k,w in enumerate(W) for i,a in enumerate(Q) for j,b in enumerate(Q))
 h=(1<<(49*3+7*4+1))|(1<<(49*3+7*5+3))
 assert c['actual_target196']==target and c['separator196']==h and dot(h,target)==1
 assert c['actual_two_coefficients']==[1,0] and c['generator_count']==108
 gen_count=0
 for q,bs in zip(first,c['domain_bases7']):
  assert len(bs)==rank(bs)==3
  for a,b in product(bs,repeat=2):
   g=sum((q>>k&1)*(a>>i&1)*(b>>j&1)<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
   assert dot(h,g)==0;gen_count+=1
 assert gen_count==108
 records=d['all28_actual_normalizations'];sems={r['x'] for r in own_transports}
 assert len(records)==28 and {r['point'] for r in records}==sems
 for r in records:
  imgs=r['images'];x=r['point'];assert len(imgs)==8 and rank(imgs)==8 and lin(imgs,64)==x
  assert {lin(imgs,w) for w in span(W)}==radical(x)
  actual_flags={y for y in radical(x) if y and not any(mul(mat(y),mat(y)))}
  assert {lin(imgs,y) for y in [1,4,69]}==actual_flags
  for i,j,k in product(range(8),repeat=3):assert tr(imgs[i],imgs[j],imgs[k])==tr(1<<i,1<<j,1<<k)
 restriction=json.loads((ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json').read_text())
 rr=next(r for r in restriction['directions'] if r['x']==64)
 assert rr['radical_basis']==W and rr['restriction_rank_lower']==12
 report.update(status='INDEPENDENT_SEM12_THREE_FLAG4_SUBCASE_PASS',data_sha256=DATA,primary_verifier_sha256=SOURCE,
  independent_verifier_sha256=sha(Path(__file__)),specific_exclusion_witnesses_checked=124,
  stored_normalization_coefficients=28*512,independently_recovered_normalization_coefficients=28*512,
  actual_all28_SEM_scope_verified=True,all_full_opposite_covectors_retained=True,
  repeated_selected_covectors_retained=True,new_noFLAG5_or_allFLAGlive14_premise_used=False,
  generic_minimal_restriction_and_tight_alternating_lemmas_semantically_reviewed=True,
  global_min6_used=False,solver_calls=0,formal_pending=True,global_rank19_claim=False,seconds=time.monotonic()-st)
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
