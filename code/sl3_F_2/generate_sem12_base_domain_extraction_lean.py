"""Full-coordinate base-domain factorization tables; no actual cover claimed."""
from pathlib import Path
import hashlib,json
from generate_sem12_seven_eight_first_linear_lean import ROOT,NAME,fullbasis,arr,INPUTS

REL=Path('lean/sl3_F_2')/NAME
DATA=ROOT/'proofs/sl3_F_2'/NAME/'data.json'
DIRECTIONS=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
DIRECTIONS_SHA='d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={x^b for x in tuple(s)}
 return s
def greedy(vs):
 bs=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:bs.append(v);s|={x^v for x in tuple(s)}
 return tuple(bs)
def app(bs,x):
 v=0
 for i,b in enumerate(bs):
  if x>>i&1:v^=b
 return v
def inverse(rows,n):
 rs=[r|(1<<(n+i))for i,r in enumerate(rows)]
 for i in range(n):
  k=next(k for k in range(i,n)if rs[k]>>i&1);rs[i],rs[k]=rs[k],rs[i]
  for j in range(n):
   if j!=i and rs[j]>>i&1:rs[j]^=rs[i]
 assert [r&((1<<n)-1)for r in rs]==[1<<i for i in range(n)]
 return [r>>n for r in rs]

def records():
 for p,h in INPUTS.items():assert sha(ROOT/p)==h,p
 assert sha(DIRECTIONS)==DIRECTIONS_SHA
 d=json.loads(DATA.read_text());directions=json.loads(DIRECTIONS.read_text())['directions']
 look={r['x']:r['radical_basis']for r in directions};W=[1,4,64,128]
 floors=[4,4,6,4,6,6,4,4,4,4,6,4,4,4,6]
 rad=[look[app(W,u)]for u in range(1,16)];contexts=[];pairs=set();offsets=[]
 for ci,c in enumerate(d['cases']):
  offsets.append(len(contexts));first=c['first']
  weights={u:sum(dot(q,u)for q in first)for u in range(1,16)}
  tight=[u for u in weights if weights[u]==floors[u-1]]
  near=[u for u in weights if weights[u]==floors[u-1]+1]
  assert len(c['orientations'])==2**len(near)
  for ch,o in enumerate(c['orientations']):
   sides=[]
   for side in range(2):
    slots=[]
    for t,q in enumerate(first):
     points=tight+[u for j,u in enumerate(near)if (0 if ch>>j&1 else 1)==side]
     cs=greedy([64]+[v for u in points if dot(q,u)for v in rad[u-1]])
     mask=sum(1<<v for v in range(256)if all(not dot(v,z)for z in cs))
     assert mask==o['base_domains'][side][t],(ci,ch,side,t)
     pair=cs,mask;pairs.add(pair);slots.append(pair)
    sides.append(slots)
   contexts.append(sides)
 pairs=sorted(pairs);assert len(contexts)==276 and len(pairs)==150
 ids={pair:i for i,pair in enumerate(pairs)};tables=[]
 for cs,mask in pairs:
  B=fullbasis(mask);bs=[b for b in B if b];m=len(cs);n=len(bs)
  assert n+m==8
  complete=bs[:]
  for i in range(8):
   if 1<<i not in span(complete):complete.append(1<<i)
  assert len(complete)==8;Q=complete[n:]
  rows=[sum(((v>>i)&1)<<j for j,v in enumerate(complete))for i in range(8)]
  L=inverse(rows,8)[:n]+[0]*(7-n)
  CQ=[sum(dot(c,q)<<j for j,q in enumerate(Q))for c in cs];CQinv=inverse(CQ,m)
  R=[sum(dot(sum(((q>>i)&1)<<j for j,q in enumerate(Q)),sum(((row>>k)&1)<<j for j,row in enumerate(CQinv)))<<k for k in range(m))for i in range(8)]
  C=list(cs)+[0]*(8-m)
  for i in range(8):
   for j in range(8):
    val=sum(((B[k]>>i)&1)*((L[k]>>j)&1)for k in range(7))^sum(((R[i]>>k)&1)*((C[k]>>j)&1)for k in range(8))
    assert val&1==int(i==j),(i,j,cs,mask)
  tables.append(dict(basis=B,left=L,right=R,constraints=C,mask=mask))
 return tables,[[[ids[p]for p in side]for side in context]for context in contexts],offsets,[r+[0]*(4-len(r))for r in rad]

def export():
 tables,contexts,offsets,rad=records()
 text=f'''import sl3_F_2.{NAME}.NearOrientations
import sl3_F_2.{NAME}.FullDomainFactorization

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

'''
 for field,dim in [('basis',7),('left',7),('right',8),('constraints',8)]:
  text+=f'def {field}Rows : Fin 150 → Fin {dim} → ℕ := '+arr([arr(r[field])for r in tables])+'\n\n'
 text+='def contextTable : Fin 276 → Fin 2 → Fin 12 → Fin 150 := '+arr([arr([arr(side)for side in context])for context in contexts])+'\n\n'
 text+='def contextOffset : Fin 14 → ℕ := '+arr(offsets)+'\n\n'
 text+='def actualRadicalBasis : Fin 15 → Fin 4 → ℕ := '+arr([arr(r)for r in rad])+'\n\n'
 text+='''def contextId (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) : Fin 150 :=
  contextTable ⟨(contextOffset i+ch.val)%276,by omega⟩ (if side then 0 else 1) t

def domainB (d : Fin 150) : Matrix (Fin 8) (Fin 7) F2 :=
  fun i j=>bitF (basisRows d j) i.val
def domainL (d : Fin 150) : Matrix (Fin 7) (Fin 8) F2 :=
  fun i j=>bitF (leftRows d i) j.val
def domainR (d : Fin 150) : Matrix (Fin 8) (Fin 8) F2 :=
  fun i j=>bitF (rightRows d i) j.val
def domainC (d : Fin 150) : Matrix (Fin 8) (Fin 8) F2 :=
  fun i j=>bitF (constraintsRows d i) j.val

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
'''
 checks=f'''import sl3_F_2.{NAME}.BaseDomainData

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem actual_radical_basis_valid : ∀ (u : Fin 15) (j : Fin 4),
    tau.contract1 (canonicalPoint (u.val+1))*ᵥvec 8 (actualRadicalBasis u j)=0 := by
  decide +kernel

theorem all150_full_domain_factorizations : ∀ d : Fin 150,
    (1 : Matrix (Fin 8) (Fin 8) F2)=domainB d*domainL d+domainR d*domainC d := by
  decide +kernel

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_valid
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all150_full_domain_factorizations
'''
 origins=f'''import sl3_F_2.{NAME}.BaseDomainData

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 120000000
set_option maxRecDepth 200000

def OriginalZeroOrigin (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (side : Bool) (t : Fin 12) (code : ℕ) : Prop :=
  code=0 ∨ code=64 ∨ ∃ (u : Fin 15) (k : Fin 4),
    code=actualRadicalBasis u k ∧
    vec 4 ((representativeProfiles14 i t).val+1) ⬝ᵥvec 4 (u.val+1)=1 ∧
    (countWeight (multiplicity (representativeProfiles14 i)) (u.val+1)≤pointFloor u ∨
      ∃ j : Fin (nearPoints14 i).length,
        nearPoint14 i j=u ∧ (bitF ch.val j.val=1 ↔ side=true))

theorem all6624_context_zero_origins : ∀ (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length)) (side : Bool) (t : Fin 12) (j : Fin 8),
    OriginalZeroOrigin i ch side t (constraintsRows (contextId i ch side t) j) := by
  decide +kernel

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all6624_context_zero_origins
'''
 return {'BaseDomainData.lean':text,'BaseDomainChecks.lean':checks,'BaseDomainOrigins.lean':origins},dict(tables=tables,context_table=contexts,offsets=offsets,actual_radical_basis=rad)

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 files,metadata=export()
 for name,body in files.items():
  p=a.output/name
  if p.exists():assert p.read_text()==body,p
  else:p.write_text(body)
 metadata.update(scope='prospective complete full-coordinate actual base-domain extraction, no cover claim',input_hashes={**INPUTS,str(DIRECTIONS.relative_to(ROOT)):sha(DIRECTIONS)},source_hashes={n:hashlib.sha256(b.encode()).hexdigest()for n,b in files.items()})
 p=a.output/'base_domain_preparation.json';body=json.dumps(metadata,indent=2)+'\n'
 if p.exists():assert p.read_text()==body
 else:p.write_text(body)
 print(json.dumps(dict(contexts=6624,distinct_factorizations=150,distinct_full_domains=len({r['mask']for r in metadata['tables']}),source_hashes=metadata['source_hashes'],preparation_sha256=sha(p))))
