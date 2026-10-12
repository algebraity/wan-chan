#!/usr/bin/env python3
"""Read-only audit of additive actual-input and seven-count witnesses."""
from pathlib import Path
import json,hashlib
from collections import Counter

def weight(c,p):return sum(c[h-1] for h in range(1,8) if (h&p).bit_count()%2)

def main():
 p=Path(__file__).with_name('certificate.json');D=json.loads(p.read_text())
 source=Path(__file__).resolve().parents[3]/D['source_certificate']
 assert hashlib.sha256(source.read_bytes()).hexdigest()==D['source_certificate_sha256']
 T=json.loads(source.read_text())['levels'];rows=D['three_improvements']
 assert len(rows)==258 and len({w['source_index'] for w in rows})==258
 lower=[t['lower'] for t in T['3']];kinds=Counter()
 for w in rows:
  i=w['source_index'];assert 0<=i<1395
  t=T['3'][i];assert w['basis']==t['basis']
  rs=w['input_rows'];assert len(rs)==len(set(rs))==3 and all(0<=r<6 for r in rs)
  minor=[sum(((v>>r)&1)<<j for j,v in enumerate(w['basis'])) for r in rs]
  assert minor==w['input_inverse_rows']==[1,2,4]
  assert w['original_member_references']==[m['reference'] for m in t['members']]
  A=[T['2'][m['reference']]['lower'] for m in t['members']]
  R=t['lower'];assert w['old_lower']==R and w['lower']==R+1
  c=[R-a for a in A];assert w['plane_bounds']==A and w['caps']==c and min(c)>=0
  pc=[weight(c,p) for p in range(1,8)];assert w['point_caps']==pc
  if w['kind']=='point_cap':
   point=w['coordinate_point'];assert 1<=point<8 and weight(c,point)<6
  else:
   assert w['kind']=='critical_deficit_cover'
   critical=w['critical_points'];assert critical and all(1<=p<8 and weight(c,p)==6 for p in critical)
   assert sum(c)-R==w['deficit']>0
   assert all(any((h&p).bit_count()%2 for p in critical) for h in range(1,8) if c[h-1])
  lower[i]=R+1;kinds[w['kind']]+=1
 assert D['threes_lower']==lower
 assert [f['original_index'] for f in D['fours']]==list(range(651))
 for i,f in enumerate(D['fours']):
  total=sum(lower[m['reference']] for m in T['4'][i]['members'])
  assert f['sum_bounds']==total and 14*(f['lower']-1)<total
  assert f['lower']==(total+13)//14
 assert [f['original_index'] for f in D['fives']]==list(range(63))
 for i,f in enumerate(D['fives']):
  total=sum(D['fours'][m['reference']]['lower'] for m in T['5'][i]['members'])
  assert f['sum_bounds']==total and 30*(f['lower']-1)<total
  assert f['lower']==(total+29)//30
 oldhyp=json.loads(source.read_text())['hyperplanes']
 assert [h['word'] for h in D['hyperplanes']]==list(range(1,64))
 for h,old in zip(D['hyperplanes'],oldhyp):
  assert h['word']==old['word'] and h['original_reference']==old['reference']
  assert h['lower']==D['fives'][old['reference']]['lower']==(14 if h['word'] in [1,32,63] else 15)
 assert sum(h['lower'] for h in D['hyperplanes'])==942>15*62
 assert dict(kinds)=={'point_cap':222,'critical_deficit_cover':36}
 print(json.dumps({'status':'VERIFIED_NATIVE_ONLY','three_improvements':258,'kinds':dict(kinds),'three_distribution':dict(Counter(lower)),'four_distribution':dict(Counter(f['lower'] for f in D['fours'])),'five_distribution':dict(Counter(f['lower'] for f in D['fives'])),'sum_hyperplane_lower':942},sort_keys=True))
if __name__=='__main__':main()
