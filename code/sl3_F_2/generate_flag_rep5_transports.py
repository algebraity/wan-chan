#!/usr/bin/env python3
"""Export all 6356 whole-term actual pullbacks with transparent packed IDs."""
from pathlib import Path
import argparse
from flag_rep5_inputs import build
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep5_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
d=build();T=248;N=6356;K=846;assert len(d['positive_cover'])==N
ns='Sl3Rank.BinaryMinor.Rep5';pre='sl3_F_2.flag_middle_ten_rep5_mode_reduction18.'
s='import '+pre+'CacheData\nimport '+pre+'ProductBasis\nimport sl3_F_2.flag_near5_exclusion18.OrdinarySymmetry\nnamespace '+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
structure Transport where
 sourceU : Fin 248
 sourceV : Fin 248
 leaf : Fin 846
 aut : Fin 16
 order : Fin 13 → Fin 13
 inverseOrder : Fin 13 → Fin 13
 swap : Bool
'''
def packed(name,vals):
 global s
 width=max(vals).bit_length()or 1;words=[sum(x<<(width*j)for j,x in enumerate(vals[i:i+64]))for i in range(0,len(vals),64)]
 def tree(items):
  if len(items)==1:return items[0][2]
  mid=len(items)//2
  return f'(if i<{items[mid][0]} then {tree(items[:mid])} else {tree(items[mid:])})'
 items=[(j,j+1,str(w))for j,w in enumerate(words)];level=0
 while len(items)>1:
  nxt=[]
  for j in range(0,len(items),16):
   group=items[j:j+16];fn=f'{name}Level{level}_{j//16:04}'
   s+=f'def {fn} (i : ℕ) : ℕ := '+tree(group)+'\n'
   nxt.append((group[0][0],group[-1][1],fn+' i'))
  items=nxt;level+=1
 s+=f'def {name}Chunk (i : ℕ) : ℕ := if i<{len(words)} then '+items[0][2]+' else 0\n'
 s+=f'def {name} (i : ℕ) : ℕ := (({name}Chunk (i/64)) >>> ({width}*(i%64))) % (2^{width})\n'
vals=[]
for r in d['positive_cover']:
 inv=r['orderInverse'];vals += [r['sourceU'],r['sourceV'],r['leaf'],r['autInverse']]+inv+[inv.index(i)for i in range(13)]+[int(r['swap'])]
assert len(vals)==31*N
packed('transportData',vals)
s+='''def transports (k : Fin 6356) : Transport :=
 ⟨⟨transportData (31*k.val)%248,by omega⟩,
   ⟨transportData (31*k.val+1)%248,by omega⟩,
   ⟨transportData (31*k.val+2)%846,by omega⟩,
   ⟨transportData (31*k.val+3)%16,by omega⟩,
   (fun t => ⟨transportData (31*k.val+4+t.val)%13,by omega⟩),
   (fun t => ⟨transportData (31*k.val+17+t.val)%13,by omega⟩),
   (transportData (31*k.val+30)==1)⟩
def transportBasis (k : Fin 6356) (side : Bool) (t : Fin 13) : List ℕ :=
 let r := transports k
 bases (retainedBasis (if side then (if r.swap then r.sourceV else r.sourceU)
 else (if r.swap then r.sourceU else r.sourceV)) (r.order t))
def transportTarget (k : Fin 6356) (side : Bool) :=
 if side then canonicalU (transports k).leaf else canonicalV (transports k).leaf

def transportGood (k : Fin 6356) : Prop :=
 (∀ t,(transports k).inverseOrder ((transports k).order t)=t ∧
   (transports k).order ((transports k).inverseOrder t)=t) ∧
 (∀ t,(stabilizerMaps (transports k).aut).A*ᵥ
   vec 4 (firstCodes 5 ((transports k).order t)).val=vec 4 (firstCodes 5 t).val) ∧
 ∀ side : Bool,∀ t : Fin 13,(transportBasis k side t).all (fun u =>
  decide (reduce (echelon 7 (transportTarget k side t))
    (mulVecCode7 (stabilizerMaps (transports k).aut).otherRows u)=0))=true
instance (k : Fin 6356) : Decidable (transportGood k) := by unfold transportGood;infer_instance
'''
ref={(r['sourceU'],r['sourceV']):i for i,r in enumerate(d['positive_cover'])}
packed('transportRefData',[ref.get((i,j),0)for i in range(T)for j in range(T)])
s+='''def transportRef (i j : Fin 248) : Fin 6356 :=
 ⟨transportRefData (248*i.val+j.val)%6356,by omega⟩
end '''+ns+'\n'
(out/'TransportData.lean').write_text(s)
im='import '+pre+'TransportData\nnamespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range(795):
 n=min(8,N-8*k)
 (out/f'TransportCheck{k:02}.lean').write_text(im+f'''theorem transport_good_{k:02} : ∀ i : Fin {n},transportGood ⟨{8*k}+i.val,by omega⟩ := by decide +kernel
end {ns}
#print axioms {ns}.transport_good_{k:02}
''')
for k in range(31):
 (out/f'PositiveLink{k:02}.lean').write_text(im+f'''theorem positive_link_{k:02} : ∀ i : Fin 8,∀ j : Fin 248,
 let a : Fin 248 := ⟨{8*k}+i.val,by omega⟩
 (pairMask a j).val=583 → (transports (transportRef a j)).sourceU=a ∧
   (transports (transportRef a j)).sourceV=j := by decide +kernel
end {ns}
#print axioms {ns}.positive_link_{k:02}
''')
print('6356 canonical simultaneous pullbacks, complete248x248 positive table; no arbitrary normalization')
