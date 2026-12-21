#!/usr/bin/env python3
"""Export all forty actual simultaneous-map/permutation/swap pullbacks."""
from pathlib import Path
import argparse,json
from flag_rep26_inputs import build
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep26_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True);d=build();vec=lambda xs:'!['+','.join(map(str,xs))+']';ns='Sl3Rank.BinaryMinor.Rep26';pre='sl3_F_2.flag_middle_ten_rep26_mode_reduction18.'
s='import '+pre+'CacheData\nimport '+pre+'ProductBasis\nimport sl3_F_2.flag_near5_exclusion18.OrdinarySymmetry\nnamespace '+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
structure Transport where
 sourceU : Fin 104
 sourceV : Fin 104
 leaf : Fin 10
 aut : Fin 16
 order : Fin 13 → Fin 13
 inverseOrder : Fin 13 → Fin 13
 swap : Bool
'''
s+='def transports : Fin 40 → Transport := '+vec(['⟨'+','.join(map(str,[r['sourceU'],r['sourceV'],r['leaf'],r['autInverse']]))+','+vec(r['orderInverse'])+','+vec([r['orderInverse'].index(i)for i in range(13)])+','+('true'if r['swap']else'false')+'⟩'for r in d['positive_cover']])+'\n'
s+='''def transportBasis (k : Fin 40) (side : Bool) (t : Fin 13) : List ℕ :=
 let r := transports k
 bases (retainedBasis (if side then (if r.swap then r.sourceV else r.sourceU)
 else (if r.swap then r.sourceU else r.sourceV)) (r.order t))
def transportTarget (k : Fin 40) (side : Bool) :=
 if side then canonicalU (transports k).leaf else canonicalV (transports k).leaf

def transportGood (k : Fin 40) : Prop :=
 (∀ t,(transports k).inverseOrder ((transports k).order t)=t ∧
   (transports k).order ((transports k).inverseOrder t)=t) ∧
 (∀ t,(stabilizerMaps (transports k).aut).A*ᵥ
   vec 4 (firstCodes 26 ((transports k).order t)).val=vec 4 (firstCodes 26 t).val) ∧
 ∀ side : Bool,∀ t : Fin 13,(transportBasis k side t).all (fun u =>
  decide (reduce (echelon 7 (transportTarget k side t))
    (mulVecCode7 (stabilizerMaps (transports k).aut).otherRows u)=0))=true
instance (k : Fin 40) : Decidable (transportGood k) := by unfold transportGood;infer_instance
'''
ref={(r['sourceU'],r['sourceV']):i for i,r in enumerate(d['positive_cover'])}
for i in range(104):s+=f'@[noinline] def transportRef{i:03} : Fin 104 → Fin 40 := '+vec([ref.get((i,j),0)for j in range(104)])+'\n'
s+='def transportRef : Fin 104 → Fin 104 → Fin 40 := '+vec([f'transportRef{i:03}'for i in range(104)])+'\nend '+ns+'\n';(out/'TransportData.lean').write_text(s)
im='import '+pre+'TransportData\nnamespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range(10):
 (out/f'TransportCheck{k:02}.lean').write_text(im+f'''theorem transport_good_{k:02} : ∀ i : Fin 4,transportGood ⟨{4*k}+i.val,by omega⟩ := by decide +kernel
end {ns}
#print axioms {ns}.transport_good_{k:02}
''')
for k in range(13):
 (out/f'PositiveLink{k:02}.lean').write_text(im+f'''theorem positive_link_{k:02} : ∀ i : Fin 8,∀ j : Fin 104,
 let a : Fin 104 := ⟨{8*k}+i.val,by omega⟩
 (pairMask a j).val=260 → (transports (transportRef a j)).sourceU=a ∧
   (transports (transportRef a j)).sourceV=j := by decide +kernel
end {ns}
#print axioms {ns}.positive_link_{k:02}
''')
print('40 canonical pullbacks, complete104x104 positive table; no arbitrary coordinate normalization')
