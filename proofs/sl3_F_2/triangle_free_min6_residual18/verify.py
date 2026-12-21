"""Exact finite leaves for the two-residual-type minimum-six escape reduction."""
from pathlib import Path
import collections,hashlib,itertools,json,math,time
from fractions import Fraction as F
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(B):
 S={0}
 for b in B:S|={x^b for x in list(S)}
 return S
def basis(V):
 B=[];S={0}
 for v in V:
  if v not in S:B.append(v);S=span(B)
 return B

def k(j,i):return sum((-1)**s*math.comb(i,s)*math.comb(18-i,j-s) for s in range(max(0,j-(18-i)),min(j,i)+1))
def app(I,x):
 z=0
 for i,b in enumerate(I):
  if x>>i&1:z^=b
 return z

def main():
 start=time.monotonic()
 assert 6*25>18*8 and all((z-2)*(z-3)>=0 for z in range(10))
 assert 9*45-(5*45-6*17)==282<288==8*math.comb(9,2)
 P=[F(7,32)+F(k(1,i),8)+F(k(2,i),32)+F(k(3,i),64) for i in range(19)]
 assert P==[-F((i-8)*(i-10)*(i-12),48) for i in range(19)]
 assert P[0]==20 and P[6]==1 and all(P[i]<=0 for i in range(8,19,2))
 assert 256*F(7,32)-P[0]==36
 adj=[sum(1<<(x^g) for g in (1,2,4,8,15)) for x in range(16)]
 independent=[]
 for mask in range(65536):
  if all(not (adj[x]&mask) for x in range(16) if mask>>x&1):independent.append(mask)
 assert max(m.bit_count() for m in independent)==5
 graph_hist=dict(sorted(collections.Counter(m.bit_count() for m in independent).items()))
 reps=[(0,1,2,3),(0,1,2,4)];transport={}
 for a in range(1,16):
  for b in range(1,16):
   if b in span([a]):continue
   for c in range(1,16):
    if c in span([a,b]):continue
    for d in range(1,16):
     I=[a,b,c,d]
     if d in span(I[:3]):continue
     for ri,rep in enumerate(reps):
      image=[app(I,x) for x in rep]
      for t in range(16):
       missing=tuple(sorted(t^x for x in image))
       transport.setdefault(missing,{'representative_index':ri,'translation':t,'linear_images':I})
 assert len(transport)==math.comb(16,4)==1820
 assert collections.Counter(v['representative_index'] for v in transport.values())=={0:140,1:1680}
 residual=[]
 for ri,missing in enumerate(reps):
  values=[x for x in range(16) if x not in missing];cols=[1|(x<<1) for x in values]
  assert len(span(cols))==32
  words=[w for w in range(4096) if app(cols,w)==0]
  assert len(words)==128 and min(w.bit_count() for w in words if w)==4
  G=basis(words);assert len(G)==7 and span(G)==set(words)
  residual.append({'representative_index':ri,'missing':list(missing),'affine_values':values,'parity_check_columns':cols,'generator_rows':G,'word_weight_histogram':dict(sorted(collections.Counter(w.bit_count() for w in words).items()))})
 pencil=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json';J=json.loads(pencil.read_text());floor=J['direction_floors']
 rank6=[p for p in J['pencils'] if all(floor[x]==6 for x in p['points'])]
 hist=dict(collections.Counter(p['rank'] for p in rank6));assert hist=={10:5614,9:8}
 special=json.loads((ROOT/'proofs/sl3_F_2/plane65_capacity13_18/data.json').read_text())
 data={'scope':'Complete finite residual reduction, not complete lift classification','constant_weight_bound':24,'even_min6_A6_lower':36,'repeat_min6_A6_lower':27,'graph_generators':[1,2,4,8,15],'graph_independence_histogram':graph_hist,'graph_maximum_independent_masks':[m for m in independent if m.bit_count()==5],'missing_set_transports':[{'missing':list(key),**value} for key,value in sorted(transport.items())],'residual_codes':residual,'actual_rank6_pencil_histogram':hist,'actual_rank6_low_pencils':[p for p in rank6 if p['rank']==9],'pencil_source_sha256':sha(pencil),'lift_free_bits':35,'formalization_pending':True}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'ALL_TRIANGLE_FREE_RESIDUAL_FINITE_LEAVES_VERIFIED','constant_weight_max':24,'graph_subsets':65536,'graph_independence_number':5,'affine_missing_transports':1820,'residual_types':2,'rank6_pencils':5622,'rank6_rank10_pencils':5614,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'elapsed_seconds':time.monotonic()-start,'new_global_rank_bound':False,'complete_lift_classification':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
