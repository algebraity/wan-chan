import P_6_3.rank_15_certification.Conditional
import P_6_3.same_color_support_rank_15.CompleteSupport
import P_6_3.compact_support_averaging_lower_bound.Hyperplanes
import P_6_3.sorted_factor_classification.FiniteChecks

namespace TanukiP63.RankFifteenCertification.Complete
open Support.CompactAssembly Support.SameColorComplete SortedFactorClassification
noncomputable section
set_option maxHeartbeats 0

/-- Concrete ordinary14 exclusion. Every finite support and table premise
is discharged by a named theorem dependency; none is assumed or axiomatized. -/
theorem no_fourteen : NoFourteen :=
  no_fourteen_from_finite_support exact_code_links exact_index_inverse exact_lookup_recovery
    exact_normalized_lookup exact_class_links exact_evaluation_index_recovery exact_lower_links
    all_original_kernel_annihilate all_original_kernel_support all_original_same_color_pair_support

/-- All arbitrary independent ordinary coefficient formulas have length>=15. -/
theorem ordinary_coefficient_rank_at_least_fifteen {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut) (he : coefficientExact u v w) : 15 ≤ r :=
  ordinary_coefficient_lower no_fourteen u v w he

/-- Full degree<6 polynomial multiplication; output degrees are0..10. -/
theorem ordinary_full_polynomial_rank_at_least_fifteen {r : Nat}
    (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : ∀ a b : VecIn, outputPolynomial (reconstructed u v w a b) =
      inputPolynomial a * inputPolynomial b) : 15 ≤ r :=
  ordinary_full_polynomial_lower no_fourteen u v w he

theorem ordinary_rank_exact_fifteen :
    (∃ (u v : Fin 15 → VecIn) (w : Fin 15 → VecOut), coefficientExact u v w) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      coefficientExact u v w → 15 ≤ r) :=
  exact_ordinary_fifteen no_fourteen

theorem full_polynomial_rank_exact_fifteen :
    (∃ (u v : Fin 15 → VecIn) (w : Fin 15 → VecOut),
      ∀ a b : VecIn, outputPolynomial (reconstructed u v w a b) =
        inputPolynomial a * inputPolynomial b) ∧
    (∀ r : Nat, ∀ (u v : Fin r → VecIn) (w : Fin r → VecOut),
      (∀ a b : VecIn, outputPolynomial (reconstructed u v w a b) =
        inputPolynomial a * inputPolynomial b) → 15 ≤ r) :=
  exact_full_polynomial_fifteen no_fourteen

#print axioms no_fourteen
#print axioms ordinary_coefficient_rank_at_least_fifteen
#print axioms ordinary_full_polynomial_rank_at_least_fifteen
#print axioms ordinary_rank_exact_fifteen
#print axioms full_polynomial_rank_exact_fifteen
end
end TanukiP63.RankFifteenCertification.Complete
