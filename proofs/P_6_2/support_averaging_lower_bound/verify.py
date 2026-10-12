#!/usr/bin/env python3
"""Read-only actual F2 minor/incidence certificate audit; no search generator."""
import json
from collections import Counter
from pathlib import Path

def combine(mask,rows):
 out=0
 for i,row in enumerate(rows):
  if mask>>i&1:out^=row
 return out

def kernel(h,n):
 assert 0<h<1<<n
 p=(h&-h).bit_length()-1
 return [1<<j ^ ((1<<p) if h>>j&1 else 0) for j in range(n) if j!=p]

def product(rows,other):
 return [combine(r,other) for r in rows]

def main():
 d=json.loads(Path(__file__).with_name('certificate.json').read_text())
 assert d['field']==2 and d['format']==[6,6,11] and d['ordinary_input_factors_independent']
 tabs=d['levels'];assert [len(tabs[str(n)]) for n in [2,3,4,5]]==[651,1395,651,63]
 for n in [2,3,4,5]:
  for t in tabs[str(n)]:
   assert len(t['basis'])==n and all(type(x)is int and 0<x<64 for x in t['basis'])
   assert len({combine(v,t['basis']) for v in range(1<<n)})==1<<n
 for t in tabs['2']:
  q=t['minor_size'];rs=t['minor_rows'];cs=t['minor_columns']
  assert len(rs)==len(set(rs))==len(cs)==len(set(cs))==q
  assert all(0<=x<11 for x in rs) and all(0<=x<12 for x in cs)
  cols=[v<<j for v in t['basis'] for j in range(6)]
  small=[sum(((cols[j]>>i)&1)<<k for k,j in enumerate(cs)) for i in rs]
  inv=t['output_inverse_rows'];assert len(inv)==q and all(0<=x<1<<q for x in inv)
  assert product(small,inv)==[1<<i for i in range(q)]
  irs=t['input_rows'];assert len(irs)==len(set(irs))==2 and all(0<=x<6 for x in irs)
  inp=[sum(((v>>i)&1)<<j for j,v in enumerate(t['basis'])) for i in irs]
  ii=t['input_inverse_rows'];assert len(ii)==2 and all(0<=x<4 for x in ii)
  assert product(ii,inp)==[1,2]
  assert t['lower']==max(9,q)
 for n in [3,4,5]:
  for t in tabs[str(n)]:
   members=t['members'];assert [m['coordinate_row'] for m in members]==list(range(1,1<<n))
   bounds=[]
   for m in members:
    ref=m['reference'];assert 0<=ref<len(tabs[str(n-1)])
    source=tabs[str(n-1)][ref]
    e=[combine(c,t['basis']) for c in kernel(m['coordinate_row'],n)]
    coeff=m['inclusion_rows'];assert len(coeff)==n-1 and all(0<=x<1<<(n-1) for x in coeff)
    assert [combine(c,e) for c in coeff]==source['basis']
    bounds.append(source['lower'])
   den=(1<<n)-2
   assert sum(bounds)==t['sum_bounds'] and den*(t['lower']-1)<sum(bounds)
   assert t['lower']==(sum(bounds)+den-1)//den
 for n in range(2,7):
  cap=(1<<n)-2
  assert d['activity_caps'][str(n)]==cap
  families=[kernel(h,n) for h in range(1,1<<n)]
  for row in range(1<<n):
   active=sum(any((row&v).bit_count()%2 for v in e) for e in families)
   assert active==(cap if row else 0)
 hyp=d['hyperplanes'];assert [h['word'] for h in hyp]==list(range(1,64))
 for h in hyp:
  k=kernel(h['word'],6);coeff=h['kernel_inclusion_rows']
  assert len(coeff)==5 and all(0<=x<32 for x in coeff)
  ref=h['reference'];assert 0<=ref<63
  t=tabs['5'][ref]
  assert [combine(c,k) for c in coeff]==t['basis']
  assert h['lower']==t['lower']
  assert all((h['word']&v).bit_count()%2==0 for v in k)
 assert d['special_hyperplanes']==[h['word'] for h in hyp if h['lower']==14]==[1,27,32,45,54,63]
 assert all(h['lower']==(14 if h['word'] in d['special_hyperplanes'] else 15) for h in hyp)
 assert d['hyperplane_lower_sum']==sum(h['lower'] for h in hyp)==939>15*62
 print(json.dumps({'status':'VERIFIED_NATIVE_ONLY','field':2,'format':[6,6,11],'planes':651,'threes':1395,'fours':651,'five_lists':63,'hyperplanes':63,'sum_hyperplane_lower':939,'distributions':{n:dict(Counter(t['lower'] for t in tabs[n])) for n in tabs}},sort_keys=True))

if __name__=='__main__':main()
