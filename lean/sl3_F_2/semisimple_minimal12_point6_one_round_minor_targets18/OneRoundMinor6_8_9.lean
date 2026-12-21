import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorTargets
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 180000000
set_option maxRecDepth 200000

def oneRoundMinor_6_8_9 : OriginalMinorTarget :=
  { profiles := ![2,3,4,6,8,10,11,11,12,13,14,14]
    left := ![![1,4,8,48,128],![1,4,8,48,128],![2,8,16,32,4],![2,8,16,32,4],![1,4,8,48,128],![1,4,8,48,128],![1,4,8,48,128],![1,4,8,48,128],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4]]
    right := ![![1,4,8,32,128],![1,4,8,32,128],![2,8,16,32,4],![2,8,16,32,4],![1,4,8,32,128],![1,4,8,32,128],![1,4,8,32,128],![1,4,8,32,128],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4],![2,8,16,32,4]]
    target := canonicalTargetCode
    step := {
      free := 10
      freeAt := ![37,42,56,61,81,86,112,117,137,142]
      count := 2
      readouts := ![![⟨3450873173395281893717377931138512726225554486085193277581262111899648,682,[27,155,219]⟩,⟨6901746346790563787434755862277025452451108972170386555162524223799296,1,[28]⟩,⟨110427941548649020598956093796432407239217743554726184882600387580788736,1365,[35,163,227]⟩,⟨220855883097298041197912187592864814478435487109452369765200775161577472,0,[36]⟩],![⟨3450873173395281893717377931138512726225554486085193277581262111899648,682,[27,155,219]⟩,⟨6901746346790563787434755862277025452451108972170386555162524223799296,1,[28]⟩,⟨3533694129556768659166595001485837031654967793751237916243212402585239552,1364,[43,163,227]⟩,⟨7067388259113537318333190002971674063309935587502475832486424805170479104,0,[44]⟩]]
      targetRow := 0
      targetRhs := 1
      targetForm := 1 }
    labels := ![⟨9,1,2,1,2⟩,⟨9,1,3,1,2⟩] }

theorem oneRoundMinor_6_8_9_good : oneRoundMinor_6_8_9.good := by decide +kernel

theorem oneRoundMinor_6_8_9_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (oneRoundMinor_6_8_9.profiles t) h*(af t i*cf t k)=
      restrictionTarget canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (oneRoundMinor_6_8_9.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (oneRoundMinor_6_8_9.right t j))) : False := by
  apply oneRoundMinor_6_8_9.ordinary_impossible oneRoundMinor_6_8_9_good af cf
  · intro h i k
    change _=literalTarget256 canonicalTargetCode h i k
    rw [← canonical_target_eq]
    exact hT h i k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.oneRoundMinor_6_8_9_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.oneRoundMinor_6_8_9_ordinary_impossible
