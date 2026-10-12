"""Independently verify saved swap witnesses; this is not Lean acceptance."""
from pathlib import Path
import hashlib,itertools,json,re
root=Path(__file__).resolve().parents[3]
certificate=Path(__file__).with_name('CoordinateSwapEvaluation.json')
data=json.loads(certificate.read_text())
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert data['full_mask']==2**32-1
proof=data['proof_binding'];assert sha(root/proof['source'])==proof['sha256']
assert len(data['source_bindings'])==14
for source in data['source_bindings']:assert sha(root/source['source'])==source['sha256']
mask={}
assert len(data['masks'])==10
for r in data['masks']:
 a,b=r['a'],r['b'];assert 0<=a<b<5 and (a,b) not in mask
 expected={'keep':0,'low':0,'high':0}
 for p in range(32):
  x,y=(p>>a)&1,(p>>b)&1
  key='keep' if x==y else 'low' if x else 'high'
  expected[key]|=1<<p
 assert all(r[k]==v for k,v in expected.items()) and r['delta']==2**b-2**a
 mask[a,b]=r
 for p in range(32):
  w=1<<p;got=(w&r['keep'])|((w&r['low'])<<r['delta'])|((w&r['high'])>>r['delta'])
  image=p if ((p>>a)&1)==((p>>b)&1) else p^(1<<a)^(1<<b)
  assert got==1<<image
assert set(mask)==set(itertools.combinations(range(5),2))
records=data['permutation_records'];assert len(records)==120
assert [r['index'] for r in records]==list(range(120))
assert {tuple(r['columns']) for r in records}==set(itertools.permutations([1,2,4,8,16]))
def action(columns,p):
 result=0
 for i,c in enumerate(columns):
  if (p>>i)&1:result^=c
 return result
def swap_point(swaps,p):
 for a,b in swaps:
  if ((p>>a)&1)!=((p>>b)&1):p^=(1<<a)|(1<<b)
 return p
def evaluator(swaps,w):
 w&=data['full_mask']
 for a,b in swaps:
  r=mask[a,b];w=(w&r['keep'])|((w&r['low'])<<r['delta'])|((w&r['high'])>>r['delta'])
 return w
def original(columns,w):
 out=0
 for p in range(32):
  if (w>>p)&1:out|=1<<action(columns,p)
 return out
for r in records:
 assert len(r['swaps'])<=4
 for a,b in r['swaps']:assert 0<=a<b<5
 for p in range(32):
  assert swap_point(r['swaps'],p)==action(r['columns'],p)
  assert evaluator(r['swaps'],1<<p)==original(r['columns'],1<<p)
 for w in [0,2**32-1,0x12345678,0xABCD1234,1<<63,(1<<63)|0x12345678]:
  assert evaluator(r['swaps'],w)==original(r['columns'],w)
assert [f['family'] for f in data['families']]==list(range(14))
count=0
for f in data['families']:
 source=root/f"lean/P_6_2/output_graph_raw_syndrome_cover_verification/FastFrame{f['family']:02d}.lean"
 text=source.read_text();entries=re.findall(r'def coordinateMap\d+_(\d+) : Array Nat := #\[([^]]*)\]',text)
 declared=int(re.search(r'def coordinateMapCount\d+ : Nat := (\d+)',text)[1])
 assert declared==len(entries)==len(f['indices'])
 for i,((actual_index,columns),record_index) in enumerate(zip(entries,f['indices'])):
  assert int(actual_index)==i and 0<=record_index<120
  assert list(map(int,columns.split(',')))==records[record_index]['columns']
  count+=1
assert count==398
print(json.dumps({'status':'NATIVE_SAVED_WITNESS_VERIFICATION_PASSED','saved_maps':count,'unique_permutations':120,'actual_point_bindings':count*32,'mask_singleton_cases':320,'certificate_sha256':sha(certificate),'scope':'Exact saved finite witnesses only; generic and concrete Lean equality acceptance remain separate.'},indent=2))
