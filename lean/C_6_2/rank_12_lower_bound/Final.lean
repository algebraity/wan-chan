import C_6_2.rank_12_lower_bound.Local
import C_6_2.rank_12_lower_bound.Counts
import C_6_2.rank_12_upper_bound.F2Witness

namespace TanukiC62.Rank12
open LocalGeneric
noncomputable section

/-- Every ordinary formula for the three-dimensional hyperplane needs eight terms. -/
theorem hyperplane_at_least_eight {r : Nat} (u : Fin r → LocalB.V3)
    (v w : Fin r → LocalB.V4) (h : Exact LocalB.hTensor u v w) : 8 ≤ r := by
  by_contra hn
  have hr : r ≤ 7 := by omega
  obtain ⟨u', v', w', he⟩ := LocalRankNine.extend_exact LocalB.hTensor u v w h hr
  exact HyperplaneCertificate.no_h_seven u' v' w' he

/-- Every ordinary coefficient formula for the actual cyclic multiplication needs twelve terms. -/
theorem at_least_twelve {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) : 12 ≤ r :=
  CRTCounts.at_least_twelve LocalRankNine.at_least_nine u v w h

/-- These are exactly the two original-mask support counts used by the CDCL packet. -/
theorem support_counts (alpha : Fin 11 → Fin 64) (v w : Fin 11 → Vec)
    (h : coefficientExact (PureCRT.Exclusion.family alpha) v w) :
    3 ≤ Fintype.card {s : Fin 11 // CRTCounts.inDual (alpha s)} ∧
    9 ≤ Fintype.card {s : Fin 11 // ¬ CRTCounts.inDual (alpha s)} :=
  CRTCounts.support_counts LocalRankNine.at_least_nine alpha v w h

/-- No rank-eleven formula exists, with independent arbitrary field-valued factors. -/
theorem no_rank_eleven (u v w : Fin 11 → Vec) (h : coefficientExact u v w) : False :=
  CRTCounts.no_rank_eleven_vectors LocalRankNine.at_least_nine u v w h

/-- A formula computing multiplication in the genuine polynomial quotient needs twelve terms. -/
theorem genuine_quotient_lower_bound {r : Nat} (u v w : Fin r → Vec)
    (h : ∀ a b : Vec, reconstructed u v w a b =
      coordinates (fromCoordinates a * fromCoordinates b)) : 12 ≤ r :=
  at_least_twelve u v w (coefficient_complete u v w
    (fun a b => (h a b).trans (quotient_multiplication a b)))

/-- Ordinary multiplication rank is exactly twelve: an actual witness exists and all shorter formulas fail. -/
theorem ordinary_rank_exact_twelve :
    (∃ u v w : Fin 12 → Vec, coefficientExact u v w) ∧
    (∀ (r : Nat) (u v w : Fin r → Vec), coefficientExact u v w → 12 ≤ r) := by
  exact ⟨⟨_, _, _, Rank12F2.coefficients_exact⟩, fun _ _ _ _ h => at_least_twelve _ _ _ h⟩

#print axioms hyperplane_at_least_eight
#print axioms at_least_twelve
#print axioms support_counts
#print axioms no_rank_eleven
#print axioms genuine_quotient_lower_bound
#print axioms ordinary_rank_exact_twelve
end
end TanukiC62.Rank12
