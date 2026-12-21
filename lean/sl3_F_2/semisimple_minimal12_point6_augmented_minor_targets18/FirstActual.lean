import sl3_F_2.semisimple_minimal12_point6_augmented_minor_targets18.AugmentedMinor5_0_0
import sl3_F_2.semisimple_minimal12_point6_count_cover18.AugmentedActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

theorem augmented_first_literal_matches :
    augmentedMinor_5_0_0.profiles=canonicalProfile 5 ∧
    augmentedMinor_5_0_0.left=canonicalLayoutLeft 5 0 0 ∧
    augmentedMinor_5_0_0.right=canonicalLayoutRight 5 0 0 ∧
    augmentedMinor_5_0_0.target=canonicalTargetCode ∧
    augmentedMinor_5_0_0.point=canonicalPairPoint 0 ∧
    canonicalPairPoint (0 : Fin 27)=canonicalPairPoint 0 ∧
    2≤(profileMiddleSupport (canonicalProfile 5) (canonicalPairPointCoordinates 0)).card ∧
    ∀ k,bitF (canonicalProfile 5 (augmentedMinor_5_0_0.slots k)) 2=0 := by decide +kernel

theorem augmented_first_actual_original_raw_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (hc : CanonicalOriginalRawCase D e 5 0 0) : False := by
  have hm:=augmented_first_literal_matches
  exact augmented_minor_target_actual_original_raw_impossible augmentedMinor_5_0_0
    augmentedMinor_5_0_0_good hr D hD e 5 0 0 hm.1 hm.2.1 hm.2.2.1 hm.2.2.2.1
    hm.2.2.2.2.1 hm.2.2.2.2.2.1 hm.2.2.2.2.2.2.1 hm.2.2.2.2.2.2.2 hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.augmented_first_literal_matches
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.augmented_first_actual_original_raw_impossible
