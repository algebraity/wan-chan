import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorTargets
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 80000000
set_option maxRecDepth 100000

def minorLeaf_6_0_5 : OriginalMinorTarget :=
  { profiles := ![2,3,4,6,8,10,11,11,12,13,14,14]
    left := ![![1,4,8,16,128],![1,4,8,16,128],![2,8,16,32,1],![2,8,16,32,1],![1,4,8,16,128],![1,4,8,16,128],![1,4,8,16,128],![1,4,8,16,128],![2,8,16,32,1],![2,8,16,32,1],![2,8,16,32,1],![2,8,16,32,1]]
    right := ![![1,2,4,32,128],![1,2,4,32,128],![2,8,16,32,4],![2,8,16,32,4],![1,2,4,32,128],![1,2,4,32,128],![1,2,4,32,128],![1,2,4,32,128],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4]]
    target := canonicalTargetCode
    step := {
      free := 0
      freeAt := Fin.elim0
      count := 1
      readouts := ![![⟨3450873173395281893717377931138512726225554486085193277581262111899648,0,[27]⟩,⟨6901746346790563787434755862277025452451108972170386555162524223799296,1,[28]⟩,⟨110427941548649020598956093796432407239217743554726184882600387580788736,1,[35]⟩,⟨220855883097298041197912187592864814478435487109452369765200775161577472,0,[36]⟩]]
      targetRow := 0
      targetRhs := 1
      targetForm := 1 }
    labels := ![⟨9,1,2,1,2⟩] }

theorem minorLeaf_6_0_5_good : minorLeaf_6_0_5.good := by decide +kernel

theorem minorLeaf_6_0_5_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (minorLeaf_6_0_5.profiles t) h*(af t i*cf t k)=
      restrictionTarget canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (minorLeaf_6_0_5.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (minorLeaf_6_0_5.right t j))) : False := by
  apply minorLeaf_6_0_5.ordinary_impossible minorLeaf_6_0_5_good af cf
  · intro h i k
    change _=literalTarget256 canonicalTargetCode h i k
    rw [← canonical_target_eq]
    exact hT h i k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.minorLeaf_6_0_5_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.minorLeaf_6_0_5_ordinary_impossible
