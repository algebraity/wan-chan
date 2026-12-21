import sl3_F_2.semisimple_minimal12_point6_count_cover18.AlgebraicActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedMultiRoundDirectCase where
  key : Fin 40 × Fin 27 × Fin 27
  leaf : OriginalMinorChainTarget
  good : leaf.good
  profiles_eq : leaf.profiles=canonicalProfile key.1
  left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2
  right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2
  target_eq : leaf.target=canonicalTargetCode

theorem checked_multi_round_direct_actual_raw_impossible (s : CheckedMultiRoundDirectCase)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e s.key.1 s.key.2.1 s.key.2.2) : False := by
  exact multi_round_minor_target_actual_original_raw_impossible s.leaf s.good D e
    s.key.1 s.key.2.1 s.key.2.2 s.profiles_eq s.left_eq s.right_eq s.target_eq hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.checked_multi_round_direct_actual_raw_impossible
