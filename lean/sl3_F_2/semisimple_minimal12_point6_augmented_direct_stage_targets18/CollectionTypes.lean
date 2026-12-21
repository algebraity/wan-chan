import sl3_F_2.semisimple_minimal12_point6_count_cover18.AugmentedActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedAugmentedDirectCase where
  key : Fin 40 × Fin 27 × Fin 27
  leaf : OriginalAugmentedMinorChainTarget
  good : leaf.good
  profiles_eq : leaf.profiles=canonicalProfile key.1
  left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2
  right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2
  target_eq : leaf.target=canonicalTargetCode
  point_eq : leaf.point=canonicalPairPoint key.2.1
  same_point : canonicalPairPoint key.2.1=canonicalPairPoint key.2.2
  middle_count : 2≤(profileMiddleSupport (canonicalProfile key.1) (canonicalPairPointCoordinates key.2.1)).card
  slots_zero : ∀ k,bitF (canonicalProfile key.1 (leaf.slots k)) 2=0

theorem checked_augmented_direct_actual_raw_impossible (s : CheckedAugmentedDirectCase)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (hc : CanonicalOriginalRawCase D e s.key.1 s.key.2.1 s.key.2.2) : False := by
  exact augmented_minor_target_actual_original_raw_impossible s.leaf s.good hr D hD e
    s.key.1 s.key.2.1 s.key.2.2 s.profiles_eq s.left_eq s.right_eq s.target_eq
    s.point_eq s.same_point s.middle_count s.slots_zero hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.checked_augmented_direct_actual_raw_impossible
