"""Agent4 reconstruction: quotient cosets, explicit spans, no primary imports."""
from pathlib import Path
from itertools import product,combinations
import json,hashlib,time
P=Path(__file__).resolve().parent
DATA='00d9d517c8058a7f98eff97da646364157927e44ce9b074a0751b0ccf5d48eb2'
SOURCE='0cf184fbe88b32c8a3bc539cd412d38a76811df12fc34f2d160b5592e2fa8113'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 out={0}
 for x in xs:out.update({v^x for v in tuple(out)})
 return out
def xor(xs):
 out=0
 for x in xs:out^=x
 return out
def outer(a,b,n):return sum(((a>>i&1)&(b>>j&1))<<(n*i+j) for i,j in product(range(n),repeat=2))
def bilinear_image(m,first,second):
 return sum(((sum((m>>(3*i+j)&1)*(first[r]>>i&1)*(second[c]>>j&1) for i,j in product(range(3),repeat=2)))%2)<<(2*r+c) for r,c in product(range(2),repeat=2))
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==SOURCE
 d=json.loads((P/'data.json').read_text())
 for name,pins in d['dependencies'].items():
  assert pins=={'data_sha256':sha(P.parent/name/'data.json'),'source_sha256':sha(P.parent/name/'verify.py')}
 # Use literal matrix quotient cosets, without the primary six-bit sigma map.
 S=span([10,68,160]);assert len(S)==8
 reps=sorted({min(m^s for s in S) for m in range(512)}-{0});assert len(reps)==63
 superspaces={tuple(sorted(span([10,68,160,a,b]))) for a,b in combinations(reps,2)}
 assert len(superspaces)==651 and all(len(e)==32 for e in superspaces)
 rankone={outer(a,c,3):(a,c) for a,c in product(range(1,8),repeat=2)};assert len(rankone)==49
 positive=[];relation_masks=0
 for E in superspaces:
  points=sorted(set(E)&rankone.keys())
  if span(points)!=set(E):continue
  assert len(points)==6
  factors=[rankone[q] for q in points]
  missing=set(range(1,8))-{a for a,c in factors};assert len(missing)==1
  m=missing.pop();assert all(c==a^m for a,c in factors)
  zero={mask for mask in range(64) if not xor(v for i,v in enumerate(points) if mask>>i&1)}
  assert zero=={0,63};relation_masks+=64
  assert all(len(span(five))==32 for five in combinations(points,5))
  positive.append(m)
 assert sorted(positive)==list(range(1,8))
 # Direct two-by-two bilinear projection, distinct from primary app/outer code.
 rows=d['all_ordered_line_double_quotients'];keys=[(r['first_line'],r['second_line']) for r in rows]
 assert len(keys)==len(set(keys))==49 and set(keys)==set(product(range(1,8),repeat=2))
 dimensions={1:0,3:0}
 for r in rows:
  a,h=r['first_line'],r['second_line'];q,t=r['first_quotient_rows'],r['second_quotient_rows']
  assert len(q)==len(t)==2 and all(0<x<8 for x in q+t)
  assert len(span(q))==len(span(t))==4
  assert all((x&a).bit_count()%2==0 for x in q) and all((x&h).bit_count()%2==0 for x in t)
  images=[bilinear_image(m,q,t) for m in (10,68,160)]
  assert images==r['alternating_images']
  actual=len(span(images));assert actual==(2 if a==h else 8)
  dim=actual.bit_length()-1;assert dim==r['image_dimension'];dimensions[dim]+=1
 # Enumerate distributions of the two excess slots across five groups, e, zero.
 patterns=[]
 for extras in product(range(3),repeat=7):
  if sum(extras)!=2:continue
  ns=[1+n for n in extras[:5]];ne,nz=extras[5:]
  upper=sum(n-1 for n in ns)+nz;assert upper==2-ne<=2
  patterns.append((tuple(ns),ne,nz,upper))
 given=[(tuple(r['mandatory_group_sizes']),r['e_slots'],r['zero_AC_slots'],r['double_quotient_span_upper']) for r in d['all_seven_slot_group_count_patterns']]
 assert len(patterns)==len(given)==len(set(given))==28 and set(patterns)==set(given)
 out={'status':'INDEPENDENT_SHORT_K6_DOUBLE_QUOTIENT_PASS','data_sha256':DATA,'source_sha256':SOURCE,
      'audit_sha256':sha(Path(__file__)),'literal_matrix_coset_superspaces':651,'positive_six_point_spaces':7,
      'exact_relation_masks':relation_masks,'direct_double_quotient_dimensions':dimensions,'group_count_patterns':28,
      'primary_verifier_imported':False,'long_57071_leaf_read':False,'full_zero_AC_slots_retained':True,
      'semantic_proof_reviewed':True,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
