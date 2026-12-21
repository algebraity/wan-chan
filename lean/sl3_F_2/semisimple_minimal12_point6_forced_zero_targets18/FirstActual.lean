import sl3_F_2.semisimple_minimal12_point6_forced_zero_targets18.ForcedZero24_0_5
import sl3_F_2.semisimple_minimal12_point6_count_cover18.ForcedZeroActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

theorem forced_zero_first_literal_matches :
    forcedZero_24_0_5.profiles=canonicalProfile 24 ∧
    forcedZero_24_0_5.left=canonicalLayoutLeft 24 0 5 ∧
    forcedZero_24_0_5.right=canonicalLayoutRight 24 0 5 ∧
    forcedZero_24_0_5.target=canonicalTargetCode := by decide +kernel

theorem forced_zero_first_actual_raw_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (hc : CanonicalOriginalRawCase D e 24 0 5) : False := by
  have hm:=forced_zero_first_literal_matches
  exact original_forced_zero_target_actual_raw_impossible forcedZero_24_0_5
    forcedZero_24_0_5_good hr D hD e 24 0 5 hm.1 hm.2.1 hm.2.2.1 hm.2.2.2 hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.forced_zero_first_literal_matches
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.forced_zero_first_actual_raw_impossible
